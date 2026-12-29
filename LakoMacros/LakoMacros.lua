local addon, NS = ...
local events = CreateFrame("Frame")
local db, timer
local report, restore, writing = false, false, false
local warnings = {}
local retries = 0
local pending

local function message(text)
    print("|cff5ed7baLakoMacros|r  "..text)
end

local function itemName(entry)
    if not entry then return "none" end
    return C_Item.GetItemInfo(entry.id) or ("item:"..entry.id)
end

local function showSelection(s)
    message("Stone: "..itemName(s.stone[1]).."   Potion: "..itemName(s.potion[1])..
            "   Bandage: "..itemName(s.bandage[1]))
    message("Drink: "..itemName(s.drink[1]).."   Food: "..itemName(s.food[1]))
end

local function apply(name, body)
    local ok, reason = NS.Apply(db.owned, name, body, restore)
    if ok then
        warnings[name] = nil
        if report then message(name.."  |cff77df94"..reason.."|r") end
    elseif report or warnings[name] ~= reason then
        warnings[name] = reason
        message(name.."  |cffffc760"..reason.."|r")
    end
    return ok
end

local sync
local function schedule(delay)
    if not db or not db.enabled or writing or timer or InCombatLockdown() then return end
    timer=C_Timer.NewTimer(delay or 0.15,function()
        timer=nil
        sync()
    end)
end

sync = function()
    if not db or not db.enabled or writing or InCombatLockdown() then return end
    -- A native macro edit may still be unsaved. Leave the editor alone.
    if NS.Busy() then schedule(0.6); return end
    local items=NS.Inventory()
    if not items then
        retries=retries+1
        if retries<=8 then schedule(0.5)
        elseif report then message("Waiting for your bags. Try /lkm again after loading.") end
        return
    end
    pending=items.pending
    if pending and retries<5 then
        retries=retries+1
        schedule(0.25)
        return
    end
    retries=0
    local health, food=NS.Bodies(items)
    writing=true
    local a=apply("LakoHealth",health)
    local b=apply("LakoFood",food)
    writing=false
    if report then
        showSelection(items)
        if pending then message("Waiting for item data. The first heal is available on its own.") end
        if a and b then message("Find LakoHealth and LakoFood in /macro under your character.") end
    end
    report, restore=false,false
end

local function command(input)
    local op=(input or ""):lower():match("^%s*(.-)%s*$")
    if not db then message("Try again after login."); return end
    if op=="off" then
        db.enabled=false
        report,restore=false,false
        if timer then timer:Cancel(); timer=nil end
        message("Updates paused. Your macros remain in place. Type /lkm to resume.")
        return
    elseif op=="status" and not db.enabled then
        message("Inactive for this character. Type /lkm to start.")
        return
    elseif op~="" and op~="on" and op~="status" and op~="restore" then
        message("/lkm starts or refreshes. /lkm off pauses. /lkm restore recreates missing macros.")
        return
    end
    db.enabled=true
    report=true
    if op=="restore" then restore=true end
    retries=0
    local wait=NS.Busy()
    if wait then message(wait..". Updates queued.") end
    schedule(0.01)
end

events:SetScript("OnEvent",function(self,event,name)
    if event=="ADDON_LOADED" then
        if name~=addon then return end
        self:UnregisterEvent("ADDON_LOADED")
        if type(LakoMacrosDB)~="table" then LakoMacrosDB={} end
        db=LakoMacrosDB
        if type(db.owned)~="table" then db.owned={} end
        SLASH_LAKOMACROS1="/lkm"
        SLASH_LAKOMACROS2="/lakomacros"
        SlashCmdList.LAKOMACROS=command
        for _,e in ipairs({"PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED",
                "BAG_UPDATE_DELAYED", "PLAYER_LEVEL_UP", "SKILL_LINES_CHANGED",
                "FACTION_STANDING_CHANGED", "UPDATE_MACROS", "GET_ITEM_INFO_RECEIVED"}) do
            self:RegisterEvent(e)
        end
        return
    end
    if not db.enabled or writing then return end
    if event=="GET_ITEM_INFO_RECEIVED" then
        if not pending or not pending[name] or InCombatLockdown() then return end
        pending[name]=nil
        if not select(2,C_Item.GetItemSpell(name)) then
            pending[name]=true
            return
        end
    end
    retries=0
    schedule(event=="PLAYER_ENTERING_WORLD" and 0.5 or 0.15)
end)
events:RegisterEvent("ADDON_LOADED")
