-- WoW Forever. Values rank items within a category, not across categories.
-- Each entry holds healing, minimum character level, and (for bandages) First Aid.
local _, NS = ...
NS.items = {
    stone = {
        [5512]  = {150, 1},    -- Minor Healthstone
        [19004] = {138, 1},    -- Minor Healthstone
        [19005] = {150, 1},    -- Minor Healthstone
        [5511]  = {375, 12},   -- Lesser Healthstone
        [19006] = {344, 12},   -- Lesser Healthstone
        [19007] = {375, 12},   -- Lesser Healthstone
        [5509]  = {750, 24},   -- Healthstone
        [19008] = {688, 24},   -- Healthstone
        [19009] = {750, 24},   -- Healthstone
        [5510]  = {1200, 36},  -- Greater Healthstone
        [19010] = {1100, 36},  -- Greater Healthstone
        [19011] = {1200, 36},  -- Greater Healthstone
        [9421]  = {1800, 48},  -- Major Healthstone
        [19012] = {1650, 48},  -- Major Healthstone
        [19013] = {1800, 48},  -- Major Healthstone
    },
    -- Midpoints of the healing ranges. No health costs or zone requirements.
    potion = {
        [287966] = {100.5, 1}, -- Account-bound Minor Healing Potion
        [287967] = {200, 3},   -- Account-bound Lesser Healing Potion
        [287977] = {650, 21},  -- Account-bound Greater Healing Potion
        [18839]  = {1000, 35}, -- Combat Healing Potion
        [268881] = {100.5, 1}, -- Perishable Minor Healing Potion
        [268882] = {200, 3},   -- Perishable Lesser Healing Potion
        [268883] = {400, 12},  -- Perishable Healing Potion
        [118]   = {100.5, 1},   -- Minor Healing Potion
        [858]   = {200, 3},     -- Lesser Healing Potion
        [929]   = {400, 12},    -- Healing Potion
        [1710]  = {650, 21},    -- Greater Healing Potion
        [3928]  = {1000, 35},   -- Superior Healing Potion
        [13446] = {1750.5, 45}, -- Major Healing Potion
    },
    bandage = {
        [1251]  = {84, 1, 1},     -- Linen Bandage
        [2581]  = {144, 1, 20},   -- Heavy Linen Bandage
        [3530]  = {203, 1, 50},   -- Wool Bandage
        [3531]  = {378, 1, 75},   -- Heavy Wool Bandage
        [6450]  = {504, 1, 100},  -- Silk Bandage
        [6451]  = {800, 1, 125},  -- Heavy Silk Bandage
        [8544]  = {1000, 1, 150}, -- Mageweave Bandage
        [8545]  = {1384, 1, 175}, -- Heavy Mageweave Bandage
        [14529] = {1704, 1, 200}, -- Runecloth Bandage
        [14530] = {2504, 1, 225}, -- Heavy Runecloth Bandage
    },
}

NS.items.drink = {
    -- WoW Forever 1.60.1. Total mana restored and minimum character level.
    [13724]  = {5301, 45}, -- Enriched Manna Biscuit (also restores health)
    [19301]  = {5301, 51}, -- Alterac Manna Biscuit (also restores health)
    [8079]   = {5048, 55}, -- Conjured Crystal Water
    [18300]  = {5048, 55}, -- Hyjal Nectar
    [8078]   = {3525, 45}, -- Conjured Sparkling Water
    [8766]   = {3525, 45}, -- Morning Glory Dew
    [23161]  = {3525, 45}, -- Freshly-Squeezed Lemonade
    [285359] = {3525, 45}, -- Warm Apple Juice
    [287964] = {2821,  1}, -- Morning Glory Dew (account-bound)
    [8077]   = {2394, 35}, -- Conjured Mineral Water
    [1645]   = {2394, 35}, -- Moonberry Juice
    [19300]  = {2394, 35}, -- Bottled Winterspring Water
    [3772]   = {1679, 25}, -- Conjured Spring Water
    [1708]   = {1679, 25}, -- Sweet Nectar
    [4791]   = {1679, 25}, -- Enchanted Water
    [17405]  = {1679, 25}, -- Green Garden Tea
    [2136]   = {1046, 15}, -- Conjured Purified Water
    [1205]   = {1046, 15}, -- Melon Juice
    [9451]   = {835,  15}, -- Bubbling Water
    [19299]  = {835,  15}, -- Fizzy Faire Drink
    [2288]   = {546,   5}, -- Conjured Fresh Water
    [1179]   = {546,   5}, -- Ice Cold Milk
    [17404]  = {546,   5}, -- Blended Bean Brew
    [252027] = {546,   5}, -- Gustberry Juice
    [5350]   = {191,   1}, -- Conjured Water
    [159]    = {191,   1}, -- Refreshing Spring Water
    [252031] = {151,   1}, -- Crisp Spring Water
}

