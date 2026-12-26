-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil = out.Button, out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "inventory", "ui", "item-viewport").ItemViewport
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local TaxTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-tax-util").TaxTheme
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local shopPurchaseItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "api", "purchase-item").shopPurchaseItem
local ShopDisruptionPrice = RuntimeLib.import(script, script.Parent, "shop-disruption-price").ShopDisruptionPrice
local BedwarsItemShopLeft = src.Component:extend("BedwarsItemShopLeft")

function BedwarsItemShopLeft.init(p1, p2) -- line: 24
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
    p1:setState({
        alreadyPurchased = p2.SelectedItem ~= nil and p1:hasAlreadyPurchased(p2.SelectedItem.itemType)
    })
end

function BedwarsItemShopLeft.didUpdate(p3, p4, _) -- line: 30
    if p4.SelectedItem == p3.props.SelectedItem then
        return
    end

    p3:setState({
        alreadyPurchased = p3.props.SelectedItem ~= nil and p3:hasAlreadyPurchased(p3.props.SelectedItem.itemType)
    })
end

function BedwarsItemShopLeft.didMount(p6) -- line: 37
    -- upvalues: UserInputService (copy)
    if not UserInputService.GamepadEnabled or UserInputService.MouseEnabled then
        return
    end

    p6.maid:GiveTask(UserInputService.InputBegan:Connect(function(p7, _) -- line: 39
        -- upvalues: p6 (copy)
        if p7.KeyCode == Enum.KeyCode.ButtonA then
            p6:purchase()
        end
    end))
end

function BedwarsItemShopLeft.willUnmount(p9) -- line: 46
    p9.maid:DoCleaning()
end

function BedwarsItemShopLeft.hasAlreadyPurchased(_, p11) -- line: 49
    -- upvalues: DeviceUtil (copy), KnitClient (copy)
    if DeviceUtil.isHoarceKat() then
        return false
    end

    return KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[p11] ~= nil
end

function BedwarsItemShopLeft.purchase(p12) -- line: 57
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Players (copy), BedwarsShop (copy), shopPurchaseItem (copy)
    local SelectedItem = p12.props.SelectedItem

    shopPurchaseItem(SelectedItem, p12.props.ShopID):andThen(function(p13) -- line: 60
        -- upvalues: p12 (copy), SelectedItem (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), BedwarsShop (copy)
        if p13 then
            if SelectedItem.nextTier then
                p12.props.SetSelectedShopItem(BedwarsShop.getShopItem(SelectedItem.nextTier, Players.LocalPlayer, {
                    shopId = p12.props.ShopID
                }))
            elseif SelectedItem.tiered then
                p12:setState({
                    alreadyPurchased = true
                })

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[SelectedItem.itemType] = true
                end
            end
        end
    end)
end

