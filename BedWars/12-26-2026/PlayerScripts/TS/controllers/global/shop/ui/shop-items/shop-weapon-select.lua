-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local shopPurchaseItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "api", "purchase-item").shopPurchaseItem
local BedwarsShopItemCard = RuntimeLib.import(script, script.Parent, "shop-item-card").BedwarsShopItemCard

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(Vector2.new(694, 523))
    local v4 = (if DeviceUtil.isSmallScreen() then 8 else 14) + 2
    local v5 = (if DeviceUtil.isSmallScreen() then 79 else 69) / 694
    local v7 = math.floor(v2.X * v5)
    local v9 = math.floor(v2.X * 0.01488095238095238)
    local v10 = p1.SelectedItem
    local t1 = {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = "Y",
        [src.Change.AbsoluteSize] = function(p3) -- line: 28
            -- upvalues: v3 (copy)
            v3(p3.AbsoluteSize)
        end
    }
    local t2 = {
        TitleLayout = src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8)
        }),
        ["Weapon Select Section"] = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            Text = "<b>Base Weapons</b>",
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, v4),
            TextColor3 = ColorUtil.WHITE,
            TextSize = v4 - 2
        })
    }
    local v11 = #t2
    local WeaponChoices = p1.WeaponChoices

    local function v12(p4, p5) -- line: 53
        -- upvalues: p1 (copy), v10 (ref), KnitClient (copy), src (copy), Players (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
        local t4 = {
            ShopItem = p4,
            LayoutOrder = p5
        }
        local SelectedItem = p1.SelectedItem

        if SelectedItem ~= nil then
            SelectedItem = SelectedItem.itemType
        end

        t4.Selected = SelectedItem == p4.itemType

        t4.OnClick = function() -- line: 63
            -- upvalues: p4 (copy), p1 (copy), v10 (ref)
            p1.SetSelectedShopItem(p4)
            v10 = p4
        end

        t4.OnRightClick = function() -- line: 67
            -- upvalues: p4 (copy), p1 (copy), v10 (ref), KnitClient (copy), Players (copy), shopPurchaseItem (copy)
            shopPurchaseItem(p4, p1.ShopID):andThen(function(p6) -- line: 69
                -- upvalues: p4 (copy), p1 (copy), v10 (ref), KnitClient (copy), Players (copy)
                if p6 then
                    if p4.tiered then
                        KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[p4.itemType] = true
                    end

                    local v13

                    if p4.nextTier then
                        for v14, v15 in p1.WeaponChoices do
                            local _ = v14 - 1

                            if v15.itemType == p4.nextTier == true then
                                v13 = v15
                                break
                            end

                            v13 = nil
                        end
                    else
                        v13 = p4
                    end

                    p1.SetSelectedShopItem(v13)
                else
                    p1.SetSelectedShopItem(p4)
                end

                v10 = p4
                Players.LocalPlayer:SetAttribute("HasWeaponChosen", true)
            end)
        end

        return src.createElement(BedwarsShopItemCard, t4)
    end

    local v17 = table.create(#WeaponChoices)

    for v18, v19 in WeaponChoices do
        v17[v18] = v12(v19, v18 - 1, WeaponChoices)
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
            CellSize = UDim2.new(0, v7, 0, v7),
            CellPadding = UDim2.fromOffset(v9, v9)
        })
    }
    local v20 = #t6

    for v21, v22 in v17 do
        t6[v20 + v21] = v22
    end

    t2[v11 + 1] = src.createElement(Empty, t5, t6)

    return src.createElement(Empty, t1, t2)
end

return {
    ShopWeaponSelect = src2.new(src)(v1)
}
