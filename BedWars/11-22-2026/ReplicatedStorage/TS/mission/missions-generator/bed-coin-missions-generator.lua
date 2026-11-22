-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local MissionGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-generator-type").MissionGenerator
local BaseMissionsGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "base-missions-generator").BaseMissionsGenerator
local NewPlayerMissions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "missions-generator", "new-player-missions").NewPlayerMissions
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BedCoinMissionsGenerator"
    end,
    __index = BaseMissionsGenerator
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: BedwarsImageId (copy), MissionGenerator (copy), BaseMissionsGenerator (copy)
    BaseMissionsGenerator.constructor(p1, MissionGenerator.BEDCOIN, {
        {
            name = "Kill %s players",
            stages = {
                {
                    type = "PlayerKill",
                    progress = 3
                }
            }
        },
        {
            name = "Deal %s player damage",
            stages = {
                {
                    type = "PlayerDamage",
                    progress = 500
                }
            }
        },
        {
            name = "Play %s games",
            stages = {
                {
                    type = "GamePlay",
                    progress = 2
                }
            }
        },
        {
            name = "Play %s seconds of gameplay",
            stages = {
                {
                    type = "GamePlayTime",
                    progress = 600
                }
            }
        }
    }, {
        {
            name = "Kill %s players",
            stages = {
                {
                    type = "PlayerKill",
                    progress = 25
                }
            }
        },
        {
            name = "Deal %s player damage",
            stages = {
                {
                    type = "PlayerDamage",
                    progress = 4000
                }
            }
        },
        {
            name = "Play %s games",
            stages = {
                {
                    type = "GamePlay",
                    progress = 15
                }
            }
        },
        {
            name = "Play %s seconds of gameplay",
            stages = {
                {
                    type = "GamePlayTime",
                    progress = 3600
                }
            }
        }
    }, {
        numDailyMissions = 2,
        numWeeklyMissions = 1,
        dailyMissionAmount = 500,
        weeklyMissionAmount = 1000,
        icon = BedwarsImageId.BED_COIN_ICON
    })
end

function self.onGenerateDailyMissions(p2, p3) -- line: 80
    -- upvalues: BedwarsImageId (copy), NewPlayerMissions (copy)
    local function v3(p4) -- line: 82
        -- upvalues: p2 (copy), BedwarsImageId (copy)
        p4.reward = {
            name = "Bed Coins",
            icon = BedwarsImageId.BED_COIN_ICON,
            rewards = {
                {
                    bedCoins = p2:getDailyMissionRewardAmount()
                }
            }
        }
    end

    for v4, v5 in p3 do
        v3(v5, v4 - 1, p3)
    end

    local t4 = {}
    local v6 = #t4
    local v7 = #p3

    table.move(p3, 1, v7, v6 + 1, t4)

    local v8 = v6 + v7
    local v9 = NewPlayerMissions.getDailyNewPlayerMissions(p2:getDay())

    table.move(v9, 1, #v9, v8 + 1, t4)

    return t4
end

function self.onGenerateWeeklyMissions(p5, p6) -- line: 103
    -- upvalues: ConsumableType (copy), BedwarsImageId (copy), MissionIntervalType (copy), MissionGenerator (copy), NewPlayerMissions (copy)
    local function v10(p7) -- line: 105
        -- upvalues: p5 (copy), BedwarsImageId (copy)
        p7.reward = {
            name = "Bed Coins",
            icon = BedwarsImageId.BED_COIN_ICON,
            rewards = {
                {
                    bedCoins = p5:getWeeklyMissionRewardAmount()
                }
            }
        }
    end

    for v11, v12 in p6 do
        v10(v12, v11 - 1, p6)
    end

    table.insert(p6, {
        name = "Play %s games (Lucky Crate Mission)",
        rewardAmount = 1,
        id = "LUCKY_CRATE_WEEKLY_" .. tostring(p5:getWeek()),
        stages = {
            {
                type = "GamePlay",
                progress = 15
            }
        },
        generator = MissionGenerator.BEDCOIN,
        intervalType = MissionIntervalType.WEEKLY,
        reward = {
            name = "Lucky Crate",
            icon = BedwarsImageId.LUCKY_CRATE_RENDER,
            rewards = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        }
    })

    local t6 = {}
    local v13 = #t6
    local v14 = #p6

    table.move(p6, 1, v14, v13 + 1, t6)

    local v15 = v13 + v14
    local v16 = NewPlayerMissions.getWeeklyNewPlayerMissions(p5:getWeek())

    table.move(v16, 1, #v16, v15 + 1, t6)

    return t6
end

return {
    BedCoinMissionsGenerator = self,
    BedCoinMissionsStore = self.new()
}
