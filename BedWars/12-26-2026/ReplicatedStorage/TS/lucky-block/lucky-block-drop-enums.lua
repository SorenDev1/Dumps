-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ZERO = 0
t1[0] = "ZERO"
self.COMMON = 100
t1[100] = "COMMON"
self.UNCOMMON = 60
t1[60] = "UNCOMMON"
self.RARE = 25
t1[25] = "RARE"
self.EPIC = 10
t1[10] = "EPIC"
self.LEGENDARY = 3
t1[3] = "LEGENDARY"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.POSITIVE = "positive"
t4.positive = "POSITIVE"
self2.NEUTRAL = "neutral"
t4.neutral = "NEUTRAL"
self2.NEGATIVE = "negative"
t4.negative = "NEGATIVE"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.ONE_BLOCK = "one_block"
t7.one_block = "ONE_BLOCK"
self3.NORMAL = "normal"
t7.normal = "NORMAL"
self3.COSMIC = "cosmic"
t7.cosmic = "COSMIC"
self3.NEW_YEARS = "new_years"
t7.new_years = "NEW_YEARS"
self3.RAINBOW = "rainbow"
t7.rainbow = "RAINBOW"
self3.FLYING = "flying"
t7.flying = "FLYING"
self3.FOOD = "food"
t7.food = "FOOD"
self3.HALLOWEEN = "halloween"
t7.halloween = "HALLOWEEN"
self3.FORGE = "forge"
t7.forge = "FORGE"
self3.MAGICAL_HERO = "magical_hero"
t7.magical_hero = "MAGICAL_HERO"
self3.MAGICAL_VILLAIN = "magical_villain"
t7.magical_villain = "MAGICAL_VILLAIN"
self3.GLITCH = "glitch"
t7.glitch = "GLITCH"

return {
    LuckyBlockRarity = self,
    LuckyBlockPolarity = self2,
    LuckyBlockCategory = self3
}
