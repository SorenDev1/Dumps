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
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta")
local BedwarsKitMeta, getBedwarsKitMeta = v2.BedwarsKitMeta, v2.getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v3 = RuntimeLib.import(script, script.Parent, "filters", "kit-shop-filters")
local KitShopFilters, OwnedFilter = v3.KitShopFilters, v3.OwnedFilter
local KitShopBundleCard = RuntimeLib.import(script, script.Parent, "shop-items", "lobby-kit-shop-bundle-card").KitShopBundleCard
local KitShopItemCard = RuntimeLib.import(script, script.Parent, "shop-items", "lobby-kit-shop-item-card").KitShopItemCard

local function v4(p1, p2) -- line: 37
    -- upvalues: Flamework (copy), AudioCategory (copy), CalcTotalUIScale (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), CatalogSectionDivider (copy), ClientStore (copy), BedwarsAppIds (copy), BattlePassUtils (copy), BundleMeta (copy), BundleType (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), default (copy), GameSound (copy), PlaceUtil (copy), KitShopFilters (copy), OwnedFilter (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
    local useState, useEffect, useValue, useMemo = p2.useState, p2.useEffect, p2.useValue, p2.useMemo

    if p1.SelectionMode == nil then
        p1.SelectionMode = "OPEN_DETAILS"
    end

    local v5, v6 = useState(p1.SelectedKit or p1.store.Bedwars.kit)
    local v7, v8 = useState(p1.store.Bedwars.kit)

    if p1.SelectionMode == "VIEW_ONLY" then
        v5 = p1.SelectedKit
    end

    if p1.SelectionMode == "VIEW_ONLY" then
        v7 = p1.SelectedKit
    end

    local v9, v10 = useState(Vector2.new(584, 443))
    local InitialState = p1.InitialState

    if InitialState ~= nil then
        InitialState = InitialState.KitClassFilter
    end

    if InitialState == nil then
        InitialState = ""
    end

    local v11, v12 = useState(InitialState)
    local InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.OwnedFilter
    end

    if InitialState2 == nil then
        InitialState2 = tostring(OwnedFilter.ALL)
    end

    local v13, v14 = useState(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.FavoritedToggle
    end

    if InitialState2 == nil then
        InitialState2 = false
    end

    local v15, v16 = useState(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.SearchText
    end

    if InitialState2 == nil then
        InitialState2 = ""
    end

    local v17, v18 = useState(InitialState2)
    local v19, v20 = useState({})
    local v21, v22 = useState({})
    local v23, v24 = useState({})

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.CanvasPositionY
    end

    local v25 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.KitClassFilter
    end

    local v26 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.OwnedFilter
    end

    local v27 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.FavoritedToggle
    end

    local v28 = useValue(InitialState2)

    InitialState2 = p1.InitialState

    if InitialState2 ~= nil then
        InitialState2 = InitialState2.SearchText
    end

    local v29 = useValue(InitialState2)
    local v30, v31 = useState(false)
    local v32 = src.createRef()
    local v33 = src.createRef()
    local v34 = src.createRef()
    local v35 = src.createRef()
    local v37 = math.floor(v9.X * 0.17123287671232876)
    local v39 = math.floor(v9.X * 0.023809523809523808)
    local v38 = getBedwarsKitMeta(v7 or BedwarsKit.NONE)
    local equippedKitSkins

    if p1.SelectionMode ~= "VIEW_ONLY" then
        equippedKitSkins = p1.store.Bedwars.equippedKitSkins

        if equippedKitSkins ~= nil then
            equippedKitSkins = equippedKitSkins[v7 or BedwarsKit.NONE]
        end
    end

    local renderImage = if equippedKitSkins then BedwarsKitSkinMeta[equippedKitSkins].renderImage else v38.renderImage

    local function v40() -- line: 141
        -- upvalues: p1 (copy), v11 (copy), v13 (copy), v15 (copy), v19 (copy), v21 (copy), v23 (copy), DeviceUtil (copy), KnitClient (copy), getBedwarsKitMeta (copy), OwnedFilter (copy)
        local ownedKits = p1.store.Bedwars.ownedKits
        local v41 = if #v23 == 0 then v19 else v23
        local v42 = v41

        if v15 then
            v42 = {}

            local n1 = 0

            for v43, v44 in v41 do
                local _ = v43 - 1

                if not not (v44.bedwarsKit and p1.store.Bedwars.favoriteKits[v44.bedwarsKit] ~= nil) == true then
                    n1 += 1
                    v42[n1] = v44
                end
            end
        end

        if v11 ~= "" then
            local t1 = {}
            local n2 = 0

            for v45, v46 in v42 do
                local _ = v45 - 1

                if not not (v46.bedwarsKit and tostring(getBedwarsKitMeta(v46.bedwarsKit).kitClass) == v11) == true then
                    n2 += 1
                    t1[n2] = v46
                end
            end

            v42 = t1
        end

        if v13 ~= tostring(OwnedFilter.ALL) then
            local v48 = DeviceUtil.isHoarceKat()

            local function v49(p3) -- line: 190
                -- upvalues: ownedKits (copy), v48 (copy), v13 (copy), KnitClient (copy), OwnedFilter (copy)
                if not p3.bedwarsKit then
                    return false
                end

                if v13 == tostring(OwnedFilter.OWNED) then
                    if not v48 then
                        return (KnitClient.Controllers.UnlockController:isKitOwned(p3.bedwarsKit))
                    end

                    local bedwarsKit = p3.bedwarsKit

                    return table.find(ownedKits, bedwarsKit) ~= nil
                end

                if v13 == tostring(OwnedFilter.NOT_OWNED) then
                    if not v48 then
                        return not KnitClient.Controllers.UnlockController:isKitOwned(p3.bedwarsKit)
                    end

                    local bedwarsKit = p3.bedwarsKit

                    return table.find(ownedKits, bedwarsKit) == nil
                end

                if v13 == tostring(OwnedFilter.UNLOCKED) then
                    if v48 then
                        return false
                    end

                    return KnitClient.Controllers.UnlockController:isKitUnlocked(p3.bedwarsKit)
                end

                return false
            end

            local t2 = {}
            local n3 = 0

            for v50, v51 in v42 do
                if v49(v51, v50 - 1, v42) == true then
                    n3 += 1
                    t2[n3] = v51
                end
            end

            v42 = t2
        end

        if v42 == v21 then
            return v19
        end

        return v42
    end

    local function v52(p4, p5) -- line: 237
        -- upvalues: v19 (copy), v24 (copy), v40 (copy), BundleMeta (copy), getBedwarsKitMeta (copy)
        if p4 == "" then
            v24({})

            return (v40())
        end

        local t3 = {}

        local function v53(p6) -- line: 244
            -- upvalues: t3 (copy), v19 (copy), BundleMeta (copy), getBedwarsKitMeta (copy)
            local function v54(p7) -- line: 245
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

            local v55

            for v56, v57 in v19 do
                if v54(v57, v56 - 1, v19) == true then
                    v55 = v57
                    break
                end
            end

            if v55 then
                table.insert(t3, v55)
            end
        end

        for v58, v59 in p5 do
            v53(v59, v58 - 1, p5)
        end

        v24(t3)

        return t3
    end

    local function v60(p8) -- line: 276
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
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
                v6(p8)
                v8(p8)

                return nil
            end

            default.Client:Get("BedwarsActivateKit"):CallServerAsync({
                kit = p8
            }):andThen(function(p9) -- line: 304
                -- upvalues: p8 (copy), p1 (copy), v6 (copy), v8 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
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
                v6(p8)
                v8(p8)
            end)
        elseif p1.SelectionMode == "SELECTION_ONLY" then
            local SetSelectedKit = p1.SetSelectedKit

            if SetSelectedKit ~= nil then
                SetSelectedKit = SetSelectedKit(p8)
            end

            if SetSelectedKit == nil or SetSelectedKit then
                v6(p8)
            end
        end
    end

    local v61 = v5

    local function v62(p10) -- line: 339
        -- upvalues: p1 (copy), v6 (copy), v21 (copy), v60 (copy), v61 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
        local function v63(p11, p12) -- line: 340
            -- upvalues: p10 (copy), p1 (copy), v6 (copy), v60 (copy), v61 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), KitShopBundleCard (copy), KitShopItemCard (copy)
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
                    Selected = v61 == bedwarsKit,
                    LayoutOrder = p12,
                    store = p1.store,
                    OnClick = function() -- OnClick | line: 358
                        -- upvalues: bedwarsKit (copy), p1 (copy), v6 (copy), Flamework (copy), BedwarsAppIds (copy)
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
                            v6(bedwarsKit)
                        end
                    end,
                    OnRightClick = function() -- OnRightClick | line: 386
                        -- upvalues: bedwarsKit (copy), v60 (copy)
                        v60(bedwarsKit)
                    end,
                    SelectionMode = p1.SelectionMode
                }
                local BannedKits = p1.BannedKits

                t4.Banned = if BannedKits ~= nil then table.find(BannedKits, bedwarsKit) ~= nil else BannedKits

                return src.createElement(KitShopItemCard, t4)
            end

            if p11.kitBundle and p1.SelectionMode ~= "VIEW_ONLY" then
                local kitBundle = p11.kitBundle

                return src.createElement(KitShopBundleCard, {
                    Selected = false,
                    Bundle = kitBundle,
                    LayoutOrder = p12,
                    OnClick = function() -- OnClick | line: 403
                        -- upvalues: kitBundle (copy), Flamework (copy), BedwarsAppIds (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                            SelectedBundle = kitBundle
                        })
                    end,
                    store = p1.store
                })
            end
        end

        local t6 = {}
        local n4 = 0

        for v64, v65 in v21 do
            local v66 = v63(v65, v64 - 1, v21)

            if v66 ~= nil then
                n4 += 1
                t6[n4] = v66
            end
        end

        local t7 = {}
        local v67 = #t7

        for v68, v69 in t6 do
            t7[v67 + v68] = v69
        end

        return src.createFragment(t7)
    end

    local function v70() -- line: 432
        -- upvalues: p1 (copy), v20 (copy), v22 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), BattlePassUtils (copy), BundleMeta (copy), BundleType (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), PlaceUtil (copy)
        local ShopKits = BedwarsKitShop.ShopKits
        local v71

        if p1.ShowAllKits then
            v71 = BedwarsKitShop.ShopKits
        elseif DeviceUtil.isHoarceKat() then
            v71 = ShopKits
        else
            local CustomKitList = p1.CustomKitList

            if CustomKitList == nil then
                CustomKitList = PlaceUtil.isLobbyServer()
            end

            v71 = if CustomKitList then BedwarsKitShop.ShopKits else KnitClient.Controllers.UnlockController:getUnlockedShopKits()
        end

        local function v72(p13, p14) -- line: 445
            -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
            local function v73(p15) -- line: 447
                -- upvalues: getBedwarsKitMeta (copy)
                return not getBedwarsKitMeta(p15).hiddenInShop
            end

            local t8 = {}
            local n5 = 0

            for v74, v75 in p13 do
                local _ = v74 - 1

                if not getBedwarsKitMeta(v75).hiddenInShop == true then
                    n5 += 1
                    t8[n5] = v75
                end
            end

            local function v76(p16) -- line: 460
                -- upvalues: p14 (copy), p1 (copy), BedwarsKitShop (copy)
                local v77 = p14

                if p14 ~= nil then
                    v77 = p14.includeFavoriteKits
                end

                if v77 then
                    return true
                end

                local v78 = p14

                if p14 ~= nil then
                    v78 = p14.includeFreeKitsOfTheWeek
                end

                if v78 then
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

            for v79, v80 in t8 do
                if v76(v80, v79 - 1, t8) == true then
                    n6 += 1
                    t9[n6] = v80
                end
            end

            local t10 = {}
            local n7 = 0

            for v81, v82 in t9 do
                local _ = v81 - 1

                if not not ((if p14 == nil then p14 else p14.includeFavoriteKits) or p1.store.Bedwars.favoriteKits[v82] == nil) == true then
                    n7 += 1
                    t10[n7] = v82
                end
            end

            local function v83(p17) -- line: 529
                -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                if not getBedwarsKitMeta(p17).hiddenInShopTillUnlocked then
                    return true
                end

                local v84 = not DeviceUtil.isHoarceKat() and not not KnitClient.Controllers.UnlockController.allKitsUnlocked
                local ownedKits = p1.store.Bedwars.ownedKits

                if table.find(ownedKits, p17) ~= nil then
                    v84 = true
                end

                local FreeKitRotation = BedwarsKitShop.FreeKitRotation
                local Bedwars = p1.store.Bedwars

                if Bedwars ~= nil then
                    Bedwars = Bedwars.freeKitLevel
                end

                if FreeKitRotation.kitAvailableThisWeek(p17, Bedwars) then
                    v84 = true
                end

                if p1.ShowAllKits then
                    v84 = true
                end

                return v84
            end

            local t11 = {}
            local n8 = 0

            for v85, v86 in t10 do
                if v83(v86, v85 - 1, t10) == true then
                    n8 += 1
                    t11[n8] = v86
                end
            end

            local function v87(p18) -- line: 569
                -- upvalues: p14 (copy), p1 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitMeta (copy), BedwarsKitShop (copy)
                local v88 = BedwarsKitMeta[p18]

                if v88.battlepassSeason ~= nil then
                    local v89 = p14

                    if p14 ~= nil then
                        v89 = p14.includeBattlePassKits
                    end

                    if not v89 then
                        return false
                    end

                    if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p18, p1.store.Bedwars.freeKitLevel) then
                        return true
                    end
                end

                local v90 = p14

                if p14 ~= nil then
                    v90 = p14.includeFeaturedKits
                end

                return not (not v90 and v88.featured ~= nil)
            end

            local t12 = {}
            local n9 = 0

            for v91, v92 in t11 do
                if v87(v92, v91 - 1, t11) == true then
                    n9 += 1
                    t12[n9] = v92
                end
            end

            local function v93(p19, p20) -- line: 619
                -- upvalues: BedwarsKitMeta (copy)
                local v94 = BedwarsKitMeta[p19]
                local v95 = BedwarsKitMeta[p20]

                return v94.name < v95.name
            end

            table.sort(t12, v93)

            local function v96(p21) -- line: 625
                return {
                    bedwarsKit = p21
                }
            end

            local v97 = table.create(#t12)

            for v98, v99 in t12 do
                local _ = v98 - 1

                v97[v98] = {
                    bedwarsKit = v99
                }
            end

            return v97
        end

        local v100 = v72(v1.keys(p1.store.Bedwars.favoriteKits), {
            includeFreeKitsOfTheWeek = true,
            includeBattlePassKits = true,
            includeFeaturedKits = true,
            includeFavoriteKits = true
        })
        local v101 = v1.values(v71)

        local function v102(p22) -- line: 648
            -- upvalues: getBedwarsKitMeta (copy)
            if getBedwarsKitMeta(p22).freeKit then
                return {
                    bedwarsKit = p22
                }
            end
        end

        local t13 = {}
        local n10 = 0

        for v103, v104 in v101 do
            local _ = v103 - 1
            local t14 = if getBedwarsKitMeta(v104).freeKit then {
                bedwarsKit = v104
            } else nil

            if t14 ~= nil then
                n10 += 1
                t13[n10] = t14
            end
        end

        local v105 = v72(v1.values(v71), {
            includeFreeKitsOfTheWeek = true,
            includeBattlePassKits = true
        })
        local v106 = v1.values(v71)

        local function v107(p23) -- line: 675
            -- upvalues: getBedwarsKitMeta (copy)
            return getBedwarsKitMeta(p23).featured ~= nil
        end

        local t15 = {}
        local n11 = 0

        for v108, v109 in v106 do
            local _ = v108 - 1

            if getBedwarsKitMeta(v109).featured ~= nil == true then
                n11 += 1
                t15[n11] = v109
            end
        end

        local v110 = v72(t15, {
            includeFeaturedKits = true,
            includeBattlePassKits = true
        })
        local v111 = v72(v1.values(v71))
        local v112 = v1.values(v71)

        local function v113(p24) -- line: 696
            -- upvalues: BattlePassUtils (copy), getBedwarsKitMeta (copy)
            local battlepassSeason = getBedwarsKitMeta(p24).battlepassSeason

            if battlepassSeason and battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON then
                return p24
            end
        end

        local t16 = {}
        local n12 = 0

        for v114, v115 in v112 do
            local _ = v114 - 1
            local battlepassSeason = getBedwarsKitMeta(v115).battlepassSeason
            local v116 = if battlepassSeason and battlepassSeason ~= BattlePassUtils.BATTLE_PASS_SEASON then v115 else nil

            if v116 ~= nil then
                n12 += 1
                t16[n12] = v116
            end
        end

        local function v117(p25, p26) -- line: 713
            -- upvalues: getBedwarsKitMeta (copy)
            local v119 = tonumber(string.split(getBedwarsKitMeta(p25).battlepassSeason, "season")[2])
            local v120, v121

            if v119 == 0 then
                v121 = false
            elseif v119 == v119 and v119 then
                v120 = v119
                v121 = true
            else
                v121 = false
            end

            if not v121 then
                v120 = 0
            end

            local v123 = tonumber(string.split(getBedwarsKitMeta(p26).battlepassSeason, "season")[2])
            local v124, v125

            if v123 == 0 then
                v125 = false
            elseif v123 == v123 and v123 then
                v124 = v123
                v125 = true
            else
                v125 = false
            end

            if not v125 then
                v124 = 0
            end

            return v124 < v120
        end

        table.sort(t16, v117)

        local v126 = v72(t16, {
            includeBattlePassKits = true
        })
        local v127

        if PlaceUtil.isLobbyServer() then
            local v128 = v1.values(BundleType)

            local function v129(p27) -- line: 734
                -- upvalues: BundleMeta (copy)
                local v130 = BundleMeta[p27]
                local v131 = v130.kitShopBundle ~= nil

                if v131 then
                    local rewards = v130.rewards

                    local function v132(p28) -- line: 740
                        return p28.kit ~= nil
                    end

                    v131 = false

                    for v133, v134 in rewards do
                        local _ = v133 - 1

                        if v134.kit ~= nil then
                            v131 = true
                            break
                        end

                        v131 = false
                    end
                end

                if not v131 then
                    return false
                end

                local kitShopBundle = v130.kitShopBundle

                if kitShopBundle ~= nil then
                    kitShopBundle = kitShopBundle.disabled
                end

                return not kitShopBundle
            end

            local t17 = {}
            local n13 = 0

            for v135, v136 in v128 do
                if v129(v136, v135 - 1, v128) == true then
                    n13 += 1
                    t17[n13] = v136
                end
            end

            local function v137(p29, p30) -- line: 781
                -- upvalues: BundleMeta (copy)
                local v138 = BundleMeta[p29]
                local v139 = BundleMeta[p30]

                return v138.name < v139.name
            end

            table.sort(t17, v137)

            local function v140(p31) -- line: 787
                return {
                    kitBundle = p31
                }
            end

            v127 = table.create(#t17)

            for v141, v142 in t17 do
                local _ = v141 - 1

                v127[v141] = {
                    kitBundle = v142
                }
            end
        else
            v127 = {}
        end

        local t18 = {}
        local v143 = #t18
        local v144 = #v100

        table.move(v100, 1, v144, v143 + 1, t18)

        local v145 = v143 + v144
        local v146 = #v105

        table.move(v105, 1, v146, v145 + 1, t18)

        local v147 = v145 + v146
        local v148 = #v110

        table.move(v110, 1, v148, v147 + 1, t18)

        local v149 = v147 + v148
        local v150 = #v127

        table.move(v127, 1, v150, v149 + 1, t18)

        local v151 = v149 + v150
        local v152 = #v111

        table.move(v111, 1, v152, v151 + 1, t18)

        local v153 = v151 + v152

        table.move(v126, 1, #v126, v153 + 1, t18)
        v20(t18)

        local t19 = {}
        local v154 = #t19

        table.move(t18, 1, #t18, v154 + 1, t19)
        v22(t19)
    end

    local v155 = p1.store.Bedwars

    if v155 ~= nil then
        v155 = v155.ownedKits
    end

    useEffect(v70, {
        v15,
        v11,
        v13,
        v155,
        p1.ShowAllKits,
        v30
    })
    useEffect(function() -- line: 835
        -- upvalues: v19 (copy), v22 (copy), v40 (copy)
        if #v19 == 0 then
            return nil
        end

        v22((v40()))
    end, { v15, v11, v13, v30 })
    useEffect(function() -- line: 843
        -- upvalues: v25 (copy), v26 (copy), v27 (copy), v28 (copy), v29 (copy), ClientStore (copy)
        return function() -- line: 844
            -- upvalues: v25 (copy), v26 (copy), v27 (copy), v28 (copy), v29 (copy), ClientStore (copy)
            ClientStore:dispatch({
                type = "LobbySetKitShopFilters",
                kitShop = {
                    CanvasPositionY = v25.value,
                    FavoritedToggle = v28.value,
                    KitClassFilter = v26.value,
                    OwnedFilter = v27.value,
                    SearchText = v29.value
                }
            })
        end
    end, {})
    useEffect(function() -- line: 857
        -- upvalues: v11 (copy), v13 (copy), v15 (copy), v17 (copy), v26 (copy), v27 (copy), v28 (copy), v29 (copy)
        v28.value = v15
        v26.value = v11
        v27.value = v13
        v29.value = v17
    end, { v15, v11, v13, v17 })
    useEffect(function() -- line: 863
        -- upvalues: p1 (copy), v30 (copy), v31 (copy), v32 (copy)
        local v157 = v32:getValue()

        if not v157 then
            return nil
        end

        task.defer(function() -- line: 868
            -- upvalues: v157 (copy), p1 (copy), v30 (copy), v31 (copy)
            if v30 then
                return nil
            end

            v31(true)

            local X = v157.CanvasPosition.X
            local InitialState = p1.InitialState

            if InitialState ~= nil then
                InitialState = InitialState.CanvasPositionY
            end

            v157.CanvasPosition = Vector2.new(X, InitialState)
        end)
    end, { v30 })

    local v158 = {}

    for v159, v160 in p1 do
        v158[v159] = v160
    end

    v158.store = nil
    v158.ShowAllKits = nil
    v158.CustomKitList = nil
    v158.ExcludeNonShopKits = nil
    v158.ScrollingFrameProps = nil
    v158.SelectedKit = nil
    v158.SetSelectedKit = nil
    v158.SelectionMode = nil
    v158.BannedKits = nil
    v158.InitialState = nil
    v158.CustomKitView = nil

    v70 = function() -- line: 899
        -- upvalues: p1 (copy), v10 (copy), v25 (copy), v32 (copy), v33 (copy), v34 (copy), v35 (copy), v37 (copy), v39 (copy), v60 (copy), v62 (copy), v61 (copy), Flamework (copy), CalcTotalUIScale (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), KnitClient (copy), src (copy), CatalogSectionDivider (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), KitShopItemCard (copy)
        local t20 = {
            [src.Ref] = v32,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(1, 0, 0, 0),
            AutomaticCanvasSize = "Y",
            ScrollingDirection = "Y",
            ScrollBarThickness = 6,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            [src.Change.CanvasPosition] = function(p32) -- line: 910
                -- upvalues: v25 (copy)
                v25.value = math.round(p32.CanvasPosition.Y / 100) * 100
            end,
            [src.Change.AbsoluteSize] = function(p33) -- line: 913
                -- upvalues: v10 (copy), v33 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
                local v162 = v33:getValue()

                if not v162 then
                    v10(p33.AbsoluteSize)

                    return
                end

                local v164 = CalcTotalUIScale((GetUIScaleAncestors(v162)))

                v10(p33.AbsoluteSize * (1 / v164))
            end,
            LayoutOrder = 2
        }
        local ScrollingFrameProps = p1.ScrollingFrameProps

        if ScrollingFrameProps then
            for v166, v167 in ScrollingFrameProps do
                t20[v166] = v167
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
        local v168 = #t21
        local t22 = {
            AutomaticSize = "Y",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0)
        }
        local t23 = {
            src.createElement("UIGridLayout", {
                CellSize = UDim2.fromOffset(v37, v37),
                CellPadding = UDim2.fromOffset(v39, v39),
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                FillDirectionMaxCells = 5,
                [src.Ref] = v34
            })
        }
        local v169 = #t23
        local v170 = not p1.ExcludeNonShopKits

        v170 = v170 and src.createElement(KitShopItemCard, {
            LayoutOrder = -3,
            Kit = BedwarsKit.NONE,
            Selected = v61 == BedwarsKit.NONE or v61 == nil,
            store = p1.store,
            OnClick = function() -- OnClick | line: 968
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
            OnRightClick = function() -- OnRightClick | line: 981
                -- upvalues: v60 (copy), BedwarsKit (copy)
                v60(BedwarsKit.NONE)
            end,
            SelectionMode = p1.SelectionMode
        })

        if v170 then
            t23[v169 + 1] = v170
        end

        t23[#t23 + 1] = src.createElement(v62, {
            ShouldFilter = function(p34) -- ShouldFilter | line: 991
                -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                if p1.SelectionMode ~= "OPEN_DETAILS" then
                    return false
                end

                if not p34.bedwarsKit then
                    return not not p34.kitBundle
                end

                local v171

                if not DeviceUtil.isHoarceKat() then
                    v171 = KnitClient.Controllers.UnlockController:isKitUnlocked(p34.bedwarsKit)

                    return not v171
                end

                v171 = p34.bedwarsKit == BedwarsKit.NONE or getBedwarsKitMeta(p34.bedwarsKit).freeKit or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p34.bedwarsKit, ClientStore:getState().Bedwars.freeKitLevel)

                if not v171 then
                    local ownedKits = ClientStore:getState().Bedwars.ownedKits
                    local bedwarsKit = p34.bedwarsKit

                    v171 = table.find(ownedKits, bedwarsKit) ~= nil
                end

                return not v171
            end
        })
        t21.UnlockedKits = src.createElement(Empty, t22, t23)

        local v172 = p1.SelectionMode == "OPEN_DETAILS" and src.createFragment({
            Divider = src.createElement(CatalogSectionDivider, {
                Text = "KITS TO BE UNLOCKED",
                LayoutOrder = 2,
                Size = UDim2.new(0.96, 0, 0, 24)
            })
        })

        if v172 then
            t21[v168 + 1] = v172
        end

        local v173 = #t21
        local v174 = p1.SelectionMode == "OPEN_DETAILS" and src.createFragment({
            NotUnlockedKits = src.createElement(Empty, {
                AutomaticSize = "Y",
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 0)
            }, {
                src.createElement("UIGridLayout", {
                    CellSize = UDim2.fromOffset(v37, v37),
                    CellPadding = UDim2.fromOffset(v39, v39),
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Top",
                    SortOrder = "LayoutOrder",
                    FillDirectionMaxCells = 5,
                    [src.Ref] = v35
                }),
                src.createElement(v62, {
                    ShouldFilter = function(p35) -- ShouldFilter | line: 1044
                        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy)
                        if p1.SelectionMode ~= "OPEN_DETAILS" or not p35.bedwarsKit then
                            return false
                        end

                        if not DeviceUtil.isHoarceKat() then
                            return (KnitClient.Controllers.UnlockController:isKitUnlocked(p35.bedwarsKit))
                        end

                        local v175 = p35.bedwarsKit == BedwarsKit.NONE or getBedwarsKitMeta(p35.bedwarsKit).freeKit or BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p35.bedwarsKit, ClientStore:getState().Bedwars.freeKitLevel)

                        if not v175 then
                            local ownedKits = ClientStore:getState().Bedwars.ownedKits
                            local bedwarsKit = p35.bedwarsKit

                            v175 = table.find(ownedKits, bedwarsKit) ~= nil
                        end

                        return v175
                    end
                })
            })
        })

        if v174 then
            t21[v173 + 1] = v174
        end

        return src.createFragment({
            LobbyKitShopItemList = src.createElement("ScrollingFrame", t20, t21)
        })
    end

    useEffect = p1.SelectionMode

    local v176 = p1.ExcludeNonShopKits
    local v177 = p1.store.Draft.sharedData

    if v177 ~= nil then
        v177 = v177.matchDraftPhase
    end

    local v178 = useMemo(v70, { v21, v23, useEffect, v176, v177, v5, v7, v9 })

    v177 = {}

    for v179, v180 in v158 do
        v177[v179] = v180
    end

    v177[src.Ref] = v33
    v177.AutoButtonColor = false
    v177.Selectable = false
    v177.BackgroundTransparency = 1
    v176 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    v158 = #v176
    v158 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.15)
    }
    v70 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    v9 = #v70
    v9 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.65, 1)
    }
    v5 = {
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
            SetKitClassFilter = function(p36) -- SetKitClassFilter | line: 1129
                -- upvalues: v12 (copy)
                return v12(p36)
            end,
            SetOwnedFilter = function(p37) -- SetOwnedFilter | line: 1132
                -- upvalues: v14 (copy)
                return v14(p37)
            end,
            SetFavoritedToggle = function(p38) -- SetFavoritedToggle | line: 1135
                -- upvalues: v16 (copy)
                return v16(p38)
            end,
            KitClassFilter = v11,
            OwnedFilter = v13,
            FavoritedToggle = v15
        })
    }
    useMemo = #v5
    useEffect = {
        BarTransparency = 0.5,
        Size = UDim2.fromScale(1, 0.4),
        BarColor = ColorUtil.BLACK,
        CornerRadius = UDim.new(0.1, 0)
    }

    local v181 = function(p39, p40) -- line: 1150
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

    local v183 = {}

    for i = 1, #v19 do
        v183 = v181(v183, v19[i], i - 1, v19)
    end

    useEffect.Items = v183
    useEffect.InputText = v17

    useEffect.OnTextChange = function(p41, p42) -- line: 1178
        -- upvalues: v18 (copy), v22 (copy), v52 (copy)
        v18(p41)
        v22((v52(p41, p42)))
    end

    useEffect.PlaceHolderText = "Search Kit"
    v5[useMemo + 1] = src.createElement(AutoCompleteSearchbar, useEffect, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })
    v70.Filters = src.createElement(Empty, v9, v5)
    v70.EquippedKit = src.createElement(Empty, {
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
                    Text = "<b>" .. v38.name .. "</b>",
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
    v176.FiltersContainer = src.createElement(Empty, v158, v70)
    v176.KitListContainer = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.85)
    }, { v178 })

    return src.createElement("ImageButton", v177, v176)
end

return {
    KitShopItemList = src2.new(src)(v4)
}
