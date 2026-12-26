-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AfkShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-item").AfkShopItem
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    name = "AFK Shop",
    currencyName = "AFK Coins",
    npcConfig = {
        NpcName = "wizard",
        NpcAnimation = "rbxassetid://507770239",
        NpcSecondaryAnimation = "rbxassetid://2510196951"
    },
    navbarImage = images.ui.common.navbar_image,
    currencyIcon = images.ui.rewards.currency_icon,
    shop = {
        name = "AFK Shop",
        items = {
            AfkShopItem.PILLOW,
            AfkShopItem.PILLOW_KILL_EFFECT,
            AfkShopItem.KING_OF_AFK_TITLE,
            AfkShopItem.PILLOW_SMASH_EMOTE,
            AfkShopItem.BRB_SIGN,
            AfkShopItem.PILLOW_BED_BREAK_EFFECT,
            AfkShopItem.YAWN_EMOTE,
            AfkShopItem.AFK_EMOTE,
            AfkShopItem.BRB_EMOTE,
            AfkShopItem.SLEEP_EMOTE,
            AfkShopItem.MINI_COPTER,
            AfkShopItem.MINI_POTION,
            AfkShopItem.BIG_POTION
        }
    },
    missions = {
        {
            id = "afk_mission_1",
            name = ""
        }
    }
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.LEGENDARY = "legendary"
t2.legendary = "LEGENDARY"

return {
    AfkShopUtils = t1,
    AfkShopItemTier = self,
    getItemColorRarity = function(p1) -- line: 33
        if p1 >= 99999 then
            return Color3.fromRGB(255, 59, 59)
        end

        if p1 >= 50000 then
            return Color3.fromRGB(242, 255, 95)
        end

        if p1 >= 10000 then
            return Color3.fromRGB(95, 169, 255)
        end

        if p1 >= 5000 then
            return Color3.fromRGB(79, 255, 107)
        end

        return Color3.fromHex("#FFFFFF")
    end
}
