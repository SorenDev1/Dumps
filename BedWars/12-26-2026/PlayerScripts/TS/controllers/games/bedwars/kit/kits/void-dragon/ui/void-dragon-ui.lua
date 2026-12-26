-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar, UIUtil = out.ColorUtil, out.ProgressBar, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ActiveButton

local function VoidDragonUi(p1) -- line: 11
    -- upvalues: ColorUtil (copy), ProgressBar (copy), src (copy), Players (copy), Theme (copy), ActiveButton (ref)
    local voidDragonProgress = p1.store.Kit.voidDragonProgress

    if voidDragonProgress == nil then
        voidDragonProgress = 0
    end

    local v2 = math.min(1, (math.max(0.01, voidDragonProgress)))
    local v3 = v2 >= 1

    if v3 then
        local VoidDragon = Players.LocalPlayer:GetAttribute("VoidDragon")

        if VoidDragon == 0 then
            VoidDragon = false
        elseif VoidDragon ~= VoidDragon or VoidDragon == "" then
            VoidDragon = false
        end

        v3 = not VoidDragon
    end

    if not v3 then
        return (src.createElement(ProgressBar, {
            Size = Theme.actionBarProgressBarSize,
            Progress = v2,
            BarGradient = ColorSequence.new(ColorUtil.hexColor(14363435), ColorUtil.hexColor(14573407))
        }))
    end

    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = Theme.actionBarButtonSize
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v4 = #t2
    local t3 = {}

    for v5, v6 in p1 do
        t3[v5] = v6
    end

    t2[v4 + 1] = src.createElement(ActiveButton, t3)

    return (src.createElement("Frame", t1, t2))
end

function ActiveButton(p2) -- line: 57
    -- upvalues: UIUtil (copy), src (copy)
    local VoidDragonActive = p2.VoidDragonActive

    return src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 1),
        Position = UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 66
            -- upvalues: VoidDragonActive (copy)
            VoidDragonActive()
        end
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4.675675675675675
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "Transform [v]",
            Font = "Roboto",
            RichText = true,
            TextScaled = true,
            Size = UDim2.fromScale(0.8, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    VoidDragonUi = VoidDragonUi
}
