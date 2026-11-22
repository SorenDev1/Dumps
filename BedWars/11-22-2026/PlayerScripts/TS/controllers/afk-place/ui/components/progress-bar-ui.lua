-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local ProgressBarUI = src.Component:extend("ProgressBarUI")

function ProgressBarUI.init(p1) -- line: 10
    -- upvalues: src (copy)
    p1.wrapperRef = src.createRef()
    p1.fillRef = src.createRef()
    p1.labelRef = src.createRef()
    p1.progress = 0
    p1.count = 0
    p1.multiplier = p1.props.multiplier
end

function ProgressBarUI.render(p2) -- line: 18
    -- upvalues: ColorUtil (copy), src (copy), AfkPlaceUtils (copy)
    local t1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalFlex = Enum.UIFlexAlignment.SpaceEvenly
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.7, 0.7),
                Image = p2.props.image,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0.35, 0.5)
            }),
            src.createElement("TextLabel", {
                [src.Ref] = p2.labelRef,
                Text = " " .. tostring(p2.props.startAmount),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.7, 0.5),
                Size = UDim2.fromScale(0.4, 0.6),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.None,
                Font = AfkPlaceUtils.Theme.font,
                TextStrokeTransparency = 1,
                TextSize = 42,
                TextScaled = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = "Center",
                TextColor3 = ColorUtil.WHITE,
                SizeConstraint = "RelativeXY"
            })
        })
    }
    local v3 = #t4
    local t5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t6 = {}
    local _ = #t6
    local t7 = {
        [src.Ref] = p2.wrapperRef,
        Size = UDim2.fromScale(0.8, 0.8),
        BackgroundColor3 = Color3.fromRGB(22, 22, 22),
        BorderSizePixel = 0,
        ZIndex = 1,
        Position = UDim2.fromScale(0.1, 0)
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 30)
        })
    }
    local _ = #t8
    local t9 = {
        [src.Ref] = p2.fillRef,
        Size = UDim2.fromScale(p2.progress, 1),
        BackgroundColor3 = Color3.fromRGB(255, 237, 0),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 1
    }
    local t10 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 30)
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(255, 224, 26), Color3.fromRGB(255, 188, 80))
        })
    }
    local v4 = #t10
    local v5 = p2.props[src.Children]

    if v5 then
        for v6, v7 in v5 do
            if type(v6) == "number" then
                t10[v4 + v6] = v7
            else
                t10[v6] = v7
            end
        end
    end

    t8.BarFill = src.createElement("Frame", t9, t10)
    t6.BarBackground = src.createElement("Frame", t7, t8)
    t4[v3 + 1] = src.createElement("Frame", t5, t6)

    return src.createElement("Frame", t1, t4)
end

function ProgressBarUI.didMount(p3) -- line: 122
    p3:setupResourceListener()
    p3.multiplier = (p3.props.isVip and 0.15 or 0) + 1 + (p3.props.isPremium and 0.15 or 0)
end

function ProgressBarUI.willUnmount(p4) -- line: 126
    local resourceHeartbeat = p4.resourceHeartbeat

    if resourceHeartbeat ~= nil then
        resourceHeartbeat:Disconnect()
    end
end

function ProgressBarUI.setupResourceListener(p5) -- line: 132
    -- upvalues: RunService (copy)
    local v8 = p5.fillRef:getValue()
    local v9 = p5.labelRef:getValue()

    if not v8 or not v9 then
        return nil
    end

    local n1 = 0

    p5.resourceHeartbeat = RunService.Heartbeat:Connect(function(p6) -- line: 139
        -- upvalues: p5 (copy), v8 (copy), v9 (copy), n1 (ref)
        v8.Size = UDim2.fromScale(p5.progress, 1)
        v9.Text = tostring(p5.count + p5.props.startAmount)
        n1 += p6

        local v12 = n1

        p5.count = math.floor(v12 * p5.props.rate * p5.multiplier / 3600)

        local v13 = n1 * p5.props.rate * p5.multiplier / 3600
        local v16 = n1

        p5.progress = v13 - math.floor(v16 * p5.props.rate * p5.multiplier / 3600)
    end)
end

return {
    ProgressBarUI = ProgressBarUI
}
