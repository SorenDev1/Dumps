-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, DeviceUtil, DividerComponent = out.ColorUtil, out.Countdown, out.DeviceUtil, out.DividerComponent
local Empty = out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local BedcoinPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "bedcoin-purchase-button").BedcoinPurchaseButton
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedCoinDevProductInfoList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-devproducts").BedCoinDevProductInfoList
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta")
local BundleMeta, isBundleAvailable = v2.BundleMeta, v2.isBundleAvailable
local getOwnedBundleRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-ownership").getOwnedBundleRewards
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, MAX_NEW_SKIN_AGE = v3.BedwarsKitSkinMeta, v3.MAX_NEW_SKIN_AGE
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local getLobbyGadgetImage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").getLobbyGadgetImage
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local DailyStoreUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "daily-store-util").DailyStoreUtil
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "robux-daily-store-items")
local FixedDailyStoreItems, getDailyStoreItemMetadata = v4.FixedDailyStoreItems, v4.getDailyStoreItemMetadata
local v5 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts")
local RobuxProductType, StoreCurrency = v5.RobuxProductType, v5.StoreCurrency
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local NewPlayerBundleClientUtil = RuntimeLib.import(script, script.Parent, "new-player-bundle-util-client").NewPlayerBundleClientUtil
local RobuxStoreBannerCard = RuntimeLib.import(script, script.Parent, "robux-store-banner-card").RobuxStoreBannerCard
local RobuxStoreItemRewardCard = RuntimeLib.import(script, script.Parent, "robux-store-item-reward-card").RobuxStoreItemRewardCard
local RobuxStoreItemShowcaseCard = RuntimeLib.import(script, script.Parent, "robux-store-item-showcase-card").RobuxStoreItemShowcaseCard

