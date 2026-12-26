-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CalcTotalUIScale, ColorUtil, DeviceUtil = out.AudioCategory, out.CalcTotalUIScale, out.ColorUtil, out.DeviceUtil
local Empty, GetUIScaleAncestors, AudioManager = out.Empty, out.GetUIScaleAncestors, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local CatalogSectionDivider = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "catalog-section-divider").CatalogSectionDivider
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta")
local BundleMeta, isBundleAvailable = v2.BundleMeta, v2.isBundleAvailable
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta")
local BedwarsKitMeta, getBedwarsKitMeta = v3.BedwarsKitMeta, v3.getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v4 = RuntimeLib.import(script, script.Parent, "filters", "kit-shop-filters")
local KitShopFilters, OwnedFilter = v4.KitShopFilters, v4.OwnedFilter
local KitShopBundleCard = RuntimeLib.import(script, script.Parent, "shop-items", "lobby-kit-shop-bundle-card").KitShopBundleCard
local KitShopItemCard = RuntimeLib.import(script, script.Parent, "shop-items", "lobby-kit-shop-item-card").KitShopItemCard

local function v5(p1, p2) -- line: 39
    -- upvalues: Flamework (copy), AudioCategory (copy), CalcTotalUIScale (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), CatalogSectionDivider (copy), ClientStore (copy), BedwarsAppIds (copy), BattlePassUtils (copy), BundleMeta (copy), isBundleAvailable (copy), BundleType (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), default (copy), GameSound (copy), PlaceUtil (copy), KitShopFilters (copy), OwnedFilter (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
    local useState, useEffect, useValue, useMemo = p2.useState, p2.useEffect, p2.useValue, p2.useMemo

    if p1.SelectionMode == nil then
        p1.SelectionMode = "OPEN_DETAILS"
    end

    local v6, v7 = useState(p1.SelectedKit or p1.store.Bedwars.kit)
    local v8, v9 = useState(p1.store.Bedwars.kit)

    if p1.SelectionMode == "VIEW_ONLY" then
        v6 = p1.SelectedKit
    end

    if p1.SelectionMode == "VIEW_ONLY" then
        v8 = p1.SelectedKit
    end

    local v10, v11 = useState(Vector2.new(584, 443))
    local InitialState = p1.InitialState

    if InitialState ~= nil then
        InitialState = InitialState.KitClassFilter
    end

    if InitialState == nil then
        InitialState = ""
    end

    local v12, v13 = useState(InitialState)
    local InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.OwnedFilter
    end

    if InitialState2 == nil then
        InitialState2 = tostring(OwnedFilter.ALL)
    end

    local v14, v15 = useState(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.FavoritedToggle
    end

    if InitialState2 == nil then
        InitialState2 = false
    end

    local v16, v17 = useState(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.SearchText
    end

    if InitialState2 == nil then
        InitialState2 = ""
    end

    local v18, v19 = useState(InitialState2)
    local v20, v21 = useState({})
    local v22, v23 = useState({})
    local v24, v25 = useState({})

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.CanvasPositionY
    end

    local v26 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.KitClassFilter
    end

    local v27 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.OwnedFilter
    end

    local v28 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.FavoritedToggle
    end

    local v29 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.SearchText
    end

    local v30 = useValue(InitialState2)
    local v31, v32 = useState(false)
    local v33 = src.createRef()
    local v34 = src.createRef()
    local v35 = src.createRef()
    local v36 = src.createRef()
    local v38 = math.floor(v10.X * 0.17123287671232876)
    local v40 = math.floor(v10.X * 0.023809523809523808)
    local v39 = getBedwarsKitMeta(v8 or BedwarsKit.NONE)
    local equippedKitSkins

    if p1.SelectionMode ~= "VIEW_ONLY" then
        equippedKitSkins = p1.store.Bedwars.equippedKitSkins

        if equippedKitSkins ~= nil then
            equippedKitSkins = equippedKitSkins[v8 or BedwarsKit.NONE]
        end
    end

    local renderImage = if equippedKitSkins then BedwarsKitSkinMeta[equippedKitSkins].renderImage else v39.renderImage

    local function v41() -- line: 143
        -- upvalues: p1 (copy), v12 (copy), v14 (copy), v16 (copy), v20 (copy), v22 (copy), v24 (copy), DeviceUtil (copy), KnitClient (copy), getBedwarsKitMeta (copy), OwnedFilter (copy)
        local ownedKits = p1.store.Bedwars.ownedKits
        local v42 = if #v24 == 0 then v20 else v24
        local v43 = v42

        if v16 then
            v43 = {}

            local n1 = 0

            for v44, v45 in v42 do
                local _ = v44 - 1

                if not not (v45.bedwarsKit and p1.store.Bedwars.favoriteKits[v45.bedwarsKit] ~= nil) == true then
                    n1 += 1
                    v43[n1] = v45
                end
            end
        end

        if v12 ~= "" then
            local t1 = {}
            local n2 = 0

            for v46, v47 in v43 do
                local _ = v46 - 1

                if not not (v47.bedwarsKit and tostring(getBedwarsKitMeta(v47.bedwarsKit).kitClass) == v12) == true then
                    n2 += 1
                    t1[n2] = v47
                end
            end

            v43 = t1
        end

        if v14 ~= tostring(OwnedFilter.ALL) then
            local v49 = DeviceUtil.isHoarceKat()

            local function v50(p3) -- line: 192
                -- upvalues: ownedKits (copy), v49 (copy), v14 (copy), KnitClient (copy), OwnedFilter (copy)
                if not p3.bedwarsKit then
                    return false
                end

                if v14 == tostring(OwnedFilter.OWNED) then
                    if not v49 then
                        return (KnitClient.Controllers.UnlockController:isKitOwned(p3.bedwarsKit))
                    end

                    local bedwarsKit = p3.bedwarsKit

                    return table.find(ownedKits, bedwarsKit) ~= nil
                end

                if v14 == tostring(OwnedFilter.NOT_OWNED) then
                    if not v49 then
                        return not KnitClient.Controllers.UnlockController:isKitOwned(p3.bedwarsKit)
                    end

                    local bedwarsKit = p3.bedwarsKit

                    return table.find(ownedKits, bedwarsKit) == nil
                end

                if v14 == tostring(OwnedFilter.UNLOCKED) then
                    if v49 then
                        return false
                    end

                    return KnitClient.Controllers.UnlockController:isKitUnlocked(p3.bedwarsKit)
                end

                return false
            end

            local t2 = {}
            local n3 = 0

            for v51, v52 in v43 do
                if v50(v52, v51 - 1, v43) == true then
                    n3 += 1
                    t2[n3] = v52
                end
            end

            v43 = t2
        end

        if v43 == v22 then
            return v20
        end

        return v43
    end

    local function v53(p4, p5) -- line: 239
        -- upvalues: v20 (copy), v25 (copy), v41 (copy), BundleMeta (copy), getBedwarsKitMeta (copy)
        if p4 == "" then
            v25({})

            return (v41())
        end

        local t3 = {}

        local function v54(p6) -- line: 246
            -- upvalues: t3 (copy), v20 (copy), BundleMeta (copy), getBedwarsKitMeta (copy)
            local function v55(p7) -- line: 247
                -- upvalues: p6 (copy), BundleMeta (copy), getBedwarsKitMeta (copy)
                if p7.bedwarsKit then
                    return string.lower(getBedwarsKitMeta(p7.bedwarsKit).name) == string.lower(p6)
                end

                if p7.kitBundle then
                    local kitShopBundle = BundleMeta[p7.kitBundle].kitShopBundle

                    if kitShopBundle ~= nil then
                        kitShopBundle = string.lower(kitShopBundle.name)
                    end

                    return kitShopBundle == string.lower(p6)
                end
            end

            local v56

            for v57, v58 in v20 do
                if v55(v58, v57 - 1, v20) == true then
                    v56 = v58
                    break
                end
            end

            if v56 then
                table.insert(t3, v56)
            end
        end

        for v59, v60 in p5 do
            v54(v60, v59 - 1, p5)
        end

        v25(t3)

        return t3
    end

    local function v61(p8) -- line: 278
        -- upvalues: p1 (copy), v7 (copy), v9 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
        if p1.SelectionMode == "OPEN_DETAILS" then
            if DeviceUtil.isHoarceKat() then
                local SetSelectedKit = p1.SetSelectedKit

                if SetSelectedKit ~= nil then
                    SetSelectedKit(p8)
                end

                AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                    category = AudioCategory.UI
                })
                ClientStore:dispatch({
                    type = "SetBedwarsKit",
                    kit = p8
                })
                v7(p8)
                v9(p8)

                return nil
            end

            default.Client:Get("BedwarsActivateKit"):CallServerAsync({
                kit = p8
            }):andThen(function(p9) -- line: 306
                -- upvalues: p8 (copy), p1 (copy), v7 (copy), v9 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
                if not p9 then
                    return
                end

                local SetSelectedKit = p1.SetSelectedKit

                if SetSelectedKit ~= nil then
                    SetSelectedKit = SetSelectedKit(p8)
                end

                if SetSelectedKit == nil then
                    SetSelectedKit = true
                end

                AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                    category = AudioCategory.UI
                })

                if not SetSelectedKit then
                    return
                end

                ClientStore:dispatch({
                    type = "SetBedwarsKit",
                    kit = p8
                })
                v7(p8)
                v9(p8)
            end)
        elseif p1.SelectionMode == "SELECTION_ONLY" then
            local SetSelectedKit = p1.SetSelectedKit

            if SetSelectedKit ~= nil then
                SetSelectedKit = SetSelectedKit(p8)
            end

            if SetSelectedKit == nil or SetSelectedKit then
                v7(p8)
            end
        end
    end

    local v62 = v6

    local function v63(p10) -- line: 341
        -- upvalues: p1 (copy), v7 (copy), v22 (copy), v61 (copy), v62 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), BundleMeta (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
        local function v64(p11, p12) -- line: 342
            -- upvalues: p10 (copy), p1 (copy), v7 (copy), v61 (copy), v62 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), BundleMeta (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
            local ShouldFilter = p10.ShouldFilter

            if ShouldFilter ~= nil then
                ShouldFilter = ShouldFilter(p11)
            end

            if ShouldFilter then
                return nil
            end

            if p11.bedwarsKit then
                local bedwarsKit = p11.bedwarsKit

                if p1.CustomKitView and table.find(p1.CustomKitView, bedwarsKit) == nil then
                    return nil
                end

                local t4 = {
                    Kit = bedwarsKit,
                    Selected = v62 == bedwarsKit,
                    LayoutOrder = p12,
                    store = p1.store,
                    OnClick = function() -- OnClick | line: 360
                        -- upvalues: bedwarsKit (copy), p1 (copy), v7 (copy), Flamework (copy), BedwarsAppIds (copy)
                        local BannedKits = p1.BannedKits

                        if BannedKits ~= nil then
                            BannedKits = table.find(BannedKits, bedwarsKit) ~= nil
                        end

                        if BannedKits then
                            return nil
                        end

                        if p1.SelectionMode == "OPEN_DETAILS" then
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                                SelectedKit = bedwarsKit
                            })
                        end

                        if p1.SelectionMode ~= "OPEN_DETAILS" and p1.SelectionMode ~= "SELECTION_ONLY" then
                            return
                        end

                        local SetSelectedKit = p1.SetSelectedKit

                        if SetSelectedKit ~= nil then
                            SetSelectedKit = SetSelectedKit(bedwarsKit)
                        end

                        if SetSelectedKit == nil or SetSelectedKit then
                            v7(bedwarsKit)
                        end
                    end,
                    OnRightClick = function() -- OnRightClick | line: 388
                        -- upvalues: bedwarsKit (copy), v61 (copy)
                        v61(bedwarsKit)
                    end,
                    SelectionMode = p1.SelectionMode
                }
                local BannedKits = p1.BannedKits

                t4.Banned = if BannedKits ~= nil then table.find(BannedKits, bedwarsKit) ~= nil else BannedKits

                return src.createElement(KitShopItemCard, t4)
            end

            local kitBundle, storeUI

            if not p11.kitBundle or p1.SelectionMode == "VIEW_ONLY" then
                return
            else
                kitBundle = p11.kitBundle
                storeUI = BundleMeta[kitBundle].storeUI

                if storeUI ~= nil then
                    storeUI = storeUI.displayOrder
                end
            end

            if storeUI == nil then
                storeUI = 0
            end

            return src.createElement(KitShopBundleCard, {
                Selected = false,
                Bundle = kitBundle,
                LayoutOrder = if not (storeUI < 0) then p12 else storeUI,
                OnClick = function() -- OnClick | line: 414
                    -- upvalues: kitBundle (ref), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedBundle = kitBundle
                    })
                end,
                store = p1.store
            })
        end

        local t6 = {}
        local n4 = 0

        for v66, v67 in v22 do
            local v68 = v64(v67, v66 - 1, v22)

            if v68 ~= nil then
                n4 += 1
                t6[n4] = v68
            end
        end

        local t7 = {}
        local v69 = #t7

        for v70, v71 in t6 do
            t7[v69 + v70] = v71
        end

        return src.createFragment(t7)
    end

    local function v72() -- line: 443
        -- upvalues: p1 (copy), v21 (copy), v23 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), BattlePassUtils (copy), BundleMeta (copy), isBundleAvailable (copy), BundleType (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), PlaceUtil (copy)
        local ShopKits = BedwarsKitShop.ShopKits
        local v73

        if p1.ShowAllKits then
            v73 = BedwarsKitShop.ShopKits
        elseif DeviceUtil.isHoarceKat() then
            v73 = ShopKits
        else
            local CustomKitList = p1.CustomKitList

            if CustomKitList == nil then
                CustomKitList = PlaceUtil.isLobbyServer()
            end

            v73 = if CustomKitList then BedwarsKitShop.ShopKits else KnitClient.Controllers.UnlockController:getUnlockedShopKits()
        end

        local function v74(p13, p14) -- line: 456
            -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
            local function v75(p15) -- line: 458
                -- upvalues: getBedwarsKitMeta (copy)
                return not getBedwarsKitMeta(p15).hiddenInShop
            end

            local t8 = {}
            local n5 = 0

            for v76, v77 in p13 do
                local _ = v76 - 1

                if not getBedwarsKitMeta(v77).hiddenInShop == true then
                    n5 += 1
                    t8[n5] = v77
                end
            end

            local function v78(p16) -- line: 471
                -- upvalues: p14 (copy), p1 (copy), BedwarsKitShop (copy)
                local v79 = p14

                if p14 ~= nil then
                    v79 = p14.includeFavoriteKits
                end

                if v79 then
                    return true
                end

                local v80 = p14

                if p14 ~= nil then
                    v80 = p14.includeFreeKitsOfTheWeek
                end

                if v80 then
                    local FreeKitRotation = BedwarsKitShop.FreeKitRotation
                    local Bedwars = p1.store.Bedwars

                    if Bedwars ~= nil then
                        Bedwars = Bedwars.freeKitLevel
                    end

                    return (FreeKitRotation.kitAvailableThisWeek(p16, Bedwars))
                end

                local FreeKitRotation = BedwarsKitShop.FreeKitRotation
                local Bedwars = p1.store.Bedwars

                if Bedwars ~= nil then
                    Bedwars = Bedwars.freeKitLevel
                end

                return not FreeKitRotation.kitAvailableThisWeek(p16, Bedwars)
            end

            local t9 = {}
            local n6 = 0

            for v81, v82 in t8 do
                if v78(v82, v81 - 1, t8) == true then
                    n6 += 1
                    t9[n6] = v82
                end
            end

            local t10 = {}
            local n7 = 0

            for v83, v84 in t9 do
                local _ = v83 - 1

                if not not ((if p14 == nil then p14 else p14.includeFavoriteKits) or p1.store.Bedwars.favoriteKits[v84] == nil) == true then
                    n7 += 1
                    t10[n7] = v84
                end
            end

            local function v85(p17) -- line: 540
                -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                if not getBedwarsKitMeta(p17).hiddenInShopTillUnlocked then
                    return true
                end

                local v86 = not DeviceUtil.isHoarceKat() and not not KnitClient.Controllers.UnlockController.allKitsUnlocked
                local ownedKits = p1.store.Bedwars.ownedKits

                if table.find(ownedKits, p17) ~= nil then
                    v86 = true
                end

                local FreeKitRotation = BedwarsKitShop.FreeKitRotation
                local Bedwars = p1.store.Bedwars

                if Bedwars ~= nil then
                    Bedwars = Bedwars.freeKitLevel
                end

                if FreeKitRotation.kitAvailableThisWeek(p17, Bedwars) then
                    v86 = true
                end

                if p1.ShowAllKits then
                    v86 = true
                end

                return v86
            end

            local t11 = {}
            local n8 = 0

            for v87, v88 in t10 do
                if v85(v88, v87 - 1, t10) == true then
                    n8 += 1
                    t11[n8] = v88
                end
            end

            local function v89(p18) -- line: 580
                -- upvalues: p14 (copy), p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), BedwarsKitShop (copy)
                local v90 = BedwarsKitMeta[p18]

                if v90.battlepassSeason ~= nil then
                    local v91 = p14

                    if p14 ~= nil then
                        v91 = p14.includeBattlePassKits
                    end

                    if not v91 then
                        return false
                    end

                    if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p18, p1.store.Bedwars.freeKitLevel) then
                        return true
                    end
                end

                local v92 = p14

                if p14 ~= nil then
                    v92 = p14.includeFeaturedKits
                end

                return not (not v92 and v90.featured ~= nil)
            end

            local t12 = {}
            local n9 = 0

            for v93, v94 in t11 do
                if v89(v94, v93 - 1, t11) == true then
                    n9 += 1
                    t12[n9] = v94
                end
            end

            local function v95(p19, p20) -- line: 630
                -- upvalues: BedwarsKitMeta (copy)
                local v96 = BedwarsKitMeta[p19]
                local v97 = BedwarsKitMeta[p20]

                return v96.name < v97.name
            end

            table.sort(t12, v95)

            local function v98(p21) -- line: 636
                return {
                    bedwarsKit = p21
                }
            end

            local v100 = table.create(#t12)

            for v101, v102 in t12 do
                local _ = v101 - 1

                v100[v101] = {
                    bedwarsKit = v102
                }
            end

            return v100
        end

        local v103 = v74(v1.keys(p1.store.Bedwars.favoriteKits), {
            includeFreeKitsOfTheWeek = true,
            includeBattlePassKits = true,
            includeFeaturedKits = true,
            includeFavoriteKits = true
        })
        local v104 = v1.values(v73)

        local function v105(p22) -- line: 659
            -- upvalues: getBedwarsKitMeta (copy)
            if getBedwarsKitMeta(p22).freeKit then
                return {
                    bedwarsKit = p22
                }
            end
        end

        local t13 = {}
        local n10 = 0

        for v106, v107 in v104 do
            local _ = v106 - 1
            local t14 = if getBedwarsKitMeta(v107).freeKit then {
                bedwarsKit = v107
            } else nil

            if t14 ~= nil then
                n10 += 1
                t13[n10] = t14
            end
        end

        local v108 = v74(v1.values(v73), {
            includeFreeKitsOfTheWeek = true,
            includeBattlePassKits = true
        })
        local v109 = v1.values(v73)

        local function v110(p23) -- line: 686
            -- upvalues: getBedwarsKitMeta (copy)
            return getBedwarsKitMeta(p23).featured ~= nil
        end

        local t15 = {}
        local n11 = 0

        for v111, v112 in v109 do
            local _ = v111 - 1

            if getBedwarsKitMeta(v112).featured ~= nil == true then
                n11 += 1
                t15[n11] = v112
            end
        end

        local v113 = v74(t15, {
            includeFeaturedKits = true,
            includeBattlePassKits = true
        })
        local v114 = v74(v1.values(v73))
        local v115 = v1.values(v73)

        local function v116(p24) -- line: 707
            -- upvalues: BattlePassUtils (copy), getBedwarsKitMeta (copy)
            local battlepassSeason = getBedwarsKitMeta(p24).battlepassSeason

            if battlepassSeason and battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON then
                return p24
            end
        end

        local t16 = {}
        local n12 = 0

        for v117, v118 in v115 do
            local _ = v117 - 1
            local battlepassSeason = getBedwarsKitMeta(v118).battlepassSeason
            local v119 = if battlepassSeason and battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON then v118 else nil

            if v119 ~= nil then
                n12 += 1
                t16[n12] = v119
            end
        end

        local function v120(p25, p26) -- line: 724
            -- upvalues: getBedwarsKitMeta (copy)
            local v122 = tonumber(string.split(getBedwarsKitMeta(p25).battlepassSeason, "season")[2])
            local v123, v124

            if v122 == 0 then
                v124 = false
            elseif v122 == v122 and v122 then
                v123 = v122
                v124 = true
            else
                v124 = false
            end

            if not v124 then
                v123 = 0
            end

            local v126 = tonumber(string.split(getBedwarsKitMeta(p26).battlepassSeason, "season")[2])
            local v127, v128

            if v126 == 0 then
                v128 = false
            elseif v126 == v126 and v126 then
                v127 = v126
                v128 = true
            else
                v128 = false
            end

            if not v128 then
                v127 = 0
            end

            return v127 < v123
        end

        table.sort(t16, v120)

        local v129 = v74(t16, {
            includeBattlePassKits = true
        })
        local v130

        if PlaceUtil.isLobbyServer() then
            local v131 = v1.values(BundleType)

            local function v132(p27) -- line: 745
                -- upvalues: BundleMeta (copy), isBundleAvailable (copy)
                local v133 = BundleMeta[p27]

                if not v133.kitShopBundle or v133.kitShopBundle.disabled then
                    return false
                end

                local v134 = isBundleAvailable(v133)

                if v134 then
                    local rewards = v133.rewards

                    local function v135(p28) -- line: 753
                        return p28.kit ~= nil
                    end

                    v134 = false

                    for v136, v137 in rewards do
                        local _ = v136 - 1

                        if v137.kit ~= nil then
                            v134 = true
                            break
                        end

                        v134 = false
                    end
                end

                return v134
            end

            local t17 = {}
            local n13 = 0

            for v138, v139 in v131 do
                if v132(v139, v138 - 1, v131) == true then
                    n13 += 1
                    t17[n13] = v139
                end
            end

            local function v140(p29, p30) -- line: 779
                -- upvalues: BundleMeta (copy)
                local v141 = BundleMeta[p29]
                local v142 = BundleMeta[p30]
                local storeUI = v141.storeUI

                if storeUI ~= nil then
                    storeUI = storeUI.displayOrder
                end

                if storeUI == nil then
                    storeUI = 1000
                end

                local storeUI2 = v142.storeUI

                if storeUI2 ~= nil then
                    storeUI2 = storeUI2.displayOrder
                end

                if storeUI2 == nil then
                    storeUI2 = 1000
                end

                if storeUI == storeUI2 then
                    return v141.name < v142.name
                end

                return storeUI < storeUI2
            end

            table.sort(t17, v140)

            local function v143(p31) -- line: 806
                return {
                    kitBundle = p31
                }
            end

            v130 = table.create(#t17)

            for v145, v146 in t17 do
                local _ = v145 - 1

                v130[v145] = {
                    kitBundle = v146
                }
            end
        else
            v130 = {}
        end

        local t18 = {}
        local v147 = #t18
        local v148 = #v103

        table.move(v103, 1, v148, v147 + 1, t18)

        local v149 = v147 + v148
        local v150 = #v108

        table.move(v108, 1, v150, v149 + 1, t18)

        local v151 = v149 + v150
        local v152 = #v113

        table.move(v113, 1, v152, v151 + 1, t18)

        local v153 = v151 + v152
        local v154 = #v130

        table.move(v130, 1, v154, v153 + 1, t18)

        local v155 = v153 + v154
        local v156 = #v114

        table.move(v114, 1, v156, v155 + 1, t18)

        local v157 = v155 + v156

        table.move(v129, 1, #v129, v157 + 1, t18)
        v21(t18)

        local t19 = {}
        local v158 = #t19

        table.move(t18, 1, #t18, v158 + 1, t19)
        v23(t19)
    end

    local v159 = p1.store.Bedwars

    if v159 ~= nil then
        v159 = v159.ownedKits
    end

    useEffect(v72, {
        v16,
        v12,
        v14,
        v159,
        p1.ShowAllKits,
        v31
    })
    useEffect(function() -- line: 854
        -- upvalues: v20 (copy), v23 (copy), v41 (copy)
        if #v20 == 0 then
            return nil
        end

        v23((v41()))
    end, { v16, v12, v14, v31 })
    useEffect(function() -- line: 862
        -- upvalues: v26 (copy), v27 (copy), v28 (copy), v29 (copy), v30 (copy), ClientStore (copy)
        return function() -- line: 863
            -- upvalues: v26 (copy), v27 (copy), v28 (copy), v29 (copy), v30 (copy), ClientStore (copy)
            ClientStore:dispatch({
                type = "LobbySetKitShopFilters",
                kitShop = {
                    CanvasPositionY = v26.value,
                    FavoritedToggle = v29.value,
                    KitClassFilter = v27.value,
                    OwnedFilter = v28.value,
                    SearchText = v30.value
                }
            })
        end
    end, {})
    useEffect(function() -- line: 876
        -- upvalues: v12 (copy), v14 (copy), v16 (copy), v18 (copy), v27 (copy), v28 (copy), v29 (copy), v30 (copy)
        v29.value = v16
        v27.value = v12
        v28.value = v14
        v30.value = v18
    end, { v16, v12, v14, v18 })
    useEffect(function() -- line: 882
        -- upvalues: p1 (copy), v31 (copy), v32 (copy), v33 (copy)
        local v161 = v33:getValue()

        if not v161 then
            return nil
        end

        task.defer(function() -- line: 887
            -- upvalues: v161 (copy), p1 (copy), v31 (copy), v32 (copy)
            if v31 then
                return nil
            end

            v32(true)

            local X = v161.CanvasPosition.X
            local InitialState = p1.InitialState

            if InitialState ~= nil then
                InitialState = InitialState.CanvasPositionY
            end

            v161.CanvasPosition = Vector2.new(X, InitialState)
        end)
    end, { v31 })

    local v162 = {}

    for v163, v164 in p1 do
        v162[v163] = v164
    end

    v162.store = nil
    v162.ShowAllKits = nil
    v162.CustomKitList = nil
    v162.ExcludeNonShopKits = nil
    v162.ScrollingFrameProps = nil
    v162.SelectedKit = nil
    v162.SetSelectedKit = nil
    v162.SelectionMode = nil
    v162.BannedKits = nil
    v162.InitialState = nil
    v162.CustomKitView = nil

    v72 = function() -- line: 918
        -- upvalues: p1 (copy), v11 (copy), v26 (copy), v33 (copy), v34 (copy), v35 (copy), v36 (copy), v38 (copy), v40 (copy), v61 (copy), v63 (copy), v62 (copy), Flamework (copy), CalcTotalUIScale (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), KnitClient (copy), src (copy), CatalogSectionDivider (copy), ClientStore (copy), BedwarsAppIds (copy), BundleMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), KitShopItemCard (copy)
        local t20 = {
            [src.Ref] = v33,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(1, 0, 0, 0),
            AutomaticCanvasSize = "Y",
            ScrollingDirection = "Y",
            ScrollBarThickness = 6,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            [src.Change.CanvasPosition] = function(p32) -- line: 929
                -- upvalues: v26 (copy)
                v26.value = math.round(p32.CanvasPosition.Y / 100) * 100
            end,
            [src.Change.AbsoluteSize] = function(p33) -- line: 932
                -- upvalues: v11 (copy), v34 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
                local v166 = v34:getValue()

                if not v166 then
                    v11(p33.AbsoluteSize)

                    return
                end

                local v168 = CalcTotalUIScale((GetUIScaleAncestors(v166)))

                v11(p33.AbsoluteSize * (1 / v168))
            end,
            LayoutOrder = 2
        }
        local ScrollingFrameProps = p1.ScrollingFrameProps

        if ScrollingFrameProps then
            for v170, v171 in ScrollingFrameProps do
                t20[v170] = v171
            end
        end

        local t21 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 24)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 3),
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12)
            })
        }
        local v172 = #t21
        local t22 = {
            AutomaticSize = "Y",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0)
        }
        local t23 = {
            src.createElement("UIGridLayout", {
                CellSize = UDim2.fromOffset(v38, v38),
                CellPadding = UDim2.fromOffset(v40, v40),
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                FillDirectionMaxCells = 5,
                [src.Ref] = v35
            })
        }
        local v173 = #t23
        local v174 = not p1.ExcludeNonShopKits

        v174 = v174 and src.createElement(KitShopItemCard, {
            LayoutOrder = -3,
            Kit = BedwarsKit.NONE,
            Selected = v62 == BedwarsKit.NONE or v62 == nil,
            store = p1.store,
            OnClick = function() -- OnClick | line: 987
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy), BedwarsKit (copy)
                if p1.SelectionMode == "OPEN_DETAILS" then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedKit = BedwarsKit.NONE
                    })
                end

                if p1.SelectionMode == "OPEN_DETAILS" or p1.SelectionMode == "SELECTION_ONLY" then
                    local SetSelectedKit = p1.SetSelectedKit

                    if SetSelectedKit ~= nil then
                        SetSelectedKit(BedwarsKit.NONE)
                    end
                end
            end,
            OnRightClick = function() -- OnRightClick | line: 1000
                -- upvalues: v61 (copy), BedwarsKit (copy)
                v61(BedwarsKit.NONE)
            end,
            SelectionMode = p1.SelectionMode
        })

        if v174 then
            t23[v173 + 1] = v174
        end

        t23[#t23 + 1] = src.createElement(v63, {
            ShouldFilter = function(p34) -- ShouldFilter | line: 1010
                -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), BundleMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                if p1.SelectionMode ~= "OPEN_DETAILS" then
                    return false
                end

                if p34.bedwarsKit then
                    local v175

                    if DeviceUtil.isHoarceKat() then
                        v175 = p34.bedwarsKit == BedwarsKit.NONE or getBedwarsKitMeta(p34.bedwarsKit).freeKit or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p34.bedwarsKit, ClientStore:getState().Bedwars.freeKitLevel)

                        if not v175 then
                            local ownedKits = ClientStore:getState().Bedwars.ownedKits
                            local bedwarsKit = p34.bedwarsKit

                            v175 = table.find(ownedKits, bedwarsKit) ~= nil
                        end
                    else
                        v175 = KnitClient.Controllers.UnlockController:isKitUnlocked(p34.bedwarsKit)
                    end

                    return not v175
                end

                if not p34.kitBundle then
                    return false
                end

                local storeUI = BundleMeta[p34.kitBundle].storeUI

                if storeUI ~= nil then
                    storeUI = storeUI.displayOrder
                end

                if storeUI == nil then
                    storeUI = 0
                end

                return storeUI >= 0
            end
        })
        t21.UnlockedKits = src.createElement(Empty, t22, t23)

        local v176 = p1.SelectionMode == "OPEN_DETAILS" and src.createFragment({
            Divider = src.createElement(CatalogSectionDivider, {
                Text = "KITS TO BE UNLOCKED",
                LayoutOrder = 2,
                Size = UDim2.new(0.96, 0, 0, 24)
            })
        })

        if v176 then
            t21[v172 + 1] = v176
        end

        local v177 = #t21
        local v178 = p1.SelectionMode == "OPEN_DETAILS" and src.createFragment({
            NotUnlockedKits = src.createElement(Empty, {
                AutomaticSize = "Y",
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 0)
            }, {
                src.createElement("UIGridLayout", {
                    CellSize = UDim2.fromOffset(v38, v38),
                    CellPadding = UDim2.fromOffset(v40, v40),
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Top",
                    SortOrder = "LayoutOrder",
                    FillDirectionMaxCells = 5,
                    [src.Ref] = v36
                }),
                src.createElement(v63, {
                    ShouldFilter = function(p35) -- ShouldFilter | line: 1071
                        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), BundleMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                        if p1.SelectionMode ~= "OPEN_DETAILS" or not p35.bedwarsKit then
                            if not p35.kitBundle then
                                return false
                            end

                            local storeUI = BundleMeta[p35.kitBundle].storeUI

                            if storeUI ~= nil then
                                storeUI = storeUI.displayOrder
                            end

                            if storeUI == nil then
                                storeUI = 0
                            end

                            return storeUI < 0
                        end

                        if not DeviceUtil.isHoarceKat() then
                            return (KnitClient.Controllers.UnlockController:isKitUnlocked(p35.bedwarsKit))
                        end

                        local v179 = p35.bedwarsKit == BedwarsKit.NONE or getBedwarsKitMeta(p35.bedwarsKit).freeKit or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p35.bedwarsKit, ClientStore:getState().Bedwars.freeKitLevel)

                        if not v179 then
                            local ownedKits = ClientStore:getState().Bedwars.ownedKits
                            local bedwarsKit = p35.bedwarsKit

                            v179 = table.find(ownedKits, bedwarsKit) ~= nil
                        end

                        return v179
                    end
                })
            })
        })

        if v178 then
            t21[v177 + 1] = v178
        end

        return src.createFragment({
            LobbyKitShopItemList = src.createElement("ScrollingFrame", t20, t21)
        })
    end

    useEffect = p1.SelectionMode

    local v180 = p1.ExcludeNonShopKits
    local v181 = p1.store.Draft.sharedData

    if v181 ~= nil then
        v181 = v181.matchDraftPhase
    end

    local v182 = useMemo(v72, { v22, v24, useEffect, v180, v181, v6, v8, v10 })

    v181 = {}

    for v183, v184 in v162 do
        v181[v183] = v184
    end

    v181[src.Ref] = v34
    v181.AutoButtonColor = false
    v181.Selectable = false
    v181.BackgroundTransparency = 1
    v180 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    v162 = #v180
    v162 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.15)
    }
    v72 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    v10 = #v72
    v10 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.65, 1)
    }
    v6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("UIPadding", {
            PaddingBottom = UDim.new(0.05, 0)
        }),
        src.createElement(KitShopFilters, {
            Size = UDim2.fromScale(1, 0.6),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            SetKitClassFilter = function(p36) -- SetKitClassFilter | line: 1165
                -- upvalues: v13 (copy)
                return v13(p36)
            end,
            SetOwnedFilter = function(p37) -- SetOwnedFilter | line: 1168
                -- upvalues: v15 (copy)
                return v15(p37)
            end,
            SetFavoritedToggle = function(p38) -- SetFavoritedToggle | line: 1171
                -- upvalues: v17 (copy)
                return v17(p38)
            end,
            KitClassFilter = v12,
            OwnedFilter = v14,
            FavoritedToggle = v16
        })
    }
    useMemo = #v6
    useEffect = {
        BarTransparency = 0.5,
        Size = UDim2.fromScale(1, 0.4),
        BarColor = ColorUtil.BLACK,
        CornerRadius = UDim.new(0.1, 0)
    }

    local v185 = function(p39, p40) -- line: 1186
        -- upvalues: BundleMeta (copy), getBedwarsKitMeta (copy)
        if p40.bedwarsKit then
            table.insert(p39, {
                key = getBedwarsKitMeta(p40.bedwarsKit).name
            })
        elseif p40.kitBundle then
            local kitShopBundle = BundleMeta[p40.kitBundle].kitShopBundle

            if kitShopBundle then
                table.insert(p39, {
                    key = kitShopBundle.name
                })
            end
        end

        return p39
    end

    local v187 = {}

    for i = 1, #v20 do
        v187 = v185(v187, v20[i], i - 1, v20)
    end

    useEffect.Items = v187
    useEffect.InputText = v18

    useEffect.OnTextChange = function(p41, p42) -- line: 1214
        -- upvalues: v19 (copy), v23 (copy), v53 (copy)
        v19(p41)
        v23((v53(p41, p42)))
    end

    useEffect.PlaceHolderText = "Search Kit"
    v6[useMemo + 1] = src.createElement(AutoCompleteSearchbar, useEffect, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })
    v72.Filters = src.createElement(Empty, v10, v6)
    v72.EquippedKit = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.35, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("Frame", {
                BackgroundTransparency = 0.5,
                Size = UDim2.fromScale(1, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.1, 0),
                    PaddingBottom = UDim.new(0.1, 0),
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalFlex = "SpaceAround",
                    SortOrder = "LayoutOrder"
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    RichText = true,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.4),
                    Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.WHITE) .. "\" transparency=\"" .. tostring(0.5) .. "\">Equipped</font>",
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24,
                        MinTextSize = 6
                    })
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    RichText = true,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.5),
                    Text = "<b>" .. v39.name .. "</b>",
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 32,
                        MinTextSize = 8
                    })
                })
            })
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 1),
            ScaleType = Enum.ScaleType.Fit,
            Image = renderImage
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })
    v180.FiltersContainer = src.createElement(Empty, v162, v72)
    v180.KitListContainer = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.85)
    }, { v182 })

    return src.createElement("ImageButton", v181, v180)
end

return {
    KitShopItemList = src2.new(src)(v5)
}
