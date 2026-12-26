-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GOLD = "gold"
t1.gold = "GOLD"
self.SILVER = "silver"
t1.silver = "SILVER"
self.BRONZE = "bronze"
t1.bronze = "BRONZE"

local t4 = {
    [self.BRONZE] = {
        percentageDiffToTop = 30,
        points = 1,
        icon = images.ui.clans.war_medals.bronze_icon
    },
    [self.SILVER] = {
        percentageDiffToTop = 15,
        points = 2,
        icon = images.ui.clans.war_medals.silver_icon
    },
    [self.GOLD] = {
        percentageDiffToTop = 5,
        points = 3,
        icon = images.ui.clans.war_medals.gold_icon
    }
}

return {
    ClanWarMedal = self,
    ClanWarMedalMeta = t4,
    getClanWarMedalMetadata = function(p1) -- line: 34
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}