-- WoW Forever. Verified plain foods only. Each entry is {health restored, required level}.
NS.items.food = {
    [19301] = {5301, 51}, -- Alterac Manna Biscuit
    [22895] = {3825, 55}, -- Conjured Cinnamon Roll
    [8076] = {2585, 45}, -- Conjured Sweet Roll
    [8932] = {2585, 45}, -- Alterac Swiss
    [8948] = {2585, 45}, -- Dried King Bolete
    [8950] = {2585, 45}, -- Homemade Cherry Pie
    [8952] = {2585, 45}, -- Roasted Quail
    [8953] = {2585, 45}, -- Deep Fried Plantains
    [11415] = {2585, 45}, -- Mixed Berries
    [11444] = {2585, 45}, -- Grim Guzzler Boar
    [12763] = {2585, 45}, -- Un'Goro Etherfruit
    [13724] = {2585, 45}, -- Enriched Manna Biscuit
    [16171] = {2585, 45}, -- Shinsollo
    [19225] = {2585, 45}, -- Deep Fried Candybar
    [21031] = {2585, 45}, -- Cabbage Kimchi
    [21033] = {2585, 45}, -- Radish Kimchi
    [22324] = {2585, 45}, -- Winter Kimchi
    [23160] = {2585, 45}, -- Friendship Bread
    [260627] = {2585, 45}, -- Savory Shen'dralar Steak
    [278122] = {2585, 45}, -- Carrot Salad
    [3927] = {1673, 35}, -- Fine Aged Cheddar
    [4599] = {1673, 35}, -- Cured Ham Steak
    [4601] = {1673, 35}, -- Soft Banana Bread
    [4602] = {1673, 35}, -- Moon Harvest Pumpkin
    [4608] = {1673, 35}, -- Raw Black Truffle
    [8075] = {1673, 35}, -- Conjured Sourdough
    [9681] = {1673, 35}, -- Grilled King Crawler Legs
    [16168] = {1673, 35}, -- Heaven Peach
    [17408] = {1673, 35}, -- Spicy Beefstick
    [18635] = {1673, 35}, -- Bellara's Nutterbar
    [19306] = {1673, 35}, -- Crunchy Frog
    [21030] = {1673, 35}, -- Darnassus Kimchi Pie
    [21552] = {1673, 35}, -- Striped Yellowtail
    [260624] = {1673, 35}, -- Pristine Peach
    [260625] = {1673, 35}, -- Garnished Rice Cake
    [1487] = {1054, 25}, -- Conjured Pumpernickel
    [1707] = {1054, 25}, -- Stormwind Brie
    [3771] = {1054, 25}, -- Wild Hog Shank
    [4539] = {1054, 25}, -- Goldenbark Apple
    [4544] = {1054, 25}, -- Mulgore Spice Bread
    [4607] = {1054, 25}, -- Delicious Cave Mold
    [8543] = {1054, 25}, -- Underwater Mushroom Cap
    [16169] = {1054, 25}, -- Wild Ricecake
    [17407] = {1054, 25}, -- Graccu's Homemade Meat Pie
    [18632] = {1054, 25}, -- Moonbrook Riot Taffy
    [19224] = {1054, 25}, -- Red Hot Wings
    [260623] = {1054, 25}, -- Candied Fruit Sampler
    [278118] = {1054, 25}, -- Rich Broth
    [278120] = {1054, 25}, -- Fruit Platter
    [422] = {665, 15}, -- Dwarven Mild
    [1114] = {665, 15}, -- Conjured Rye
    [3770] = {665, 15}, -- Mutton Chop
    [4538] = {665, 15}, -- Snapvine Watermelon
    [4542] = {665, 15}, -- Moist Cornbread
    [4606] = {665, 15}, -- Spongy Morel
    [7228] = {665, 15}, -- Tigule's Strawberry Ice Cream
    [16170] = {665, 15}, -- Steamed Mandu
    [19305] = {665, 15}, -- Pickled Kodo Foot
    [278121] = {665, 15}, -- Smoked Sausage
    [414] = {295, 5}, -- Dalaran Sharp
    [1113] = {295, 5}, -- Conjured Bread
    [2287] = {295, 5}, -- Haunch of Meat
    [4537] = {295, 5}, -- Tel'Abim Banana
    [4541] = {295, 5}, -- Freshly Baked Bread
    [4605] = {295, 5}, -- Red-speckled Mushroom
    [5066] = {295, 5}, -- Fissure Plant
    [16167] = {295, 5}, -- Versicolor Treat
    [17119] = {295, 5}, -- Deeprun Rat Kabob
    [17406] = {295, 5}, -- Holiday Cheesewheel
    [19304] = {295, 5}, -- Spiced Beef Jerky
    [252026] = {295, 5}, -- Gustberry Pie
    [252030] = {295, 5}, -- Pungent Skycheddar
    [252032] = {295, 5}, -- Red Delicious Stormapple
    [278117] = {295, 5}, -- Hard Boiled Eggs
    [117] = {73, 1}, -- Tough Jerky
    [2070] = {73, 1}, -- Darnassian Bleu
    [4536] = {73, 1}, -- Shiny Red Apple
    [4540] = {73, 1}, -- Tough Hunk of Bread
    [4604] = {73, 1}, -- Forest Mushroom Cap
    [4656] = {73, 1}, -- Small Pumpkin
    [5057] = {73, 1}, -- Ripe Watermelon
    [5349] = {73, 1}, -- Conjured Muffin
    [16166] = {73, 1}, -- Bean Soup
    [17344] = {73, 1}, -- Candy Cane
    [19223] = {73, 1}, -- Darkmoon Dog
    [252022] = {73, 1}, -- Galestrider Jerky
    [252023] = {73, 1}, -- Zaalanarr Sharp
    [252028] = {73, 1}, -- Fresh Gustberry Bread
    [267474] = {73, 1}, -- Galeswept Forestshroom
    [278119] = {73, 1}, -- Bread with Butter
}

-- Prefer temporary items over permanent ones of the same strength.
NS.temporary = {
    [268881]=true, [268882]=true, [268883]=true,
    [5349]=true, [1113]=true, [1114]=true, [1487]=true,
    [8075]=true, [8076]=true, [22895]=true,
    [5350]=true, [2288]=true, [2136]=true, [3772]=true,
    [8077]=true, [8078]=true, [8079]=true,
}
