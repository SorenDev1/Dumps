-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, AutoCanvasScrollingFrame, ButtonComponent = out.AudioCategory, out.AudioManager, out.AutoCanvasScrollingFrame, out.ButtonComponent
local ColorUtil, DeviceUtil, Empty, Padding = out.ColorUtil, out.DeviceUtil, out.Empty, out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local resolveRewardAvailability = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "reward", "reward-availability").resolveRewardAvailability
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "ui", "locker-catalog-filter")
local LockerCatalogFilterDropdown, getLockerCatalogAvailabilityOrder, matchesLockerCatalogFilter = v1.LockerCatalogFilterDropdown, v1.getLockerCatalogAvailabilityOrder, v1.matchesLockerCatalogFilter
local LockerConstants = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "locker-constants").LockerConstants
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local CatalogSectionDivider = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "catalog-section-divider").CatalogSectionDivider
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinDisplayName, getItemSkinMeta, getItemSkins = v2.getItemSkinDisplayName, v2.getItemSkinMeta, v2.getItemSkins
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "skinnable-base-items")
local getItemSkinCatalogItemTypes, itemSkinBelongsToCatalog = v3.getItemSkinCatalogItemTypes, v3.itemSkinBelongsToCatalog
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ItemSkinSelectorFrame = RuntimeLib.import(script, script.Parent, "item-skin-selector-frame").ItemSkinSelectorFrame
local ItemSkinViewport = RuntimeLib.import(script, script.Parent, "item-skin-viewport").ItemSkinViewport

