-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, DividerComponent, Empty = out.ColorUtil, out.DeviceUtil, out.DividerComponent, out.Empty
local AudioManager, UILayers = out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local PurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "purchase-button").PurchaseButton
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ConsumableStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableStatus
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util")
local getKitPriceBedCoins, getKitPriceRobuxAsync, getKitRentalBedCoinProduct, getKitSkinPriceRobuxAsync = v2.getKitPriceBedCoins, v2.getKitPriceRobuxAsync, v2.getKitRentalBedCoinProduct, v2.getKitSkinPriceRobuxAsync
local SquareImageButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "square-image-button").SquareImageButton
local KitDetailsEquipButton = RuntimeLib.import(script, script.Parent, "kit-details-equip-button").KitDetailsEquipButton

local function v3(p1, p2) -- line: 37
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), MarketplaceService (copy), Players (copy), PurchaseButton (copy), ClientStore (copy), BedwarsAppIds (copy), ConsumableStatus (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), GiftUtils (copy), BedwarsImageId (copy), default (copy), GameSound (copy), getKitPriceBedCoins (copy), getKitPriceRobuxAsync (copy), getKitRentalBedCoinProduct (copy), getKitSkinPriceRobuxAsync (copy), SquareImageButton (copy), KitDetailsEquipButton (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(p1.store.Bedwars.kit or BedwarsKit.NONE)
    local v6, v7 = useState({
        robux = nil,
        bedcoins = nil
    })
    local v8, v9 = useState(nil)

    useEffect(function() -- line: 46
        -- upvalues: p1 (copy), v7 (copy), getKitPriceBedCoins (copy), getKitPriceRobuxAsync (copy)
        task.spawn(function() -- line: 47
            -- upvalues: p1 (copy), v7 (copy), getKitPriceBedCoins (copy), getKitPriceRobuxAsync (copy)
            local v10 = getKitPriceBedCoins(p1.SelectedKit)
            local v11, v12 = getKitPriceRobuxAsync(p1.SelectedKit):await()

            if not v11 then
                v12 = nil
            end

            v7({
                robux = v12,
                bedcoins = v10
            })
        end)
    end, { p1.SelectedKit })
    useEffect(function() -- line: 56
        -- upvalues: p1 (copy), v9 (copy), getKitSkinPriceRobuxAsync (copy)
        task.spawn(function() -- line: 57
            -- upvalues: p1 (copy), v9 (copy), getKitSkinPriceRobuxAsync (copy)
            if p1.SelectedKitSkin then
                local v13, v14 = getKitSkinPriceRobuxAsync(p1.SelectedKitSkin):await()

                if v13 then
                    v9(v14)
                end
            end
        end)
    end, { p1.SelectedKitSkin })
    useEffect(function() -- line: 66
        -- upvalues: p1 (copy), v5 (copy), BedwarsKit (copy)
        v5(p1.store.Bedwars.kit or BedwarsKit.NONE)
    end, { p1.store.Bedwars.kit })

    local v15 = getBedwarsKitMeta(p1.SelectedKit)
    local product = if p1.SelectedKitSkin then BedwarsKitSkinMeta[p1.SelectedKitSkin] else nil
    local v16, v17

    if p1.SelectedKitSkin then
        local v18 = p1.SelectedKitSkin == BedwarsKitSkin.DEFAULT

        if v18 then
            v16 = v18
        elseif DeviceUtil.isHoarceKat() then
            local ownedKitSkins = p1.store.Bedwars.ownedKitSkins
            local SelectedKitSkin = p1.SelectedKitSkin

            v16 = table.find(ownedKitSkins, SelectedKitSkin) ~= nil
        else
            v16 = KnitClient.Controllers.UnlockController:isKitSkinUnlocked(p1.SelectedKitSkin)
        end

        if product ~= nil then
            product = product.product

            if product ~= nil then
                product = product.devProductId
            end
        end

        v17 = product ~= nil
    else
        v16 = false
        v17 = false
    end

    local v19 = v4 == p1.SelectedKit
    local v20 = false
    local v21 = false
    local v22

    if DeviceUtil.isHoarceKat() then
        v22 = p1.SelectedKit == BedwarsKit.NONE or v15.freeKit

        if not v22 then
            local ownedKits = p1.store.Bedwars.ownedKits
            local SelectedKit = p1.SelectedKit

            v22 = table.find(ownedKits, SelectedKit) ~= nil
        end
    else
        v22 = KnitClient.Controllers.UnlockController:isKitOwned(p1.SelectedKit)
    end

    local v23 = not not v22
    local v24 = not v23 and p1.SelectedKit ~= BedwarsKit.NONE
    local v25

    if v24 then
        local robux = v6.robux
        local v26 = false

        if robux == 0 then
        elseif robux == robux and robux then
            v25 = robux
            v26 = true
        end

        if not v26 then
            v25 = v6.bedcoins
        end
    else
        v25 = v24
    end

    local v27 = v25 ~= 0 and v25 == v25 and not not v25
    local v28

    if DeviceUtil.isHoarceKat() then
        v28 = p1.SelectedKit == BedwarsKit.NONE or getBedwarsKitMeta(p1.SelectedKit).freeKit

        if not v28 then
            local ownedKits = p1.store.Bedwars.ownedKits
            local SelectedKit = p1.SelectedKit

            v28 = table.find(ownedKits, SelectedKit) ~= nil
        end

        v20 = v28
    else
        local v29 = KnitClient.Controllers.UnlockController:isKitUnlocked(p1.SelectedKit)

        if not v29 then
            local MatchController = KnitClient.Controllers.MatchController

            if MatchController ~= nil then
                MatchController = MatchController:getQueueMeta()

                if MatchController ~= nil then
                    MatchController = MatchController.allowUnownedKits
                end
            end

            v29 = MatchController == true
        end

        if v29 then
            v20 = true
            v28 = true
        else
            v28 = false
        end
    end

    local v30 = not v15.notGiftable and (v15.devProductId ~= nil or v15.gamepassId ~= nil) and GiftUtils.isKitGift(p1.SelectedKit) and p1.SelectedKit ~= BedwarsKit.NONE
    local v31 = v17 and (if p1.SelectedKitSkin then GiftUtils.isKitSkinGift(p1.SelectedKitSkin) else false)
    local v32

    for v33, v34 in (v1.entries(p1.store.Consumable.record)) do
        local _ = v33 - 1
        local _ = v34[1]
        local v35 = v34[2]
        local v36 = v35.status == ConsumableStatus.ACTIVE

        if v36 then
            local extraData = v35.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v36 = extraData == p1.SelectedKit
        end

        if v36 == true then
            v32 = v34
            break
        end

        v32 = nil
    end

    if v32 ~= nil then
        v32 = v32[2]
    end

    local v37 = v32 ~= nil
    local v38 = getKitRentalBedCoinProduct(p1.SelectedKit)
    local v39 = if v38 == nil then v38 else v38.purchaseData
    local v40 = not v37 and not v23 and not v15.disableKitRenting and v38 ~= nil

    if v40 then
        if v39 ~= nil then
            v39 = v39.productType
        end

        v40 = v39 == "RentKit" and not v28
    end

    local v41 = not not v40
    local store

    if p1.SelectedKit then
        store = p1.store

        if store ~= nil then
            store = store.Bedwars.favoriteKits[p1.SelectedKit] ~= nil
        end

        if store == nil then
            store = false
        end

        v21 = store
    else
        store = false
    end

    local t2 = {
        Title = "PURCHASE KIT",
        Size = UDim2.new(0.85, -10, 1, 0)
    }
    local t3 = {}
    local v42 = #t3
    local robux = v6.robux
    local t4 = if robux ~= 0 and robux == robux and robux then {
        {
            robux = v6.robux
        }
    } else {}
    local v43 = #t4

    table.move(t4, 1, v43, v42 + 1, t3)

    local v44 = v42 + v43
    local bedcoins = v6.bedcoins
    local t5 = if bedcoins ~= 0 and bedcoins == bedcoins and bedcoins then {
        {
            bedcoin = v6.bedcoins
        }
    } else {}

    table.move(t5, 1, #t5, v44 + 1, t3)
    t2.Cost = t3

    local robux2 = v6.robux

    t2.BackgroundColor3 = if robux2 ~= 0 and robux2 == robux2 and robux2 then Color3.fromRGB(255, 224, 107) else nil
    t2.Selectable = true

    t2.OnClick = function() -- line: 251
        -- upvalues: p1 (copy), v6 (copy), v15 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), MarketplaceService (copy), Players (copy), PurchaseButton (copy), BedwarsAppIds (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local t6 = {}
        local robux = v6.robux

        if robux ~= 0 and robux == robux and robux then
            table.insert(t6, (src.createElement(PurchaseButton, {
                Selectable = true,
                Size = UDim2.new(0.25, 0, 1, 0),
                Cost = {
                    {
                        robux = v6.robux
                    }
                },
                OnClick = function() -- OnClick | line: 263
                    -- upvalues: p1 (copy), v15 (copy), Flamework (copy), MarketplaceService (copy), Players (copy), BedwarsAppIds (copy)
                    local function v46() -- line: 264
                        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                            SelectedKit = p1.SelectedKit
                        })
                    end

                    if v15.gamepassId ~= nil then
                        MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v15.gamepassId)
                        v46()
                    elseif v15.devProductId ~= nil then
                        MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v15.devProductId)
                        v46()
                    end
                end
            })))
        end

        local bedcoins = v6.bedcoins

        if bedcoins ~= 0 and bedcoins == bedcoins and bedcoins then
            table.insert(t6, (src.createElement(PurchaseButton, {
                Selectable = true,
                Size = UDim2.new(0.25, 0, 1, 0),
                Cost = {
                    {
                        bedcoin = v6.bedcoins
                    }
                },
                BackgroundColor3 = Color3.fromRGB(255, 224, 107),
                OnClick = function() -- OnClick | line: 291
                    -- upvalues: p1 (copy), v15 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                    local bedCoinProduct = v15.bedCoinProduct

                    if bedCoinProduct ~= nil then
                        bedCoinProduct = bedCoinProduct.bedCoinProductId
                    end

                    if bedCoinProduct ~= 0 and bedCoinProduct == bedCoinProduct and bedCoinProduct then
                        KnitClient.Controllers.BedCoinProductPurchaseController:purchase({
                            productId = v15.bedCoinProduct.bedCoinProductId
                        })
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                            SelectedKit = p1.SelectedKit
                        })
                    end
                end
            })))
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP, {
            Description = "Please select your payment method.",
            Title = "Purchase " .. v15.name .. " Kit",
            Image = v15.renderImage,
            Buttons = t6,
            OnExit = function() -- OnExit | line: 316
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
            end,
            OnBack = function() -- OnBack | line: 319
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = p1.SelectedKit
                })
            end
        })
    end

    t2.LayoutOrder = 0

    local v48 = src.createElement(PurchaseButton, t2)
    local v49 = src.createElement("Frame", {
        LayoutOrder = 2,
        BackgroundTransparency = 0.5,
        Size = UDim2.new(0.85, -10, 1, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.5)
                })
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = "UNOBTAINABLE",
            TextTransparency = 0.4,
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })
    local t7 = {}

    for v50, v51 in p1 do
        t7[v50] = v51
    end

    t7.SelectedKit = nil
    t7.SelectedKitSkin = nil
    t7.store = nil

    local t8 = {}

    for v52, v53 in t7 do
        t8[v52] = v53
    end

    local SelectedKitSkin = p1.SelectedKitSkin and v8 ~= nil and v17

    if SelectedKitSkin then
        local t9 = {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.33)
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 10),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            if v16 then src.createElement("Frame", {
                LayoutOrder = 0,
                Size = UDim2.new(0.85, -10, 1, 0),
                BackgroundColor3 = Color3.fromRGB(204, 194, 61)
            }, {
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Text = "OWNED KIT SKIN",
                    TextTransparency = 0.4,
                    Size = UDim2.fromScale(0.8, 0.8),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.1, 0)
                    }),
                    src.createElement("UIGradient", {
                        Rotation = 90,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(1, 0.5)
                        })
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            }) else src.createElement(PurchaseButton, {
                Title = "PURCHASE KIT SKIN",
                Selectable = true,
                LayoutOrder = 0,
                Size = UDim2.new(0.85, -10, 1, 0),
                Cost = {
                    {
                        robux = v8
                    }
                },
                OnClick = function() -- OnClick | line: 400
                    -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)
                    KnitClient.Controllers.KitSkinController:purchaseKitSkin(p1.SelectedKitSkin, p1.SelectedKit)
                end
            })
        }
        local v56 = #t10

        v31 = v31 and src.createElement(SquareImageButton, {
            Selectable = true,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.15, 1),
            BackgroundColor3 = Color3.fromRGB(84, 214, 235),
            Image = BedwarsImageId.GIFT_SOLID,
            OnClick = function() -- OnClick | line: 448
                -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), BedwarsAppIds (copy), GameSound (copy)
                local v57 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

                if v57:isAppOpen(BedwarsAppIds.GIFTING) then
                    return nil
                end

                AudioManager:playAudio(GameSound.UI_CLICK)
                v57:openApp(BedwarsAppIds.GIFTING, {
                    GiftType = p1.SelectedKitSkin
                }, UILayers.OVERLAY)
            end
        })

        if v31 then
            t10[v56 + 1] = v31
        end

        SelectedKitSkin = src.createElement(Empty, t9, t10)
    end

    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v58 = #t13

    if SelectedKitSkin then
        t13[v58 + 1] = SelectedKitSkin
    end

    local v59 = #t13
    local SelectedKitSkin2 = p1.SelectedKitSkin and v8 ~= nil and v17 and src.createElement(DividerComponent, {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 2),
        BarColor = {
            Transparency = 0.5
        }
    })

    if SelectedKitSkin2 then
        t13[v59 + 1] = SelectedKitSkin2
    end

    local v60 = #t13
    local t14 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.33)
    }
    local v61 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    if v28 then
        v49 = src.createElement(KitDetailsEquipButton, {
            LayoutOrder = 2,
            Size = UDim2.new(0.85, -10, 1, 0),
            SelectedKit = p1.SelectedKit,
            Equipped = v19,
            ActiveRental = v32
        })
    elseif v27 then
        v49 = v48
    end

    local t15 = {
        v61,
        v49
    }
    local v62 = #t15
    local v63 = v30 and src.createElement(SquareImageButton, {
        Selectable = true,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.15, 1),
        BackgroundColor3 = Color3.fromRGB(84, 214, 235),
        Image = BedwarsImageId.GIFT_SOLID,
        OnClick = function() -- OnClick | line: 516
            -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), BedwarsAppIds (copy), GameSound (copy)
            local v64 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

            if v64:isAppOpen(BedwarsAppIds.GIFTING) then
                return nil
            end

            AudioManager:playAudio(GameSound.UI_CLICK)
            v64:openApp(BedwarsAppIds.GIFTING, {
                GiftType = p1.SelectedKit
            }, UILayers.OVERLAY)
        end
    })

    if v63 then
        t15[v62 + 1] = v63
    end

    t13[v60 + 1] = src.createElement(Empty, t14, t15)

    local v65 = v28 and v27 and src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.33)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        v48,
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.15, 1)
        })
    })

    if v65 then
        t13[v60 + 2] = v65
    end

    local v66 = #t13

    if v41 then
        local t17 = {
            Title = "RENT KIT",
            Size = UDim2.new(0.85, -10, 1, 0)
        }

        t17.Cost = {
            {
                custom = 1,
                Image = BedwarsImageId.KIT_RENTAL_PASS_ALL
            },
            {
                bedcoin = if v38 == nil then v38 else v38.cost
            }
        }
        t17.BackgroundColor3 = Color3.fromRGB(255, 224, 107)
        t17.Selectable = true

        t17.OnClick = function() -- line: 572
            -- upvalues: p1 (copy), v15 (copy), v38 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), PurchaseButton (copy), BedwarsAppIds (copy), BedwarsImageId (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            local v67 = false
            local v68 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            local PURCHASE_OPTIONS_SCREEN_APP = BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP
            local t20 = {
                Description = "Please select your payment method.",
                Title = "Rent " .. v15.name .. " Kit",
                Image = v15.renderImage
            }
            local t21 = {
                Size = UDim2.new(0.25, 0, 1, 0)
            }
            local v69 = v38

            if v38 ~= nil then
                v69 = v38.cost
            end

            t21.Cost = {
                {
                    bedcoin = v69
                }
            }
            t21.BackgroundColor3 = Color3.fromRGB(255, 224, 107)
            t21.Selectable = true

            t21.OnClick = function() -- line: 596
                -- upvalues: v67 (ref), p1 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                if v67 then
                    return nil
                end

                v67 = true

                local function v70() -- line: 601
                    -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                        SelectedKit = p1.SelectedKit
                    })
                end

                if KnitClient.Controllers.KitRentalController:promptBedCoinPurchaseKitRental(p1.SelectedKit) then
                    v70()

                    return
                end

                v67 = false

                return nil
            end

            t20.Buttons = {
                src.createElement(PurchaseButton, t21),
                src.createElement(PurchaseButton, {
                    Selectable = true,
                    Size = UDim2.new(0.25, 0, 1, 0),
                    Cost = {
                        {
                            custom = 1,
                            Image = BedwarsImageId.KIT_RENTAL_PASS_ALL
                        }
                    },
                    BackgroundColor3 = Color3.fromRGB(255, 224, 107),
                    OnClick = function() -- OnClick | line: 622
                        -- upvalues: v67 (ref), p1 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                        if v67 then
                            return nil
                        end

                        v67 = true

                        local function v71() -- line: 627
                            -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                                SelectedKit = p1.SelectedKit
                            })
                        end

                        if KnitClient.Controllers.KitRentalController:rentKit(p1.SelectedKit) then
                            v71()
                        else
                            v67 = false
                        end
                    end
                })
            }

            t20.OnExit = function() -- line: 641
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
            end

            t20.OnBack = function() -- line: 644
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PURCHASE_OPTIONS_SCREEN_APP)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = p1.SelectedKit
                })
            end

            v68:openApp(PURCHASE_OPTIONS_SCREEN_APP, t20)
        end

        t17.LayoutOrder = 0
        v41 = src.createElement(PurchaseButton, t17)
    end

    local t23 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.33)
    }
    local t24 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v72 = #t24

    if v41 then
        t24[v72 + 1] = v41
    end

    local v73 = #t24
    local v74 = if v28 then src.createElement(SquareImageButton, {
        Selectable = true,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.15, 1),
        Image = if store then BedwarsImageId.STAR_ALT_SOLID else BedwarsImageId.STAR_ALT_OUTLINE,
        ImageTransparency = store and 0 or 0.5,
        BackgroundColor3 = Color3.fromRGB(51, 51, 51),
        OnClick = function() -- OnClick | line: 679
            -- upvalues: p1 (copy), v20 (ref), v21 (ref), DeviceUtil (copy), ClientStore (copy), default (copy)
            if v21 then
                ClientStore:dispatch({
                    type = "RemoveFavoriteKit",
                    kit = p1.SelectedKit
                })
            else
                if not v20 then
                    return nil
                end

                ClientStore:dispatch({
                    type = "AddFavoriteKit",
                    kit = p1.SelectedKit
                })
            end

            local store = p1.store

            if store ~= nil then
                store = store.Bedwars.favoriteKits
            end

            if store and not DeviceUtil.isHoarceKat() then
                local FavoriteKitUpdate = default.Client:Get("FavoriteKitUpdate")
                local store2 = p1.store

                if store2 ~= nil then
                    store2 = store2.Bedwars.favoriteKits
                end

                FavoriteKitUpdate:SendToServer({
                    favoriteKits = store2
                })
            end
        end
    })
        elseif v30 then src.createElement(Empty, {
            Size = UDim2.fromScale(0.15, 1)
        })
        else nil

    if v74 then
        t24[v73 + 1] = v74
    end

    t13[v66 + 1] = src.createElement(Empty, t23, t24)

    return src.createElement(Empty, t8, t13)
end

return {
    KitDetailsKitActionButtons = src2.new(src)(v3)
}
