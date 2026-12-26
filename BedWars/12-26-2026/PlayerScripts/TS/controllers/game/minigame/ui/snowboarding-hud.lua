-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MinigameScoreBar = RuntimeLib.import(script, script.Parent, "minigame-team-score-hud").MinigameScoreBar

local function v1(_, p2) -- line: 14
    -- upvalues: DeviceUtil (copy), KnitClient (copy), src (copy), Players (copy), MinigameUtil (copy), default (copy), MinigameScoreBar (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v2 = if DeviceUtil.isHoarceKat() then nil else MinigameUtil:getMinigameTeamIdByPlayer(Players.LocalPlayer)
    local v3, v4 = useState({})

    useEffect(function() -- line: 19
        -- upvalues: v4 (copy), DeviceUtil (copy), KnitClient (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local t1 = {}

        for v5, v6 in (KnitClient.Controllers.MinigameTeamController:getTeams()) do
            local _ = v5 - 1

            t1[v6.teamId] = 1e999
        end

        local t2 = {}
        local v7 = #t2

        for v8, v9 in t1 do
            v7 += 1
            t2[v7] = { v8, v9 }
        end

        local t3 = {}

        for _, v10 in t2 do
            t3[v10[1]] = v10[2]
        end

        v4(t3)

        local connection = default.Client:Get("SnowboardingMinigamePlayerFinishedRace"):Connect(function(p3) -- line: 44
            -- upvalues: t1 (copy), v4 (copy), KnitClient (copy)
            local minigameTeamData = p3.minigameTeamData

            if minigameTeamData ~= nil then
                minigameTeamData = minigameTeamData.teamId
            end

            local v11 = minigameTeamData == nil

            if not v11 then
                local v12 = t1[minigameTeamData]

                if v12 == nil then
                    v12 = 1e999
                end

                v11 = v12 ~= 1e999
            end

            if v11 then
                return nil
            end

            local raceStartTime = KnitClient.Controllers.SnowboardingMinigameController.raceStartTime

            if raceStartTime == nil then
                raceStartTime = p3.finishTime
            end

            t1[minigameTeamData] = math.max(p3.finishTime - raceStartTime, 0)

            local t4 = {}
            local v15 = #t4

            for v16, v17 in t1 do
                v15 += 1
                t4[v15] = { v16, v17 }
            end

            local t5 = {}

            for _, v18 in t4 do
                t5[v18[1]] = v18[2]
            end

            v4(t5)
        end)

        return function() -- line: 80
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        SnowboardingHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 99,
            IgnoreGuiInset = true
        }, {
            src.createElement(MinigameScoreBar, {
                ScoreIcon = "⏱",
                LowerIsBetter = true,
                Scores = v3,
                Mine = v2,
                FormatScore = function(p4) -- FormatScore | line: 95
                    return if p4 ~= 1e999 then string.format("%.1fs", p4) else nil
                end
            })
        })
    })
end

return {
    SnowboardingHUD = src2.new(src)(v1)
}
