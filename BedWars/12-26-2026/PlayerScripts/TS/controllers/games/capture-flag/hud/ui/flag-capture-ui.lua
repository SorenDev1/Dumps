-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local _ = {
    yourScore = 0,
    enemyScore = 0,
    yourFlag = true,
    enemyFlag = true,
    teamFlagPosition = 0,
    enemyFlagPosition = 0,
    neutralFlagPosition = nil
}
local FlagScoreUI = src.Component:extend("FlagScoreUI")

function FlagScoreUI.init(p1, _) -- line: 28
    -- upvalues: DeviceUtil (copy), Maid (copy)
    p1.enemyColor = Color3.fromRGB(255, 0, 0)
    p1.teamColor = Color3.fromRGB(255, 0, 0)
    p1.connectionMaid = Maid.new()
    p1.flagStatusMessage = ""
    p1.teamFlagPosition = 0

    if DeviceUtil.isHoarceKat() then
        return
    end

    p1:getEnemyColor()
    p1:listenToScoreUpdate()
    p1:listenToFlagUpdate()
end

function FlagScoreUI.render(p3) -- line: 40
    -- upvalues: src (copy)
    return src.createFragment({ p3:createYourScore() })
end

function FlagScoreUI.willUnmount(p4) -- line: 45
    p4.connectionMaid:DoCleaning()
end

function FlagScoreUI.listenToFlagUpdate(p5) -- line: 48
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), default (copy)
    local connection = default.Client:WaitFor("FlagHolderUpdate"):expect():Connect(function(p6) -- line: 49
        -- upvalues: p5 (copy), Players (copy)
        local Team = Players.LocalPlayer.Team

        if Team ~= nil then
            Team = Team.Name
        end

        if p6.teamColor == Team then
            if p6.teamFlag == false then
                p5.flagStatusMessage = "Your Flag Has Been Taken!"
            else
                p5.flagStatusMessage = ""
            end

            p5.props.yourFlag = p6.teamFlag
            p5:setState({
                yourFlag = p6.teamFlag
            })
        elseif p6.teamColor ~= "Neutral" then
            p5.props.enemyFlag = p6.teamFlag
            p5:setState({
                enemyFlag = p6.teamFlag
            })
        end
    end)

    p5.connectionMaid:GiveTask(connection)

    local connection2 = RunService.Heartbeat:Connect(function(_) -- line: 73
        -- upvalues: p5 (copy), KnitClient (copy)
        local team, enemy, neutralFlag = KnitClient.Controllers.FlagCaptureController:getFlagPositions().team, KnitClient.Controllers.FlagCaptureController:getFlagPositions().enemy, KnitClient.Controllers.FlagCaptureController:getFlagPositions().neutralFlag

        if team == p5.props.teamFlagPosition and enemy == p5.props.enemyFlagPosition and neutralFlag == p5.props.neutralFlagPosition then
            return nil
        end

        p5.props.teamFlagPosition = team
        p5.props.enemyFlagPosition = enemy
        p5.props.neutralFlagPosition = neutralFlag
        p5:setState({
            teamFlagPosition = team,
            enemyFlagPosition = enemy,
            neutralFlagPosition = neutralFlag
        })
    end)

    p5.connectionMaid:GiveTask(connection2)
end

function FlagScoreUI.listenToScoreUpdate(p8) -- line: 95
    -- upvalues: Players (copy), default (copy)
    local n1 = 0
    local n2 = 0
    local connection = default.Client:WaitFor("FlagScoreUpdate"):expect():Connect(function(p9) -- line: 98
        -- upvalues: p8 (copy), n1 (ref), n2 (ref), Players (copy)
        local Team = Players.LocalPlayer.Team

        if Team ~= nil then
            Team = Team.Name
        end

        if p9.teamOneColor == Team then
            n1 = p9.teamOneScore
            n2 = p9.teamTwoScore
        else
            n2 = p9.teamOneScore
            n1 = p9.teamTwoScore
        end

        p8.props.yourScore = n1
        p8.props.enemyScore = n2
        p8:setState({
            yourScore = n1,
            enemyScore = n2
        })
    end)

    p8.connectionMaid:GiveTask(connection)
end

