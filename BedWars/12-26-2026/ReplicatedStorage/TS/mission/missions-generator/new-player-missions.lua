-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local MissionGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-generator-type").MissionGenerator
local t1 = {
    NEW_PLAYER_MISSIONS_ELIGIBILITY_SECONDS = 604800,
    DAILY_MISSION_BEDCOINS = 1000,
    WEEKLY_MISSION_BEDCOINS = 3000
}
local t2 = {
    {
        name = "Play any game mode (New Player Mission)",
        maximumAccountAge = 604800,
        stages = {
            {
                type = "GamePlay",
                progress = 1
            }
        }
    },
    {
        name = "Play %s seconds of gameplay (New Player Mission)",
        maximumAccountAge = 604800,
        stages = {
            {
                type = "GamePlayTime",
                progress = 600
            }
        }
    }
}
local t3 = {
    {
        name = "Play %s games (New Player Mission)",
        maximumAccountAge = 604800,
        stages = {
            {
                type = "GamePlay",
                progress = 5
            }
        }
    }
}
local toMission

function t1.getDailyNewPlayerMissions(p1) -- line: 39
    -- upvalues: MissionIntervalType (copy), MissionGenerator (copy), t2 (copy), toMission (ref)
    local v2 = table.create(#t2)

    for v3, v4 in t2 do
        local v5 = v3 - 1

        v2[v3] = toMission(v4, MissionIntervalType.DAILY, p1, v5, MissionGenerator.BEDCOIN, 1000)
    end

    return v2
end

function t1.getWeeklyNewPlayerMissions(p2) -- line: 52
    -- upvalues: MissionIntervalType (copy), MissionGenerator (copy), t3 (copy), toMission (ref)
    local v7 = table.create(#t3)

    for v8, v9 in t3 do
        local v10 = v8 - 1

        v7[v8] = toMission(v9, MissionIntervalType.WEEKLY, p2, v10, MissionGenerator.BEDCOIN, 3000)
    end

    return v7
end

function toMission(p3, p4, p5, p6, p7, p8) -- line: 65
    -- upvalues: BedwarsImageId (copy)
    local t4 = {
        id = "NEW_PLAYER_" .. p4 .. "_" .. tostring(p5) .. "_MISSION_" .. tostring(p6)
    }

    for v11, v12 in p3 do
        t4[v11] = v12
    end

    t4.generator = p7
    t4.reward = {
        name = "Bed Coins",
        icon = BedwarsImageId.BED_COIN_ICON,
        rewards = {
            {
                bedCoins = p8
            }
        }
    }
    t4.rewardAmount = p8
    t4.intervalType = p4

    return t4
end

return {
    NewPlayerMissions = t1
}
