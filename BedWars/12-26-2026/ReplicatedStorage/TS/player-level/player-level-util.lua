-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local LevelSystem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "level-system").LevelSystem
local v1 = if RunService:IsStudio() then 25 else 1
local t1 = {
    STARTING_LEVEL = v1,
    MAX_LEVEL = 200,
    CAP_LEVEL_EXP = 50,
    BP_EXTRA_DAILY = {
        levelReq = 25,
        numExtraMissions = 1
    },
    BEGINNER_LEVEL = 2,
    GAMES_TO_REACH_BEGINNER_LEVEL = 2,
    DAILY_XP_BRACKETS = {
        {
            xpBracketCap = 5000,
            xpMultiplier = 2.5
        },
        {
            xpBracketCap = 52000,
            xpMultiplier = 1
        }
    },
    levelSystem = LevelSystem.new(v1, 200, function(p1) -- line: 33
        -- upvalues: v1 (copy)
        if p1 <= v1 then
            return 0
        end

        return 2000 + (if p1 >= 50 then 50 else p1 - 1) * 1000
    end)
}
local WHITE = ColorUtil.WHITE

t1.DEFAULT_LEVEL_COLOR = WHITE

local t2 = {
    {
        levelCutoff = 0,
        color = ColorUtil.WHITE
    },
    {
        levelCutoff = 10,
        color = Color3.fromRGB(255, 251, 159)
    },
    {
        levelCutoff = 20,
        color = Color3.fromRGB(169, 255, 132)
    },
    {
        levelCutoff = 30,
        color = Color3.fromRGB(239, 152, 255)
    },
    {
        levelCutoff = 40,
        color = Color3.fromRGB(132, 222, 255)
    },
    {
        levelCutoff = 50,
        color = Color3.fromRGB(255, 133, 133)
    },
    {
        levelCutoff = 100,
        color = Color3.fromRGB(255, 148, 54)
    },
    {
        levelCutoff = 150,
        color = Color3.fromRGB(57, 255, 102)
    },
    {
        levelCutoff = 200,
        color = Color3.fromRGB(0, 255, 255)
    },
    {
        levelCutoff = 1000,
        color = Color3.fromRGB(255, 255, 255),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 2, 234)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 226, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(69, 255, 0))
        })
    }
}

t1.PlayerLevelRank = t2

local function v2(p2, p3) -- line: 76
    return p2.levelCutoff > p3.levelCutoff
end

table.sort(t2, v2)

function t1.getLevelColor(p4) -- line: 80
    -- upvalues: WHITE (copy), t2 (copy)
    for _, v3 in t2 do
        if v3.levelCutoff <= p4 then
            return v3.color
        end
    end

    return WHITE
end

function t1.getLevelMeta(p5) -- line: 89
    -- upvalues: t2 (copy)
    for _, v4 in t2 do
        if v4.levelCutoff <= p5 then
            return v4
        end
    end
end

return {
    PlayerLevelUtil = t1
}
