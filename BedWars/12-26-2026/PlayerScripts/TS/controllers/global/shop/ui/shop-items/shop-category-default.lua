-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local BedwarsShopCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-meta").BedwarsShopCategoryMeta
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local shopPurchaseItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "api", "purchase-item").shopPurchaseItem
local BedwarsShopItemCard = RuntimeLib.import(script, script.Parent, "shop-item-card").BedwarsShopItemCard

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), BedwarsShop (copy), BedwarsShopCategoryMeta (copy), BedwarsShopCategory (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(Vector2.new(694, 523))
    local v4 = BedwarsShopCategoryMeta[p1.Category]
    local v5 = (if DeviceUtil.isSmallScreen() then 10 else 20) + 2
    local v6 = (if DeviceUtil.isSmallScreen() then 93 else 69) / 694
    local v8 = math.floor(v2.X * v6) * (if p1.Category == BedwarsShopCategory.Recommended then 1.1 else 1)
    local v10 = math.floor(v2.X * 0.01488095238095238)
    local t1 = {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = "Y",
        [src.Change.AbsoluteSize] = function(p3) -- line: 29
            -- upvalues: v3 (copy)
            v3(p3.AbsoluteSize)
        end
    }
    local displayLayoutOrder = v4.displayLayoutOrder

    t1.LayoutOrder = if displayLayoutOrder == nil then 0 else displayLayoutOrder

    local t2 = {
        TitleLayout = src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8)
        }),
        CategoryTitle = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, v5),
            TextColor3 = ColorUtil.WHITE,
            Text = v4.name,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 22
            })
        })
    }
    local v11 = #t2
    local ShopItems = p1.ShopItems

    local function v12(p4, p5) -- line: 63
        -- upvalues: p1 (copy), KnitClient (copy), src (copy), Players (copy), BedwarsShop (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
        local t4 = {
            ShopItem = p4,
            LayoutOrder = p5
        }
        local SelectedItem = p1.SelectedItem

        if SelectedItem ~= nil then
            SelectedItem = SelectedItem.itemType
        end

        t4.Selected = SelectedItem == p4.itemType

        t4.OnClick = function() -- line: 73
            -- upvalues: p4 (copy), p1 (copy)
            p1.SetSelectedShopItem(p4)
        end

        t4.OnRightClick = function() -- line: 76
            -- upvalues: p4 (copy), p1 (copy), KnitClient (copy), Players (copy), BedwarsShop (copy), shopPurchaseItem (copy)
            shopPurchaseItem(p4, p1.ShopID):andThen(function(p6) -- line: 78
                -- upvalues: p4 (copy), p1 (copy), KnitClient (copy), Players (copy), BedwarsShop (copy)
                if not p6 then
                    p1.SetSelectedShopItem(p4)

                    return
                end

                if p4.nextTier then
                    local v13 = BedwarsShop.getShopItem(p4.nextTier, Players.LocalPlayer, {
                        shopId = p1.ShopID
                    })

                    p1.SetSelectedShopItem(v13)
                elseif p4.tiered then
                    KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[p4.itemType] = true
                end

                local v14

                if p4.nextTier then
                    for v15, v16 in p1.ShopItems do
                        local _ = v15 - 1

                        if v16.itemType == p4.nextTier == true then
                            v14 = v16
                            break
                        end

                        v14 = nil
                    end
                else
                    v14 = p4
                end

                p1.SetSelectedShopItem(v14)
            end)
        end

        return src.createElement(BedwarsShopItemCard, t4)
    end

    local v18 = table.create(#ShopItems)

    for v19, v20 in ShopItems do
        v18[v19] = v12(v20, v19 - 1, ShopItems)
    end

    local t5 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t6 = {
        src.createElement("UIGridLayout", {
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            FillDirectionMaxCells = 8,
            CellSize = UDim2.new(0, v8, 0, v8),
            CellPadding = UDim2.fromOffset(v10, v10)
        })
    }
    local v21 = #t6

    for v22, v23 in v18 do
        t6[v21 + v22] = v23
    end

    t2[v11 + 1] = src.createElement(Empty, t5, t6)

    local v24 = p1.Category == BedwarsShopCategory.Recommended and src.createFragment({
        ShopCategoryBorder = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.3,
            LayoutOrder = 9,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = ColorUtil.WHITE
        })
    })

    if v24 then
        t2[v11 + 2] = v24
    end

    return src.createElement(Empty, t1, t2)
end

return {
    ShopCategoryDefault = src2.new(src)(v1)
}
