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
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, MAX_NEW_SKIN_AGE = v2.BedwarsKitSkinMeta, v2.MAX_NEW_SKIN_AGE
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local getLobbyGadgetImage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").getLobbyGadgetImage
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local DailyStoreUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "daily-store-util").DailyStoreUtil
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "robux-daily-store-items")
local FixedDailyStoreItems, getDailyStoreItemMetadata = v3.FixedDailyStoreItems, v3.getDailyStoreItemMetadata
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts")
local RobuxProductType, StoreCurrency = v4.RobuxProductType, v4.StoreCurrency
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local NewPlayerBundleClientUtil = RuntimeLib.import(script, script.Parent, "new-player-bundle-util-client").NewPlayerBundleClientUtil
local RobuxStoreBannerCard = RuntimeLib.import(script, script.Parent, "robux-store-banner-card").RobuxStoreBannerCard
local RobuxStoreItemRewardCard = RuntimeLib.import(script, script.Parent, "robux-store-item-reward-card").RobuxStoreItemRewardCard
local RobuxStoreItemShowcaseCard = RuntimeLib.import(script, script.Parent, "robux-store-item-showcase-card").RobuxStoreItemShowcaseCard

local function v5(p1, p2) -- line: 48
    -- upvalues: Flamework (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), Workspace (copy), BedcoinPurchaseButton (copy), BedwarsAppIds (copy), BattlePassRewards (copy), BattlePassUtils (copy), BedCoinDevProductInfoList (copy), BundleMeta (copy), BundleType (copy), GameReset (copy), BedwarsKitSkinMeta (copy), MAX_NEW_SKIN_AGE (copy), BedwarsKitMeta (copy), GiftType (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), TitleType (copy), Gamepass (copy), default (copy), DailyStoreUtil (copy), FixedDailyStoreItems (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), StoreCurrency (copy), Theme (copy), NewPlayerBundleClientUtil (copy), RobuxStoreBannerCard (copy), RobuxStoreItemRewardCard (copy), RobuxStoreItemShowcaseCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v6 = BattlePassUtils.getMetadata()
    local paidTrackProduct = if BattlePassUtils.isActiveBattlePassPaid() then v6.paidTrackProduct else nil
    local v7 = paidTrackProduct ~= nil
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)
    end

    if LocalPlayer == nil then
        LocalPlayer = DailyStoreUtil.BASE_REFRESH_COST
    end

    local v8, v9 = useState(LocalPlayer)
    local v10, v11 = useState(NewPlayerBundleClientUtil.shouldShowNewPlayerBundle())
    local v12, v13 = useState(nil)

    useEffect(function() -- line: 65
        -- upvalues: v9 (copy), Players (copy), DailyStoreUtil (copy)
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return nil
        end

        local function v14() -- line: 70
            -- upvalues: LocalPlayer (copy), v9 (copy), DailyStoreUtil (copy)
            local Attribute = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)

            if Attribute == nil then
                Attribute = DailyStoreUtil.BASE_REFRESH_COST
            end

            v9(Attribute)
        end

        local connection = LocalPlayer:GetAttributeChangedSignal(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE):Connect(v14)
        local Attribute = LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)

        if Attribute == nil then
            Attribute = DailyStoreUtil.BASE_REFRESH_COST
        end

        v9(Attribute)

        return function() -- line: 79
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 83
        -- upvalues: p1 (copy), v10 (copy), v13 (copy), v7 (copy), Flamework (copy), DeviceUtil (copy), v1 (copy), src (copy), Players (copy), Workspace (copy), BedwarsAppIds (copy), BundleMeta (copy), BundleType (copy), BedwarsKitSkinMeta (copy), MAX_NEW_SKIN_AGE (copy), BedwarsKitMeta (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy), RobuxStoreItemShowcaseCard (copy)
        local v15 = os.time()
        local v16 = v1.entries(BundleMeta)

        local function v17(p3, p4) -- line: 86
            local storeUI = p3[2].storeUI

            if storeUI ~= nil then
                storeUI = storeUI.displayOrder
            end

            if storeUI == nil then
                storeUI = 1000
            end

            local storeUI2 = p4[2].storeUI

            if storeUI2 ~= nil then
                storeUI2 = storeUI2.displayOrder
            end

            if storeUI2 == nil then
                storeUI2 = 1000
            end

            return storeUI < storeUI2
        end

        table.sort(v16, v17)

        local function v18(p5, p6) -- line: 106
            -- upvalues: v10 (copy), v7 (copy), DeviceUtil (copy), src (copy), Players (copy), Workspace (copy), BundleType (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy)
            local v19 = p5[1]
            local v20 = p5[2]

            if v20.disabled then
                return nil
            end

            local storeUI = v20.storeUI

            if storeUI ~= nil then
                storeUI = storeUI.disableDisplay
            end

            if storeUI or v19 == BundleType.NEW_PLAYER_BUNDLE then
                return nil
            end

            local devProductId = v20.devProductId

            if devProductId == nil then
                devProductId = v20.gamepassId
            end

            if devProductId == nil then
                return nil
            end

            local v21 = not DeviceUtil.isHoarceKat() and Players.LocalPlayer:GetAttribute("Purchased" .. v19)

            if v20.limitedTimeEndTime ~= nil and Workspace:GetServerTimeNow() > v20.limitedTimeEndTime then
                return nil
            end

            local t1 = {
                Title = v20.name
            }
            local image = v20.image

            if image == nil then
                image = ""
            end

            t1.BackgroundImage = {
                Image = image
            }

            local storeUI2 = v20.storeUI

            t1.BackgroundGradient = if storeUI2 ~= nil then storeUI2.backgroundGradient else storeUI2

            local t3 = {
                Price = v20.price,
                ProductId = devProductId
            }
            local devProductId2 = v20.devProductId

            t3.ProductType = if devProductId2 ~= 0 and devProductId2 == devProductId2 and devProductId2 then RobuxProductType.DevProduct else RobuxProductType.GamePass
            t3.GiftType = v19
            t1.Product = t3
            t1.Contents = {
                Rewards = v20.rewards
            }
            t1.IsOwned = v21

            local originalPrice = v20.originalPrice

            t1.Discount = if originalPrice ~= 0 and originalPrice == originalPrice and originalPrice then {
                OriginalPrice = v20.originalPrice
            } else nil

            local storeUI3 = v20.storeUI

            if storeUI3 ~= nil then
                storeUI3 = storeUI3.rippleEffect
            end

            if storeUI3 == nil then
                storeUI3 = false
            end

            t1.Effects = {
                Ripple = storeUI3
            }
            t1.EndTime = v20.limitedTimeEndTime
            t1.LayoutOrder = 1
            t1.GamepadShouldAutoSelect = not v10 and not v7 and p6 == 0

            return src.createElement(RobuxStoreBannerCard, t1)
        end

        local t5 = {}
        local n1 = 0

        for v22, v23 in v16 do
            local v24 = v18(v23, v22 - 1, v16)

            if v24 ~= nil then
                n1 += 1
                t5[n1] = v24
            end
        end

        local v25 = v1.entries(BedwarsKitMeta)
        local t6 = {}
        local n2 = 0

        for v26, v27 in v25 do
            local _ = v26 - 1
            local releaseTime = v27[2].releaseTime

            if releaseTime == nil then
                releaseTime = 0
            end

            if (releaseTime <= v15 and v15 - releaseTime <= MAX_NEW_SKIN_AGE) == true then
                n2 += 1
                t6[n2] = v27
            end
        end

        local function v28(p7, p8) -- line: 216
            local name = p7[2].name

            if name == nil then
                name = ""
            end

            local name2 = p8[2].name

            if name2 == nil then
                name2 = ""
            end

            return name < name2
        end

        table.sort(t6, v28)

        local function v29(p9, p10) -- line: 228
            -- upvalues: t5 (copy), p1 (copy), v10 (copy), v7 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy)
            local v30 = p9[1]
            local v31 = p9[2]
            local gamepassId = v31.gamepassId
            local v32, v33

            if gamepassId == 0 then
                v33 = false
            elseif gamepassId == gamepassId and gamepassId then
                v32 = gamepassId
                v33 = true
            else
                v33 = false
            end

            if not v33 then
                v32 = v31.devProductId
            end

            local basePriceRobux = v31.basePriceRobux

            if basePriceRobux == 0 or basePriceRobux ~= basePriceRobux then
                basePriceRobux = false
            end

            local v34 = not basePriceRobux

            if not v34 then
                v34 = not (v32 ~= 0 and v32 == v32 and v32)
            end

            if v34 then
                return nil
            end

            local t7 = {
                Title = v31.name .. " Kit",
                IsOwned = table.find(p1.OwnedKits, v30) ~= nil
            }
            local t8 = {
                Price = v31.basePriceRobux,
                GiftType = v30,
                ProductId = v32
            }
            local gamepassId2 = v31.gamepassId

            t8.ProductType = if gamepassId2 ~= 0 and gamepassId2 == gamepassId2 and gamepassId2 then RobuxProductType.GamePass else RobuxProductType.DevProduct
            t7.Product = t8
            t7.BackgroundImage = {
                Image = ""
            }
            t7.Contents = {
                Description = { v31.description },
                Rewards = {
                    {
                        kit = v30
                    }
                }
            }

            t7.OnClick = function() -- line: 266
                -- upvalues: v30 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = v30
                })
            end

            t7.LayoutOrder = 9
            t7.Effects = {
                DisableBGGradientAnim = true
            }

            local v35 = not v10 and not v7 and #t5 == 0 and p10 == 0

            t7.GamepadShouldAutoSelect = v35

            return src.createFragment({
                [v30] = src.createElement(RobuxStoreBannerCard, t7, {
                    BackgroundImage = src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1.45, 1.45),
                        Position = UDim2.fromScale(1.5, 0.65),
                        AnchorPoint = Vector2.new(1, 0.5),
                        Image = v31.renderImage,
                        ScaleType = Enum.ScaleType.Fit
                    })
                })
            })
        end

        local t9 = {}
        local n3 = 0

        for v36, v37 in t6 do
            local v38 = v29(v37, v36 - 1, t6)

            if v38 ~= nil then
                n3 += 1
                t9[n3] = v38
            end
        end

        local v39 = v1.entries(BedwarsKitSkinMeta)
        local t10 = {}
        local n4 = 0

        for v40, v41 in v39 do
            local _ = v40 - 1
            local releaseTime = v41[2].releaseTime

            if releaseTime == nil then
                releaseTime = 0
            end

            if (releaseTime <= v15 and v15 - releaseTime <= MAX_NEW_SKIN_AGE) == true then
                n4 += 1
                t10[n4] = v41
            end
        end

        local function v42(p11, p12) -- line: 320
            return (p11[2].kit or "") < (p12[2].kit or "")
        end

        table.sort(t10, v42)

        local function v43(p13, p14) -- line: 324
            -- upvalues: t5 (copy), t9 (copy), p1 (copy), v10 (copy), v7 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), RobuxProductType (copy), RobuxStoreItemShowcaseCard (copy)
            local v44 = p13[1]
            local v45 = p13[2]

            if not v45.product then
                return nil
            end

            local createFragment = src.createFragment
            local t11 = {}
            local createElement = src.createElement
            local t12 = {
                AspectRatio = 0.74,
                New = true,
                Title = v45.name,
                Image = v45.renderImage,
                Product = {
                    Price = v45.product.priceRobux,
                    ProductId = v45.product.devProductId,
                    GiftType = v44,
                    ProductType = RobuxProductType.DevProduct
                },
                IsOwned = table.find(p1.OwnedKitSkins, v44) ~= nil,
                OnClick = function() -- OnClick | line: 343
                    -- upvalues: v44 (copy), v45 (copy), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedKit = v45.kit,
                        SelectedKitSkin = v44
                    })
                end
            }
            local v46 = not v10 and not v7 and #t5 == 0 and #t9 == 0 and p14 == 0

            t12.GamepadShouldAutoSelect = v46
            t11[v44] = createElement(RobuxStoreItemShowcaseCard, t12)

            return createFragment(t11)
        end

        local t13 = {}
        local n5 = 0

        for v47, v48 in t10 do
            local v49 = v43(v48, v47 - 1, t10)

            if v49 ~= nil then
                n5 += 1
                t13[n5] = v49
            end
        end

        v13({
            featuredKits = t9,
            featuredKitSkins = t13,
            bundles = t5
        })
    end, {
        p1.OwnedKits,
        p1.OwnedKitSkins
    })
    useEffect(function() -- line: 371
        -- upvalues: DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        KnitClient.Controllers.RobuxStoreController:requestDailyStorePurchaseHistory()
        KnitClient.Controllers.RobuxStoreController:requestDailyStoreItems()
    end, {})
    useEffect(function() -- line: 378
        -- upvalues: p1 (copy), v11 (copy), Workspace (copy), NewPlayerBundleClientUtil (copy)
        v11(NewPlayerBundleClientUtil.shouldShowNewPlayerBundle())

        local newPlayerBundleData = p1.newPlayerBundleData

        if newPlayerBundleData ~= nil then
            newPlayerBundleData = newPlayerBundleData.expiresAt
        end

        if newPlayerBundleData == nil then
            return nil
        end

        local v50 = newPlayerBundleData - Workspace:GetServerTimeNow()

        if v50 <= 0 then
            return nil
        end

        local v51

        v51 = task.delay(v50, function() -- line: 393
            -- upvalues: v51 (ref), v11 (copy)
            v51 = nil
            v11(false)
        end)

        return function() -- line: 397
            -- upvalues: v51 (ref)
            if v51 ~= nil then
                task.cancel(v51)
            end
        end
    end, { p1.newPlayerBundleData })

    local function v52(p15, p16) -- line: 403
        -- upvalues: KnitClient (copy), getDailyStoreItemMetadata (copy), StoreCurrency (copy)
        local v53 = getDailyStoreItemMetadata(p15)

        if p16 == StoreCurrency.Robux then
            KnitClient.Controllers.RobuxStoreController:purchaseDailyStoreItem(p15, p16)
        elseif v53.bedcoinProduct and p16 == StoreCurrency.BedCoin then
            local BedCoinProductPurchaseController = KnitClient.Controllers.BedCoinProductPurchaseController
            local bedcoinProduct = v53.bedcoinProduct

            if bedcoinProduct ~= nil then
                bedcoinProduct = bedcoinProduct.bedcoinProductId
            end

            local t14 = {
                productId = bedcoinProduct
            }

            t14.dailyStoreItem = p15
            BedCoinProductPurchaseController:purchase(t14)
        end
    end

    local dailyStoreItems = p1.dailyStoreItems

    local function v54(p17) -- line: 421
        -- upvalues: FixedDailyStoreItems (copy)
        return table.find(FixedDailyStoreItems, p17) ~= nil
    end

    local t15 = {}
    local n6 = 0

    for v55, v56 in dailyStoreItems do
        local _ = v55 - 1

        if table.find(FixedDailyStoreItems, v56) ~= nil == true then
            n6 += 1
            t15[n6] = v56
        end
    end

    local dailyStoreItems2 = p1.dailyStoreItems

    local function v57(p18) -- line: 437
        -- upvalues: FixedDailyStoreItems (copy)
        return table.find(FixedDailyStoreItems, p18) == nil
    end

    local t16 = {}
    local n7 = 0

    for v58, v59 in dailyStoreItems2 do
        local _ = v58 - 1

        if table.find(FixedDailyStoreItems, v59) == nil == true then
            n7 += 1
            t16[n7] = v59
        end
    end

    local function v60(p19, p20, p21) -- line: 452
        -- upvalues: p1 (copy), v10 (copy), v12 (copy), v52 (copy), v7 (copy), Empty (copy), src (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), RobuxStoreItemRewardCard (copy)
        local function v61(p22, p23) -- line: 454
            -- upvalues: p1 (copy), v10 (copy), v12 (copy), v52 (copy), v7 (copy), src (copy), getDailyStoreItemMetadata (copy), RobuxProductType (copy), RobuxStoreItemRewardCard (copy)
            local v62 = getDailyStoreItemMetadata(p22)
            local v63 = not v10 and not v7
            local v64

            if v63 then
                local v65 = v12

                if v12 ~= nil then
                    v65 = #v12.bundles
                end

                local v66 = v65 == 0

                if v66 then
                    local v67 = v12

                    if v12 ~= nil then
                        v67 = #v12.featuredKits
                    end

                    v64 = v67 == 0 and v62.freeItem == true
                else
                    v64 = v66
                end
            else
                v64 = v63
            end

            local t17 = {
                Reward = v62.reward,
                IsFree = v62.freeItem,
                RobuxProduct = if v62.robuxProduct then {
                    ProductId = v62.robuxProduct.productId,
                    ProductType = RobuxProductType.DevProduct
                } else nil
            }
            local bedcoinProduct = v62.bedcoinProduct

            t17.BedcoinProductId = if bedcoinProduct ~= nil then bedcoinProduct.bedcoinProductId else bedcoinProduct

            t17.OnAttemptPuchase = function(p24) -- line: 488
                -- upvalues: p22 (copy), v52 (copy)
                v52(p22, p24)
            end

            t17.AspectRatio = 1.2121212121212122

            local dailyPurchaseHistory = p1.dailyPurchaseHistory

            t17.IsOwned = table.find(dailyPurchaseHistory, p22) ~= nil
            t17.Highlight = v62.freeItem
            t17.LayoutOrder = p23
            t17.GamepadShouldAutoSelect = v64

            return src.createFragment({
                [p22] = src.createElement(RobuxStoreItemRewardCard, t17)
            })
        end

        local v68 = table.create(#p19)

        for v69, v70 in p19 do
            v68[v69] = v61(v70, v69 - 1, p19)
        end

        local t18 = {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = p21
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
        local v71 = #t19

        for v72, v73 in v68 do
            t19[v71 + v72] = v73
        end

        return src.createFragment({
            [p20] = src.createElement(Empty, t18, t19)
        })
    end

    local v74 = paidTrackProduct ~= nil

    if v74 then
        local name = v6.name

        if name == nil then
            name = "Battle Pass"
        end

        local t20 = {}

        t20.Title = name
        t20.Product = {
            ProductId = paidTrackProduct.productId,
            ProductType = paidTrackProduct.productType,
            GiftType = GiftType.BattlePass
        }

        local icon = v6.icon

        if icon == nil then
            icon = ""
        end

        t20.BackgroundImage = {
            Image = icon
        }
        t20.BackgroundGradient = ColorSequence.new(Color3.fromRGB(56, 33, 91), Color3.fromRGB(105, 56, 30))

        local t22 = {
            Description = {
                "Earn rewards across <b>" .. tostring(v6.maxLevel) .. " tiers</b>.",
                "Unlock the premium track and <b>+20% Battle Pass XP</b>."
            }
        }
        local v75 = BattlePassRewards[BattlePassUtils.BATTLE_PASS_SEASON]

        local function v76(p25) -- line: 559
            if p25.paid ~= true then
                return false
            end

            if p25.kit == nil and p25.kitSkin == nil then
                return p25.bedSkin ~= nil
            end

            return true
        end

        local t23 = {}
        local n8 = 0

        for v77, v78 in v75 do
            local _ = v77 - 1

            if (v78.paid == true and (v78.kit ~= nil or v78.kitSkin ~= nil or v78.bedSkin ~= nil)) == true then
                n8 += 1
                t23[n8] = v78
            end
        end

        t22.Rewards = t23
        t22.UIGridLayout = {
            FillDirectionMaxCells = 4,
            CellSize = UDim2.new(0.25, -6, 1, 0),
            CellPadding = UDim2.new(0, 8, 0, 0)
        }
        t20.Contents = t22
        t20.IsOwned = p1.BattlePassPaid
        t20.EndTime = v6.endDate

        t20.OnClick = function() -- line: 581
            -- upvalues: Flamework (copy), BedwarsAppIds (copy), BattlePassUtils (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {
                battlepass = BattlePassUtils.BATTLE_PASS_SEASON
            })
        end

        t20.OnPurchase = function() -- line: 586
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.BattlePassController:promptBattlePassPurchase()
        end

        t20.Effects = {
            DisableBGGradientAnim = true
        }
        t20.LayoutOrder = -2
        t20.GamepadShouldAutoSelect = not v10
        v74 = src.createFragment({
            BattlePass = src.createElement(RobuxStoreBannerCard, t20)
        })
    end

    local t24 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 20)
        })
    }
    local v79 = #t24

    if v74 then
        t24[v79 + 1] = v74
    end

    local v80 = #t24
    local v81 = v10 and BundleMeta[BundleType.NEW_PLAYER_BUNDLE].devProductId ~= nil

    if v81 then
        local t25 = {
            Title = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].name
        }
        local image = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].image

        if image == nil then
            image = ""
        end

        t25.BackgroundImage = {
            Image = image
        }
        t25.BackgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 138, 166)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 131, 254))
        })
        t25.Product = {
            Price = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].price,
            ProductId = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].devProductId,
            ProductType = RobuxProductType.DevProduct
        }

        local originalPrice = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].originalPrice

        if originalPrice == nil then
            originalPrice = 1400
        end

        t25.Discount = {
            OriginalPrice = originalPrice
        }
        t25.Contents = {
            Rewards = BundleMeta[BundleType.NEW_PLAYER_BUNDLE].rewards
        }

        t25.OnPurchase = function() -- line: 642
            -- upvalues: default (copy)
            default.Client:Get("RequestPurchaseNewPlayerBundle"):SendToServer()
        end

        local newPlayerBundleData = p1.newPlayerBundleData

        if newPlayerBundleData ~= nil then
            newPlayerBundleData = newPlayerBundleData.expiresAt
        end

        t25.EndTime = if newPlayerBundleData == nil then NewPlayerBundleClientUtil.getNewPlayerBundleExpireTime() else newPlayerBundleData
        t25.Effects = {
            Ripple = true
        }
        t25.LayoutOrder = 0
        t25.GamepadShouldAutoSelect = true
        v81 = src.createElement(RobuxStoreBannerCard, t25)
    end

    if v81 then
        t24[v80 + 1] = v81
    end

    local v82 = #t24
    local v83 = not (if v12 == nil then v12 else #v12.bundles == 0) and src.createElement("TextLabel", {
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

    if v83 then
        t24[v82 + 1] = v83
    end

    local v84 = #t24
    local v85 = if v12 == nil then v12 else v12.bundles

    if v85 then
        for v86, v87 in v85 do
            t24[v84 + v86] = v87
        end
    end

    local v88 = #t24
    local v89 = not (if v12 == nil then v12 else #v12.featuredKits == 0)

    if v89 then
        local t28 = {
            src.createElement("TextLabel", {
                Text = "New Kits",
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
        local _ = #t28
        local v90 = if v12 == nil then v12 else v12.featuredKits
        local t29 = {
            AutomaticSize = "Y",
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0)
        }
        local t30 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 12)
            })
        }
        local v91 = #t30

        if v90 then
            for v92, v93 in v90 do
                t30[v91 + v92] = v93
            end
        end

        t28.ListContainer = src.createFragment({
            ListContainer = src.createElement(Empty, t29, t30)
        })
        v89 = src.createFragment(t28)
    end

    if v89 then
        t24[v88 + 1] = v89
    end

    local v94 = #t24
    local v95 = not (if v12 == nil then v12 else #v12.featuredKitSkins == 0)

    if v95 then
        local t31 = {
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
        local _ = #t31
        local v96 = if v12 == nil then v12 else v12.featuredKitSkins
        local t32 = {
            AutomaticSize = "Y",
            LayoutOrder = 5,
            Size = UDim2.fromScale(1, 0)
        }
        local t33 = {
            src.createElement("UIGridLayout", {
                FillDirection = "Horizontal",
                FillDirectionMaxCells = 4,
                SortOrder = "LayoutOrder",
                CellSize = UDim2.new(0.25, -9, 0, 200),
                CellPadding = UDim2.new(0, 12, 0, 10)
            })
        }
        local v97 = #t33

        if v96 then
            for v98, v99 in v96 do
                t33[v97 + v98] = v99
            end
        end

        t31.ListContainer = src.createFragment({
            ListContainer = src.createElement(Empty, t32, t33)
        })
        v95 = src.createFragment(t31)
    end

    if v95 then
        t24[v94 + 1] = v95
    end

    local v100 = #t24

    t24.DailiesTitleHeader = src.createFragment({
        DailiesTitleHeader = src.createElement(Empty, {
            LayoutOrder = 6,
            Size = UDim2.new(1, 0, 0, 32)
        }, {
            LeftSection = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 8)
                }),
                DailiesTitle = src.createElement("TextLabel", {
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
                }),
                src.createElement(Countdown, {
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
                })
            })
        })
    })
    t24[v100 + 1] = v60(t15, "DailyOffersList", 7)

    local v102 = #t24

    t24[v102 + 1] = src.createElement(DividerComponent, {
        Margin = 0,
        Thickness = 1,
        LayoutOrder = 8
    })
    t24.RotatingShopHeader = src.createFragment({
        RotatingShopHeader = src.createElement(Empty, {
            LayoutOrder = 9,
            Size = UDim2.new(1, 0, 0, 32)
        }, {
            src.createElement("TextLabel", {
                Text = "Rotating Shop",
                TextSize = 32,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                Size = UDim2.fromScale(0.5, 1),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Heavy)
            }),
            RefreshShopContainer = src.createElement(Empty, {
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
                        Price = v8,
                        OnClick = function() -- OnClick | line: 897
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.RobuxStoreController:requestDailyStoreRefresh()
                        end,
                        Size = UDim2.fromScale(1, 0.9)
                    }
                })
            })
        })
    })
    t24[v102 + 2] = v60(t16, "DailyStoreList", 10)

    local v103 = #t24

    t24.PerksTitle = src.createFragment({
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

    local t43 = {
        Title = "VIP Rank",
        Product = {
            Price = 400,
            GiftType = GiftType.VIP_RANK,
            ProductId = Gamepass.VIP,
            ProductType = RobuxProductType.GamePass
        }
    }
    local v104 = getLobbyGadgetImage(LobbyGadgetType.VIP_HOVER_BOARD)

    if v104 == nil then
        v104 = ""
    end

    t43.BackgroundImage = {
        Image = v104
    }
    t43.Contents = {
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
    t43.Effects = {
        DisableBGGradientAnim = true
    }
    t43.LayoutOrder = 12
    t24[v103 + 1] = src.createElement(RobuxStoreBannerCard, t43)
    t24.BedCoinsTitle = src.createFragment({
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

    local v105 = v1.values(BedCoinDevProductInfoList)

    local function v106(p26, p27) -- line: 970
        return p26.amount < p27.amount
    end

    table.sort(v105, v106)

    local function v107(p28) -- line: 974
        -- upvalues: src (copy), RobuxProductType (copy), RobuxStoreBannerCard (copy)
        return src.createElement(RobuxStoreBannerCard, {
            AspectRatio = 0.9333333333333333,
            Product = {
                Price = p28.robuxPrice,
                GiftType = p28.giftType,
                ProductId = p28.devProductId,
                ProductType = RobuxProductType.DevProduct
            },
            Size = UDim2.fromScale(0.24, 1),
            Contents = {
                Rewards = {
                    {
                        paid = true,
                        bedCoins = p28.amount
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

    local v108 = table.create(#v105)

    for v109, v110 in v105 do
        v108[v109] = v107(v110, v109 - 1, v105)
    end

    local t45 = {
        LayoutOrder = 14,
        Size = UDim2.fromScale(1, 1)
    }
    local t46 = {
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
    local v111 = #t46

    for v112, v113 in v108 do
        t46[v111 + v112] = v113
    end

    t24.BedCoinsList = src.createFragment({
        BedCoinsList = src.createElement(Empty, t45, t46)
    })

    return src.createFragment(t24)
end

local v114 = src2.new(src)(v5)

return {
    RobuxStore = src3.connect(function(p29, p30) -- line: 1031
        local t47 = {}

        for v115, v116 in p30 do
            t47[v115] = v116
        end

        t47.newPlayerBundleData = p29.Lobby.robuxStore.newPlayerBundleData
        t47.dailyStoreItems = p29.Lobby.robuxStore.dailyStoreItems
        t47.dailyPurchaseHistory = p29.Lobby.robuxStore.dailyPurchaseHistory
        t47.emotes = p29.Locker.emotes
        t47.winEffects = p29.Locker.winEffects
        t47.bedBreakEffects = p29.Locker.breakBedEffects
        t47.lobbyGadgets = p29.Locker.lobbyGadgets
        t47.titles = p29.Locker.titles
        t47.killEffects = p29.Locker.killEffects
        t47.OwnedKitSkins = p29.Bedwars.ownedKitSkins
        t47.OwnedKits = p29.Bedwars.ownedKits
        t47.BattlePassPaid = p29.BattlePass.paid

        return t47
    end)(v114)
}