function FlagScoreUI.createYourScore(p10) -- line: 120
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), Players (copy), TeamColorHex (copy), BedwarsImageId (copy)
    local t1 = {
        Position = UDim2.fromScale(0.5, 0.075),
        Size = UDim2.fromScale(0.3, 0.04),
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t2 = {
        YourScore = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0,
            RichText = true,
            TextScaled = true,
            Text = tostring(p10.props.yourScore) .. "<font transparency=\".3\">/3</font>",
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(0.1, 1),
            TextColor3 = ColorUtil.WHITE,
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 28,
                MinTextSize = 18
            })
        })
    }
    local _ = #t2
    local t4 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(0.7, 1),
        BackgroundColor3 = ColorUtil.BLACK,
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t5 = {}
    local v1 = #t5
    local t6 = {
        ScaleType = "Fit",
        Size = UDim2.fromScale(0.75, 0.75),
        Position = UDim2.fromScale(p10.props.teamFlagPosition + 0.005, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        Image = BedwarsImageId.FLAG_ICON
    }
    local Team

    if DeviceUtil.isHoarceKat() then
        Team = ColorUtil.hexColor(TeamColorHex.lightBlue)
    else
        Team = Players.LocalPlayer.Team

        if Team ~= nil then
            Team = Team.TeamColor.Color
        end
    end

    t6.ImageColor3 = Team
    t6.BackgroundTransparency = 1
    t6.ZIndex = 10
    t5.YourTeamFlag = src.createElement("ImageLabel", t6, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    local t7 = {
        BackgroundTransparency = 0.3,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local Team2

    if DeviceUtil.isHoarceKat() then
        Team2 = ColorUtil.hexColor(TeamColorHex.lightBlue)
    else
        Team2 = Players.LocalPlayer.Team

        if Team2 ~= nil then
            Team2 = Team2.TeamColor.Color
        end

        if Team2 == nil then
            Team2 = ColorUtil.hexColor(TeamColorHex.lightBlue)
        end
    end

    t7.BackgroundColor3 = ColorUtil.darken(Team2, 0.4)
    t7.ZIndex = 9
    t5.YourTeamFlagHome = src.createElement("Frame", t7, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t5[v1 + 1] = src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.X
    })
    t5.EnemyTeamFlagHome = src.createElement("Frame", {
        BackgroundTransparency = 0.5,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = ColorUtil.darken(p10.enemyColor, 0.4)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    local v2 = p10:getNeutralFlag()

    if v2 then
        t5[v1 + 2] = v2
    end

    local _ = #t5

    t5.EnemyTeamFlag = src.createElement("ImageLabel", {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Size = UDim2.fromScale(0.75, 0.75),
        Position = UDim2.fromScale(p10.props.enemyFlagPosition + 0.01, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        Image = BedwarsImageId.FLAG_ICON,
        ImageColor3 = p10.enemyColor
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t2.BackgroundBar = src.createElement("Frame", t4, t5)
    t2.EnemyScore = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0,
        RichText = true,
        TextScaled = true,
        Text = tostring(p10.props.enemyScore) .. "<font transparency=\".3\">/3</font>",
        Position = UDim2.fromScale(0.9, 0),
        Size = UDim2.fromScale(0.1, 1),
        TextColor3 = ColorUtil.WHITE,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 28,
            MinTextSize = 18
        })
    })

    return src.createElement(Empty, t1, t2)
end

function FlagScoreUI.displayFlagStatus(p11, p12, p13) -- line: 269
    -- upvalues: src (copy), BedwarsImageId (copy)
    if p12 and not p11.props.enemyFlag then
        return src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.2, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.FLAG_ICON,
            ImageColor3 = p13
        })
    end

    if p12 or p11.props.yourFlag then
        return src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.2, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    end

    return src.createElement("ImageLabel", {
        ScaleType = "Fit",
        BackgroundTransparency = 0,
        ZIndex = 10,
        Size = UDim2.fromScale(0.2, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ImageColor3 = p13,
        BorderColor3 = Color3.fromRGB(255, 0, 0),
        Image = BedwarsImageId.FLAG_ICON,
        BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    })
end

function FlagScoreUI.getEnemyColor(p14) -- line: 304
    -- upvalues: Players (copy)
    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        Team = Team.Name
    end

    if Team == "Blue" then
        p14.enemyColor = Color3.fromRGB(255, 237, 0)
        p14.teamColor = Color3.fromRGB(0, 194, 255)
    else
        p14.enemyColor = Color3.fromRGB(0, 194, 255)
        p14.teamColor = Color3.fromRGB(255, 237, 0)
    end
end

function FlagScoreUI.getNeutralFlag(p15) -- line: 317
    -- upvalues: src (copy), BedwarsImageId (copy)
    if p15.props.neutralFlagPosition == nil then
        return nil
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(p15.props.neutralFlagPosition, 0),
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        AnchorPoint = Vector2.new(0, 0)
    }, {
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.FLAG_ICON,
            ImageColor3 = Color3.fromRGB(204, 0, 255)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
end

return {
    ScoreBoardWrapper = function() -- ScoreBoardWrapper | line: 345
        -- upvalues: src (copy), FlagScoreUI (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(FlagScoreUI, {
                yourScore = 0,
                enemyScore = 0,
                yourFlag = true,
                enemyFlag = true,
                teamFlagPosition = 0,
                enemyFlagPosition = 0,
                neutralFlagPosition = nil
            })
        })
    end,
    FlagScoreUI = FlagScoreUI
}
