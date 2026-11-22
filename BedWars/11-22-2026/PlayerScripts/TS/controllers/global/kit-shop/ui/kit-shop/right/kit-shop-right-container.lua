-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoSizedText, Button, DeviceUtil = out.AudioCategory, out.AutoSizedText, out.Button, out.DeviceUtil
local Empty, Padding, AudioManager, TooltipContainer = out.Empty, out.Padding, out.AudioManager, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players, UserInputService = services.MarketplaceService, services.Players, services.UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local ConsumableStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableStatus
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, getSkinsForKit = v2.BedwarsKitSkinMeta, v2.getSkinsForKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util")
local getKitPriceBedCoins, getKitPriceRobuxAsync = v3.getKitPriceBedCoins, v3.getKitPriceRobuxAsync
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KitShopArmorTrimButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-armor-trim-button").KitShopArmorTrimButton
local KitShopBattlePassButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-battlepass-button").KitShopBattlePassButton
local KitShopContractButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-contract-button").KitShopContractButton
local KitShopEquipButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-equip-button").KitShopEquipButton
local KitShopGiftButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-gift-button").KitShopGiftButton
local KitShopKitSkinToggle = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-kit-skin-toggle").KitShopKitSkinToggle
local KitShopPurchaseButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-purchase-button").KitShopPurchaseButton
local KitShopReadLoreButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-read-lore-button").KitShopReadLoreButton
local KitShopRentKitBedCoinsButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-rent-kit-bedcoins-button").KitShopRentKitBedCoinsButton
local KitShopRentKitButton = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-rent-kit-button").KitShopRentKitButton
local KitShopVariantSelect = RuntimeLib.import(script, script.Parent, "kit-shop-buttons", "kit-shop-variant-select").KitShopVariantSelect
local KitShopShowcase = RuntimeLib.import(script, script.Parent, "kit-shop-showcase", "kit-shop-showcase").KitShopShowcase
local KitSkinList = RuntimeLib.import(script, script.Parent, "kit-skin-carousel", "kit-skin-list").KitSkinList
local KitShopRight = src.Component:extend("KitShopRight")

function KitShopRight.init(p1, p2) -- line: 59
    -- upvalues: Maid (copy), src (copy), BundleMeta (copy), getKitPriceRobuxAsync (copy), MarketplaceUtil (copy)
    p1.maid = Maid.new()

    p1.updateItemPrice = function() -- line: 61
        -- upvalues: p1 (copy), BundleMeta (copy), getKitPriceRobuxAsync (copy), MarketplaceUtil (copy)
        if p1.props.SelectedKit then
            getKitPriceRobuxAsync(p1.props.SelectedKit):andThen(function(p3) -- line: 64
                -- upvalues: p1 (copy)
                if p3 == nil then
                    return nil
                end

                p1:setState({
                    priceRobux = p3
                })
            end):catch(function(_) -- line: 72
                -- upvalues: p1 (copy)
                p1:setState({
                    priceRobux = -1
                })
            end)
        elseif p1.props.SelectedBundle then
            local v4 = BundleMeta[p1.props.SelectedBundle]
            local gamepassId = v4.gamepassId

            if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
                MarketplaceUtil.getGamePassProductInfoAsync(v4.gamepassId):andThen(function(p5) -- line: 82
                    -- upvalues: p1 (copy)
                    if (if p5 == nil then p5 else p5.PriceInRobux) == nil then
                        return nil
                    end

                    p1:setState({
                        priceRobux = p5.PriceInRobux
                    })
                end):catch(function() -- line: 94
                    -- upvalues: p1 (copy)
                    p1:setState({
                        priceRobux = -1
                    })
                end)
            else
                local devProductId = v4.devProductId

                if devProductId ~= 0 and devProductId == devProductId and devProductId then
                    MarketplaceUtil.getDevProductInfoAsync(v4.devProductId):andThen(function(p6) -- line: 103
                        -- upvalues: p1 (copy)
                        if (if p6 == nil then p6 else p6.PriceInRobux) == nil then
                            return nil
                        end

                        p1:setState({
                            priceRobux = p6.PriceInRobux
                        })
                    end):catch(function() -- line: 115
                        -- upvalues: p1 (copy)
                        p1:setState({
                            priceRobux = -1
                        })
                    end)
                end
            end
        end
    end

    p1:setState({
        purchased = false
    })

    if not (p2.SelectedKit and p2.store.Bedwars.equippedKitSkins) then
        return
    end

    p1:setState({
        selectedSkin = p2.store.Bedwars.equippedKitSkins[p2.SelectedKit] or src.None
    })
