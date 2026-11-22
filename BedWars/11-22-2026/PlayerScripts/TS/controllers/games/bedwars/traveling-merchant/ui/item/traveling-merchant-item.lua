-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MerchantItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-meta").MerchantItemCategory
local TravelingMerchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-util").TravelingMerchantUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local billboard, star_icon = images.ui.common.billboard, images.ui.common.star_icon
local v1 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)

local function v2(p1, p2) -- line: 23
    -- upvalues: Maid (copy), src (copy), TweenService (copy), ClientSyncEvents (copy), getItemMeta (copy), Theme (copy), MerchantItemCategory (copy), TravelingMerchantUtil (copy), billboard (copy), star_icon (copy), v1 (copy)
    local useEffect = p2.useEffect
    local v3 = getItemMeta(p1.merchantItem.item)
    local v4 = getItemMeta(p1.merchantItem.purchaseCurrency)
    local v5 = TravelingMerchantUtil:getStarCountByRarity(p1.merchantItem.rarity)
    local v6 = TravelingMerchantUtil:getRarityColor(p1.merchantItem.rarity)
    local v7 = src.createRef()
    local v8 = Maid.new()
    local v9 = src.createRef()
    local v10 = p1.merchantItem.category == MerchantItemCategory.ITEM or p1.merchantItem.category == MerchantItemCategory.DISCOUNT
    local v11 = v10

    useEffect(function() -- line: 36
        -- upvalues: v8 (copy), v9 (copy), v11 (copy), TweenService (copy), v1 (copy)
        if not v11 then
            return function() -- line: 52
                -- upvalues: v8 (copy)
                v8:DoCleaning()
            end
        end

        local v12 = v9:getValue()

        if not v12 then
            return nil
        end

        local v13 = TweenService:Create(v12, v1, {
            Size = v12.Size + UDim2.fromScale(0.15, 0.15)
        })

        v13:Play()
        v8:GiveTask(v13)

        return function() -- line: 52
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end)
    useEffect(function() -- line: 58
        -- upvalues: p1 (copy), v7 (copy), ClientSyncEvents (copy)
        local v14 = v7:getValue()

        if not v14 then
            return nil
        end

        ClientSyncEvents.TravelingMerchantBillboardMounted:fire(p1.merchantItem, v14)

        return function() -- line: 64
        end
    end)

    local t2 = {
        Size = UDim2.fromScale(4, 5),
        StudsOffset = Vector3.new(0, 4, 0),
        [src.Ref] = v7,
        AlwaysOnTop = true,
        Enabled = false,
        ResetOnSpawn = false,
        Adornee = p1.merchantItemInstance
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = billboard,
        ImageColor3 = v6
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.6),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 0.7),
        BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    }
    local t7 = {}
    local v15 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(1, 0.175)
    }
    local t9 = {}
    local _ = #t9
    local t10 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.015, 0),
        Size = UDim2.fromScale(0.4, 1)
    }
    local t11 = {}
    local v16 = #t11
    local t12 = {}
    local n1 = 0
    local v17 = false

    while true do
        if v17 then
            n1 += 1
        else
            v17 = true
        end

        if n1 < v5 then
            table.insert(t12, (src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = star_icon,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromScale(0.25, 1)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.03
                })
            })))
            continue
        end

        break
    end

    for v19, v20 in t12 do
        t11[v16 + v19] = v20
    end

    t11[#t11 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 5)
    })
    t9.RankContainer = src.createElement("Frame", t10, t11)
    t9.NameContainer = src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.4, 0),
        Size = UDim2.fromScale(0.6, 1)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            Font = Enum.Font.RobotoMono,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.525, 0.5),
            Size = UDim2.fromScale(1, 0.85),
            Text = if v10 then "<b>" .. string.upper(v3.displayName) .. "</b>" else "TEAM BUFF",
            TextXAlignment = Enum.TextXAlignment.Right,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
    t7.RankNameContainer = src.createElement("Frame", t8, t9)
    v10 = v10 and src.createFragment({
        ItemContainer = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.175),
            Size = UDim2.fromScale(1, 0.575)
        }, {
            ItemFrame = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.7,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.85, 0.85),
                BackgroundColor3 = Theme.Gray
            }, {
                ImageIcon = src.createElement("ImageLabel", {
                    [src.Ref] = v9,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.95, 0.95),
                    Image = v3.image
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                ItemQuantity = src.createElement("TextLabel", {
                    RichText = true,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    Text = "<b>x" .. tostring(p1.merchantItem.quantity) .. "</b>",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.RobotoMono,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.fromScale(1, 1),
                    Size = UDim2.fromScale(0.25, 0.25)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    })

    if v10 then
        t7[v15 + 1] = v10
    end

    local v22 = #t7
    local v23 = p1.merchantItem.category == MerchantItemCategory.BUFF

    if v23 then
        local t20 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.175),
            Size = UDim2.fromScale(1, 0.575)
        }
        local t21 = {}
        local _ = #t21
        local t22 = {
            RichText = true
        }
        local v24 = TravelingMerchantUtil:getShopItemBuffDescription(p1.merchantItem.item)

        t22.Text = if v24 == nil then "A buff will be applied to your team." else v24
        t22.TextColor3 = Color3.fromRGB(255, 255, 255)
        t22.Font = Enum.Font.RobotoMono
        t22.AnchorPoint = Vector2.new(0.5, 0.5)
        t22.Position = UDim2.fromScale(0.5, 0.5)
        t22.Size = UDim2.fromScale(0.9, 0.8)
        t22.BackgroundTransparency = 1
        t22.BorderSizePixel = 0
        t22.TextScaled = true
        t21.ItemQuantity = src.createElement("TextLabel", t22)
        v23 = src.createFragment({
            BuffContainer = src.createElement("Frame", t20, t21)
        })
    end

    if v23 then
        t7[v22 + 1] = v23
    end

    local _ = #t7

    t7.CostPrefix = src.createElement("TextLabel", {
        RichText = true,
        Text = "<b>Cost</b>",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 32,
        TextScaled = true,
        TextWrap = false,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.RobotoMono,
        Position = UDim2.fromScale(0.01, 0.735),
        Size = UDim2.fromScale(0.4, 0.25)
    })
    t7.PriceContainer = src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.67, 0.765),
        Size = UDim2.fromScale(0.5, 0.2),
        BackgroundColor3 = Theme.Gray
    }, {
        CurrencyImageIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = v4.image
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        ItemCost = src.createElement("TextLabel", {
            RichText = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            Text = "<b>" .. tostring(p1.merchantItem.cost) .. "</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.RobotoMono,
            Size = UDim2.fromScale(0.5, 0.8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, -8)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Color3.fromRGB(255, 255, 255)
        })
    })
    t5.UsableArea = src.createElement("Frame", t6, t7)
    t3.BillboardFrame = src.createElement("ImageLabel", t4, t5)

    return src.createFragment({
        TravelingMerchantItemPopup = src.createElement("BillboardGui", t2, t3)
    })
end

return {
    TravelingMerchantItemPopup = src2.new(src)(v2)
}
