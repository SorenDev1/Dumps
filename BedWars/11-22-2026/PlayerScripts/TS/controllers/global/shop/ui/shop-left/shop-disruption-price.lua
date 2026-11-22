-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local ShopDisruptionPrice = src.Component:extend("ShopDisruptionPrice")

function ShopDisruptionPrice.init(_) -- line: 13
end

function ShopDisruptionPrice.render(p2) -- line: 15
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Players (copy), BedwarsShop (copy), ItemUtil (copy)
    local v1 = BedwarsShop.getShopItemBase(p2.props.SelectedItem.itemType, Players.LocalPlayer, {
        shopId = p2.props.ShopID
    })
    local price = if v1 then v1.price else nil
    local t1 = {
        Size = UDim2.fromScale(0.9, 0.038),
        Position = UDim2.fromScale(0.5, 0.894),
        AnchorPoint = Vector2.new(0.558, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.02, 0)
        })
    }
    local v2 = #t2
    local v3 = price ~= nil and src.createElement("TextLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "Roboto",
        TextScaled = true,
        RichText = true,
        Text = "<b>" .. tostring(price) .. "</b>",
        Size = UDim2.fromScale(1, 1),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        Strikethrough = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 3),
            Position = UDim2.fromScale(0, 0.35),
            BackgroundColor3 = ColorUtil.hexColor(16737380)
        })
    })

    if v3 then
        t2[v2 + 1] = v3
    end

    t2[#t2 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "Roboto",
        TextScaled = true,
        RichText = true,
        Text = "<b>" .. tostring(p2.props.SelectedItem.price) .. " " .. ItemUtil.getDisplayName(p2.props.SelectedItem.currency) .. "</b>",
        AutomaticSize = Enum.AutomaticSize.XY,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.hexColor(16737380)
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 1)
        })
    })

    return src.createElement(Empty, t1, t2)
end

return {
    ShopDisruptionPrice = ShopDisruptionPrice
}