function BedwarsItemShopLeft.render(p14) -- line: 80
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), Players (copy), UserInputService (copy), ItemViewport (copy), BedwarsShop (copy), getItemMeta (copy), ItemUtil (copy), TaxTheme (copy), Theme (copy), ShopDisruptionPrice (copy)
    local v1

    if p14.props.SelectedItem then
        local description = getItemMeta(p14.props.SelectedItem.itemType).description

        v1 = if description == nil or #description == 0 then " " else description
    end

    local SelectedItem = p14.props.SelectedItem

    if SelectedItem ~= nil then
        SelectedItem = SelectedItem.price
    end

    local v2 = if SelectedItem == 0 then "Free" else "Purchase"
    local SelectedItem2 = p14.props.SelectedItem

    if SelectedItem2 ~= nil then
        SelectedItem2 = SelectedItem2.sell
    end

    if SelectedItem2 then
        v2 = "Sell"
    end

    local v3 = Color3.fromRGB(255, 255, 255)
    local v4, v5

    if p14.props.SelectedItem then
        v5 = getItemMeta(p14.props.SelectedItem.currency).displayNameColor or v3

        if DeviceUtil.isHoarceKat() then
            v4 = false
        else
            local v6 = KnitClient.Controllers.ShopTaxController:getTaxedItems()
            local itemType = p14.props.SelectedItem.itemType

            v4 = table.find(v6, itemType) ~= nil
        end
    else
        v5 = v3
        v4 = false
    end

    local SelectedItem3 = p14.props.SelectedItem

    if SelectedItem3 ~= nil then
        SelectedItem3 = SelectedItem3.priceMultiplier
    end

    if SelectedItem3 == nil then
        SelectedItem3 = 1
    end

    local v7

    if v4 then
        v7 = v4
    else
        local v8 = not DeviceUtil.isHoarceKat() and Players.LocalPlayer:GetAttribute("DisruptionPriceIncrease")
        local v9 = false

        if v8 == 0 then
        elseif v8 ~= v8 or v8 == "" then
        elseif v8 then
            v7 = v8
            v9 = true
        end

        if not v9 then
            v7 = SelectedItem3 < 1 or SelectedItem3 > 1
        end
    end

    local v10 = if p14.props.SelectedItem and not DeviceUtil.isHoarceKat() then KnitClient.Controllers.BedwarsShopController:getDisabledStatus(p14.props.SelectedItem, p14.state.alreadyPurchased) else nil
    local v11 = if v10 == nil then v10 else v10.reason
    local v12 = p14.props.SelectedItem ~= nil

    if v12 then
        local t3 = {
            src.createElement(ItemViewport, {
                SizeConstraint = "RelativeYY",
                ShowCooldownBar = false,
                ItemType = p14.props.SelectedItem.itemType,
                Size = UDim2.fromScale(0.32, 0.32),
                Position = UDim2.fromScale(0.5, 0.073),
                AnchorPoint = Vector2.new(0.5, 0)
            })
        }
        local v13 = #t3
        local customDisplayName = p14.props.SelectedItem.customDisplayName

        if customDisplayName == nil then
            customDisplayName = ItemUtil.getDisplayName(p14.props.SelectedItem.itemType)
        end

        local t4 = {
            Text = customDisplayName,
            Size = UDim2.fromScale(0.9, 0.063),
            Position = UDim2.fromScale(0.5, 0.42),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextScaled = true,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }

        t3[v13 + 1] = src.createElement("TextLabel", t4)

        local v14 = p14.props.SelectedItem.amount > 1 and src.createElement("TextLabel", {
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            TextScaled = true,
            Text = "x" .. tostring(p14.props.SelectedItem.amount),
            Size = UDim2.fromScale(0.392, 0.063),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.2),
                PaddingBottom = UDim.new(0.2, 0)
            })
        })

        if v14 then
            t3[v13 + 2] = v14
        end

        local v15 = #t3
        local v16
        local v17 = v1

        if v1 == "" then
        elseif v1 then
            v16 = v1 ~= " " and src.createElement("TextLabel", {
                BackgroundTransparency = 0.9,
                BorderSizePixel = 0,
                TextScaled = true,
                Text = v1,
                Size = UDim2.fromScale(0.85, 0.16),
                Position = UDim2.fromScale(0.5, 0.59),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = Color3.fromRGB(191, 192, 217),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.1),
                    PaddingBottom = UDim.new(0.1, 0),
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                })
            })
            v17 = v16
        end

        if v17 then
            t3[v15 + 1] = v17
        end

        local v18 = #t3
        local SelectedItem = p14.props.SelectedItem

        if SelectedItem ~= nil then
            SelectedItem = SelectedItem.price
        end

        local v19 = SelectedItem ~= 0
        local v20 = false
        local v21 = false
        local v22 = false
        local v23 = false
        local v24 = false
        local v25

        if v19 then
            v20 = true
        else
            v25 = v19
            v24 = true
        end

        if v20 then
            if v7 == 0 then
                v22 = true
            else
                v21 = true
            end
        end

        v20 = false

        if v21 then
            if v7 == v7 then
                v20 = true
            else
                v22 = true
            end
        end

        v21 = false

        if v20 then
            if v7 == "" then
                v22 = true
            else
                v21 = true
            end
        end

        v20 = false

        if v21 then
            if v7 then
                v20 = true
            else
                v22 = true
            end
        end

        v21 = false

        local t6, v26, v27

        if v22 then
            t6 = {
                Size = UDim2.fromScale(0.9, 0.06),
                Position = UDim2.fromScale(0.5, 0.895),
                AnchorPoint = Vector2.new(0.5, 1)
            }
            v26 = BedwarsShop.getShopItem(p14.props.SelectedItem.itemType, Players.LocalPlayer, {
                shopId = p14.props.ShopID
            })

            if v26 ~= nil then
                v21 = true
            else
                v27 = v26
                v23 = true
            end
        end

        v22 = false

        if v21 then
            v27 = v26.price
            v23 = true
        end

        v21 = false

        local v28

        if v23 then
            if v27 ~= nil then
                v28 = v27
                v22 = true
            else
                v21 = true
            end
        end

        v23 = false

        if v21 then
            v28 = p14.props.SelectedItem.price
            v22 = true
        end

        v21 = false

        local ItemUtil2, v29, v30

        if v22 then
            ItemUtil2 = ItemUtil
            v29 = BedwarsShop.getShopItem(p14.props.SelectedItem.itemType, Players.LocalPlayer, {
                shopId = p14.props.ShopID
            })

            if v29 ~= nil then
                v21 = true
            else
                v30 = v29
                v23 = true
            end
        end

        v22 = false

        if v21 then
            v30 = v29.currency
            v23 = true
        end

        v21 = false

        local v31

        if v23 then
            if v30 ~= nil then
                v31 = v30
                v22 = true
            else
                v21 = true
            end
        end

        if v21 then
            v31 = p14.props.SelectedItem.currency
            v22 = true
        end

        local v32

        if v22 then
            t6.Text = tostring(v28) .. " " .. ItemUtil2.getDisplayName(v31)
            t6.BackgroundTransparency = 1
            t6.BorderSizePixel = 0
            t6.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            t6.TextScaled = true
            t6.TextColor3 = v5
            v32 = src.createElement("TextLabel", t6)
            v24 = false
        end

        if v20 then
            v32 = src.createElement(ShopDisruptionPrice, {
                SelectedItem = p14.props.SelectedItem,
                ShopID = p14.props.ShopID
            })
            v24 = false
        end

        if not v24 then
            local t7 = {}

            t7[#t7 + 1] = v32

            local v33 = #t7

            if v7 ~= 0 and v7 == v7 and v7 ~= "" then
                v7 = v7 and src.createFragment({
                    TaxWarningIconLeft = src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ImageTransparency = 0,
                        Image = TaxTheme.WarningImage,
                        Size = UDim2.fromScale(0.2, 0.055),
                        Position = UDim2.fromScale(0.75, 0.867),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        ScaleType = Enum.ScaleType.Fit
                    })
                })
            end

            if v7 then
                t7[v33 + 1] = v7
            end

            v25 = src.createFragment(t7)
        end

        if v25 then
            t3[v18 + 1] = v25
        end

        local v34 = #t3
        local v35

        if v10 then
            v35 = src.createElement(Button, {
                Selectable = false,
                Text = "<b>" .. tostring(v11) .. "</b>",
                Size = UDim2.fromScale(0.9, 0.08),
                Position = UDim2.fromScale(0.5, 0.98),
                AnchorPoint = Vector2.new(0.5, 1),
                BackgroundColor3 = v10.buttonColor or Theme.backgroundError,
                OnClick = function() -- OnClick | line: 325
                end
            })
        else
            local t9 = {
                Text = "<b>" .. v2 .. ((not UserInputService.GamepadEnabled or UserInputService.MouseEnabled) and "" or " (A)") .. "</b>",
                Size = UDim2.fromScale(0.9, 0.08),
                Position = UDim2.fromScale(0.5, 0.98),
                AnchorPoint = Vector2.new(0.5, 1)
            }
            local SelectedItem = p14.props.SelectedItem

            if SelectedItem ~= nil then
                SelectedItem = SelectedItem.price
            end

            t9.BackgroundColor3 = if SelectedItem == 0 then ColorUtil.hexColor(15374848) else Theme.backgroundSuccess
            t9.Selectable = false

            t9.OnClick = function() -- line: 313
                -- upvalues: p14 (copy)
                p14:purchase()
            end

            v35 = src.createElement(Button, t9)
        end

        t3[v34 + 1] = v35
        v12 = src.createFragment(t3)
    end

    local t10 = {
        BorderSizePixel = 0,
        Size = p14.props.Size,
        Position = p14.props.Position,
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t11 = {}
    local v36 = #t11

    if v12 then
        t11[v36 + 1] = v12
    end

    return src.createElement("Frame", t10, t11)
end

return {
    BedwarsItemShopLeft = BedwarsItemShopLeft
}