end

function KitShopRight.didUpdate(p7, p8, _) -- line: 133
    -- upvalues: src (copy)
    if p8.SelectedKit == p7.props.SelectedKit and p8.SelectedBundle == p7.props.SelectedBundle then
        return
    end

    p7:setState({
        purchased = false
    })

    if p7.props.SelectedKit and p7.props.store.Bedwars.equippedKitSkins then
        p7:setState({
            selectedSkin = p7.props.store.Bedwars.equippedKitSkins[p7.props.SelectedKit] or src.None
        })
    end

    p7.updateItemPrice()
end

function KitShopRight.didMount(p10) -- line: 147
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), UserInputService (copy), ClientStore (copy), BedwarsKitShop (copy), default (copy)
    if #UserInputService:GetConnectedGamepads() ~= 0 then
        p10.maid:GiveTask(UserInputService.InputBegan:Connect(function(p11, _) -- line: 149
            -- upvalues: p10 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitShop (copy)
            if p11.KeyCode ~= Enum.KeyCode.ButtonA then
                return
            end

            local v5

            if p10.props.SelectedKit then
                local ownedKits = p10.props.store.Bedwars.ownedKits
                local SelectedKit = p10.props.SelectedKit

                v5 = table.find(ownedKits, SelectedKit) ~= nil or not not BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p10.props.SelectedKit, p10.props.store.Bedwars.freeKitLevel)

                if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked then
                    v5 = true
                end
            else
                v5 = false
            end

            if v5 then
                p10:equipKit()
            else
                p10:purchaseWithRobux()
            end
        end))

        if not DeviceUtil.isHoarceKat() then
            p10.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
                actionId = "toggle-skin-gamepad",
                action = "Interact",
                boundFunction = function(_, p14, _) -- boundFunction | line: 175
                    -- upvalues: p10 (copy), ClientStore (copy), default (copy)
                    if p14 ~= Enum.UserInputState.Begin then
                        return nil
                    end

                    local v7 = not p10.props.store.Bedwars.useKitSkin

                    default.Client:Get("BedwarsSetUseKitSkin"):CallServerAsync({
                        useKitSkin = v7
                    }):andThen(function() -- line: 183
                    end):catch(function(p16) -- line: 184
                        warn(p16)
                    end)
                    ClientStore:dispatch({
                        type = "SetUseKitSkin",
                        useKitSkin = v7
                    })
                end,
                priority = Enum.ContextActionPriority.High.Value + 10
            }))
        end
    end

    p10.updateItemPrice()
end

function KitShopRight.willUnmount(p17) -- line: 198
    p17.maid:DoCleaning()
end

function KitShopRight.rentKit(p18) -- line: 201
    -- upvalues: KnitClient (copy), BedwarsKit (copy)
    if not p18.props.SelectedKit then
        return false
    end

    local SelectedKit = p18.props.SelectedKit

    if SelectedKit then
        local ownedKits = p18.props.store.Bedwars.ownedKits
        local SelectedKit2 = p18.props.SelectedKit

        SelectedKit = table.find(ownedKits, SelectedKit2) ~= nil
    end

    if p18.props.SelectedKit == BedwarsKit.NONE or SelectedKit then
        return false
    end

    return KnitClient.Controllers.KitRentalController:rentKit(p18.props.SelectedKit)
end

