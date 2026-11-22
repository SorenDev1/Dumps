-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NORMAL = "normal"
t1.normal = "NORMAL"
self.PURPLE = "purple"
t1.purple = "PURPLE"
self.HUGE = "huge"
t1.huge = "HUGE"
self.RAINBOW = "rainbow"
t1.rainbow = "RAINBOW"
self.COSMIC = "cosmic"
t1.cosmic = "COSMIC"
self.FLYING = "flying"
t1.flying = "FLYING"
self.FOOD = "food"
t1.food = "FOOD"
self.HALLOWEEN = "halloween"
t1.halloween = "HALLOWEEN"
self.FORGE = "forge"
t1.forge = "FORGE"
self.MAGICAL_HERO_VILLAIN = "magical_hero_villain"
t1.magical_hero_villain = "MAGICAL_HERO_VILLAIN"
self.GLITCHED = "glitched"
t1.glitched = "GLITCHED"
self.NEW_YEARS = "new_years"
t1.new_years = "NEW_YEARS"

return {
    LuckyBlockTheme = self,
    LuckyBlockThemeToBlock = {
        [self.NORMAL] = ItemType.LUCKY_BLOCK,
        [self.PURPLE] = ItemType.PURPLE_LUCKY_BLOCK,
        [self.HUGE] = ItemType.HUGE_LUCKY_BLOCK,
        [self.RAINBOW] = ItemType.RAINBOW_LUCKY_BLOCK,
        [self.COSMIC] = ItemType.COSMIC_LUCKY_BLOCK,
        [self.FLYING] = ItemType.FLYING_LUCKY_BLOCK,
        [self.FOOD] = ItemType.FOOD_LUCKY_BLOCK,
        [self.HALLOWEEN] = ItemType.HALLOWEEN_LUCKY_BLOCK,
        [self.FORGE] = ItemType.FORGE_LUCKY_BLOCK,
        [self.MAGICAL_HERO_VILLAIN] = ItemType.MAGICAL_HERO_LUCKY_BLOCK,
        [self.GLITCHED] = ItemType.GLITCHED_LUCKY_BLOCK
    }
}
