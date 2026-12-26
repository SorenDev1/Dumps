-- https://lua.expert

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Packages = require(script.Parent.Parent.Modules.Packages)
local Roact = require(Packages.Directory.Roact)
local PacketCircleArcs = Roact.Component:extend("PacketCircleArcs")

local function lerp(p1, p2, p3) -- line: 13
    return p1 + (p2 - p1) * p3
end

local function CircleArc(p4) -- line: 17
    -- upvalues: Roact (copy)
    local EndPercent, StartPercent, VisiblePercent = p4.Data.EndPercent, p4.Data.StartPercent, p4.Data.VisiblePercent

    return Roact.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://3587367081",
        ImageColor3 = p4.Highlighted:map(function(p5) -- line: 25
            -- upvalues: p4 (copy), EndPercent (copy), StartPercent (copy)
            if StartPercent <= p5 and p5 <= EndPercent then
                return p4.Data.Color:Lerp(Color3.new(1, 1, 1), 0.5)
            end

            return p4.Data.Color
        end),
        Size = UDim2.fromScale(2, 1),
        Position = UDim2.fromScale(p4.Side == "Left" and 0 or -1, 0),
        ZIndex = p4.ZIndex
    }, {
        UIGradient = Roact.createElement("UIGradient", {
            Rotation = p4.AnimationAlpha:map(function(p6) -- line: 37
                -- upvalues: p4 (copy), VisiblePercent (copy)
                if p4.Side == "Left" then
                    local v2 = math.clamp(p6 * 2, 0, 1)

                    return -3.6 * (0 + (VisiblePercent - 0) * v2) + 180
                end

                local v3 = VisiblePercent - 50
                local v5 = math.clamp(p6 * 2 - 1, 0, 1)

                return (0 + -180 * ((0 + (v3 - 0) * v5) / 100)) * 2
            end),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(p4.Side == "Left" and 0.498 or 0.5, 0),
                NumberSequenceKeypoint.new(p4.Side == "Left" and 0.499 or 0.501, 1),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })
end

function PacketCircleArcs.init(p7) -- line: 60
    -- upvalues: RunService (copy), TweenService (copy), Players (copy), Packages (copy), Roact (copy)
    local v6, v7 = Roact.createBinding(0)

    p7.AnimationAlpha = v6
    p7.SetAnimationAlpha = v7

    local v8, v9 = Roact.createBinding(0)

    p7.ActualAlpha = v8
    p7.SetActualAlpha = v9

    local v10, v11 = Roact.createBinding(Vector2.zero)

    p7.MousePosition = v10
    p7.SetMousePosition = v11

    local v12, v13 = Roact.createBinding(-1)

    p7.HighlightedPercent = v12
    p7.SetHighlightedPercent = v13

    local PluginMouse = Packages.IsPlugin and p7.props.PluginMouse or Players.LocalPlayer:GetMouse()

    RunService.RenderStepped:Connect(function(p8) -- line: 68
        -- upvalues: p7 (copy), PluginMouse (copy), TweenService (copy)
        local v14 = Vector2.new(PluginMouse.X, PluginMouse.Y)

        p7.SetMousePosition(v14)

        local v15 = p7.ActualAlpha:getValue()

        p7.SetAnimationAlpha(TweenService:GetValue(v15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
        p7.SetActualAlpha((math.clamp(v15 + p8 * 2, 0, 1)))
    end)
end

function PacketCircleArcs.render(p9) -- line: 79
    -- upvalues: Roact (copy), CircleArc (copy)
    local t4 = {
        Left = {},
        Right = {}
    }

    p9.SetActualAlpha(0)

    local v17 = #p9.props.Arcs
    local n1 = 0

    for v18, v19 in ipairs(p9.props.Arcs) do
        local v20 = v17 - v18 + 2
        local v22 = math.min(n1 + v19.Percent, 100)

        if n1 > 100 then
            break
        end

        if v22 > 50 and n1 <= 50 then
            t4.Left[v18] = CircleArc({
                Side = "Left",
                ZIndex = v20,
                Data = {
                    VisiblePercent = 50,
                    StartPercent = n1,
                    EndPercent = n1 + v19.Percent,
                    Color = v19.Color
                },
                AnimationAlpha = p9.AnimationAlpha,
                Highlighted = p9.HighlightedPercent
            })
        end

        local v23 = if v22 > 50 then "Right" else "Left"

        t4[v23][v18] = CircleArc({
            ZIndex = v20,
            Data = {
                StartPercent = n1,
                EndPercent = n1 + v19.Percent,
                VisiblePercent = v22,
                Color = v19.Color
            },
            Side = v23,
            AnimationAlpha = p9.AnimationAlpha,
            Highlighted = p9.HighlightedPercent
        })
        n1 += v19.Percent
    end

    return Roact.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -8, 1, -8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [Roact.Event.MouseEnter] = function() -- line: 135
            -- upvalues: p9 (copy)
            p9.MouseOver = true
        end,
        [Roact.Event.MouseLeave] = function() -- line: 138
            -- upvalues: p9 (copy)
            p9.MouseOver = false
            p9.SetHighlightedPercent(-1)
        end,
        [Roact.Event.MouseMoved] = function(p10) -- line: 142
            -- upvalues: p9 (copy)
            if p9.MouseOver then
                local v24 = p9.MousePosition:getValue()
                local v25 = p10.AbsolutePosition + p10.AbsoluteSize / 2
                local v29 = math.deg((math.atan2(v24.Y - v25.Y, v24.X - v25.X))) + 90

                if v29 < 0 then
                    v29 += 360
                end

                local v30 = v29 / 360 * 100

                p9.SetHighlightedPercent(100 - v30)
            end
        end,
        [Roact.Event.InputEnded] = function() -- line: 155
            -- upvalues: p9 (copy)
            if p9.HighlightedPercent:getValue() ~= -1 then
                p9.SetHighlightedPercent(-1)
            end
        end
    }, {
        Left = Roact.createElement("Frame", {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            Arcs = Roact.createFragment(t4.Left)
        }),
        Right = Roact.createElement("Frame", {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromScale(0.5, 1)
        }, {
            Arcs = Roact.createFragment(t4.Right)
        })
    })
end

return PacketCircleArcs