local function v6(p1, p2) -- line: 50
    -- upvalues: Flamework (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), Workspace (copy), BedcoinPurchaseButton (copy), BedwarsAppIds (copy), BattlePassRewards (copy), BattlePassUtils (copy), BedCoinDevProductInfoList (copy), BundleMeta (copy), isBundleAvailable (copy), getOwnedBundleRewards (copy), BundleType (copy), GameReset (copy), BedwarsKitSkinMeta (copy), MAX_NEW_SKIN_AGE (copy), BedwarsKitMeta (copy), GiftType (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), TitleType (copy), Gamepass (copy), DailyStoreUtil (copy), FixedDailyStoreItems (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), StoreCurrency (copy), Theme (copy), NewPlayerBundleClientUtil (copy), RobuxStoreBannerCard (copy), RobuxStoreItemRewardCard (copy), RobuxStoreItemShowcaseCard (copy)
    local useState, v7 = p2.useState, p2.useEffect
    local v8 = BattlePassUtils.getMetadata()
    local v9 = if BattlePassUtils.isActiveBattlePassPaid() then v8.paidTrackProduct else nil
    local v10 = v9 ~= nil
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)
    end

    if LocalPlayer == nil then
        LocalPlayer = DailyStoreUtil.BASE_REFRESH_COST
    end

    local v11, v12 = useState(LocalPlayer)
    local v13, v14 = useState(NewPlayerBundleClientUtil.shouldShowNewPlayerBundle())
    local v15, v16 = useState(nil)

    v7(function() -- line: 67
        -- upvalues: v12 (copy), Players (copy), DailyStoreUtil (copy)
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return nil
        end

        local function v17() -- line: 72
            -- upvalues: LocalPlayer (copy), v12 (copy), DailyStoreUtil (copy)
            local Attribute = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)

            if Attribute == nil then
                Attribute = DailyStoreUtil.BASE_REFRESH_COST
            end

            v12(Attribute)
        end

        local connection = LocalPlayer:GetAttributeChangedSignal(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE):Connect(v17)
        local Attribute = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)

        if Attribute == nil then
            Attribute = DailyStoreUtil.BASE_REFRESH_COST
        end

        v12(Attribute)

        return function() -- line: 81
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    v7(function() -- line: 85
        -- upvalues: p1 (copy), v13 (copy), v16 (copy), v10 (copy), Flamework (copy), DeviceUtil (copy), v1 (copy), src (copy), Players (copy), BedwarsAppIds (copy), BundleMeta (copy), isBundleAvailable (copy), getOwnedBundleRewards (copy), BundleType (copy), BedwarsKitSkinMeta (copy), MAX_NEW_SKIN_AGE (copy), BedwarsKitMeta (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy), RobuxStoreItemShowcaseCard (copy)
        local v18 = os.time()
        local v19 = v1.entries(BundleMeta)

        local function v20(p3) -- line: 88
            -- upvalues: isBundleAvailable (copy), BundleType (copy)
            local v21 = p3[1]
            local v22 = p3[2]
            local v23 = v21 ~= BundleType.NEW_PLAYER_BUNDLE and isBundleAvailable(v22)

            if not v23 then
                return v23
            end

            local storeUI = v22.storeUI

            if storeUI ~= nil then
                storeUI = storeUI.disableDisplay
            end

            local v24 = not storeUI

            if not v24 then
                return v24
            end

            if v22.devProductId == nil then
                return v22.gamepassId ~= nil
            end

            return true
        end

        local t1 = {}
        local n1 = 0

        for v25, v26 in v19 do
            local _ = v25 - 1
            local v27 = v26[1]
            local v28 = v26[2]
            local v29 = v27 ~= BundleType.NEW_PLAYER_BUNDLE and isBundleAvailable(v28)

            if v29 then
                local storeUI = v28.storeUI

                if storeUI ~= nil then
                    storeUI = storeUI.disableDisplay
                end

                v29 = not storeUI

                if v29 then
                    v29 = v28.devProductId ~= nil or v28.gamepassId ~= nil
                end
            end

            if v29 == true then
                n1 += 1
                t1[n1] = v26
            end
        end

        local function v30(p4, p5) -- line: 114
            local storeUI = p4[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 1000
            end

            local storeUI2 = p5[2].storeUI

            if storeUI2 ~= nil then
                storeUI2 = storeUI2.displayOrder
            end

            if storeUI2 == nil then
                storeUI2 = 1000
            end

            return storeUI < storeUI2
        end

        table.sort(t1, v30)

        local function v31(p6) -- line: 135
            local storeUI = p6[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 0
            end

            return storeUI < 0
        end

        local v32 = false

        for v33, v34 in t1 do
            local _ = v33 - 1
            local storeUI = v34[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 0
            end

            if storeUI < 0 then
                v32 = true
                break
            end

            v32 = false
        end

        local function v35(p7) -- line: 157
            local storeUI = p7[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 0
            end

            return storeUI >= 0
        end

        local v36 = false

        for v37, v38 in t1 do
            local _ = v37 - 1
            local storeUI = v38[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 0
            end

            if storeUI >= 0 then
                v36 = true
                break
            end
        end

        local function v39(p8, p9) -- line: 179
            -- upvalues: v32 (ref), p1 (copy), v13 (copy), v10 (copy), DeviceUtil (copy), src (copy), Players (copy), getOwnedBundleRewards (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy)
            local v40 = p8[1]
            local v41 = p8[2]
            local devProductId = v41.devProductId

            if devProductId == nil then
                devProductId = v41.gamepassId
            end

            local v42 = getOwnedBundleRewards(v41, p1.OwnedKits, p1.OwnedKitSkins, p1.Locker)
            local v43 = not DeviceUtil.isHoarceKat() and (Players.LocalPlayer:GetAttribute("Purchased" .. v40) == true or #v42 > 0 and #v42 == #v41.rewards)
            local storeUI = v41.storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 0
            end

            local t2 = {
                Title = v41.name
            }
            local image = v41.image

            if image == nil then
                image = ""
            end

            t2.BackgroundImage = {
                Image = image
            }

            local storeUI2 = v41.storeUI

            t2.BackgroundGradient = if storeUI2 ~= nil then storeUI2.backgroundGradient else storeUI2

            local t4 = {
                Price = v41.price,
                ProductId = devProductId
            }
            local devProductId2 = v41.devProductId

            t4.ProductType = if devProductId2 ~= 0 and devProductId2 == devProductId2 and devProductId2 then RobuxProductType.DevProduct else RobuxProductType.GamePass
            t4.GiftType = v40
            t2.Product = t4
            t2.Contents = {
                Rewards = v41.rewards
            }
            t2.IsOwned = v43

            local originalPrice = v41.originalPrice

            t2.Discount = if originalPrice ~= 0 and originalPrice == originalPrice and originalPrice then {
                OriginalPrice = v41.originalPrice
            } else nil

            local storeUI3 = v41.storeUI

            if storeUI3 ~= nil then
                storeUI3 = storeUI3.rippleEffect
            end

            if storeUI3 == nil then
                storeUI3 = false
            end

            t2.Effects = {
                Ripple = storeUI3
            }
            t2.EndTime = v41.limitedTimeEndTime
            t2.LayoutOrder = if not (storeUI < 0) then 1 else storeUI
            t2.GamepadShouldAutoSelect = p9 == 0 and (v32 or not v13 and not v10)

            return src.createFragment({
                [v40] = src.createElement(RobuxStoreBannerCard, t2)
            })
        end

        local v45 = table.create(#t1)

        for v46, v47 in t1 do
            v45[v46] = v39(v47, v46 - 1, t1)
        end

        local v48 = v1.entries(BedwarsKitMeta)
        local t6 = {}
        local n2 = 0

        for v49, v50 in v48 do
            local _ = v49 - 1
            local v51

            if v50[2].featured then
                v51 = true
            else
                local releaseTime = v50[2].releaseTime

                if releaseTime == nil then
                    releaseTime = 0
                end

                v51 = releaseTime <= v18 and v18 - releaseTime <= MAX_NEW_SKIN_AGE
            end

            if v51 == true then
                n2 += 1
                t6[n2] = v50
            end
        end

        local function v52(p10, p11) -- line: 279
            local name = p10[2].name

            if name == nil then
                name = ""
            end

            local name2 = p11[2].name

            if name2 == nil then
                name2 = ""
            end

            return name < name2
        end

        table.sort(t6, v52)

        local function v53(p12, p13) -- line: 291
            -- upvalues: v45 (copy), p1 (copy), v13 (copy), v10 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
            local v54 = p12[1]
            local v55 = p12[2]
            local gamepassId = v55.gamepassId
            local v56, v57

            if gamepassId == 0 then
                v57 = false
            elseif gamepassId == gamepassId and gamepassId then
                v56 = gamepassId
                v57 = true
            else
                v57 = false
            end

            if not v57 then
                v56 = v55.devProductId
            end

            local basePriceRobux = v55.basePriceRobux

            if basePriceRobux == 0 or basePriceRobux ~= basePriceRobux then
                basePriceRobux = false
            end

            local v58 = not basePriceRobux

            if not v58 then
                v58 = not (v56 ~= 0 and v56 == v56 and v56)
            end

            if v58 then
                return nil
            end

            local t7 = {
                Title = v55.name,
                Image = v55.renderImage,
                IsOwned = table.find(p1.OwnedKits, v54) ~= nil
            }
            local t8 = {
                Price = v55.basePriceRobux,
                GiftType = v54,
                ProductId = v56
            }
            local gamepassId2 = v55.gamepassId

            t8.ProductType = if gamepassId2 ~= 0 and gamepassId2 == gamepassId2 and gamepassId2 then RobuxProductType.GamePass else RobuxProductType.DevProduct
            t7.Product = t8

            t7.OnClick = function() -- line: 321
                -- upvalues: v54 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = v54
                })
            end

            local v59 = not v13 and not v10 and #v45 == 0 and p13 == 0

            t7.GamepadShouldAutoSelect = v59

            return src.createFragment({
                [v54] = src.createElement(RobuxStoreItemShowcaseCard, t7)
            })
        end

        local t9 = {}
        local n3 = 0

        for v60, v61 in t6 do
            local v62 = v53(v61, v60 - 1, t6)

            if v62 ~= nil then
                n3 += 1
                t9[n3] = v62
            end
        end

        local v63 = v1.entries(BedwarsKitSkinMeta)
        local t10 = {}
        local n4 = 0

        for v64, v65 in v63 do
            local _ = v64 - 1
            local releaseTime = v65[2].releaseTime

            if releaseTime == nil then
                releaseTime = 0
            end

            if (releaseTime <= v18 and v18 - releaseTime <= MAX_NEW_SKIN_AGE) == true then
                n4 += 1
                t10[n4] = v65
            end
        end

        local function v66(p14, p15) -- line: 362
            return (p14[2].kit or "") < (p15[2].kit or "")
        end

        table.sort(t10, v66)

        local function v67(p16, p17) -- line: 366
            -- upvalues: v45 (copy), t9 (copy), p1 (copy), v13 (copy), v10 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
            local v68 = p16[1]
            local v69 = p16[2]

            if not v69.product then
                return nil
            end

            local createFragment = src.createFragment
            local t11 = {}
            local createElement = src.createElement
            local t12 = {
                AspectRatio = 0.74,
                New = true,
                Title = v69.name,
                Image = v69.renderImage,
                Product = {
                    Price = v69.product.priceRobux,
                    ProductId = v69.product.devProductId,
                    GiftType = v68,
                    ProductType = RobuxProductType.DevProduct
                },
                IsOwned = table.find(p1.OwnedKitSkins, v68) ~= nil,
                OnClick = function() -- OnClick | line: 385
                    -- upvalues: v68 (copy), v69 (copy), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedKit = v69.kit,
                        SelectedKitSkin = v68
                    })
                end
            }
            local v70 = not v13 and not v10 and #v45 == 0 and #t9 == 0 and p17 == 0

            t12.GamepadShouldAutoSelect = v70
            t11[v68] = createElement(RobuxStoreItemShowcaseCard, t12)

            return createFragment(t11)
        end

        local t13 = {}
        local n5 = 0

        for v71, v72 in t10 do
            local v73 = v67(v72, v71 - 1, t10)

            if v73 ~= nil then
                n5 += 1
                t13[n5] = v73
            end
        end

        v16({
            hasTopBundle = v32,
            hasRegularBundles = v36,
            featuredKits = t9,
            featuredKitSkins = t13,
            bundles = v45
        })
    end, {
        p1.OwnedKits,
        p1.OwnedKitSkins,
        p1.Locker,
        v13,
        v10
    })
    v7(function() -- line: 415
        -- upvalues: DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        KnitClient.Controllers.RobuxStoreController:requestDailyStorePurchaseHistory()
        KnitClient.Controllers.RobuxStoreController:requestDailyStoreItems()
    end, {})
    v7(function() -- line: 422
        -- upvalues: p1 (copy), v14 (copy), Workspace (copy), NewPlayerBundleClientUtil (copy)
        v14(NewPlayerBundleClientUtil.shouldShowNewPlayerBundle())

        local newPlayerBundleData = p1.newPlayerBundleData

        if newPlayerBundleData ~= nil then
            newPlayerBundleData = newPlayerBundleData.expiresAt
        end

        if newPlayerBundleData == nil then
            return nil
        end

        local v74 = newPlayerBundleData - Workspace:GetServerTimeNow()

        if v74 <= 0 then
            return nil
        end

        local v75

        v75 = task.delay(v74, function() -- line: 437
            -- upvalues: v75 (ref), v14 (copy)
            v75 = nil
            v14(false)
        end)

        return function() -- line: 441
            -- upvalues: v75 (ref)
            if v75 ~= nil then
                task.cancel(v75)
            end
        end
    end, { p1.newPlayerBundleData })

    local function v76(p18, p19) -- line: 447
        -- upvalues: KnitClient (copy), getDailyStoreItemMetadata (copy), StoreCurrency (copy)
        local v77 = getDailyStoreItemMetadata(p18)

        if p19 == StoreCurrency.Robux then
            KnitClient.Controllers.RobuxStoreController:purchaseDailyStoreItem(p18, p19)
        elseif v77.bedcoinProduct and p19 == StoreCurrency.BedCoin then
            local BedCoinProductPurchaseController = KnitClient.Controllers.BedCoinProductPurchaseController
            local bedcoinProduct = v77.bedcoinProduct

            if bedcoinProduct ~= nil then
                bedcoinProduct = bedcoinProduct.bedcoinProductId
            end

            local t14 = {
                productId = bedcoinProduct
            }

            t14.dailyStoreItem = p18
            BedCoinProductPurchaseController:purchase(t14)
        end
    end

    LocalPlayer = p1.dailyStoreItems

    v7 = function(p20) -- line: 465
        -- upvalues: FixedDailyStoreItems (copy)
        return table.find(FixedDailyStoreItems, p20) ~= nil
    end

    local t15 = {}
    local n6 = 0
    local v78

    for v79, v80 in LocalPlayer do
        v78 = v79 - 1

        if table.find(FixedDailyStoreItems, v80) ~= nil == true then
            n6 += 1
            t15[n6] = v80
        end
    end

    n6 = p1.dailyStoreItems

    LocalPlayer = function(p21) -- line: 481
        -- upvalues: FixedDailyStoreItems (copy)
        return table.find(FixedDailyStoreItems, p21) == nil
    end

    local t16 = {}
    local n7 = 0
    local v81

    for v82, v83 in n6 do
        v81 = v82 - 1

        if table.find(FixedDailyStoreItems, v83) == nil == true then
            n7 += 1
            t16[n7] = v83
        end
    end

    n7 = function(p22, p23, p24) -- line: 496
        -- upvalues: p1 (copy), v13 (copy), v15 (copy), v76 (copy), v10 (copy), Empty (copy), src (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), RobuxStoreItemRewardCard (copy)
        local function v84(p25, p26) -- line: 498
            -- upvalues: p1 (copy), v13 (copy), v15 (copy), v76 (copy), v10 (copy), src (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), RobuxStoreItemRewardCard (copy)
            local v85 = getDailyStoreItemMetadata(p25)
            local v86 = not v13 and not v10
            local v87

            if v86 then
                local v88 = v15

                if v15 ~= nil then
                    v88 = #v15.bundles
                end

                local v89 = v88 == 0

                if v89 then
                    local v90 = v15

                    if v15 ~= nil then
                        v90 = #v15.featuredKits
                    end

                    v87 = v90 == 0 and v85.freeItem == true
                else
                    v87 = v89
                end
            else
                v87 = v86
            end

            local t17 = {
                Reward = v85.reward,
                IsFree = v85.freeItem,
                RobuxProduct = if v85.robuxProduct then {
                    ProductId = v85.robuxProduct.productId,
                    ProductType = RobuxProductType.DevProduct
                } else nil
            }
            local bedcoinProduct = v85.bedcoinProduct

            t17.BedcoinProductId = if bedcoinProduct ~= nil then bedcoinProduct.bedcoinProductId else bedcoinProduct

            t17.OnAttemptPuchase = function(p27) -- line: 532
                -- upvalues: p25 (copy), v76 (copy)
                v76(p25, p27)
            end

            t17.AspectRatio = 1.2121212121212122

            local dailyPurchaseHistory = p1.dailyPurchaseHistory

            t17.IsOwned = table.find(dailyPurchaseHistory, p25) ~= nil
            t17.Highlight = v85.freeItem
            t17.LayoutOrder = p26
            t17.GamepadShouldAutoSelect = v87

            return src.createFragment({
                [p25] = src.createElement(RobuxStoreItemRewardCard, t17)
            })
        end

        local v92 = table.create(#p22)

        for v93, v94 in p22 do
            v92[v93] = v84(v94, v93 - 1, p22)
        end

        local t18 = {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = p24
        }
        local t19 = {
            src.createElement("UIGridLayout", {
                FillDirection = "Horizontal",
                FillDirectionMaxCells = 3,
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                CellSize = UDim2.new(0.3333333333333333, -8, 0, 165),
                CellPadding = UDim2.new(0, 12, 0, 10)
            })
        }
        local v95 = #t19

        for v96, v97 in v92 do
            t19[v95 + v96] = v97
        end

        return src.createFragment({
            [p23] = src.createElement(Empty, t18, t19)
        })
    end

    n6 = v9 ~= nil

    local maxLevel, v98, v99, v100, v101

    if n6 then
        local name = v8.name

        if name == nil then
            name = "Battle Pass"
        end

        local t20 = {}

        t20.Title = name
        t20.Product = {
            ProductId = v9.productId,
            ProductType = v9.productType,
            GiftType = GiftType.BattlePass
        }

        local v102 = v8.icon

        if v102 == nil then
            v102 = ""
        end

        t20.BackgroundImage = {
            Image = v102
        }
        t20.BackgroundGradient = ColorSequence.new(Color3.fromRGB(56, 33, 91), Color3.fromRGB(105, 56, 30))
        v102 = {}
        maxLevel = v8.maxLevel
        v102.Description = {
            "Earn rewards across <b>" .. tostring(maxLevel) .. " tiers</b>.",
            "Unlock the premium track and <b>+20% Battle Pass XP</b>."
        }

        local name2 = BattlePassRewards[BattlePassUtils.BATTLE_PASS_SEASON]

        local function v103(p28) -- line: 603
            if p28.paid ~= true then
                return false
            end

            if p28.kit == nil and p28.kitSkin == nil then
                return p28.bedSkin ~= nil
            end

            return true
        end

        local t21 = {}
        local n8 = 0

        for v104, v105 in name2 do
            v98 = v104 - 1
            v99 = v105.paid == true and (v105.kit ~= nil or v105.kitSkin ~= nil or v105.bedSkin ~= nil)

            if v99 == true then
                n8 += 1
                t21[n8] = v105
            end
        end

        v102.Rewards = t21
        v102.UIGridLayout = {
            FillDirectionMaxCells = 4,
            CellSize = UDim2.new(0.25, -6, 1, 0),
            CellPadding = UDim2.new(0, 8, 0, 0)
        }
        t20.Contents = v102
        t20.IsOwned = p1.BattlePassPaid
        t20.EndTime = v8.endDate

        t20.OnClick = function() -- line: 625
            -- upvalues: Flamework (copy), BedwarsAppIds (copy), BattlePassUtils (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {
                battlepass = BattlePassUtils.BATTLE_PASS_SEASON
            })
        end

        t20.OnPurchase = function() -- line: 630
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.BattlePassController:promptBattlePassPurchase()
        end

        t20.Effects = {
            DisableBGGradientAnim = true
        }
        t20.LayoutOrder = -2
        n8 = not v13

        if n8 then
            v100 = if v15 ~= nil then v15.hasTopBundle else v15
            t20.GamepadShouldAutoSelect = not v100
        else
            t20.GamepadShouldAutoSelect = n8
        end

        v101 = src.createFragment({
            BattlePass = src.createElement(RobuxStoreBannerCard, t20)
        })
    else
        v101 = n6
    end

    v9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 20)
        })
    }
    v8 = #v9

    if v101 then
        v9[v8 + 1] = v101
    end

    v8 = #v9
    v101 = v13 and BundleMeta[BundleType.NEW_PLAYER_BUNDLE].devProductId ~= nil

    local v106, image, v107

    if v101 then
        v106 = {
            Title = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].name
        }
        image = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].image

        if image == nil then
            image = ""
        end

        v106.BackgroundImage = {
            Image = image
        }
        v106.BackgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 138, 166)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 131, 254))
        })
        v106.Product = {
            Price = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].price,
            ProductId = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].devProductId,
            ProductType = RobuxProductType.DevProduct
        }

        local v108 = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].originalPrice

        if v108 == nil then
            v108 = 1400
        end

        v106.Discount = {
            OriginalPrice = v108
        }
        v106.Contents = {
            Rewards = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].rewards
        }
        v106.OnPurchase = NewPlayerBundleClientUtil.requestPurchase

        local image2 = p1.newPlayerBundleData

        if image2 ~= nil then
            image2 = image2.expiresAt
        end

        if image2 == nil then
            image2 = NewPlayerBundleClientUtil.getNewPlayerBundleExpireTime()
        end

        v106.EndTime = image2
        v106.Effects = {
            Ripple = true
        }
        v106.LayoutOrder = 0
        image2 = if v15 ~= nil then v15.hasTopBundle else v15
        v106.GamepadShouldAutoSelect = not image2
        v107 = src.createElement(RobuxStoreBannerCard, v106)
    else
        v107 = v101
    end

    if v107 then
        v9[v8 + 1] = v107
    end

    v8 = #v9
    v107 = if v15 ~= nil then v15.hasRegularBundles else v15
    v106 = v107 and src.createElement("TextLabel", {
        Text = "Bundles",
        TextScaled = true,
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        LayoutOrder = -1,
        Size = UDim2.new(1, 0, 0, 32),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
    })

    if v106 then
        v9[v8 + 1] = v106
    end

    v8 = #v9
    v106 = if v15 ~= nil then v15.bundles else v15

    if v106 then
        for v109, v110 in v106 do
            v9[v8 + v109] = v110
        end
    end

    v8 = #v9
    v106 = if v15 ~= nil then #v15.featuredKits == 0 else v15
    v107 = not v106

    local v111, v112, v113

    if v107 then
        local t22 = {
            src.createElement("TextLabel", {
                Text = "Featured Kits",
                TextScaled = true,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 32),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
            })
        }

        v112 = #t22
        v112 = if v15 ~= nil then v15.featuredKits else v15
        image = {
            AutomaticSize = "Y",
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0)
        }
        v100 = {
            src.createElement("UIGridLayout", {
                FillDirection = "Horizontal",
                FillDirectionMaxCells = 5,
                SortOrder = "LayoutOrder",
                CellSize = UDim2.new(0.2, -8, 0, 165),
                CellPadding = UDim2.new(0, 10, 0, 10)
            })
        }
        v111 = #v100

        if v112 then
            for v114, v115 in v112 do
                v100[v111 + v114] = v115
            end
        end

        t22.ListContainer = src.createFragment({
            ListContainer = src.createElement(Empty, image, v100)
        })
        v113 = src.createFragment(t22)
    else
        v113 = v107
    end

    if v113 then
        v9[v8 + 1] = v113
    end

    v8 = #v9
    v113 = if v15 ~= nil then #v15.featuredKitSkins == 0 else v15
    v112 = not v113

    local v116, v117

    if v112 then
        local t23 = {
            src.createElement("TextLabel", {
                Text = "New Kit Skins",
                TextScaled = true,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                LayoutOrder = 4,
                Size = UDim2.new(1, 0, 0, 32),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
            })
        }

        v116 = #t23
        v116 = if v15 ~= nil then v15.featuredKitSkins else v15
        v100 = {
            AutomaticSize = "Y",
            LayoutOrder = 5,
            Size = UDim2.fromScale(1, 0)
        }
        v111 = {
            src.createElement("UIGridLayout", {
                FillDirection = "Horizontal",
                FillDirectionMaxCells = 4,
                SortOrder = "LayoutOrder",
                CellSize = UDim2.new(0.25, -9, 0, 200),
                CellPadding = UDim2.new(0, 12, 0, 10)
            })
        }
        v78 = #v111

        if v116 then
            for v118, v119 in v116 do
                v111[v78 + v118] = v119
            end
        end

        t23.ListContainer = src.createFragment({
            ListContainer = src.createElement(Empty, v100, v111)
        })
        v117 = src.createFragment(t23)
    else
        v117 = v112
    end

    if v117 then
        v9[v8 + 1] = v117
    end

    v8 = #v9
    v116 = src.createFragment
    v100 = {}
    v111 = src.createElement
    v81 = {
        LayoutOrder = 6,
        Size = UDim2.new(1, 0, 0, 32)
    }
    maxLevel = {}

    local createElement = src.createElement

    v99 = {
        Size = UDim2.fromScale(1, 1)
    }
    v98 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }))
    }

    local v120 = src.createElement("TextLabel", {
        Text = "Daily Offers | ",
        AutomaticSize = "X",
        TextScaled = true,
        BackgroundTransparency = 1,
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        LayoutOrder = 1,
        Size = UDim2.new(0, 0, 0, 32),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
    })

    v98.DailiesTitle = v120

    local createElement2 = src.createElement
    local t24 = {
        PreText = "Resets in: ",
        EndTime = GameReset.getResetTimeManager():getNextDailyResetTime(),
        CountdownConfig = {
            days = false,
            hours = true,
            minutes = true,
            seconds = true,
            seperator = ":"
        },
        TextLabel = {
            TextXAlignment = "Left",
            LayoutOrder = 2,
            TextTransparency = 0.7,
            Size = UDim2.fromScale(0, 0.8),
            AutomaticSize = Enum.AutomaticSize.X
        }
    }

    maxLevel.LeftSection = createElement(Empty, v99, {
        DailiesTitle = v120,
        v98[1],
        createElement2(Countdown, t24)
    })
    v100.DailiesTitleHeader = v111(Empty, v81, maxLevel)
    v9.DailiesTitleHeader = v116(v100)
    v9[v8 + 1] = n7(t15, "DailyOffersList", 7)
    v8 = #v9
    v9[v8 + 1] = src.createElement(DividerComponent, {
        Margin = 0,
        Thickness = 1,
        LayoutOrder = 8
    })
    v116 = src.createFragment
    v100 = {}
    v111 = src.createElement
    v81 = {
        LayoutOrder = 9,
        Size = UDim2.new(1, 0, 0, 32)
    }
    maxLevel = {
        (src.createElement("TextLabel", {
            Text = "Rotating Shop",
            TextSize = 32,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            Size = UDim2.fromScale(0.5, 1),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
        }))
    }
    maxLevel.RefreshShopContainer = src.createElement(Empty, {
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "Refresh Shop",
            TextScaled = true,
            BackgroundTransparency = 1,
            TextTransparency = 0.7,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        src.createElement(BedcoinPurchaseButton, {
            BedcoinProductId = DailyStoreUtil.REFRESH_PRODUCT_ID,
            PurchaseButtonProps = {
                ZIndex = 3,
                AspectRatio = 2.8333333333333335,
                LayoutOrder = 2,
                Price = v11,
                OnClick = function() -- OnClick | line: 953
                    -- upvalues: KnitClient (copy)
                    KnitClient.Controllers.RobuxStoreController:requestDailyStoreRefresh()
                end,
                Size = UDim2.fromScale(1, 0.9)
            }
        })
    })
    v100.RotatingShopHeader = v111(Empty, v81, maxLevel)
    v9.RotatingShopHeader = v116(v100)
    v9[v8 + 2] = n7(t16, "DailyStoreList", 10)
    v8 = #v9
    v9.PerksTitle = src.createFragment({
        PerksTitle = src.createElement("TextLabel", {
            Text = "Buy Perks",
            TextScaled = true,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            LayoutOrder = 11,
            Size = UDim2.new(1, 0, 0, 32),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
        })
    })
    v117 = {
        Title = "VIP Rank",
        Product = {
            Price = 400,
            GiftType = GiftType.VIP_RANK,
            ProductId = Gamepass.VIP,
            ProductType = RobuxProductType.GamePass
        }
    }
    v116 = getLobbyGadgetImage(LobbyGadgetType.VIP_HOVER_BOARD)

    if v116 == nil then
        v116 = ""
    end

    v117.BackgroundImage = {
        Image = v116
    }
    v117.Contents = {
        Description = {
            "<b><font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">[VIP]</font></b> Chat Prefix & Colored Name in chat",
            "Earn +<b>50%</b> more Armor Trim XP",
            "Earn +<b>20%</b> more Bed Coins",
            "Create clans for <b>FREE</b>",
            "Exclusive Lobby Gadget & Title -->"
        },
        Rewards = {
            {
                paid = true,
                lobbyGadget = LobbyGadgetType.VIP_HOVER_BOARD
            },
            {
                paid = true,
                title = TitleType.VIP
            }
        }
    }
    v117.Effects = {
        DisableBGGradientAnim = true
    }
    v117.LayoutOrder = 12
    v9[v8 + 1] = src.createElement(RobuxStoreBannerCard, v117)
    v9.BedCoinsTitle = src.createFragment({
        BedCoinsTitle = src.createElement("TextLabel", {
            Text = "Buy Bed Coins",
            TextScaled = true,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            LayoutOrder = 13,
            Size = UDim2.new(1, 0, 0, 32),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
        })
    })
    v117 = v1.values(BedCoinDevProductInfoList)

    local v121 = function(p29, p30) -- line: 1026
        return p29.amount < p30.amount
    end

    table.sort(v117, v121)

    v121 = function(p31) -- line: 1030
        -- upvalues: src (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy)
        return src.createElement(RobuxStoreBannerCard, {
            AspectRatio = 0.9333333333333333,
            Product = {
                Price = p31.robuxPrice,
                GiftType = p31.giftType,
                ProductId = p31.devProductId,
                ProductType = RobuxProductType.DevProduct
            },
            Size = UDim2.fromScale(0.24, 1),
            Contents = {
                Rewards = {
                    {
                        paid = true,
                        bedCoins = p31.amount
                    }
                },
                UIGridLayout = {
                    CellSize = UDim2.fromOffset(74, 74),
                    HorizontalAlignment = Enum.HorizontalAlignment.Center
                }
            },
            Effects = {
                DisableBGGradientAnim = true
            }
        })
    end

    v116 = table.create(#v117)

    for v122, v123 in v117 do
        v116[v122] = v121(v123, v122 - 1, v117)
    end

    v117 = {
        LayoutOrder = 14,
        Size = UDim2.fromScale(1, 1)
    }
    v121 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 2.975
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            ItemLineAlignment = Enum.ItemLineAlignment.Stretch
        })
    }
    v8 = #v121

    for v124, v125 in v116 do
        v121[v8 + v124] = v125
    end

    v9.BedCoinsList = src.createFragment({
        BedCoinsList = src.createElement(Empty, v117, v121)
    })

    return src.createFragment(v9)
end

local v126 = src2.new(src)(v6)

return {
    RobuxStore = src3.connect(function(p32, p33) -- line: 1087
        local t25 = {}

        for v127, v128 in p33 do
            t25[v127] = v128
        end

        t25.newPlayerBundleData = p32.Lobby.robuxStore.newPlayerBundleData
        t25.dailyStoreItems = p32.Lobby.robuxStore.dailyStoreItems
        t25.dailyPurchaseHistory = p32.Lobby.robuxStore.dailyPurchaseHistory
        t25.emotes = p32.Locker.emotes
        t25.winEffects = p32.Locker.winEffects
        t25.bedBreakEffects = p32.Locker.breakBedEffects
        t25.lobbyGadgets = p32.Locker.lobbyGadgets
        t25.titles = p32.Locker.titles
        t25.killEffects = p32.Locker.killEffects
        t25.OwnedKitSkins = p32.Bedwars.ownedKitSkins
        t25.OwnedKits = p32.Bedwars.ownedKits
        t25.Locker = p32.Locker
        t25.BattlePassPaid = p32.BattlePass.paid

        return t25
    end)(v126)
}
