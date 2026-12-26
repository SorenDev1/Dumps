-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local StringUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local MinigameScoreBar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "minigame", "ui", "minigame-team-score-hud").MinigameScoreBar

local function getPlayerChip(p1) -- line: 12
    -- upvalues: KnitClient (copy), Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p1)

    if not PlayerByUserId then
        return nil
    end

    local v1 = KnitClient.Controllers.TeamController:getPlayerTeam(PlayerByUserId)

    if v1 ~= nil then
        v1 = v1.color
    end

    if v1 == nil then
        v1 = Color3.fromRGB(80, 140, 220)
    end

    local t1 = {
        color = v1
    }

    t1.image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p1) .. "&w=48&h=48"

    return t1
end

local function v2(_, p3) -- line: 33
    -- upvalues: StringUtil (copy), KnitClient (copy), src (copy), Players (copy), MinigameScoreBar (copy), getPlayerChip (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local WinterBossController = KnitClient.Controllers.WinterBossController
    local v3, v4 = useState(WinterBossController.damageScores)

    useEffect(function() -- line: 38
        -- upvalues: WinterBossController (copy), v4 (copy)
        local connection = WinterBossController.damageScoresChanged:Connect(function(p4) -- line: 39
            -- upvalues: v4 (copy)
            return v4(p4)
        end)

        return function() -- line: 42
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        BossDamageHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 99,
            IgnoreGuiInset = true
        }, {
            src.createElement(MinigameScoreBar, {
                ScoreIcon = "⚔️",
                Scores = v3,
                Mine = Players.LocalPlayer.UserId,
                GetChip = getPlayerChip,
                FormatScore = function(p5) -- FormatScore | line: 57
                    -- upvalues: StringUtil (copy)
                    return StringUtil.formatNumberShorthand(p5)
                end
            })
        })
    })
end

return {
    BossDamageHud = src2.new(src)(v2)
}
