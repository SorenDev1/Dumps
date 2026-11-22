-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {
    progress = 0,
    id = "A",
    color = ColorUtil.WHITE
}
local CircleProgressBar = src.Component:extend("CircleProgressBar")

function CircleProgressBar.init(p1, _) -- line: 19
    -- upvalues: Maid (copy), src (copy)
    p1.connectionMaid = Maid.new()
    p1.leftCircleUIGradRef = src.createRef()
    p1.rightCircleUIGradRef = src.createRef()
    p1.idText = src.createRef()
    p1:listenToUpdate()
end

function CircleProgressBar.render(p3) -- line: 26
    -- upvalues: src (copy)
    return src.createFragment({ p3:createBar() })
end

function CircleProgressBar.willUnmount(p4) -- line: 31
    p4.connectionMaid:DoCleaning()
end

function CircleProgressBar.listenToUpdate(p5) -- line: 34
    -- upvalues: Linear (copy), Players (copy), default (copy), TeamController (copy), default2 (copy)
    default2.Client:Get("ResourcePointProgressUpdate"):Connect(function(p6) -- line: 35
        -- upvalues: p5 (copy), Linear (copy), Players (copy), default (copy), TeamController (copy)
        local v1 = TeamController:getPlayerTeam(Players.LocalPlayer)

        if v1 ~= nil then
            v1 = v1.id
        end

        if p6.resourcePoint.id ~= p5.props.id then
            return nil
        end

        local v2 = p5.leftCircleUIGradRef:getValue()
        local v3 = p5.rightCircleUIGradRef:getValue()

        if not (v2 and v3) then
            return nil
        end

        local v6 = math.floor((math.clamp(p6.resourcePoint.progress * 3.6, 0, 360)))
        local Rotation = v3.Rotation
        local Rotation2 = v2.Rotation
        local v7 = Color3.fromRGB(59, 59, 59)
        local capturedByTeam = p6.resourcePoint.capturedByTeam

        if capturedByTeam == "" then
            local capturingTeam = p6.resourcePoint.capturingTeam

            if capturingTeam ~= "" and capturingTeam then
                v7 = if p6.resourcePoint.capturingTeam == v1 then Color3.fromRGB(0, 255, 33) else Color3.fromRGB(255, 0, 0)
            end
        elseif capturedByTeam then
            v7 = if p6.resourcePoint.capturedByTeam == v1 then Color3.fromRGB(0, 255, 33) else Color3.fromRGB(255, 0, 0)
        else
            local capturingTeam = p6.resourcePoint.capturingTeam

            if capturingTeam ~= "" and capturingTeam then
                v7 = if p6.resourcePoint.capturingTeam == v1 then Color3.fromRGB(0, 255, 33) else Color3.fromRGB(255, 0, 0)
            end
        end

        v2.Color = ColorSequence.new(v7)
        v3.Color = ColorSequence.new(v7)
        default(0.5, Linear, function(p7) -- line: 73
            -- upvalues: v3 (copy)
            v3.Rotation = p7
        end, Rotation, (math.clamp(v6, 0, 180)))
        default(0.5, Linear, function(p8) -- line: 76
            -- upvalues: v2 (copy)
            v2.Rotation = p8
        end, Rotation2, (math.clamp(v6, 180, 360)))
    end)
end

function CircleProgressBar.createLeftCircle(p9) -- line: 99
    -- upvalues: src (copy)
    return (src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AutomaticSize = Enum.AutomaticSize.None,
        AnchorPoint = Vector2.new(0.5, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(59, 59, 59)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.51, 0.5),
                NumberSequenceKeypoint.new(1, 0.5)
            }),
            Rotation = 180,
            [src.Ref] = p9.leftCircleUIGradRef
        })
    }))
end

function CircleProgressBar.createRightCircle(p10) -- line: 123
    -- upvalues: src (copy)
    return (src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        AutomaticSize = Enum.AutomaticSize.None,
        AnchorPoint = Vector2.new(1, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new(Color3.fromRGB(59, 59, 59)),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.51, 0.5),
                NumberSequenceKeypoint.new(1, 0.5)
            }),
            [src.Ref] = p10.rightCircleUIGradRef
        })
    }))
end

function CircleProgressBar.createText(p11) -- line: 146
    -- upvalues: src (copy)
    return (src.createElement("TextLabel", {
        Position = UDim2.fromScale(0.45, 0.6),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        TextColor3 = p11.props.color,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0,
        RichText = true,
        Font = Enum.Font.LuckiestGuy,
        Text = p11.props.id,
        TextScaled = true,
        [src.Ref] = p11.idText
    }))
end

function CircleProgressBar.createBar(p12) -- line: 163
    -- upvalues: src (copy)
    local v8 = UDim2.fromScale(1, 1)

    if p12.props.playerGUI then
        v8 = UDim2.fromOffset(15, 15)
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = v8,
        AnchorPoint = Vector2.new(0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.None,
        SizeConstraint = Enum.SizeConstraint.RelativeYY
    }, {
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(94, 92, 92),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            })
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(0.5, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0, 0)
        }, { p12:createLeftCircle() }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Position = UDim2.new(1, 0, 0, 0),
            Size = UDim2.new(0.5, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(1, 0)
        }, { p12:createRightCircle() }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            BackgroundColor3 = Color3.fromRGB(125, 122, 122),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            p12:createText()
        })
    })
end

return {
    ScoreBoardWrapper = function() -- ScoreBoardWrapper | line: 231
        -- upvalues: src (copy), t1 (copy), CircleProgressBar (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(CircleProgressBar, {
                progress = t1.progress,
                color = t1.color,
                id = t1.id
            })
        })
    end,
    CircleProgressBar = CircleProgressBar
}
