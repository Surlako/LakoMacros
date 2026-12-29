-- Run with Lua 5.1 from the repository root.
local ns = {}
for _, name in ipairs({"Items", "Selection", "Storage"}) do
    assert(loadfile("LakoMacros/"..name..".lua"))("LakoMacros", ns)
end
assert(loadfile("LakoMacros/LakoMacros.lua"))

local rep = 4
C_Reputation = {GetFactionDataByID = function(id)
    assert(id == 529)
    return {reaction=rep}
end}

local function testItems(counts, level, skill)
    return ns.Bodies(ns.Rank(counts, level or 60, skill or 300))
end

local function contains(s, part)
    return s:find(part, 1, true) ~= nil
end

-- Even the weakest Healthstone takes priority over a Major Healing Potion.
local health, food = testItems({
    [5512]=1, [3928]=1, [13446]=2, [14530]=3, [14529]=3,
    [8079]=20, [18300]=1, [22895]=3, [8076]=8, [8957]=4,
})
assert(health == "#showtooltip\n/use [mod:alt,@target,help,nodead][mod:alt,@player] item:14530\n/castsequence [nomod:alt] reset=combat item:5512,item:13446,item:13446,item:3928")
assert(food == "#showtooltip\n/use [mod:alt] item:22895; item:8079")

-- Losing one choice must not turn its modifier into the other choice.
health, food = testItems({[13446]=4, [14530]=3, [159]=2}, 60, 224)
assert(health == "#showtooltip\n/use [nomod:alt] item:13446")
assert(food == "#showtooltip\n/use [nomod:alt] item:159")
health, food = testItems({[14529]=3, [14530]=1, [8952]=1}, 60, 200)
assert(contains(health, "item:14529") and not contains(health, "nomod"))
assert(food == "#showtooltip\n/use [mod:alt] item:8952")

-- Unknown items, buff items and ineligible ranks are never used.
health, food = testItems({[8957]=4, [19318]=1, [999999]=2, [13446]=2, [14530]=1}, 40, 100)
assert(health == "#showtooltip" and food == "#showtooltip")
local _, water = testItems({[13724]=1, [8079]=4})
assert(contains(water, "item:8079"))
rep = 5
_, water = testItems({[13724]=1, [8079]=4})
assert(contains(water, "item:13724"))
health = testItems({[19013]=1, [13446]=200, [14530]=2})
assert(#health <= 255 and contains(health, "item:19013,item:13446") and health:match("item:13446$"))
for _, category in pairs(ns.items) do
    for id, row in pairs(category) do
        assert(id > 0 and row[1] > 0 and row[2] >= 1)
        health, food = testItems({[id]=1})
        assert(contains(health, "item:"..id) or contains(food, "item:"..id))
    end
end
print("Selection and macro generation tests passed.")

-- Simulate macro ownership, shifting indices and client restrictions.
local owned = {}
local slots={[1]={"Account","/cast Test"},[121]={"Existing","/cast Other"}}
local combat,editor,changed = false,false,0
Constants={MacroConsts={MAX_ACCOUNT_MACROS=120, MAX_CHARACTER_MACROS=30}}
function GetNumMacros()
 local n = 0
 for i = 121,150 do if slots[i] then n=n+1 end end
 return 1, n
end
function GetMacroInfo(i) local t=slots[i] if t then return t[1], 134400, t[2] end end
function CreateMacro(name,icon,body,perChar)
 assert(perChar and icon==134400 and not editor and not combat)
 local id=121+select(2,GetNumMacros())
 slots[id]={name,body}
 changed=changed+1
 return id
end
function EditMacro(id,name,icon,body)
 assert(id>120 and not name and not icon and not editor and not combat)
 slots[id][2]=body
 changed=changed+1
 return id
end
function InCombatLockdown()return combat end
MacroFrame={IsShown=function()return editor end}
local function set(n,b) return ns.Apply(owned,n,b or "/cast Example") end
assert(not set("Account") and not set("Existing") and not set("existing"))
combat=true;assert(not set("M1"));combat=false
editor=true;assert(not set("M1"));editor=false
assert(changed==0)
assert(set("M1"));assert(set("M1"));assert(changed==1)
slots[121], slots[122] = slots[122], slots[121]
assert(set("M1","/cast Another"));assert(changed==2 and slots[121][2]=="/cast Another")
slots[121][2]="/cast Manual"
assert(not set("M1") and changed==2)
assert(not set("oversize",string.rep("x",256)))
assert(slots[1][2]=="/cast Test" and slots[122][2]=="/cast Other")
for i=123,150 do slots[i]={"Full"..i,"/cast Other"} end
assert(not set("NoRoom") and changed==2)
slots[150]=nil
slots[121][1]="Renamed"
assert(not set("M1") and changed==2)
print("Macro storage tests passed.")
