-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local DominationBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "domination-balance").DominationBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CircleProgressBar = RuntimeLib.import(script, script.Parent, "circle-progress-bar").CircleProgressBar
local t1 = {
    yourScore = 0,
    enemyScore = 0,
    points = {}
}
local PointCaptureScoreUI = src.Component:extend("PointCaptureScoreUI")

function PointCaptureScoreUI.init(p1, _) -- line: 21
    -- upvalues: Maid (copy)
    p1.enemyColor = Color3.fromRGB(255, 0, 0)
    p1.allyColor = Color3.fromRGB(0, 255, 56)
    p1.connectionMaid = Maid.new()
    p1:listenToScoreUpdate()
end

function PointCaptureScoreUI.render(p3) -- line: 27
    -- upvalues: src (copy)
    return src.createFragment({ p3:createYourScore() })
end

function PointCaptureScoreUI.willUnmount(p4) -- line: 32
    p4.connectionMaid:DoCleaning()
end

function PointCaptureScoreUI.listenToScoreUpdate(p5) -- line: 35
    -- upvalues: KnitClient (copy), Players (copy), default (copy)
    local n1 = 0
    local n2 = 0

    if not KnitClient.Controllers.TeamScoreController:getTeamScores() then
        return nil
    end

    default.Client:Get("TeamScoreUpdate"):Connect(function() -- line: 42
        -- upvalues: p5 (copy), n1 (ref), n2 (ref), KnitClient (copy), Players (copy)
        local v1 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if not v1 then
            return nil
        end

        local v2 = KnitClient.Controllers.TeamScoreController:getTeamScores()

        if not v2 then
            return nil
        end

        for _, v3 in v2 do
            if v3.Name == v1.id then
                n1 = v3:GetAttribute("Score")
            else
                n2 = v3:GetAttribute("Score")
            end
        end

        p5.props.yourScore = n1
        p5.props.enemyScore = n2
        p5:setState({
            yourScore = p5.props.yourScore,
            enemyScore = p5.props.enemyScore
        })
    end)
end

function PointCaptureScoreUI.createYourScore(p6) -- line: 66
    -- upvalues: ColorUtil (copy), ProgressBar (copy), src (copy), DominationBalance (copy), CircleProgressBar (copy)
    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.1),
        Size = UDim2.fromScale(0.6, 0.2),
        AutomaticSize = Enum.AutomaticSize.Y,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t5 = {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.3, 0.5),
            Size = UDim2.fromScale(0.4, 0.5),
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0.9, 0.5)
        }, {
            src.createElement(ProgressBar, {
                AcceptZero = true,
                Position = UDim2.fromScale(0.5, 0.5),
                Progress = p6.props.yourScore / DominationBalance.WIN_CONDITIONS,
                Size = UDim2.fromScale(0.7, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BarGradient = ColorSequence.new(p6.allyColor, ColorUtil.hexColor(16777215))
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0,
                RichText = false,
                TextScaled = true,
                LayoutOrder = 5,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.Arial,
                Text = tostring(p6.props.yourScore) .. "/" .. tostring(DominationBalance.WIN_CONDITIONS),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        })
    }
    local v6 = #t5
    local points = p6.props.points

    local function v7(p7, p8) -- line: 110
        -- upvalues: ColorUtil (copy), src (copy), CircleProgressBar (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.2 + p8 * 0.15, 0.5),
            Size = UDim2.new(1, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = Vector2.new(0.5, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }, {
            src.createElement(CircleProgressBar, {
                progress = 0,
                playerGUI = true,
                color = ColorUtil.WHITE,
                id = p7
            })
        })
    end

    local v9 = table.create(#points)

    for v10, v11 in points do
        v9[v10] = v7(v11, v10 - 1, points)
    end

    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.4, 0.5),
        AutomaticSize = Enum.AutomaticSize.XY,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t7 = {}
    local v12 = #t7

    for v13, v14 in v9 do
        t7[v12 + v13] = v14
    end

    t5[v6 + 1] = src.createElement("Frame", t6, t7)
    t5[v6 + 2] = src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.7, 0.5),
        Size = UDim2.fromScale(0.4, 0.5),
        AutomaticSize = Enum.AutomaticSize.XY,
        AnchorPoint = Vector2.new(0.1, 0.5)
    }, {
        src.createElement(ProgressBar, {
            AcceptZero = true,
            Position = UDim2.fromScale(0.5, 0.5),
            Progress = p6.props.enemyScore / DominationBalance.WIN_CONDITIONS,
            Size = UDim2.fromScale(0.7, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BarGradient = ColorSequence.new(p6.enemyColor, ColorUtil.hexColor(16777215))
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0,
            RichText = false,
            TextScaled = true,
            LayoutOrder = 5,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.5, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.Arial,
            Text = tostring(p6.props.enemyScore) .. "/" .. tostring(DominationBalance.WIN_CONDITIONS),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    })

    return src.createElement("Frame", t2, t5)
end

function PointCaptureScoreUI.getEnemyColor(p9) -- line: 181
    -- upvalues: Players (copy)
    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        Team = Team.Name
    end

    if Team == "Blue" then
        p9.enemyColor = Color3.fromRGB(255, 237, 0)
    else
        p9.enemyColor = Color3.fromRGB(0, 194, 255)
    end
end

return {
    ScoreBoardWrapper = function() -- ScoreBoardWrapper | line: 193
        -- upvalues: src (copy), t1 (copy), PointCaptureScoreUI (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(PointCaptureScoreUI, {
                yourScore = t1.yourScore,
                enemyScore = t1.enemyScore,
                points = {}
            })
        })
    end,
    PointCaptureScoreUI = PointCaptureScoreUI
}
