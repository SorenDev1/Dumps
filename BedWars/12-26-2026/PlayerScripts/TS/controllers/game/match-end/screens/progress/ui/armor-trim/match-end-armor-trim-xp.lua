-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), getBedwarsKitMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local renderImage = getBedwarsKitMeta(p1.ArmorTrimXpEarned.kit).renderImage

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.5
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1e999, 50)
        }),
        ArmorTrimKitImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.3, 0.9),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            ScaleType = Enum.ScaleType.Fit,
            Image = renderImage
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.68, 1),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            ArmorTrimXpEarnedAmount = src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.6),
                Text = "+" .. tostring((math.ceil(p1.ArmorTrimXpEarned.xpEarned))) .. " XP",
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            ArmorTrimXpLabel = src.createElement("TextLabel", {
                Text = "ARMOR TRIM",
                TextTransparency = 0.5,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.4),
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        })
    })
end

return {
    MatchEndArmorTrimXp = src2.new(src)(v1)
}
