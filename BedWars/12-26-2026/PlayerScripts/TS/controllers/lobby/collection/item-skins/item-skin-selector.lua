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

    local v8 = table.create(#v5)
    local v9

    for v10, v11 in v5 do
        v9 = v10 - 1
        v8[v10] = v11.skin
    end

    for _, v12 in v8 do
        t1[v12] = true
    end

    v5 = false

    for v13, v14 in p1.OwnedItemSkins do
        v9 = v13 - 1
        v9 = v14.metadata

        if v9.itemType == p1.BaseItemSkinType and not v9.kitSkinOnly then
            v5 = true
            break
        end

        v5 = false
    end

    local v15 = p1.IsRandomized and v5
    local all, all2 = useState("all")
    local v16, v17 = useState("")
    local v18, v19 = useState({})
    local v20, v21 = useState(if v15 then "random" else p1.EquippedItemSkinType)

    useEffect(function() -- line: 77
        -- upvalues: p1 (copy), v15 (copy), v21 (copy)
        v21(if v15 then "random" else p1.EquippedItemSkinType)
    end, {
        p1.BaseItemSkinType,
        v15,
        p1.EquippedItemSkinType
    })
    useEffect(function() -- line: 80
        -- upvalues: all2 (copy), v17 (copy), v19 (copy)
        all2("all")
        v17("")
        v19({})
    end, { p1.BaseItemSkinType })

    local v23 = getItemMeta(p1.BaseItemSkinType)
    local t2 = {}
    local t3 = {}
    local v24 = getItemSkinCatalogItemTypes(p1.BaseItemSkinType)

    local function v25(p4) -- line: 89
        -- upvalues: t3 (copy), getItemSkins (copy)
        local v26 = getItemSkins(p4)

        if v26 ~= nil then
            for v27, v28 in v26 do
                local _ = v27 - 1

                t3[v28] = true
            end
        end
    end

    for v29, v30 in v24 do
        v25(v30, v29 - 1, v24)
    end

    v25 = function(p5) -- line: 105
        -- upvalues: p1 (copy), t1 (copy), t2 (copy), resolveRewardAvailability (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy)
        local v31 = getItemSkinMeta(p5)
        local v32 = t1[p5] ~= nil
        local v33 = resolveRewardAvailability({
            itemSkin = p5
        })
        local t4 = {
            itemSkin = p5,
            displayName = getItemSkinDisplayName(p5),
            owned = v32,
            availability = v33.status,
            equippable = v31.itemType == p1.BaseItemSkinType and not v31.kitSkinOnly
        }
        local description, v34

        if v32 then
            v34 = true
        elseif v33.status == "unobtainable" then
            description = v33.description

            if description == nil then
                description = "This reward is no longer obtainable."
            end

            v34 = false
        else
            v34 = true
        end

        t4.availabilityDescription = if v34 then nil else description
        table.insert(t2, t4)
    end

    for v35 in t3 do
        v25(v35, v35, t3)
    end

    v25 = function(p6, p7) -- line: 136
        -- upvalues: getLockerCatalogAvailabilityOrder (copy)
        if p6.owned ~= p7.owned then
            return p6.owned
        end

        if p6.availability == p7.availability then
            return p6.displayName < p7.displayName
        end

        return getLockerCatalogAvailabilityOrder(p6.availability) < getLockerCatalogAvailabilityOrder(p7.availability)
    end

    table.sort(t2, v25)
    v25 = {
        {
            key = v23.displayName
        }
    }
    v24 = #v25

    local function v36(p8) -- line: 150
        return {
            key = p8.displayName
        }
    end

    local v38 = table.create(#t2)
    local v39

    for v40, v41 in t2 do
        v39 = v40 - 1
        v38[v40] = {
            key = v41.displayName
        }
    end

    table.move(v38, 1, #v38, v24 + 1, v25)

    if v5 then
        table.insert(v25, {
            key = "Random"
        })
    end

    v36 = function(p9) -- line: 176
        return not p9.owned
    end

    local t6 = {}
    local v37 = 0
    local v42

    for v43, v44 in t2 do
        v42 = v43 - 1

        if not v44.owned == true then
            v37 += 1
            t6[v37] = v44
        end
    end

    v37 = #t6

    local v45 = {}
    local n1 = 0

    for v46, v47 in t2 do
        local displayName = v46 - 1

        v42 = matchesLockerCatalogFilter(v47.owned, v47.availability, all)

        if v42 then
            displayName = v47.displayName
            v42 = v16 == "" or table.find(v18, displayName) ~= nil
        end

        if v42 == true then
            n1 += 1
            v45[n1] = v47
        end
    end

    local t7 = {}
    local v48 = false
    local v49 = false
    local v50 = false
    local v51 = false
    local v52 = false

    if all == "all" then
        v49 = true
    else
        v48 = true
    end

    if v48 then
        if all == "owned" then
            v49 = true
        else
            v52 = true
        end
    end

    v48 = false

    if v49 then
        if v5 then
            v48 = true
        else
            v52 = false
        end
    end

    v49 = false

    if v48 then
        if v16 == "" then
            v50 = true
        else
            v49 = true
        end
    end

    v48 = false

    local v53

    if v49 then
        v53 = false
        v48 = true
    end

    v49 = false

    if v50 then
        v53 = true
        v48 = true
    end

    v50 = false

    local v54

    if v48 then
        if v53 then
            v54 = v53
            v49 = true
        else
            v50 = true
        end
    end

    v48 = false

    if v50 then
        if table.find(v18, "Random") ~= nil then
            v48 = true
        else
            v51 = true
        end
    end

    if v48 then
        v54 = true
        v49 = true
    end

    if v51 then
        v54 = false
        v49 = true
    end

    v51 = false

    if v49 then
        if v54 then
            v51 = true
        else
            v52 = false
        end
    end

    local v55

    if v51 then
        v55 = {
            selection = "random",
            owned = true
        }
        v52 = false
        table.insert(t7, v55)
    end

    local v56

    if not v52 then
        v56 = v23.displayName

        if v16 == "" or table.find(v18, v56) ~= nil then
            v55 = {
                selection = nil,
                owned = true
            }
            table.insert(t7, v55)
        end
    end

    for v57, v58 in v45 do
        v42 = v57 - 1

        if v58.owned then
            v8 = {
                owned = true,
                selection = v58.itemSkin
            }
            table.insert(t7, v8)
        end
    end

    v36 = function(p10) -- line: 232
        return not p10.owned
    end

    local t8 = {}

    v56 = 0

    local v59

    for v60, v61 in v45 do
        v59 = v60 - 1

        if not v61.owned == true then
            v56 += 1
            t8[v56] = v61
        end
    end

    v56 = function(p11) -- line: 245
        return {
            owned = false,
            selection = p11.itemSkin,
            availabilityDescription = p11.availabilityDescription
        }
    end

    v55 = table.create(#t8)

    for v63, v64 in t8 do
        v59 = v63 - 1
        v55[v63] = {
            owned = false,
            selection = v64.itemSkin,
            availabilityDescription = v64.availabilityDescription
        }
    end

    v56 = function(p12) -- line: 259
        -- upvalues: p1 (copy), v15 (copy), all2 (copy), v16 (copy), v18 (copy), v21 (copy), t2 (copy), matchesLockerCatalogFilter (copy)
        all2(p12)

        if p12 == "all" or p12 == "owned" then
            v21(if v15 then "random" else p1.EquippedItemSkinType)

            return nil
        end

        local v66

        for v67, v68 in t2 do
            local _ = v67 - 1
            local v69 = matchesLockerCatalogFilter(v68.owned, v68.availability, p12)

            if v69 then
                local displayName = v68.displayName

                v69 = v16 == "" or table.find(v18, displayName) ~= nil
            end

            if v69 == true then
                v66 = v68
                break
            end

            v66 = nil
        end

        if v66 ~= nil then
            v21(v66.itemSkin)
        end
    end

    local v70 = v20 == "random"

    v45 = if v20 == nil or v20 == "random" then nil else v20

    local v71

    if v45 ~= nil then
        for v72, v73 in t2 do
            local _ = v72 - 1

            if v73.itemSkin == v45 == true then
                v71 = v73
                break
            end

            v71 = nil
        end
    end

    local v74 = if v45 == nil then nil else getItemSkinMeta(v45)
    local v75

    if v70 then
        v39 = "Random"
        v75 = BedwarsImageId.MULTIPLE_DICE_SOLID
    else
        v39 = if v45 ~= nil then getItemSkinDisplayName(v45) else v23.displayName
        v75 = if v74 ~= nil then v74.renderImage else v74

        if v75 == nil then
            v75 = v23.image
        end
    end

    v42 = v45 == nil or v70

    if not v42 then
        v5 = if v71 ~= nil then v71.owned else v71
        v42 = v5 == true
    end

    local v76, v77, v78

    if v42 then
        v78 = v45 == nil or v70

        if v78 then
            v77 = v78
        else
            v76 = if v71 ~= nil then v71.equippable else v71
            v77 = v76 == true
        end
    else
        v77 = v42
    end

    local v79 = if v70 then v15 else not v15 and p1.EquippedItemSkinType == v20

    v78 = function() -- line: 343
        -- upvalues: p1 (copy), v77 (ref), v70 (copy), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), LockerItemCategory (copy), GameSound (copy), v45 (ref)
        if not v77 then
            return nil
        end

        local t9 = {
            randomized = true,
            category = LockerItemCategory.ITEM_SKIN,
            itemType = p1.BaseItemSkinType
        }

        if DeviceUtil.isHoarceKat() then
            if v70 then
                ClientStore:dispatch({
                    type = "LockerSetRandomSelection",
                    selection = t9
                })
            else
                ClientStore:dispatch({
                    type = "LockerSetItemSkin",
                    itemType = p1.BaseItemSkinType,
                    itemSkin = v45
                })

                local t10 = {
                    type = "LockerSetRandomSelection"
                }
                local t11 = {}

                for v80, v81 in t9 do
                    t11[v80] = v81
                end

                t11.randomized = false
                t10.selection = t11
                ClientStore:dispatch(t10)
            end

            AudioManager:playAudio(GameSound.EQUIP_DEFAULT, {
                category = AudioCategory.COSMETICS
            })
        elseif if v70 then KnitClient.Controllers.LockerController:setRandomLockerSelection(t9) else KnitClient.Controllers.LockerController:setItemSkin(p1.BaseItemSkinType, v45) then
            AudioManager:playAudio(GameSound.EQUIP_DEFAULT, {
                category = AudioCategory.COSMETICS
            })
        end
    end

    v76 = t7[1]

    if v76 ~= nil then
        v76 = v76.selection
    end

    if v76 == nil then
        v76 = v55[1]

        if v76 ~= nil then
            v76 = v76.selection
        end
    end

    local v82 = if DeviceUtil.isSmallScreen() then 70 else 100
    local n2 = 0

    local function v83(p13, p14) -- line: 404
        -- upvalues: p1 (copy), v15 (copy), v20 (copy), v21 (copy), v76 (ref), n2 (ref), v82 (copy), src (copy), ItemSkinSelectorFrame (copy)
        local t12 = {}
        local n3 = 0
        local v84 = false

        while true do
            local v85 = n3

            if v84 then
                n3 += 3
                v85 = n3
            else
                v84 = true
            end

            if n3 < #p13 then
                local t13 = {}
                local n4 = 0

                for v86, v87 in p13 do
                    local v88 = v86 - 1

                    if (v85 <= v88 and v88 < v85 + 3) == true then
                        n4 += 1
                        t13[n4] = v87
                    end
                end

                local t14 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -4, 0, v82)
                }
                local v89 = n2

                n2 += 1
                t14.LayoutOrder = v89

                local function v90(p15, p16) -- line: 442
                    -- upvalues: p1 (copy), v15 (copy), v20 (copy), v21 (copy), v76 (ref), src (copy), ItemSkinSelectorFrame (copy)
                    return src.createFragment({
                        [p15.selection or "default"] = src.createElement(ItemSkinSelectorFrame, {
                            ItemSkinType = p15.selection,
                            BaseItemSkinType = p1.BaseItemSkinType,
                            SelectedItemSkin = v20,
                            SetSelectedItemSkin = v21,
                            EquipedItemSkin = p1.EquippedItemSkinType,
                            IsRandomized = v15,
                            IsOwned = p15.owned,
                            UnobtainableDescription = p15.availabilityDescription,
                            GamepadShouldAutoSelect = p15.selection == v76,
                            ImageButtonProps = {
                                Size = UDim2.new(0.32, 0, 1, 0),
                                LayoutOrder = p16
                            }
                        })
                    })
                end

                local v92 = table.create(#t13)

                for v93, v94 in t13 do
                    v92[v93] = v90(v94, v93 - 1, t13)
                end

                local t15 = {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Left",
                        VerticalAlignment = "Center",
                        Padding = UDim.new(0.01, 0)
                    })
                }
                local v95 = #t15

                for v96, v97 in v92 do
                    t15[v95 + v96] = v97
                end

                table.insert(t12, (src.createFragment({
                    [p14 .. "-" .. tostring(v85)] = src.createElement("Frame", t14, t15)
                })))
                n3 = v85
                continue
            end

            break
        end

        return t12
    end

    local t17 = {}
    local v99

    for v100, v101 in (v83(t7, "owned")) do
        v99 = v100 - 1
        table.insert(t17, v101)
        v99 = #t17
    end

    local v102

    if all == "all" and #t7 ~= 0 and #v55 ~= 0 then
        local t18 = {
            Text = "ITEMS TO BE UNLOCKED",
            Size = UDim2.new(1, -4, 0, 28)
        }
        local v103 = n2

        n2 += 1
        t18.LayoutOrder = v103
        v102 = src.createFragment({
            UnlockDivider = src.createElement(CatalogSectionDivider, t18)
        })
        table.insert(t17, v102)
    end

    local v104

    for v105, v106 in (v83(v55, "unowned")) do
        v104 = v105 - 1
        table.insert(t17, v106)
        v104 = #t17
    end

    v102 = if DeviceUtil.isSmallScreen() then LockerConstants.SEARCH_BAR_HEIGHT_SMALL else LockerConstants.SEARCH_BAR_HEIGHT
    v83 = v102 + 8
    v36 = {
        Size = UDim2.fromScale(1, 1)
    }

    local t19 = {}
    local v107 = #t19
    local t20 = {
        Size = UDim2.fromScale(0.3, 1)
    }
    local v108 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }

    v99 = #v108
    v99 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, v102)
    }

    local createElement

    v102 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(v37 > 0 and 0.65 or 1, 0, 1, 0)
        }, {
            src.createElement(AutoCompleteSearchbar, {
                MaxCharLength = 30,
                BarTransparency = 0.5,
                Size = UDim2.new(1, -2, 1, 0),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                Items = v25,
                InputText = v16,
                OnTextChange = function(p17, p18) -- OnTextChange | line: 561
                    -- upvalues: v17 (copy), v19 (copy)
                    v17(p17)
                    v19(p18)
                end,
                PlaceHolderText = "Search " .. tostring(#v25) .. " Item Skins",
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
    v25 = #v102
    v104 = v37 > 0 and src.createElement(LockerCatalogFilterDropdown, {
        LayoutOrder = 2,
        Filter = all,
        SetFilter = v56,
        Size = UDim2.fromScale(0.33, 1)
    })

    if v104 then
        v102[v25 + 1] = v104
    end

    v108.Controls = src.createElement(Empty, v99, v102)
    v108.List = src.createElement(AutoCanvasScrollingFrame, {
        LazyLoad = {
            LoadThresholdScale = 0.5,
            Items = t17,
            ResetKey = p1.BaseItemSkinType .. ":" .. all .. ":" .. v16
        },
        ScrollingFrameProps = {
            ScrollBarThickness = 4,
            ScrollBarImageTransparency = 0.3,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, -v83),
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
    t19.SkinListContainer = src.createElement(Empty, t20, v108)
    v104 = {
        Size = UDim2.fromScale(0.4, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    v99 = {
        TitleContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(0.8, 0.2),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            Title = src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                Text = v39,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.1),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        })
    }
    v108 = #v99

    if DeviceUtil.isHoarceKat() or v45 == nil then
        local t22 = {
            Image = if v75 == nil then BedwarsImageId.RANDOM_KIT_RENDER else v75,
            Size = UDim2.fromScale(0.7, 0.7),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = if v70 then Enum.ScaleType.Fit else Enum.ScaleType.Stretch,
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
            ItemSkin = v45
        })
    end

    v102 = {
        Size = UDim2.fromScale(1, 1)
    }

    local t23 = {}

    t23[#t23 + 1] = createElement
    v99.SelectedItemSkin = src.createElement(Empty, v102, t23)
    t19.DisplayContainer = src.createElement(Empty, v104, v99)

    local v111 = v107 + 1
    local v109 = src.createElement
    local createElement2 = {
        TextScaled = true
    }

    createElement2.Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.15 or 0.12)
    createElement2.Position = UDim2.fromScale(1, 0.9)
    createElement2.AnchorPoint = Vector2.new(1, 1)
    createElement2.OnClick = v78

    if v79 or not v77 then
        createElement2.BackgroundColor3 = Color3.fromRGB(96, 96, 96)
    else
        createElement2.BackgroundColor3 = ColorUtil.darken(Theme.mcGreen, 0.8)
    end

    if v42 then
        if v77 then
            if v79 then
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

    createElement2.Disabled = v79 or not v77
    t19[v111] = v109(ButtonComponent, createElement2, {
        src.createElement(Padding, {
            Padding = UDim.new(0.15, 0)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.375
        })
    })

    return src.createFragment({
        Container = src.createElement(Empty, v36, t19)
    })
end

local v112 = src2.new(src)(v4)

return {
    ItemSkinSelector = src3.connect(function(p19, p20) -- line: 696
        -- upvalues: getItemSkinMeta (copy), itemSkinBelongsToCatalog (copy)
        local t24 = {}

        for v113, v114 in p20 do
            t24[v113] = v114
        end

        local itemSkins = p19.Locker.itemSkins

        if itemSkins ~= nil then
            local t25 = {}
            local n5 = 0

            for v115, v116 in itemSkins do
                local _ = v115 - 1
                local v117 = getItemSkinMeta(v116)
                local t26 = if itemSkinBelongsToCatalog(p20.BaseItemSkinType, v117.itemType) then {
                    skin = v116,
                    metadata = v117
                } else nil

                if t26 ~= nil then
                    n5 += 1
                    t25[n5] = t26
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
    end)(v112)
}
