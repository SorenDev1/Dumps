-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ImageId, StringUtil = out.Button, out.ImageId, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: Button (copy), ImageId (copy), StringUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v2 = if p1.PurchaseButtonType == "Robux" then ImageId.ROBUX elseif p1.PurchaseButtonType == "BedCoin" then BedwarsImageId.BED_COIN_ICON else ""

    return src.createElement(Button, {
        Selectable = true,
        Size = p1.Size,
        Position = UDim2.fromScale(0.5, 0.895),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = function() -- OnClick | line: 25
            -- upvalues: p1 (copy)
            p1.Purchase()
        end,
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeYY",
            Image = v2,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(1, 0.7),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.34, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            AutomaticSize = "X",
            TextXAlignment = "Left",
            Text = StringUtil.formatNumberWithCommas(p1.Price),
            Size = UDim2.fromScale(0, 0.45),
            Position = UDim2.fromScale(0.505, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    })
end

return {
    KitShopPurchaseButton = src2.new(src)(v1)
}
