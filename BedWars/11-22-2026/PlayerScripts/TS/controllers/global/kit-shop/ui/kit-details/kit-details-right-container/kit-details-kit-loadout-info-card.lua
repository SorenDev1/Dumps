-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local DEFAULT_ENTITY_MAX_HEALTH = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity").DEFAULT_ENTITY_MAX_HEALTH
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local getBedwarsShopOverrides = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-override").getBedwarsShopOverrides
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local KitDetailsItemListContainer = RuntimeLib.import(script, script.Parent.Parent, "kit-details-item-list-container").KitDetailsItemListContainer
local KitDetailsItemCard = RuntimeLib.import(script, script.Parent, "kit-details-item-card").KitDetailsItemCard

local function v1(p1, p2) -- line: 18
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Players (copy), AbilityMeta (copy), DEFAULT_ENTITY_MAX_HEALTH (copy), getBedwarsKitMeta (copy), BedwarsShop (copy), getBedwarsShopOverrides (copy), BedwarsImageId (copy), getItemMeta (copy), KitDetailsItemListContainer (copy), KitDetailsItemCard (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2, v3 = useState(nil)
    local v4 = useMemo(function() -- line: 23
        -- upvalues: p1 (copy), getBedwarsKitMeta (copy)
        return getBedwarsKitMeta(p1.SelectedKit)
    end, { p1.SelectedKit })
    local v5 = useMemo(function() -- line: 26
        -- upvalues: v4 (copy), BedwarsShop (copy)
        local kitItems = v4.kitItems

        if kitItems ~= nil then
            local function v6(p3) -- line: 29
                -- upvalues: BedwarsShop (copy)
                local v7

                for v8, v9 in BedwarsShop.ShopItems do
                    local _ = v8 - 1

                    if v9.itemType == p3.itemType == true then
                        v7 = v9
                        break
                    end

                    v7 = nil
                end

                local v10 = p3.innateItem ~= nil

                if v10 then
                    return v10
                end

                local loadoutinfo = p3.loadoutinfo

                if loadoutinfo ~= nil then
                    loadoutinfo = loadoutinfo.reoccuringTimeSeconds
                end

                local v11 = loadoutinfo ~= nil

                if v11 then
                    return v11
                end

                local v12 = if v7 == nil then v7 else v7.disabled

                if v12 then
                    return v12
                end

                local loadoutinfo2 = p3.loadoutinfo

                if loadoutinfo2 ~= nil then
                    loadoutinfo2 = loadoutinfo2.startingItem
                end

                return loadoutinfo2
            end

            local t1 = {}
            local n1 = 0

            for v13, v14 in kitItems do
                if v6(v14, v13 - 1, kitItems) == true then
                    n1 += 1
                    t1[n1] = v14
                end
            end

            kitItems = t1
        end

        if kitItems == nil then
            kitItems = {}
        end

        return kitItems
    end, { p1.SelectedKit })
    local v15 = useMemo(function() -- line: 86
        -- upvalues: p1 (copy), v4 (copy), Players (copy), BedwarsShop (copy), getBedwarsShopOverrides (copy)
        local kitItems = v4.kitItems

        if kitItems ~= nil then
            local function v16(p4) -- line: 89
                -- upvalues: BedwarsShop (copy)
                local v17

                for v18, v19 in BedwarsShop.ShopItems do
                    local _ = v18 - 1
                    local v20 = v19.itemType == p4.itemType

                    if v20 then
                        v20 = not v19.disabled

                        if not v20 then
                            v20 = p4.loadoutinfo

                            if v20 ~= nil then
                                v20 = v20.shopItem
                            end
                        end
                    end

                    if v20 == true then
                        v17 = v19
                        break
                    end

                    v17 = nil
                end

                return if v17 then {
                    itemType = v17.itemType,
                    amount = v17.amount,
                    price = v17.price,
                    currencyItemType = v17.currency
                } else nil
            end

            local t2 = {}
            local n2 = 0

            for v21, v22 in kitItems do
                local v23 = v16(v22, v21 - 1, kitItems)

                if v23 ~= nil then
                    n2 += 1
                    t2[n2] = v23
                end
            end

            kitItems = t2
        end

        if kitItems == nil then
            kitItems = {}
        end

        for _, v24 in getBedwarsShopOverrides() do
            if v24:getKit() == p1.SelectedKit then
                for _, v25 in v24:getOverride(Players.LocalPlayer, {}) do
                    ({})[1] = v25

                    local v26

                    for v27, v28 in kitItems do
                        local _ = v27 - 1

                        if v28.itemType == v25.itemType == true then
                            v26 = v28
                            break
                        end

                        v26 = nil
                    end

                    if not v25.disabled then
                        local amount = v25.amount

                        if amount == nil then
                            amount = if v26 ~= nil then v26.amount else v26
                        end

                        local price = v25.price

                        if price == nil then
                            price = if v26 ~= nil then v26.price else v26
                        end

                        local currency = v25.currency

                        if currency ~= nil then
                            v26 = currency
                        elseif v26 ~= nil then
                            v26 = v26.currencyItemType
                        end

                        if amount ~= 0 and amount == amount and amount and price ~= 0 and price == price and price and v26 then
                            local n3 = -1

                            for v29, v30 in kitItems do
                                local _ = v29 - 1

                                if v30.itemType == v25.itemType == true then
                                    n3 = v29 - 1
                                    break
                                end
                            end

                            local t3 = {
                                itemType = v25.itemType,
                                amount = amount,
                                price = price,
                                currencyItemType = v26
                            }

                            if n3 < 0 then
                                table.insert(kitItems, t3)
                            else
                                kitItems[n3 + 1] = t3
                            end
                        end
                    end
                end
            end
        end

        return kitItems
    end, { p1.SelectedKit })
    local v31 = useMemo(function() -- line: 225
        -- upvalues: p1 (copy), v4 (copy), AbilityMeta (copy)
        local v32 = v4.abilities or {}

        local function v33(p5) -- line: 227
            -- upvalues: p1 (copy), AbilityMeta (copy)
            local v34 = AbilityMeta[p5.abilityId]
            local triggerConfigOverride = p5.triggerConfigOverride

            if triggerConfigOverride ~= nil then
                triggerConfigOverride = triggerConfigOverride.abilityButton

                if triggerConfigOverride ~= nil then
                    triggerConfigOverride = triggerConfigOverride.icon
                end
            end

            if triggerConfigOverride == nil then
                local triggerConfig = v34.triggerConfig

                if triggerConfig ~= nil then
                    triggerConfig = triggerConfig.abilityButton

                    if triggerConfig ~= nil then
                        triggerConfig = triggerConfig.icon
                    end
                end

                triggerConfigOverride = triggerConfig
            end

            if triggerConfigOverride == "" or not triggerConfigOverride then
                warn("[Bryan] missing ability image for " .. p5.abilityId .. " | " .. p1.SelectedKit)

                return nil
            end

            local t4 = {}

            for v35, v36 in p5 do
                t4[v35] = v36
            end

            t4.image = triggerConfigOverride

            return t4
        end

        local t5 = {}
        local n4 = 0

        for v37, v38 in v32 do
            local v39 = v33(v38, v37 - 1, v32)

            if v39 ~= nil then
                n4 += 1
                t5[n4] = v39
            end
        end

        return t5
    end, { p1.SelectedKit })

    useEffect(function() -- line: 272
        -- upvalues: v3 (copy), v5 (copy), v15 (copy), v31 (copy)
        local v40 = v31[1]
        local v41 = v5[1]
        local v42 = v15[1]

        if v40 then
            v3({
                idType = "AbilityId",
                loadoutType = "Ability",
                id = v40.abilityId
            })
        elseif v41 then
            v3({
                idType = "ItemType",
                loadoutType = "Starter Item",
                id = v41.itemType
            })
        elseif v42 then
            v3({
                idType = "ItemType",
                loadoutType = "Shop Item",
                id = v42.itemType
            })
        end
    end, {})

    local t6 = {}

    for v43, v44 in p1 do
        t6[v43] = v44
    end

    t6.SelectedKit = nil

    local t7 = {}

    for v45, v46 in t6 do
        t7[v45] = v46
    end

    local v47

    if #v31 == 0 and #v5 == 0 and #v15 == 0 and v4.hpModifier == nil then
        v47 = src.createFragment({
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "Read description for more information.",
                TextTransparency = 0.5,
                Size = UDim2.fromScale(0.8, 0.5),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Bottom
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 32,
                    MinTextSize = 8
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.5,
                Size = UDim2.fromScale(0.2, 0.2),
                Image = BedwarsImageId.HELP_ICON_SOLID
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    else
        local t8 = {}
        local v48 = #t8
        local v49 = #v5 > 0 and src.createFragment({
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "STARTER ITEMS",
                TextTransparency = 0.25,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.075),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 32,
                    MinTextSize = 8
                })
            }),
            src.createElement(KitDetailsItemListContainer, {
                Size = UDim2.fromScale(1, 0.15),
                CalculateCellSize = function(p6, p7) -- CalculateCellSize | line: 359
                    return UDim2.fromOffset(p6.Y - p7, p6.Y - p7)
                end,
                SetItems = function(p8) -- SetItems | line: 362
                    -- upvalues: v2 (copy), v3 (copy), v5 (copy), ColorUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy), getItemMeta (copy), KitDetailsItemCard (copy)
                    local function v51(p9) -- line: 363
                        -- upvalues: p8 (copy), v2 (copy), v3 (copy), ColorUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy), getItemMeta (copy), KitDetailsItemCard (copy)
                        local v52 = v2

                        if v2 ~= nil then
                            v52 = v2.id
                        end

                        local v53 = v52 == p9.itemType

                        if v53 then
                            local v54 = v2

                            if v2 ~= nil then
                                v54 = v2.idType
                            end

                            v53 = v54 == "ItemType"
                        end

                        local v55 = getItemMeta(p9.itemType)

                        local function v56(p10) -- line: 378
                            -- upvalues: v3 (copy)
                            v3({
                                idType = "ItemType",
                                loadoutType = "Starter Item",
                                id = p10
                            })
                        end

                        local t10 = {
                            BackgroundTransparency = 0.5,
                            BorderSizePixel = 0,
                            Size = p8,
                            Id = p9.itemType,
                            BackgroundColor3 = ColorUtil.brighten(ColorUtil.BLACK, v53 and 0.25 or 0)
                        }
                        local image = v55.image

                        t10.Image = if image == nil then "" else image
                        t10.OnClick = v56
                        t10.OnHover = v56
                        t10.Selectable = true

                        local innateItem = p9.innateItem

                        if innateItem ~= nil then
                            innateItem = innateItem.amount
                        end

                        local v57 = innateItem ~= nil

                        if v57 then
                            local t11 = {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                Size = UDim2.fromScale(1, 0.3),
                                Position = UDim2.fromScale(0, 0),
                                AnchorPoint = Vector2.new(0, 0)
                            }
                            local innateItem = p9.innateItem

                            if innateItem ~= nil then
                                innateItem = innateItem.amount
                            end

                            t11.Text = "x" .. tostring(innateItem)
                            t11.TextColor3 = ColorUtil.WHITE
                            t11.TextStrokeColor3 = ColorUtil.BLACK
                            t11.TextStrokeTransparency = 0
                            t11.FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                            t11.TextXAlignment = Enum.TextXAlignment.Left
                            t11.TextYAlignment = Enum.TextYAlignment.Center
                            v57 = src.createElement("TextLabel", t11)
                        end

                        local t12 = {}
                        local v58 = #t12

                        if v57 then
                            t12[v58 + 1] = v57
                        end

                        local v59 = #t12
                        local loadoutinfo = p9.loadoutinfo

                        if loadoutinfo ~= nil then
                            loadoutinfo = loadoutinfo.reoccuringTimeSeconds
                        end

                        local v60 = loadoutinfo ~= nil

                        if v60 then
                            local t13 = {
                                Size = UDim2.fromScale(1, 0.3),
                                Position = UDim2.fromScale(1, 1),
                                AnchorPoint = Vector2.new(1, 1)
                            }
                            local t14 = {
                                src.createElement("UIListLayout", {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder
                                }),
                                src.createElement("ImageLabel", {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(0.2, 1),
                                    Image = BedwarsImageId.HUD_TIMER_ICON
                                }, {
                                    src.createElement("UIAspectRatioConstraint", {
                                        AspectRatio = 1
                                    })
                                })
                            }
                            local v61 = #t14
                            local t15 = {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                Size = UDim2.fromScale(0.8, 1)
                            }
                            local loadoutinfo = p9.loadoutinfo

                            if loadoutinfo ~= nil then
                                loadoutinfo = loadoutinfo.reoccuringTimeSeconds
                            end

                            t15.Text = tostring(loadoutinfo) .. " sec"
                            t15.TextColor3 = ColorUtil.WHITE
                            t15.TextStrokeColor3 = ColorUtil.BLACK
                            t15.TextStrokeTransparency = 0
                            t15.FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                            t15.TextXAlignment = Enum.TextXAlignment.Right
                            t15.TextYAlignment = Enum.TextYAlignment.Center
                            t14[v61 + 1] = src.createElement("TextLabel", t15)
                            v60 = src.createElement(Empty, t13, t14)
                        end

                        if v60 then
                            t12[v59 + 1] = v60
                        end

                        return src.createElement(KitDetailsItemCard, t10, t12)
                    end

                    local v62 = table.create(#v5)

                    for v63, v64 in v5 do
                        v62[v63] = v51(v64, v63 - 1, v5)
                    end

                    return v62
                end
            })
        })

        if v49 then
            t8[v48 + 1] = v49
        end

        local v65 = #t8
        local v66 = #v15 > 0 and src.createFragment({
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "SHOP ITEMS",
                TextTransparency = 0.25,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.075),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 32,
                    MinTextSize = 8
                })
            }),
            src.createElement(KitDetailsItemListContainer, {
                Size = UDim2.fromScale(1, 0.15),
                CalculateCellSize = function(p11, p12) -- CalculateCellSize | line: 519
                    return UDim2.fromOffset(p11.Y - p12, p11.Y - p12)
                end,
                SetItems = function(p13) -- SetItems | line: 522
                    -- upvalues: v2 (copy), v3 (copy), v15 (copy), ColorUtil (copy), Empty (copy), src (copy), getItemMeta (copy), KitDetailsItemCard (copy)
                    local function v68(p14) -- line: 523
                        -- upvalues: p13 (copy), v2 (copy), v3 (copy), ColorUtil (copy), Empty (copy), src (copy), getItemMeta (copy), KitDetailsItemCard (copy)
                        local v69 = v2

                        if v2 ~= nil then
                            v69 = v2.id
                        end

                        local v70 = v69 == p14.itemType

                        if v70 then
                            local v71 = v2

                            if v2 ~= nil then
                                v71 = v2.idType
                            end

                            v70 = v71 == "ItemType"
                        end

                        local v72 = getItemMeta(p14.itemType)

                        local function v73(p15) -- line: 538
                            -- upvalues: v3 (copy)
                            v3({
                                idType = "ItemType",
                                loadoutType = "Shop Item",
                                id = p15
                            })
                        end

                        local t17 = {
                            BackgroundTransparency = 0.5,
                            BorderSizePixel = 0,
                            Size = p13,
                            Id = p14.itemType,
                            BackgroundColor3 = ColorUtil.brighten(ColorUtil.BLACK, v70 and 0.25 or 0)
                        }
                        local image = v72.image

                        t17.Image = if image == nil then "" else image
                        t17.OnClick = v73
                        t17.OnHover = v73
                        t17.Selectable = true

                        local v74 = (if p14 == nil then p14 else p14.amount) ~= nil

                        if v74 then
                            local t18 = {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                Size = UDim2.fromScale(1, 0.3),
                                Position = UDim2.fromScale(0, 0),
                                AnchorPoint = Vector2.new(0, 0),
                                Text = "x" .. tostring(if p14 == nil then p14 else p14.amount),
                                TextColor3 = ColorUtil.WHITE,
                                TextStrokeColor3 = ColorUtil.BLACK
                            }

                            t18.TextStrokeTransparency = 0
                            t18.FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                            t18.TextXAlignment = Enum.TextXAlignment.Left
                            t18.TextYAlignment = Enum.TextYAlignment.Center
                            v74 = src.createElement("TextLabel", t18)
                        end

                        local t19 = {}
                        local v76 = #t19

                        if v74 then
                            t19[v76 + 1] = v74
                        end

                        t19[#t19 + 1] = src.createElement(Empty, {
                            Size = UDim2.fromScale(1, 0.3),
                            Position = UDim2.fromScale(1, 1),
                            AnchorPoint = Vector2.new(1, 1)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            src.createElement("ImageLabel", {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.4, 2),
                                Image = getItemMeta(p14.currencyItemType).image
                            }, {
                                src.createElement("UIAspectRatioConstraint", {
                                    AspectRatio = 1
                                })
                            }),
                            src.createElement("TextLabel", {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                TextStrokeTransparency = 0,
                                Size = UDim2.fromScale(0.8, 1),
                                Text = tostring(p14.price),
                                TextColor3 = ColorUtil.WHITE,
                                TextStrokeColor3 = ColorUtil.BLACK,
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Center
                            })
                        })

                        return src.createElement(KitDetailsItemCard, t17, t19)
                    end

                    local v80 = table.create(#v15)

                    for v81, v82 in v15 do
                        v80[v81] = v68(v82, v81 - 1, v15)
                    end

                    return v80
                end
            })
        })

        if v66 then
            t8[v65 + 1] = v66
        end

        local v83 = #t8
        local v84 = #v31 > 0 and src.createFragment({
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "ABILITIES",
                TextTransparency = 0.25,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.075),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 32,
                    MinTextSize = 8
                })
            }),
            src.createElement(KitDetailsItemListContainer, {
                Size = UDim2.fromScale(1, 0.15),
                CalculateCellSize = function(p16, p17) -- CalculateCellSize | line: 661
                    return UDim2.fromOffset(p16.Y - p17, p16.Y - p17)
                end,
                SetItems = function(p18) -- SetItems | line: 664
                    -- upvalues: v2 (copy), v3 (copy), v31 (copy), ColorUtil (copy), Empty (copy), src (copy), AbilityMeta (copy), BedwarsImageId (copy), KitDetailsItemCard (copy)
                    local function v86(p19) -- line: 665
                        -- upvalues: p18 (copy), v2 (copy), v3 (copy), ColorUtil (copy), Empty (copy), src (copy), AbilityMeta (copy), BedwarsImageId (copy), KitDetailsItemCard (copy)
                        local v87 = v2

                        if v2 ~= nil then
                            v87 = v2.id
                        end

                        local v88 = v87 == p19.abilityId

                        if v88 then
                            local v89 = v2

                            if v2 ~= nil then
                                v89 = v2.idType
                            end

                            v88 = v89 == "AbilityId"
                        end

                        local v90 = AbilityMeta[p19.abilityId]
                        local rechargeTimeSeconds = p19.rechargeTimeSeconds

                        if rechargeTimeSeconds == nil then
                            local cooldown = v90.cooldown

                            if cooldown ~= nil then
                                cooldown = cooldown.duration
                            end

                            rechargeTimeSeconds = cooldown
                        end

                        local function v91(p20) -- line: 689
                            -- upvalues: v3 (copy)
                            v3({
                                idType = "AbilityId",
                                loadoutType = "Ability",
                                id = p20
                            })
                        end

                        local t23 = {
                            BackgroundTransparency = 0.5,
                            BorderSizePixel = 0,
                            Selectable = true,
                            Size = p18,
                            Id = p19.abilityId,
                            BackgroundColor3 = ColorUtil.brighten(ColorUtil.BLACK, v88 and 0.25 or 0),
                            Image = p19.image,
                            OnClick = v91,
                            OnHover = v91
                        }
                        local t24 = {}
                        local v92 = #t24
                        local v93 = rechargeTimeSeconds ~= nil and src.createElement(Empty, {
                            Size = UDim2.fromScale(1, 0.3),
                            Position = UDim2.fromScale(1, 1),
                            AnchorPoint = Vector2.new(1, 1)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            src.createElement("ImageLabel", {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.2, 1),
                                Image = BedwarsImageId.HUD_TIMER_ICON
                            }, {
                                src.createElement("UIAspectRatioConstraint", {
                                    AspectRatio = 1
                                })
                            }),
                            src.createElement("TextLabel", {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                TextStrokeTransparency = 0,
                                Size = UDim2.fromScale(0.8, 1),
                                Text = tostring(rechargeTimeSeconds) .. " sec",
                                TextColor3 = ColorUtil.WHITE,
                                TextStrokeColor3 = ColorUtil.BLACK,
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                                TextXAlignment = Enum.TextXAlignment.Right,
                                TextYAlignment = Enum.TextYAlignment.Center
                            })
                        })

                        if v93 then
                            t24[v92 + 1] = v93
                        end

                        return src.createElement(KitDetailsItemCard, t23, t24)
                    end

                    local v94 = table.create(#v31)

                    for v95, v96 in v31 do
                        v94[v95] = v86(v96, v95 - 1, v31)
                    end

                    return v94
                end
            })
        })

        if v84 then
            t8[v83 + 1] = v84
        end

        local v97 = #t8
        local v98 = v2 ~= nil

        if v98 then
            local t25 = {
                Size = UDim2.fromScale(1, 0.325)
            }
            local t26 = {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 20)
                })
            }
            local v99 = #t26
            local t27 = {
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.15)
            }
            local idType = v2.idType
            local v100 = if idType == "ItemType" then getItemMeta(v2.id).displayName .. " <font color=\"" .. ColorUtil.richTextColor(ColorUtil.darken(ColorUtil.WHITE, 0.5)) .. "\">(" .. v2.loadoutType .. ")</font>" elseif idType == "AbilityId" then AbilityMeta[v2.id].actionBarName .. " <font color=\"" .. ColorUtil.richTextColor(ColorUtil.darken(ColorUtil.WHITE, 0.5)) .. "\">(" .. v2.loadoutType .. ")</font>" else nil

            t27.Text = if v100 == nil then "" else v100
            t27.TextColor3 = ColorUtil.WHITE
            t27.RichText = true
            t27.TextTransparency = 0.25
            t27.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            t27.TextXAlignment = Enum.TextXAlignment.Left
            t27.TextYAlignment = Enum.TextYAlignment.Top
            t26[v99 + 1] = src.createElement("TextLabel", t27, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24,
                    MinTextSize = 4
                })
            })

            local t28 = {
                BackgroundTransparency = 1,
                TextScaled = true,
                Size = UDim2.fromScale(1, 0.85)
            }
            local idType2 = v2.idType
            local v101 = if idType2 == "ItemType" then getItemMeta(v2.id).description elseif idType2 == "AbilityId" then AbilityMeta[v2.id].actionBarDescription else nil

            t28.Text = if v101 == nil then "" else v101
            t28.TextColor3 = ColorUtil.WHITE
            t28.TextTransparency = 0.5
            t28.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
            t28.TextXAlignment = Enum.TextXAlignment.Left
            t28.TextYAlignment = Enum.TextYAlignment.Top
            t26[v99 + 2] = src.createElement("TextLabel", t28, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24,
                    MinTextSize = 6
                })
            })
            v98 = src.createElement(Empty, t25, t26)
        end

        if v98 then
            t8[v97 + 1] = v98
        end

        local v102 = #t8
        local v103 = v4.hpModifier ~= nil and src.createFragment({
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "Stats",
                TextTransparency = 0.25,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.075),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 32,
                    MinTextSize = 8
                })
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextTransparency = 0.25,
                RichText = true,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.075),
                Text = "<b>Base Health:</b> " .. tostring(DEFAULT_ENTITY_MAX_HEALTH * v4.hpModifier),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto"),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24,
                    MinTextSize = 6
                })
            })
        })

        if v103 then
            t8[v102 + 1] = v103
        end

        v47 = src.createFragment(t8)
    end

    local t30 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 20),
            PaddingRight = UDim.new(0, 20),
            PaddingTop = UDim.new(0, 15),
            PaddingBottom = UDim.new(0, 15)
        })
    }

    t30[#t30 + 1] = v47

    return src.createElement("Frame", t7, t30)
end

return {
    KitDetailsKitLoadoutInfoCard = src2.new(src)(v1)
}