local function v4(p1, p2) -- line: 39
    -- upvalues: AudioCategory (copy), AudioManager (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), resolveRewardAvailability (copy), LockerCatalogFilterDropdown (copy), getLockerCatalogAvailabilityOrder (copy), matchesLockerCatalogFilter (copy), LockerConstants (copy), AutoCompleteSearchbar (copy), CatalogSectionDivider (copy), ClientStore (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), getItemSkins (copy), getItemSkinCatalogItemTypes (copy), BedwarsImageId (copy), getItemMeta (copy), LockerItemCategory (copy), GameSound (copy), Theme (copy), ItemSkinSelectorFrame (copy), ItemSkinViewport (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local t1 = {}
    local v5 = p1.OwnedItemSkins

    local function v6(p3) -- line: 44
        return p3.skin
    end

    local v7 = table.create(#v5)
    local v8

    for v9, v10 in v5 do
        v8 = v9 - 1
        v7[v9] = v10.skin
    end

    for _, v11 in v7 do
        t1[v11] = true
    end

    v5 = false

    for v12, v13 in p1.OwnedItemSkins do
        v8 = v12 - 1
        v8 = v13.metadata

        if v8.itemType == p1.BaseItemSkinType and not v8.kitSkinOnly then
            v5 = true
            break
        end

        v5 = false
    end

    local v14 = p1.IsRandomized and v5
    local all, all2 = useState("all")
    local v15, v16 = useState("")
    local v17, v18 = useState({})
    local v19, v20 = useState(if v14 then "random" else p1.EquippedItemSkinType)

    useEffect(function() -- line: 77
        -- upvalues: p1 (copy), v14 (copy), v20 (copy)
        v20(if v14 then "random" else p1.EquippedItemSkinType)
    end, {
        p1.BaseItemSkinType,
        v14,
        p1.EquippedItemSkinType
    })
    useEffect(function() -- line: 80
        -- upvalues: all2 (copy), v16 (copy), v18 (copy)
        all2("all")
        v16("")
        v18({})
    end, { p1.BaseItemSkinType })

    local v22 = getItemMeta(p1.BaseItemSkinType)
    local t2 = {}
    local t3 = {}
    local v23 = getItemSkinCatalogItemTypes(p1.BaseItemSkinType)

    local function v24(p4) -- line: 89
        -- upvalues: t3 (copy), getItemSkins (copy)
        local v25 = getItemSkins(p4)

        if v25 ~= nil then
            for v26, v27 in v25 do
                local _ = v26 - 1

                t3[v27] = true
            end
        end
    end

    for v28, v29 in v23 do
        v24(v29, v28 - 1, v23)
    end

    v24 = function(p5) -- line: 105
        -- upvalues: p1 (copy), t1 (copy), t2 (copy), resolveRewardAvailability (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy)
        local v30 = getItemSkinMeta(p5)
        local v31 = t1[p5] ~= nil
        local v32 = resolveRewardAvailability({
            itemSkin = p5
        })
        local t4 = {
            itemSkin = p5,
            displayName = getItemSkinDisplayName(p5),
            owned = v31,
            availability = v32.status,
            equippable = v30.itemType == p1.BaseItemSkinType and not v30.kitSkinOnly
        }
        local description, v33

        if v31 then
            v33 = true
        elseif v32.status == "unobtainable" then
            description = v32.description

            if description == nil then
                description = "This reward is no longer obtainable."
            end

            v33 = false
        else
            v33 = true
        end

        t4.availabilityDescription = if v33 then nil else description
        table.insert(t2, t4)
    end

    for v34 in t3 do
        v24(v34, v34, t3)
    end

    v24 = function(p6, p7) -- line: 136
        -- upvalues: getLockerCatalogAvailabilityOrder (copy)
        if p6.owned ~= p7.owned then
            return p6.owned
        end

        if p6.availability == p7.availability then
            return p6.displayName < p7.displayName
        end

        return getLockerCatalogAvailabilityOrder(p6.availability) < getLockerCatalogAvailabilityOrder(p7.availability)
    end

    table.sort(t2, v24)
    v24 = {
        {
            key = v22.displayName
        }
    }
    v23 = #v24

    local function v35(p8) -- line: 150
        return {
            key = p8.displayName
        }
    end

    local v36 = table.create(#t2)
    local v37

    for v38, v39 in t2 do
        v37 = v38 - 1
        v36[v38] = {
            key = v39.displayName
        }
    end

    table.move(v36, 1, #v36, v23 + 1, v24)

    if v5 then
        table.insert(v24, {
            key = "Random"
        })
    end

    v35 = function(p9) -- line: 176
        return not p9.owned
    end

    local t6 = {}
    local n1 = 0
    local v40

    for v41, v42 in t2 do
        v40 = v41 - 1

        if not v42.owned == true then
            n1 += 1
            t6[n1] = v42
        end
    end

    n1 = #t6

    local v43 = {}
    local n2 = 0

    for v44, v45 in t2 do
        local displayName = v44 - 1

        v40 = matchesLockerCatalogFilter(v45.owned, v45.availability, all)

        if v40 then
            displayName = v45.displayName
            v40 = v15 == "" or table.find(v17, displayName) ~= nil
        end

        if v40 == true then
            n2 += 1
            v43[n2] = v45
        end
    end

    local t7 = {}
    local v46 = false
    local v47 = false
    local v48 = false
    local v49 = false
    local v50 = false

    if all == "all" then
        v47 = true
    else
        v46 = true
    end

    if v46 then
        if all == "owned" then
            v47 = true
        else
            v50 = true
        end
    end

    v46 = false

    if v47 then
        if v5 then
            v46 = true
        else
            v50 = false
        end
    end

    v47 = false

    if v46 then
        if v15 == "" then
            v48 = true
        else
            v47 = true
        end
    end

    v46 = false

    local v51

    if v47 then
        v51 = false
        v46 = true
    end

    v47 = false

    if v48 then
        v51 = true
        v46 = true
    end

    v48 = false

    local v52

    if v46 then
        if v51 then
            v52 = v51
            v47 = true
        else
            v48 = true
        end
    end

    v46 = false

    if v48 then
        if table.find(v17, "Random") ~= nil then
            v46 = true
        else
            v49 = true
        end
    end

    if v46 then
        v52 = true
        v47 = true
    end

    if v49 then
        v52 = false
        v47 = true
    end

    v49 = false

    if v47 then
        if v52 then
            v49 = true
        else
            v50 = false
        end
    end

    local v53

    if v49 then
        v53 = {
            selection = "random",
            owned = true
        }
        v50 = false
        table.insert(t7, v53)
    end

    local v54

    if not v50 then
        v54 = v22.displayName

        if v15 == "" or table.find(v17, v54) ~= nil then
            v53 = {
                selection = nil,
                owned = true
            }
            table.insert(t7, v53)
        end
    end

    for v55, v56 in v43 do
        v40 = v55 - 1

        if v56.owned then
            v7 = {
                owned = true,
                selection = v56.itemSkin
            }
            table.insert(t7, v7)
        end
    end

    v35 = function(p10) -- line: 232
        return not p10.owned
    end

    local t8 = {}

    v54 = 0

    local v57

    for v58, v59 in v43 do
        v57 = v58 - 1

        if not v59.owned == true then
            v54 += 1
            t8[v54] = v59
        end
    end

    v54 = function(p11) -- line: 245
        return {
            owned = false,
            selection = p11.itemSkin,
            availabilityDescription = p11.availabilityDescription
        }
    end

    v53 = table.create(#t8)

    for v60, v61 in t8 do
        v57 = v60 - 1
        v53[v60] = {
            owned = false,
            selection = v61.itemSkin,
            availabilityDescription = v61.availabilityDescription
        }
    end

    v54 = function(p12) -- line: 259
        -- upvalues: p1 (copy), v14 (copy), all2 (copy), v15 (copy), v17 (copy), v20 (copy), t2 (copy), matchesLockerCatalogFilter (copy)
        all2(p12)

        if p12 == "all" or p12 == "owned" then
            v20(if v14 then "random" else p1.EquippedItemSkinType)

            return nil
        end

        local v63

        for v64, v65 in t2 do
            local _ = v64 - 1
            local v66 = matchesLockerCatalogFilter(v65.owned, v65.availability, p12)

            if v66 then
                local displayName = v65.displayName

                v66 = v15 == "" or table.find(v17, displayName) ~= nil
            end

            if v66 == true then
                v63 = v65
                break
            end

            v63 = nil
        end

        if v63 ~= nil then
            v20(v63.itemSkin)
        end
    end

    local v67 = v19 == "random"

    v43 = if v19 == nil or v19 == "random" then nil else v19

    local v68

    if v43 ~= nil then
        for v69, v70 in t2 do
            local _ = v69 - 1

            if v70.itemSkin == v43 == true then
                v68 = v70
                break
            end

            v68 = nil
        end
    end

    local v71 = if v43 == nil then nil else getItemSkinMeta(v43)
    local v72

    if v67 then
        v37 = "Random"
        v72 = BedwarsImageId.MULTIPLE_DICE_SOLID
    else
        v37 = if v43 ~= nil then getItemSkinDisplayName(v43) else v22.displayName
        v72 = if v71 ~= nil then v71.renderImage else v71

        if v72 == nil then
            v72 = v22.image
        end
    end

    v40 = v43 == nil or v67

    if not v40 then
        v5 = if v68 ~= nil then v68.owned else v68
        v40 = v5 == true
    end

    local v73, v74, v75

    if v40 then
        v75 = v43 == nil or v67

        if v75 then
            v74 = v75
        else
            v73 = if v68 ~= nil then v68.equippable else v68
            v74 = v73 == true
        end
    else
        v74 = v40
    end

    local v76 = if v67 then v14 else not v14 and p1.EquippedItemSkinType == v19

    v75 = function() -- line: 343
        -- upvalues: p1 (copy), v74 (ref), v67 (copy), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), LockerItemCategory (copy), GameSound (copy), v43 (ref)
        if not v74 then
            return nil
        end

        local t9 = {
            randomized = true,
            category = LockerItemCategory.ITEM_SKIN,
            itemType = p1.BaseItemSkinType
        }

        if DeviceUtil.isHoarceKat() then
            if v67 then
                ClientStore:dispatch({
                    type = "LockerSetRandomSelection",
                    selection = t9
                })
            else
                ClientStore:dispatch({
                    type = "LockerSetItemSkin",
                    itemType = p1.BaseItemSkinType,
                    itemSkin = v43
                })

                local t10 = {
                    type = "LockerSetRandomSelection"
                }
                local t11 = {}

                for v77, v78 in t9 do
                    t11[v77] = v78
                end

                t11.randomized = false
                t10.selection = t11
                ClientStore:dispatch(t10)
            end

            AudioManager:playAudio(GameSound.EQUIP_DEFAULT, {
                category = AudioCategory.COSMETICS
            })
        elseif if v67 then KnitClient.Controllers.LockerController:setRandomLockerSelection(t9) else KnitClient.Controllers.LockerController:setItemSkin(p1.BaseItemSkinType, v43) then
            AudioManager:playAudio(GameSound.EQUIP_DEFAULT, {
                category = AudioCategory.COSMETICS
            })
        end
    end

    v73 = t7[1]

    if v73 ~= nil then
        v73 = v73.selection
    end

    if v73 == nil then
        v73 = v53[1]

        if v73 ~= nil then
            v73 = v73.selection
        end
    end

    local v79 = if DeviceUtil.isSmallScreen() then 70 else 100
    local n3 = 0

    local function v80(p13, p14) -- line: 404
        -- upvalues: p1 (copy), v14 (copy), v19 (copy), v20 (copy), v73 (ref), n3 (ref), v79 (copy), src (copy), ItemSkinSelectorFrame (copy)
        local t12 = {}
        local n4 = 0
        local v81 = false

        while true do
            local v82 = n4

            if v81 then
                n4 += 3
                v82 = n4
            else
                v81 = true
            end

            if n4 < #p13 then
                local t13 = {}
                local n5 = 0

                for v83, v84 in p13 do
                    local v85 = v83 - 1

                    if (v82 <= v85 and v85 < v82 + 3) == true then
                        n5 += 1
                        t13[n5] = v84
                    end
                end

                local t14 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -4, 0, v79)
                }
                local v86 = n3

                n3 += 1
                t14.LayoutOrder = v86

                local function v87(p15, p16) -- line: 442
                    -- upvalues: p1 (copy), v14 (copy), v19 (copy), v20 (copy), v73 (ref), src (copy), ItemSkinSelectorFrame (copy)
                    return src.createFragment({
                        [p15.selection or "default"] = src.createElement(ItemSkinSelectorFrame, {
                            ItemSkinType = p15.selection,
                            BaseItemSkinType = p1.BaseItemSkinType,
                            SelectedItemSkin = v19,
                            SetSelectedItemSkin = v20,
                            EquipedItemSkin = p1.EquippedItemSkinType,
                            IsRandomized = v14,
                            IsOwned = p15.owned,
                            UnobtainableDescription = p15.availabilityDescription,
                            GamepadShouldAutoSelect = p15.selection == v73,
                            ImageButtonProps = {
                                Size = UDim2.new(0.32, 0, 1, 0),
                                LayoutOrder = p16
                            }
                        })
                    })
                end

                local v88 = table.create(#t13)

                for v89, v90 in t13 do
                    v88[v89] = v87(v90, v89 - 1, t13)
                end

                local t15 = {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Left",
                        VerticalAlignment = "Center",
                        Padding = UDim.new(0.01, 0)
                    })
                }
                local v91 = #t15

                for v92, v93 in v88 do
                    t15[v91 + v92] = v93
                end

                table.insert(t12, (src.createFragment({
                    [p14 .. "-" .. tostring(v82)] = src.createElement("Frame", t14, t15)
                })))
                n4 = v82
                continue
            end

            break
        end

        return t12
    end

    local t17 = {}
    local v95

    for v96, v97 in (v80(t7, "owned")) do
        v95 = v96 - 1
        table.insert(t17, v97)
        v95 = #t17
    end

    local v98

    if all == "all" and #t7 ~= 0 and #v53 ~= 0 then
        local t18 = {
            Text = "ITEMS TO BE UNLOCKED",
            Size = UDim2.new(1, -4, 0, 28)
        }
        local v99 = n3

        n3 += 1
        t18.LayoutOrder = v99
        v98 = src.createFragment({
            UnlockDivider = src.createElement(CatalogSectionDivider, t18)
        })
        table.insert(t17, v98)
    end

    local v100

    for v101, v102 in (v80(v53, "unowned")) do
        v100 = v101 - 1
        table.insert(t17, v102)
        v100 = #t17
    end

    v98 = if DeviceUtil.isSmallScreen() then LockerConstants.SEARCH_BAR_HEIGHT_SMALL else LockerConstants.SEARCH_BAR_HEIGHT
    v80 = v98 + 8
    v35 = {
        Size = UDim2.fromScale(1, 1)
    }

    local t19 = {}
    local v103 = #t19
    local t20 = {
        Size = UDim2.fromScale(0.3, 1)
    }
    local v104 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }

    v95 = #v104
    v95 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, v98)
    }

    local createElement

    v98 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(n1 > 0 and 0.65 or 1, 0, 1, 0)
        }, {
            src.createElement(AutoCompleteSearchbar, {
                MaxCharLength = 30,
                BarTransparency = 0.5,
                Size = UDim2.new(1, -2, 1, 0),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                Items = v24,
                InputText = v15,
                OnTextChange = function(p17, p18) -- OnTextChange | line: 561
                    -- upvalues: v16 (copy), v18 (copy)
                    v16(p17)
                    v18(p18)
                end,
                PlaceHolderText = "Search " .. tostring(#v24) .. " Item Skins",
                BarColor = ColorUtil.BLACK
            }, {
                src.createElement("UIStroke", {
                    Transparency = 0.5,
                    Thickness = 1,
                    Color = ColorUtil.WHITE
                })
            })
        })
    }
    v24 = #v98
    v100 = n1 > 0 and src.createElement(LockerCatalogFilterDropdown, {
        LayoutOrder = 2,
        Filter = all,
        SetFilter = v54,
        Size = UDim2.fromScale(0.33, 1)
    })

    if v100 then
        v98[v24 + 1] = v100
    end

    v104.Controls = src.createElement(Empty, v95, v98)
    v104.List = src.createElement(AutoCanvasScrollingFrame, {
        LazyLoad = {
            LoadThresholdScale = 0.5,
            Items = t17,
            ResetKey = p1.BaseItemSkinType .. ":" .. all .. ":" .. v15
        },
        ScrollingFrameProps = {
            ScrollBarThickness = 4,
            ScrollBarImageTransparency = 0.3,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, -v80),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarImageColor3 = ColorUtil.WHITE
        }
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    })
    t19.SkinListContainer = src.createElement(Empty, t20, v104)
    v100 = {
        Size = UDim2.fromScale(0.4, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    v95 = {
        TitleContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(0.8, 0.2),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            Title = src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                Text = v37,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.1),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        })
    }
    v104 = #v95

    if DeviceUtil.isHoarceKat() or v43 == nil then
        local t22 = {
            Image = if v72 == nil then BedwarsImageId.RANDOM_KIT_RENDER else v72,
            Size = UDim2.fromScale(0.7, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = if v67 then Enum.ScaleType.Fit else Enum.ScaleType.Stretch,
            BackgroundTransparency = 1
        }

        createElement = src.createFragment({
            DefaultSkin = src.createElement("ImageLabel", t22, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    else
        createElement = src.createElement(ItemSkinViewport, {
            ItemSkin = v43
        })
    end

    v98 = {
        Size = UDim2.fromScale(1, 1)
    }

    local t23 = {}

    t23[#t23 + 1] = createElement
    v95.SelectedItemSkin = src.createElement(Empty, v98, t23)
    t19.DisplayContainer = src.createElement(Empty, v100, v95)

    local v107 = v103 + 1
    local v105 = src.createElement
    local createElement2 = {
        TextScaled = true
    }

    createElement2.Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.15 or 0.12)
    createElement2.Position = UDim2.fromScale(1, 0.9)
    createElement2.AnchorPoint = Vector2.new(1, 1)
    createElement2.OnClick = v75

    if v76 or not v74 then
        createElement2.BackgroundColor3 = Color3.fromRGB(96, 96, 96)
    else
        createElement2.BackgroundColor3 = ColorUtil.darken(Theme.mcGreen, 0.8)
    end

    if v40 then
        if v74 then
            if v76 then
                createElement2.Text = "EQUIPPED"
            else
                createElement2.Text = "EQUIP"
            end
        else
            createElement2.Text = "PREVIEW ONLY"
        end
    else
        createElement2.Text = "NOT OWNED"
    end

    createElement2.Disabled = v76 or not v74
    t19[v107] = v105(ButtonComponent, createElement2, {
        src.createElement(Padding, {
            Padding = UDim.new(0.15, 0)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.375
        })
    })

    return src.createFragment({
        Container = src.createElement(Empty, v35, t19)
    })
end

local v108 = src2.new(src)(v4)

return {
    ItemSkinSelector = src3.connect(function(p19, p20) -- line: 696
        -- upvalues: getItemSkinMeta (copy), itemSkinBelongsToCatalog (copy)
        local t24 = {}

        for v109, v110 in p20 do
            t24[v109] = v110
        end

        local itemSkins = p19.Locker.itemSkins

        if itemSkins ~= nil then
            local t25 = {}
            local n6 = 0

            for v111, v112 in itemSkins do
                local _ = v111 - 1
                local v113 = getItemSkinMeta(v112)
                local t26 = if itemSkinBelongsToCatalog(p20.BaseItemSkinType, v113.itemType) then {
                    skin = v112,
                    metadata = v113
                } else nil

                if t26 ~= nil then
                    n6 += 1
                    t25[n6] = t26
                end
            end

            itemSkins = t25
        end

        t24.OwnedItemSkins = if itemSkins == nil then {} else itemSkins
        t24.EquippedItemSkinType = p19.Locker.selectedItemSkins[p20.BaseItemSkinType]

        local randomSelections = p19.Locker.randomSelections

        if randomSelections ~= nil then
            randomSelections = randomSelections.itemSkins

            if randomSelections ~= nil then
                randomSelections = randomSelections[p20.BaseItemSkinType] ~= nil
            end
        end

        t24.IsRandomized = randomSelections ~= nil and randomSelections

        return t24
    end)(v108)
}
