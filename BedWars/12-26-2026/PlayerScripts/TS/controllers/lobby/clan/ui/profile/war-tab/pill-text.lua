-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, Padding = out.AutoSizedText, out.ColorUtil, out.Empty, out.Padding
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 11
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), Padding (copy), TooltipContainer (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0, 100, 0, 25),
        BackgroundColor3 = Color3.fromHex("#39385A")
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
        src.createElement("UIStroke", {
            Color = Color3.fromHex("#5D5F92")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        })
    }
    local v4 = #t2
    local t3 = {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = p1.Icon
    }
    local t4 = {}
    local v5 = #t4
    local v6 = p1.Tooltip ~= nil and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = p1.Tooltip,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })

    if v6 then
        t4[v5 + 1] = v6
    end

    t2[v4 + 1] = src.createElement("ImageLabel", t3, t4)
    t2.ScoreContainer = src.createElement(Empty, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.fromScale(0.8, 1)
    }, {
        src.createElement(Padding, {
            Padding = {
                Vertical = 4,
                Horizontal = 8
            }
        }),
        Text = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Right",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Text = p1.Text,
            TextColor3 = ColorUtil.WHITE
        })
    })

    return src.createFragment({
        ScorePill = src.createElement("Frame", t1, t2)
    })
end

return {
    PillText = src2.new(src)(v1)
}
