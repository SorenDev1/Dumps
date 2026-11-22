-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = 0
t1[0] = "NONE"
self.SILVER = 1
t1[1] = "SILVER"
self.GOLD = 2
t1[2] = "GOLD"
self.WANTED = 3
t1[3] = "WANTED"

local t4 = {
    [self.NONE] = {
        title = "No border",
        unlockRequirement = {
            type = "None"
        }
    },
    [self.SILVER] = {
        title = "Silver Clan Border",
        borderImage = images.ui.clans.clan_border_silver,
        unlockRequirement = {
            type = "ClanLevel",
            requiredLevel = 6
        }
    },
    [self.GOLD] = {
        title = "Gold Clan Border",
        borderImage = images.ui.clans.clan_border_gold,
        unlockRequirement = {
            type = "ClanLevel",
            requiredLevel = 10
        }
    },
    [self.WANTED] = {
        title = "Wanted Clan Border",
        borderImage = images.ui.clans.clan_border_wanted,
        unlockRequirement = {
            type = "Exclusive"
        }
    }
}

return {
    isClanBorderUnlocked = function(p1, p2) -- isClanBorderUnlocked | line: 50
        -- upvalues: t4 (copy)
        local unlockRequirement = t4[p1].unlockRequirement
        local type = unlockRequirement.type

        if type == "None" then
            return true
        end

        if type == "ClanLevel" then
            return p2.level >= unlockRequirement.requiredLevel
        end

        if type == "Exclusive" then
            return false
        end
    end,
    ClanBorderType = self,
    ClanBorderMeta = t4
}