function KitShopRight.equipKit(p19) -- line: 218
    -- upvalues: AudioCategory (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
    local SelectedKit = p19.props.SelectedKit

    if not SelectedKit then
        return nil
    end

    default.Client:Get("BedwarsActivateKit"):CallServerAsync({
        kit = SelectedKit
    }):andThen(function(p20) -- line: 226
        -- upvalues: SelectedKit (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
        if p20 then
            AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                category = AudioCategory.UI
            })
            ClientStore:dispatch({
                type = "SetBedwarsKit",
                kit = SelectedKit
            })
        end
    end)
end

function KitShopRight.purchaseWithRobux(p21) -- line: 239
    -- upvalues: KnitClient (copy), MarketplaceService (copy), Players (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
    if not p21.props.SelectedKit or p21.props.SelectedKit == BedwarsKit.NONE then
        if p21.props.SelectedBundle then
            KnitClient.Controllers.LobbyBundleController:purchaseBundle(p21.props.SelectedBundle)
        end
    else
        local v8 = getBedwarsKitMeta(p21.props.SelectedKit)

        if v8.gamepassId ~= nil then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v8.gamepassId)
        elseif v8.devProductId ~= nil then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v8.devProductId)
        end
    end
end

function KitShopRight.render(p22) -- line: 251
    -- upvalues: AutoSizedText (copy), Button (copy), DeviceUtil (copy), Empty (copy), Padding (copy), TooltipContainer (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), ArmorTrimUtil (copy), getBattlePassMetadata (copy), BattlePassUtils (copy), BundleMeta (copy), ConsumableStatus (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getSkinsForKit (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), KitContractRewards (copy), Theme (copy), getKitPriceBedCoins (copy), PlaceUtil (copy), KitShopArmorTrimButton (copy), KitShopBattlePassButton (copy), KitShopContractButton (copy), KitShopEquipButton (copy), KitShopGiftButton (copy), KitShopKitSkinToggle (copy), KitShopPurchaseButton (copy), KitShopReadLoreButton (copy), KitShopRentKitBedCoinsButton (copy), KitShopRentKitButton (copy), KitShopVariantSelect (copy), KitShopShowcase (copy), KitSkinList (copy)
    local v9 = if p22.props.SelectedKit then getBedwarsKitMeta(p22.props.SelectedKit) else nil
    local v10 = p22.props.store.Bedwars.kit == p22.props.SelectedKit
    local v11 = p22.props.SelectedKit ~= BedwarsKit.NONE
    local v12 = p22.props.SelectedKit ~= BedwarsKit.NONE
    local v13, v14

    if DeviceUtil.isHoarceKat() or p22.props.SelectedBundle then
        v14 = false
    else
        local UnlockController = KnitClient.Controllers.UnlockController:isKitUnlocked(p22.props.SelectedKit or BedwarsKit.NONE)

        if UnlockController then
            local BLACK_LISTED_ARMOR_TRIM_KITS = ArmorTrimUtil.BLACK_LISTED_ARMOR_TRIM_KITS

            v13 = p22.props.SelectedKit or BedwarsKit.NONE
            v14 = table.find(BLACK_LISTED_ARMOR_TRIM_KITS, v13) == nil
        else
            v14 = UnlockController
        end
    end

    local SelectedKit = p22.props.SelectedKit and p22.props.SelectedKit ~= BedwarsKit.NONE and KitContractRewards[p22.props.SelectedKit] ~= nil

    if SelectedKit then
        local v15 = KitContractRewards[p22.props.SelectedKit]

        if v15 ~= nil then
            v15 = v15.disabled
        end

        SelectedKit = not v15
    end

    local v16 = SelectedKit or v12 or v14
    local MatchController, v17

    if DeviceUtil.isHoarceKat() then
        v17 = true
    else
        local v18 = p22.props.SelectedKit and KnitClient.Controllers.UnlockController:isKitUnlocked(p22.props.SelectedKit)

        if not v18 then
            MatchController = KnitClient.Controllers.MatchController

            if MatchController ~= nil then
                MatchController = MatchController:getQueueMeta()

                if MatchController ~= nil then
                    MatchController = MatchController.allowUnownedKits
                end
            end

            v18 = MatchController == true
        end

        v17 = not not v18
    end

    local v19 = not DeviceUtil.isHoarceKat() and not not (p22.props.SelectedKit and KnitClient.Controllers.UnlockController:isKitOwned(p22.props.SelectedKit))

    if not (p22.props.store.Bedwars.kit or p22.props.SelectedKit) then
        v10 = true
    end

    local v20, v21, v22

    for v23, v24 in (v1.entries(p22.props.store.Consumable.record)) do
        v21 = v23 - 1
        v21 = v24[1]
        v21 = v24[2]

        local v25 = v21.status == ConsumableStatus.ACTIVE

        if v25 then
            v22 = v21.extraData

            if v22 ~= nil then
                v22 = v22.rentedKit
            end

            v25 = v22 == p22.props.SelectedKit
        end

        if v25 == true then
            v20 = v24
            break
        end

        v20 = nil
    end

    if v20 ~= nil then
        v20 = v20[2]
    end

    MatchController = v20 == nil and not v19

    if MatchController then
        if v9 ~= nil then
            v9 = v9.disableKitRenting
        end

        MatchController = not v9
    end

    local v26 = not not MatchController

    MatchController = Players.LocalPlayer

    if MatchController ~= nil then
        MatchController = MatchController.DisplayName
    end

    if MatchController == nil then
        MatchController = "SnickTrix"
    end

    v13 = "Opt out of using a kit and play as yourself!"

    local v27, v28, v29, v30, v31, v32, v33, priceRobux, v34

    if not p22.props.SelectedKit or p22.props.SelectedKit == BedwarsKit.NONE then
        v28 = MatchController
        v32 = false
        v27 = v11
        v33 = v12
        v31 = false
        v30 = v13
        v34 = false
    else
        local v35 = getBedwarsKitMeta(p22.props.SelectedKit)
        local name, description = v35.name, v35.description
        local priceRobux2 = p22.state.priceRobux

        priceRobux = priceRobux2

        local v36 = v35.battlepassSeason == BattlePassUtils.BATTLE_PASS_SEASON

        v27 = not v35.notGiftable

        if v27 then
            v27 = v35.devProductId ~= nil or v35.gamepassId ~= nil
        end

        v31 = not v35.forceSkin

        local v37 = priceRobux2 ~= nil and priceRobux2 ~= -1 and not v19 and v12

        v34 = not not v35.lore
        v28 = name
        v29 = v35
        v30 = description
        v32 = v36
        v33 = v37
    end

    if p22.props.SelectedKit then
        v19 = getSkinsForKit(p22.props.SelectedKit)
    else
        v19 = {}
    end

    local v38, v39, v40, v42
    local v41 = v28

    if p22.props.SelectedKit and p22.state.selectedSkin then
        local v43

        if v19 ~= nil then
            local selectedSkin = p22.state.selectedSkin

            v43 = table.find(v19, selectedSkin) ~= nil
        else
            v43 = v19
        end

        if v43 then
            v38 = p22.state.selectedSkin
        else
            v40 = p22.props.store.Bedwars.equippedKitSkins

            if v40 ~= nil then
                v40 = v40[p22.props.SelectedKit]
            end

            v38 = v40
        end

        v39 = v38 and (if v19 == nil then v19 else table.find(v19, v38) ~= nil) and v38 ~= BedwarsKitSkin.DEFAULT

        if v39 then
            v42 = BedwarsKitSkinMeta[v38]
            v41 = BedwarsKitSkinMeta[v38].name
        end
    end

    local v44, v45, v46, v47, v48, v49, v50, v51, v52, v53

    if p22.props.SelectedBundle then
        local v54 = BundleMeta[p22.props.SelectedBundle]
        local v55, v56, v57, priceRobux2, v58

        if v54.kitShopBundle then
            v46 = v54.kitShopBundle.name
            v56 = false
            v57 = false
            v58 = true
            v51 = true
            v55 = v54.kitShopBundle.description
            priceRobux2 = p22.state.priceRobux
        else
            priceRobux2 = priceRobux
            v56 = v17
            v57 = v10
            v58 = v27
            v51 = v33
            v55 = v30
            v46 = v41
        end

        v40 = v54.rewards

        v39 = function(p23) -- line: 447
            return if p23.kit then p23.kit else nil
        end

        local t4 = {}

        v22 = 0

        for v59, v60 in v40 do
            v45 = v59 - 1
            v44 = if v60.kit then v60.kit else nil

            if v44 ~= nil then
                v22 += 1
                t4[v22] = v44
            end
        end

        v40 = true

        for v61, v62 in t4 do
            v45 = v61 - 1
            v39 = p22.props.store.Bedwars.ownedKits

            if table.find(v39, v62) == nil then
                v40 = false
                break
            end

            v40 = true
        end

        v53 = v58
        v45 = not v40 and v51
        v47 = v46
        v48 = v55
        v49 = v56
        v50 = v57
        v52 = priceRobux2
    else
        v52 = priceRobux
        v49 = v17
        v50 = v10
        v53 = v27
        v45 = v33
        v48 = v30
        v47 = v41
    end

    v39 = {
        BorderSizePixel = 0,
        Size = p22.props.Size,
        Position = p22.props.Position,
        BackgroundColor3 = Theme.backgroundSecondary
    }
    v40 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        })
    }
    v21 = #v40
    v22 = {
        Size = UDim2.fromScale(1, 0.3),
        SelectedKit = p22.props.SelectedKit or nil,
        SelectedSkin = v38
    }

    local kitShopBundle

    if p22.props.SelectedBundle then
        kitShopBundle = BundleMeta[p22.props.SelectedBundle].kitShopBundle

        if kitShopBundle ~= nil then
            kitShopBundle = kitShopBundle.image
        end
    end

    v22.ItemImage = kitShopBundle
    v22.store = p22.props.store
    v40[v21 + 1] = src.createElement(KitShopShowcase, v22)

    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.7)
    }

    v22 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0),
            PaddingBottom = UDim.new(0.03, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    v21 = #v22
    v21 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.4)
    }
    kitShopBundle = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.03, 0)
        })
    }

    local v63 = #kitShopBundle
    local v64 = {
        SizeConstraint = "RelativeXX",
        Size = UDim2.fromScale(1, 0.15)
    }

    v44 = src.createElement

    local v65 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextXAlignment = "Left",
        Text = v47,
        Size = UDim2.fromScale(0.75, 1),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        AutoLocalize = p22.props.SelectedKit ~= BedwarsKit.NONE
    }
    local v66 = src.createElement
    local v67 = {
        MaxTextSize = DeviceUtil.isSmallScreen() and 20 or 28
    }
    local t6 = { v44("TextLabel", v65, { v66("UITextSizeConstraint", v67) }) }

    v46 = #t6

    if v29 == nil or v29.battlepassSeason == nil then
        v44 = false
    else
        v44 = src.createElement
        v65 = {
            Size = UDim2.fromScale(0.25, 0.75),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            BackgroundColor3 = Theme.backgroundPrimary
        }
        v66 = src.createElement
        v67 = {
            BackgroundTransparency = 1,
            TextScaled = true,
            AutoLocalize = true
        }
        v67.Text = "S" .. tostring(getBattlePassMetadata(v29.battlepassSeason).seasonNumber)
        v67.Size = UDim2.fromScale(0.5, 1)
        v67.AnchorPoint = Vector2.new(0, 0.5)
        v67.Position = UDim2.fromScale(0.1, 0.5)
        v67.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        v67.TextColor3 = Color3.fromRGB(255, 255, 255)
        v67.TextXAlignment = Enum.TextXAlignment.Left
        v66 = v66("TextLabel", v67)

        local v68 = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Image = getBattlePassMetadata(v29.battlepassSeason).icon
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0.05, 0)
            })
        })

        v67 = src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        })
        v44 = v44("Frame", v65, {
            v66,
            v68,
            v67,
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    TextSize = 26,
                    Text = "Season " .. tostring(getBattlePassMetadata(v29.battlepassSeason).seasonNumber),
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    end

    if v44 then
        t6[v46 + 1] = v44
    end

    kitShopBundle[v63 + 1] = src.createElement(Empty, v64, t6)

    local v69 = v63 + 2

    v65 = src.createElement
    v66 = {
        BackgroundTransparency = 1,
        Font = "Roboto",
        TextScaled = true,
        RichText = true,
        TextTransparency = 0.3,
        TextXAlignment = "Left",
        TextYAlignment = "Top",
        Text = v48,
        Size = UDim2.fromScale(1, 0.77),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }
    kitShopBundle[v69] = v65("TextLabel", v66, {
        src.createElement("UITextSizeConstraint", {
            MinTextSize = 12,
            MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 22
        })
    })
    v22.KitInfo = src.createElement(Empty, v21, kitShopBundle)
    v44 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.57)
    }
    t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    v64 = #t6

    local t10

    if v19 then
        v63 = p22.props.SelectedKit

        if v63 then
            v69 = src.createElement
            t10 = {
                Size = UDim2.fromScale(1, 0.42000000000000004),
                Kit = p22.props.SelectedKit,
                Skins = v19,
                SelectedSkin = v38
            }

            function t10.SetSelectedSkin(p24) -- line: 650
                -- upvalues: p22 (copy)
                p22:setState({
                    selectedSkin = p24
                })
            end

            t10.store = p22.props.store
            v63 = v69(KitSkinList, t10)
        end
    else
        v63 = v19
    end

    if v63 then
        t6[v64 + 1] = v63
    end

    v64 = #t6
    v63 = p22.props.SelectedKit ~= BedwarsKit.NONE

    if v63 then
        kitShopBundle = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.075)
        }
        v21 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0.05, 0)
            })
        }
        v46 = #v21
        v48 = v31 and src.createElement(KitShopKitSkinToggle, {
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.4, 1),
            UseKitSkin = p22.props.store.Bedwars.useKitSkin
        })

        if v48 then
            v21[v46 + 1] = v48
        end

        v46 = #v21
        v48 = p22.state.selectedSkin and v38

        local v70

        if v48 then
            local v71 = if v42 == nil then v42 else v42.variantOfSkin

            if v71 then
                v69 = src.createElement
                t10 = {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.55, 1),
                    SelectedSkin = v38
                }

                function t10.SetSelectedSkin(p25) -- line: 697
                    -- upvalues: p22 (copy)
                    p22:setState({
                        selectedSkin = p25
                    })
                end

                t10.store = p22.props.store
                v70 = v69(KitShopVariantSelect, t10)
            else
                v70 = v71
            end
        else
            v70 = v48
        end

        if v70 then
            v21[v46 + 1] = v70
        end

        v63 = src.createElement(Empty, kitShopBundle, v21)
    end

    if v63 then
        t6[v64 + 1] = v63
    end

    v64 = #t6

    local v72 = false
    local v73 = false
    local v74 = false
    local v75 = false
    local v76 = false
    local v77 = false

    if v49 then
        v77 = true
    else
        v72 = true
    end

    if v72 then
        if v32 then
            v74 = true
        else
            v73 = true
        end
    end

    v72 = false

    local v78

    if v73 then
        if v29 ~= nil then
            v72 = true
        else
            v78 = false
            v75 = true
        end
    end

    v73 = false

    if v72 then
        if v29.battlepassSeason ~= nil then
            v73 = true
        else
            v76 = true
        end
    end

    v72 = false

    if v73 then
        v78 = true
        v75 = true
    end

    v73 = false

    if v76 then
        v78 = false
        v75 = true
    end

    v76 = false

    local v79

    if v75 then
        if v78 then
            v76 = true
        else
            v79 = v78
            v73 = true
        end
    end

    v75 = false

    local v80

    if v76 then
        local seasonNumber = getBattlePassMetadata(v29.battlepassSeason).seasonNumber

        if seasonNumber ~= nil then
            v80 = seasonNumber
            v72 = true
        else
            v75 = true
        end
    end

    v76 = false

    if v75 then
        v80 = 1e999
        v72 = true
    end

    v75 = false

    if v72 then
        if v80 < 10 then
            v76 = true
        else
            v75 = true
        end
    end

    if v75 then
        v79 = false
        v73 = true
    end

    v75 = false

    if v76 then
        v79 = true
        v73 = true
    end

    v76 = false

    if v73 then
        if v79 then
            v75 = true
        else
            v76 = true
        end
    end

    local v81

    if v76 then
        v81 = src.createElement(Empty, {
            Size = UDim2.fromScale(0.8, 1)
        })
        v77 = false
    end

    if v75 then
        v81 = src.createElement(Button, {
            Text = "Unobtainable",
            BackgroundColor3 = Theme.Gray,
            OnClick = function() -- OnClick | line: 744
            end,
            Size = UDim2.fromScale(0.8, 1)
        })
        v77 = false
    end

    if v74 then
        v81 = src.createElement(KitShopBattlePassButton, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.8, 1)
        })
        v77 = false
    end

    if v77 then
        v81 = src.createElement
        v66 = {
            Size = UDim2.fromScale(1, 1),
            Equipped = v50
        }

        function v66.EquipKit() -- line: 720
            -- upvalues: p22 (copy)
            p22:equipKit()
        end

        v66.ActiveRental = v20
        v81 = v81(KitShopEquipButton, v66)
    end

    v42 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.145)
    }
    v65 = src.createElement
    v66 = {
        FillDirection = "Horizontal",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder"
    }
    v66.HorizontalAlignment = v49 and "Left" or "Right"
    v66.Padding = UDim.new(0.05, 0)
    v29 = { v65("UIListLayout", v66) }
    v29[#v29 + 1] = v81
    t6.EquipButtonContainer = src.createElement(Empty, v42, v29)

    local v82

    if v45 then
        v42 = {
            LayoutOrder = 4,
            Size = UDim2.fromScale(1, 0.145)
        }
        v29 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.04, 0)
            })
        }
        v20 = #v29

        if v52 ~= nil then
            v81 = src.createElement
            v66 = {
                LayoutOrder = 1,
                PurchaseButtonType = "Robux",
                Size = UDim2.fromScale(0.48, 1)
            }

            function v66.Purchase() -- line: 787
                -- upvalues: p22 (copy)
                p22:purchaseWithRobux()
            end

            v66.Price = v52
            v31 = v81(KitShopPurchaseButton, v66)
        else
            v31 = false
        end

        if v31 then
            v29[v20 + 1] = v31
        end

        v20 = #v29
        v31 = p22.props.SelectedKit

        if v31 then
            v31 = p22.props.SelectedKit ~= BedwarsKit.NONE and v52 ~= nil
        end

        if v31 then
            local t11 = {
                LayoutOrder = 1,
                PurchaseButtonType = "BedCoin",
                Size = UDim2.fromScale(0.48, 1),
                Purchase = function() -- Purchase | line: 802
                    -- upvalues: p22 (copy), KnitClient (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
                    local v83, bedCoinProduct

                    if p22.props.SelectedKit and p22.props.SelectedKit ~= BedwarsKit.NONE then
                        v83 = getBedwarsKitMeta(p22.props.SelectedKit)
                        bedCoinProduct = v83.bedCoinProduct

                        if bedCoinProduct ~= nil then
                            bedCoinProduct = bedCoinProduct.bedCoinProductId
                        end

                        if bedCoinProduct ~= 0 and bedCoinProduct == bedCoinProduct and bedCoinProduct then
                            KnitClient.Controllers.BedCoinProductPurchaseController:purchase({
                                productId = v83.bedCoinProduct.bedCoinProductId
                            })
                        end
                    end
                end
            }

            v82 = getKitPriceBedCoins(p22.props.SelectedKit)

            if v82 == nil then
                v82 = 0
            end

            t11.Price = v82
            v31 = src.createElement(KitShopPurchaseButton, t11)
        end

        if v31 then
            v29[v20 + 1] = v31
        end

        v45 = src.createElement(Empty, v42, v29)
    end

    if v45 then
        t6[v64 + 1] = v45
    end

    v64 = #t6

    if v16 then
        v52 = {
            LayoutOrder = 5,
            Size = UDim2.fromScale(1, 0.145)
        }

        local t12 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.04, 0)
            })
        }

        v51 = #t12
        v49 = p22.props.SelectedKit

        if v49 then
            if v26 then
                v82 = src.createElement
                v66 = {
                    LayoutOrder = 4,
                    Size = UDim2.fromScale(0.15, 0.9),
                    SelectedKit = p22.props.SelectedKit
                }

                function v66.RentKit() -- line: 856
                    -- upvalues: p22 (copy)
                    return p22:rentKit()
                end

                v49 = v82(KitShopRentKitButton, v66)
            else
                v49 = v26
            end
        end

        if v49 then
            t12[v51 + 1] = v49
        end

        v51 = #t12
        v82 = PlaceUtil.isLobbyServer()

        if v82 then
            v49 = p22.props.SelectedKit

            if v49 then
                if v26 then
                    v82 = src.createElement
                    v66 = {
                        LayoutOrder = 4,
                        Size = UDim2.fromScale(0.15, 0.9),
                        SelectedKit = p22.props.SelectedKit
                    }

                    function v66.OnClick() -- line: 868
                        -- upvalues: p22 (copy), KnitClient (copy)
                        if p22.props.SelectedKit then
                            KnitClient.Controllers.KitRentalController:promptBedCoinPurchaseKitRental(p22.props.SelectedKit)
                        end
                    end

                    v26 = v82(KitShopRentKitBedCoinsButton, v66)
                end
            else
                v26 = v49
            end
        else
            v26 = v82
        end

        if v26 then
            t12[v51 + 1] = v26
        end

        v51 = #t12

        local v84 = v53 and src.createElement(KitShopGiftButton, {
            LayoutOrder = 100,
            Size = UDim2.fromScale(0.15, 0.9),
            GiftType = if not p22.props.SelectedKit then p22.props.SelectedBundle or BedwarsKit.NONE elseif p22.props.SelectedKit == BedwarsKit.NONE then p22.props.SelectedBundle or BedwarsKit.NONE else p22.props.SelectedKit
        })

        if v84 then
            t12[v51 + 1] = v84
        end

        v51 = #t12
        v84 = p22.props.SelectedKit and SelectedKit and src.createElement(KitShopContractButton, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.15, 0.9),
            SelectedKit = p22.props.SelectedKit
        })

        if v84 then
            t12[v51 + 1] = v84
        end

        v51 = #t12
        v84 = p22.props.SelectedKit and v34 and src.createElement(KitShopReadLoreButton, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.15, 0.9),
            SelectedKit = p22.props.SelectedKit
        })

        if v84 then
            t12[v51 + 1] = v84
        end

        v51 = #t12

        local createElement = PlaceUtil.isLobbyServer()
        local createElement2, KitShopArmorTrimButton2, t14, v85, v86

        if createElement then
            if v14 then
                createElement2 = src.createElement
                KitShopArmorTrimButton2 = KitShopArmorTrimButton
                t14 = {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.15, 0.9)
                }
                v85 = p22.props.SelectedKit or BedwarsKit.NONE
                t14.SelectedKit = v85
                v86 = createElement2(KitShopArmorTrimButton2, t14)
            else
                v86 = v14
            end
        else
            v86 = createElement
        end

        if v86 then
            t12[v51 + 1] = v86
        end

        v16 = src.createElement(Empty, v52, t12)
    end

    if v16 then
        t6[v64 + 1] = v16
    end

    v22.KitActions = src.createElement(Empty, v44, t6)
    v40.BottomSection = src.createElement(Empty, t5, v22)

    return src.createFragment({
        KitShopRight = src.createElement("Frame", v39, v40)
    })
end

return {
    KitShopRight = KitShopRight
}
