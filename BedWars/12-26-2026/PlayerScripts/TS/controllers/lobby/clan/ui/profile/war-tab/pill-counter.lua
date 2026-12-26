-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local NumberCounter = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "number-counter").NumberCounter

local function v1(p1, p2) -- line: 11
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), NumberCounter (copy)
    local _ = p2.useState
    local MaxAmount = p1.MaxAmount
    local v2 = if MaxAmount ~= 0 and MaxAmount == MaxAmount and MaxAmount then math.min(p1.Amount, p1.MaxAmount) else p1.Amount
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0, 100, 0, 25),
        BackgroundColor3 = Color3.fromHex("#39385A")
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local t2 = {
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromHex("#5D5F92")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        })
    }
    local v5 = #t2
    local t3 = {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1.3, 1.3),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0.1, 0.5),
        Image = p1.Icon
    }
    local t4 = {}
    local v6 = #t4
    local v7 = p1.Tooltip ~= nil and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = p1.Tooltip,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })

    if v7 then
        t4[v6 + 1] = v7
    end

    t2[v5 + 1] = src.createElement("ImageLabel", t3, t4)
    t2.ScoreContainer = src.createElement(Empty, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.fromScale(0.8, 1)
    }, {
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.15, 0),
            PaddingTop = UDim.new(0.065, 0),
            PaddingBottom = UDim.new(0.065, 0)
        }),
        if p1.DisableCountAnimation then src.createFragment({
            Count = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Right",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Text = tostring(v2) .. (if p1.MaxAmount == nil then "" else "/" .. tostring(p1.MaxAmount)),
                TextColor3 = ColorUtil.WHITE
            })
        }) else src.createFragment({
            Count = src.createElement(NumberCounter, {
                Value = v2,
                TextLabelProps = {
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.fromScale(1, 0),
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                }
            })
        })
    })

    return src.createFragment({
        ScorePill = src.createElement("Frame", t1, t2)
    })
end

return {
    PillCounter = src2.new(src)(v1)
}
