-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta")
local getMinigameMeta, MinigameType = v1.getMinigameMeta, v1.MinigameType
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MinigameScoreBar = RuntimeLib.import(script, script.Parent, "minigame-team-score-hud").MinigameScoreBar

local function v2(_, p2) -- line: 13
    -- upvalues: DeviceUtil (copy), src (copy), Players (copy), getMinigameMeta (copy), MinigameType (copy), MinigameUtil (copy), default (copy), MinigameScoreBar (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v3 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v4, v5 = useState({})
    local v6 = os.time()
    local duration = getMinigameMeta(MinigameType.COLOR_BLOCK).duration

    if duration == nil then
        duration = 60
    end

    local v7 = useState(v6 + duration)

    useEffect(function() -- line: 25
        -- upvalues: v5 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("ColorBlockScoreUpdated"):Connect(function(p3) -- line: 30
            -- upvalues: v5 (copy)
            v5(p3.scoreUpdate)
        end)

        return function() -- line: 33
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        ColorBlockHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 99,
            IgnoreGuiInset = true
        }, {
            src.createElement(MinigameScoreBar, {
                ScoreIcon = "🎨",
                Scores = v4,
                Mine = v3,
                EndTime = v7
            })
        })
    })
end

return {
    ColorBlockHUD = src2.new(src)(v2)
}
