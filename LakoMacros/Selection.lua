local _, NS = ...
local data = NS.items
local known = {}
for _, category in pairs(data) do
    for id in pairs(category) do known[id] = true end
end

local function firstAid()
    if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID then
        local s = C_SkillInfo.GetSkillLineInfoByID(129)
        if s and s.rank then return s.rank + (s.modifier or 0) + (s.tempPoints or 0) end
    end
    if GetProfessions and GetProfessionInfo then
        for _, index in pairs({ GetProfessions() }) do
            local _, _, rank, _, _, _, skillID, bonus = GetProfessionInfo(index)
            if skillID == 129 then return (rank or 0) + (bonus or 0) end
        end
    end
    return 0
end

local function standing(id)
    local f = C_Reputation and C_Reputation.GetFactionDataByID and C_Reputation.GetFactionDataByID(id)
    return f and f.reaction or 0
end

local function allowed(id)
    if id == 13724 then return standing(529) >= 5 end -- Argent Dawn
    return true
end

-- Compare total restoration first. A tie uses temporary items first, then a
-- smaller supply to free space, and finally item ID for deterministic results.
local function better(a,b)
    if a.amount ~= b.amount then return a.amount > b.amount end
    if NS.temporary[a.id] ~= NS.temporary[b.id] then return NS.temporary[a.id] == true end
    if a.count ~= b.count then return a.count < b.count end
    return a.id > b.id
end

function NS.Rank(counts, level, aid)
    local result = {}
    for kind, entries in pairs(data) do
        local items = {}
        for id, row in pairs(entries) do
            local count = counts[id]
            if count and count > 0 and level >= row[2] and aid >= (row[3] or 0) and allowed(id) then
                items[#items+1] = {id=id, amount=row[1], count=count}
            end
        end
        table.sort(items,better)
        result[kind] = items
    end
    return result
end

-- Scan the backpack and equipped bags only. No bank, mail or alt inventories.
function NS.Inventory()
    local level = UnitLevel("player")
    if not level or level < 1 or C_Container.GetContainerNumSlots(0) == 0 then return end
    local counts = {}
    local function scan(bag)
        for slot=1,C_Container.GetContainerNumSlots(bag) do
            local id = C_Container.GetContainerItemID(bag,slot)
            if known[id] then
                local info = C_Container.GetContainerItemInfo(bag,slot)
                if not info or info.itemID ~= id then return false end
                counts[id] = (counts[id] or 0) + (info.stackCount or 1)
            end
        end
        return true
    end
    local last = NUM_BAG_SLOTS or 4
    for bag=0,last do if not scan(bag) then return end end
    local reagent = Enum and Enum.BagIndex and Enum.BagIndex.ReagentBag
    if reagent and reagent > last and not scan(reagent) then return end
    -- Request item data before the native cast sequence needs it. Items that
    -- are not cached yet can still be ranked from the local data.
    local pending = {}
    for id in pairs(counts) do
        local name, _, _, _, minimum = C_Item.GetItemInfo(id)
        if minimum and minimum > level then
            counts[id] = nil
        elseif (data.stone[id] or data.potion[id]) and (not name or not select(2, C_Item.GetItemSpell(id))) then
            pending[id] = true
            if C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
        end
    end
    local result = NS.Rank(counts,level,firstAid())
    -- /castsequence caches its item definitions on first execution. Use
    -- the top item alone until the client can identify every sequence entry.
    if #result.stone + #result.potion > 1 then
        for _,list in ipairs({result.stone,result.potion}) do
            for _,v in ipairs(list) do
                if pending[v.id] then result.pending = pending end
            end
        end
    end
    return result
end

local function item(row)
    return "item:"..row.id
end

-- Stones and potions can both fire on the same press if two /use lines are
-- stacked. Use one mutually exclusive action, advancing only after success.
local function healthMacro(items)
    local body = "#showtooltip"
    local bandage = items.bandage[1]
    if bandage then
        body = body.."\n/use [mod:alt,@target,help,nodead][mod:alt,@player] "..item(bandage)
    end
    local list = {}
    for _, row in ipairs(items.stone) do list[#list+1]=row end
    for _, row in ipairs(items.potion) do list[#list+1]=row end
    if #list == 0 then return body end
    if #list == 1 or items.pending then return body.."\n/use [nomod:alt] "..item(list[1]) end

    -- Inventory cannot rewrite a macro during combat. Plan successive presses
    -- in advance, including further potion uses in a long fight. Never truncate
    -- an item token. Exiting combat resets the sequence and refreshes the bags.
    local text = body.."\n/castsequence [nomod:alt] reset=combat "
    local sep = ""
    for _, row in ipairs(list) do
        local token = item(row)
        for n=1,row.count do
            if #text + #sep + #token > 255 then return text end
            text = text..sep..token
            sep = ","
        end
    end
    return text
end

local function foodMacro(items)
    local drink, food = items.drink[1], items.food[1]
    local body = "#showtooltip"
    if drink and food then
        return body.."\n/use [mod:alt] "..item(food).."; "..item(drink)
    elseif drink then
        return body.."\n/use [nomod:alt] "..item(drink)
    elseif food then
        return body.."\n/use [mod:alt] "..item(food)
    end
    return body
end

function NS.Bodies(items)
    return healthMacro(items), foodMacro(items)
end
