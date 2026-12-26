-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, TooltipContainer = out.Padding, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local NumberCounter = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "number-counter").NumberCounter
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), TooltipContainer (copy), src (copy), NumberCounter (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v2 = if DeviceUtil.isSmallScreen() then UDim2.fromOffset(170, 25) else UDim2.fromOffset(170, 30)
    local v3 = UDim.new(0.05, 0)
    local v4 = UDim2.fromScale(0.2, 0.8)
    local v5 = UDim2.fromScale(0.7, 0.7)
    local BED_COIN_ICON = BedwarsImageId.BED_COIN_ICON
    local v6 = Color3.fromRGB(76, 78, 132)
    local backgroundPrimary = Theme.backgroundPrimary
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = v2,
        BackgroundColor3 = ColorUtil.WHITE
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v7, v8 in FrameProps do
            t1[v7] = v8
        end
    end

    local t2 = {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Bed Coins",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v6),
                ColorSequenceKeypoint.new(1, backgroundPrimary)
            })
        })
    }
    local v9 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = v3
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = BED_COIN_ICON,
            Size = v4,
            ScaleType = Enum.ScaleType.Fit
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local _ = #t4
    local BedCoins = p1.BedCoins

    if BedCoins == nil then
        BedCoins = 0
    end

    local t5 = {}

    t5.Value = BedCoins

    local BedCoins2 = p1.BedCoins

    if BedCoins2 == nil then
        BedCoins2 = 0
    end

    t5.TextLabelProps = {
        Text = tostring(BedCoins2),
        Size = v5,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextScaled = true,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left
    }
    t4.CurrencyAmount = src.createElement(NumberCounter, t5)
    t2.Container = src.createElement(Empty, t3, t4)

    local v10 = p1[src.Children]

    if v10 then
        for v11, v12 in v10 do
            if type(v11) == "number" then
                t2[v9 + v11] = v12
            else
                t2[v11] = v12
            end
        end
    end

    return src.createFragment({
        LobbyHudCurrency = src.createElement("Frame", t1, t2)
    })
end

return {
    LobbyHudCurrency = src2.new(src)(v1)
}
