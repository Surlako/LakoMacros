local _, NS = ...
local limits = Constants and Constants.MacroConsts or {}
local accountSlots = limits.MAX_ACCOUNT_MACROS or MAX_ACCOUNT_MACROS or 120
local characterSlots = limits.MAX_CHARACTER_MACROS or MAX_CHARACTER_MACROS or 30

local function normalize(body)
    return (body:gsub("\r\n", "\n"):gsub("\n+$", ""))
end

function NS.Busy()
    if InCombatLockdown() then return "Waiting for combat to end" end
    if MacroFrame and MacroFrame:IsShown() then return "Close the Macros window to apply changes" end
end

-- Resolve by name and scope each time. Inserting a macro can renumber the rest.
local function lookup(name)
    local nAccount, nChar = GetNumMacros()
    local key = name:lower()
    local found, text
    for i = 1, nAccount + nChar do
        local slot = (i <= nAccount) and i or accountSlots + i - nAccount
        local label, _, body = GetMacroInfo(slot)
        if (issecretvalue and issecretvalue(label)) or type(label) ~= "string" then
            return nil, "Macro data unavailable"
        end
        if key == label:lower() then
            if found or label ~= name or slot <= accountSlots then
                return nil, "Macro name already in use"
            end
            if (issecretvalue and issecretvalue(body)) or type(body) ~= "string" then
                return nil, "Macro text unavailable"
            end
            found, text = slot, normalize(body)
        end
    end
    return found or 0, text, nChar
end

-- Only write a character macro created here and still matching our last save.
function NS.Apply(owned, name, body, restore)
    local reason = NS.Busy()
    if reason then return false, reason end
    if type(name) ~= "string" or name == "" or #name > 16 then return false, "Invalid macro name" end
    if type(body) ~= "string" then return false, "Waiting for game data" end
    body = normalize(body)
    if body == "" or #body > 255 then return false, "Invalid macro length" end
    local id, current, nChar = lookup(name)
    if not id then return false, current end
    if id == 0 then
        if owned[name] and not restore then return false, "Macro missing. Use /lkm restore to recreate it" end
        if nChar >= characterSlots then return false, "Character macro slots full" end
        CreateMacro(name, 134400, body, true)
    else
        if not owned[name] then return false, "Existing macro left unchanged" end
        if current ~= owned[name] then return false, "Manual edit preserved" end
        if body == current then return true, "Current" end
        EditMacro(id, nil, nil, body)
    end
    local savedID, saved = lookup(name)
    if not savedID or savedID == 0 or saved ~= body then return false, "Could not verify the saved macro" end
    owned[name] = saved
    return true, id == 0 and "Created" or "Updated"
end
