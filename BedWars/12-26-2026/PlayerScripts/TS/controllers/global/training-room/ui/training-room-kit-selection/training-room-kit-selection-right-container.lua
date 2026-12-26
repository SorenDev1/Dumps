-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players, UserInputService = services.MarketplaceService, services.Players, services.UserInputService
local KitShopKitSkinToggle = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "kit-shop", "right", "kit-shop-buttons", "kit-shop-kit-skin-toggle").KitShopKitSkinToggle
local KitShopVariantSelect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "kit-shop", "right", "kit-shop-buttons", "kit-shop-variant-select").KitShopVariantSelect
local KitShopShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "kit-shop", "right", "kit-shop-showcase", "kit-shop-showcase").KitShopShowcase
local KitSkinList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "kit-shop", "right", "kit-skin-carousel", "kit-skin-list").KitSkinList
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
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
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local getKitPriceRobuxAsync = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitPriceRobuxAsync
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local TrainingRoomKitSelectionEquipButton = RuntimeLib.import(script, script.Parent, "training-room-kit-selection-equip-button").TrainingRoomKitSelectionEquipButton
local TrainingRoomKitSelectionRight = src.Component:extend("TrainingRoomKitSelectionRight")

function TrainingRoomKitSelectionRight.init(p1, p2) -- line: 40
    -- upvalues: Maid (copy), src (copy), BundleMeta (copy), getKitPriceRobuxAsync (copy), MarketplaceUtil (copy)
    p1.maid = Maid.new()

    p1.updateItemPrice = function() -- line: 42
        -- upvalues: p1 (copy), BundleMeta (copy), getKitPriceRobuxAsync (copy), MarketplaceUtil (copy)
        if p1.props.SelectedKit then
            getKitPriceRobuxAsync(p1.props.SelectedKit):andThen(function(p3) -- line: 45
                -- upvalues: p1 (copy)
                if p3 == nil then
                    return nil
                end

                p1:setState({
                    priceRobux = p3
                })
            end):catch(function(_) -- line: 53
                -- upvalues: p1 (copy)
                p1:setState({
                    priceRobux = -1
                })
            end)
        elseif p1.props.SelectedBundle then
            local v3 = BundleMeta[p1.props.SelectedBundle]
            local gamepassId = v3.gamepassId

            if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
                MarketplaceUtil.getGamePassProductInfoAsync(v3.gamepassId):andThen(function(p5) -- line: 63
                    -- upvalues: p1 (copy)
                    if (if p5 == nil then p5 else p5.PriceInRobux) == nil then
                        return nil
                    end

                    p1:setState({
                        priceRobux = p5.PriceInRobux
                    })
                end):catch(function() -- line: 75
                    -- upvalues: p1 (copy)
                    p1:setState({
                        priceRobux = -1
                    })
                end)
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

function TrainingRoomKitSelectionRight.didUpdate(p6, p7, _) -- line: 92
    -- upvalues: src (copy)
    if p7.SelectedKit == p6.props.SelectedKit then
        return
    end

    p6:setState({
        purchased = false
    })

    if p6.props.SelectedKit and p6.props.store.Bedwars.equippedKitSkins then
        p6:setState({
            selectedSkin = p6.props.store.Bedwars.equippedKitSkins[p6.props.SelectedKit] or src.None
        })
    end

    p6.updateItemPrice()
end

function TrainingRoomKitSelectionRight.didMount(p9) -- line: 105
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient (copy), UserInputService (copy), ClientStore (copy), BedwarsKitShop (copy), default (copy)
    if UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        p9.maid:GiveTask(UserInputService.InputBegan:Connect(function(p10, _) -- line: 107
            -- upvalues: p9 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKitShop (copy)
            if p10.KeyCode ~= Enum.KeyCode.ButtonA then
                return
            end

            local v4

            if p9.props.SelectedKit then
                local ownedKits = p9.props.store.Bedwars.ownedKits
                local SelectedKit = p9.props.SelectedKit

                v4 = table.find(ownedKits, SelectedKit) ~= nil or not not BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p9.props.SelectedKit, p9.props.store.Bedwars.freeKitLevel)

                if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked then
                    v4 = true
                end
            else
                v4 = false
            end

            if v4 then
                p9:confirmKitSelection()
            else
                p9:purchase()
            end
        end))
    end

    p9.updateItemPrice()
    p9.maid:GiveTask(function() -- line: 131
        -- upvalues: p9 (copy), Flamework (copy), ClientStore (copy), default (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            actionId = "toggle-skin-gamepad",
            action = "Interact",
            boundFunction = function(_, p13, _) -- boundFunction | line: 135
                -- upvalues: p9 (copy), ClientStore (copy), default (copy)
                if p13 ~= Enum.UserInputState.Begin then
                    return nil
                end

                local v5 = not p9.props.store.Bedwars.useKitSkin

                default.Client:Get("BedwarsSetUseKitSkin"):CallServerAsync({
                    useKitSkin = v5
                }):andThen(function() -- line: 143
                end):catch(function(p15) -- line: 144
                    warn(p15)
                end)
                ClientStore:dispatch({
                    type = "SetUseKitSkin",
                    useKitSkin = v5
                })
            end,
            priority = Enum.ContextActionPriority.High.Value + 10
        })
    end)
end

function TrainingRoomKitSelectionRight.willUnmount(p16) -- line: 156
    p16.maid:DoCleaning()
end

function TrainingRoomKitSelectionRight.rentKit(p17) -- line: 159
    -- upvalues: KnitClient (copy), BedwarsKit (copy)
    if not p17.props.SelectedKit then
        return false
    end

    local SelectedKit = p17.props.SelectedKit

    if SelectedKit then
        local ownedKits = p17.props.store.Bedwars.ownedKits
        local SelectedKit2 = p17.props.SelectedKit

        SelectedKit = table.find(ownedKits, SelectedKit2) ~= nil
    end

    if p17.props.SelectedKit == BedwarsKit.NONE or SelectedKit then
        return false
    end

    return KnitClient.Controllers.KitRentalController:rentKit(p17.props.SelectedKit)
end

function TrainingRoomKitSelectionRight.confirmKitSelection(p18) -- line: 176
    -- upvalues: Flamework (copy), BedwarsAppIds (copy), default (copy)
    if not p18.props.SelectedKit then
        return nil
    end

    default.Client:Get("TrainingRoomQueue"):SendToServer({})
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.TRAINING_ROOM_KIT_SELECTION_APP)
end

function TrainingRoomKitSelectionRight.purchase(p19) -- line: 185
    -- upvalues: KnitClient (copy), MarketplaceService (copy), Players (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
    if not p19.props.SelectedKit or p19.props.SelectedKit == BedwarsKit.NONE then
        if p19.props.SelectedBundle then
            KnitClient.Controllers.LobbyBundleController:purchaseBundle(p19.props.SelectedBundle)
        end
    else
        local v6 = getBedwarsKitMeta(p19.props.SelectedKit)

        if v6.gamepassId ~= nil then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v6.gamepassId)
        elseif v6.devProductId ~= nil then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v6.devProductId)
        end
    end
end

function TrainingRoomKitSelectionRight.render(p20) -- line: 197
    -- upvalues: DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), KitShopKitSkinToggle (copy), KitShopVariantSelect (copy), KitShopShowcase (copy), KitSkinList (copy), BattlePassUtils (copy), BundleMeta (copy), ConsumableStatus (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getSkinsForKit (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), KitContractRewards (copy), Theme (copy), TrainingRoomKitSelectionEquipButton (copy)
    local v7 = if p20.props.SelectedKit then getBedwarsKitMeta(p20.props.SelectedKit) else nil
    local v8 = p20.props.store.Bedwars.kit == p20.props.SelectedKit

    if p20.props.SelectedKit == BedwarsKit.NONE then
    end

    local v9 = p20.props.SelectedKit ~= BedwarsKit.NONE

    if p20.props.SelectedKit and p20.props.SelectedKit ~= BedwarsKit.NONE then
        local _ = KitContractRewards[p20.props.SelectedKit] ~= nil
    end

    local v10, v11

    if p20.props.SelectedKit == BedwarsKit.NONE then
        v10 = false
        v11 = true
    else
        local SelectedKit = p20.props.SelectedKit

        if SelectedKit then
            local ownedKits = p20.props.store.Bedwars.ownedKits
            local SelectedKit2 = p20.props.SelectedKit

            SelectedKit = table.find(ownedKits, SelectedKit2) ~= nil
        end

        if SelectedKit then
            v10 = true
            v11 = true
        else
            v10 = false
            v11 = false
        end
    end

    local myClan = p20.props.store.Clans.myClan

    if p20.props.SelectedKit and myClan and myClan.kitShop.unlocks[p20.props.SelectedKit] ~= nil then
        v11 = true
    end

    if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked then
        v11 = true
    end

    if not (p20.props.store.Bedwars.kit or p20.props.SelectedKit) then
        v8 = true
    end

    if p20.props.SelectedKit then
        BedwarsKitShop.FreeKitRotation.kitAvailableThisWeek(p20.props.SelectedKit, p20.props.store.Bedwars.freeKitLevel)
    end

    local v12

    for v13, v14 in (v1.entries(p20.props.store.Consumable.record)) do
        local _ = v13 - 1
        local _ = v14[1]
        local v15 = v14[2]
        local v16 = v15.status == ConsumableStatus.ACTIVE

        if v16 then
            local extraData = v15.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v16 = extraData == p20.props.SelectedKit
        end

        if v16 == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    if v12 ~= nil then
        v12 = v12[2]
    end

    local v17 = v12 ~= nil
    local v18 = not (not p20.props.SelectedKit or p20.props.SelectedKit == BedwarsKit.NONE)

    if p20.props.SelectedKit ~= BedwarsKit.NONE and (v17 or v10) then
        v18 = false
    end

    if (if v7 == nil then v7 else v7.unlockedInBattlePass) and v7.battlepassSeason == BattlePassUtils.BATTLE_PASS_SEASON then
        v18 = false
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        LocalPlayer = LocalPlayer.DisplayName
    end

    if LocalPlayer == nil then
        LocalPlayer = "SnickTrix"
    end

    local v19, v20, v21, v22

    if not p20.props.SelectedKit or p20.props.SelectedKit == BedwarsKit.NONE then
        v20 = LocalPlayer
        v22 = v9
        v19 = false
        v21 = "No current kit selected"
    else
        local v23 = getBedwarsKitMeta(p20.props.SelectedKit)

        v20 = v23.name

        local description = v23.description
        local priceRobux = p20.state.priceRobux
        local unlockedInBattlePass = v23.unlockedInBattlePass

        if unlockedInBattlePass == nil then
            unlockedInBattlePass = false
        end

        if not unlockedInBattlePass and not v23.notGiftable and v23.devProductId == nil then
            local _ = v23.gamepassId ~= nil
        end

        v19 = not v23.forceSkin

        local v24 = priceRobux ~= nil and priceRobux ~= -1 and not unlockedInBattlePass and not v11 and v9

        if v23.lore then
        end

        v22 = v24
        v21 = description
    end

    local v25 = if p20.state.selectedSkin and v19 then BedwarsKitSkinMeta[p20.state.selectedSkin] else nil

    if p20.state.selectedSkin and p20.state.selectedSkin ~= BedwarsKitSkin.DEFAULT then
        v20 = BedwarsKitSkinMeta[p20.state.selectedSkin].name
    end

    local v26, v27, v28, v29

    if p20.props.SelectedBundle then
        local v30 = BundleMeta[p20.props.SelectedBundle]
        local v31, v32, v33, v34

        if v30.kitShopBundle then
            v31 = v30.kitShopBundle.name
            v32 = v30.kitShopBundle.description

            local _ = p20.state.priceRobux

            v33 = false
            v34 = true
        else
            v31 = v20
            v33 = v8
            v34 = v22
            v32 = v21
        end

        local rewards = v30.rewards

        local function v35(p21) -- line: 368
            return if p21.kit then p21.kit else nil
        end

        local v36 = {}
        local n1 = 0

        for v37, v38 in rewards do
            local _ = v37 - 1
            local kit = if v38.kit then v38.kit else nil

            if kit ~= nil then
                n1 += 1
                v36[n1] = kit
            end
        end

        if v36 ~= nil then
            local v39 = true

            for v40, v41 in v36 do
                local _ = v40 - 1
                local ownedKits = p20.props.store.Bedwars.ownedKits

                if table.find(ownedKits, v41) == nil then
                    v39 = false
                    break
                end
            end

            v36 = v39
        end

        v28 = v33
        v29 = not v36 and v34
        v26 = v31
        v27 = v32
    else
        v26 = v20
        v28 = v8
        v29 = v22
        v27 = v21
    end

    local v42 = if p20.props.SelectedKit then getSkinsForKit(p20.props.SelectedKit) else {}
    local t3 = {
        BorderSizePixel = 0,
        Size = p20.props.Size,
        Position = p20.props.Position,
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        })
    }
    local v43 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 0.3),
        SelectedKit = p20.props.SelectedKit or nil,
        SelectedSkin = p20.state.selectedSkin
    }
    local kitShopBundle

    if p20.props.SelectedBundle then
        kitShopBundle = BundleMeta[p20.props.SelectedBundle].kitShopBundle

        if kitShopBundle ~= nil then
            kitShopBundle = kitShopBundle.image
        end
    end

    t5.ItemImage = kitShopBundle
    t5.store = p20.props.store
    t4[v43 + 1] = src.createElement(KitShopShowcase, t5)

    local t6 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.7)
    }
    local t7 = {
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
        }),
        KitInfo = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.375)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Top",
                Padding = UDim.new(0.03, 0)
            }),
            src.createElement("TextLabel", {
                SizeConstraint = "RelativeXX",
                BackgroundTransparency = 1,
                Font = "Roboto",
                TextScaled = true,
                RichText = true,
                TextXAlignment = "Left",
                Text = "<b>" .. v26 .. "</b>",
                Size = UDim2.fromScale(1, 0.15),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                AutoLocalize = p20.props.SelectedKit ~= BedwarsKit.NONE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 20 or 28
                })
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Font = "Roboto",
                TextScaled = true,
                RichText = true,
                TextTransparency = 0.3,
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                Text = v27,
                Size = UDim2.fromScale(1, 0.77),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 22
                })
            })
        })
    }
    local _ = #t7
    local t13 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.595)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v46 = #t14
    local SelectedKit = v42

    if v42 then
        SelectedKit = p20.props.SelectedKit
        SelectedKit = SelectedKit and src.createElement(KitSkinList, {
            Size = UDim2.fromScale(1, 0.42000000000000004),
            Kit = p20.props.SelectedKit,
            Skins = v42,
            SelectedSkin = p20.state.selectedSkin,
            SetSelectedSkin = function(p22) -- SetSelectedSkin | line: 519
                -- upvalues: p20 (copy)
                p20:setState({
                    selectedSkin = p22
                })
            end,
            store = p20.props.store
        })
    end

    if SelectedKit then
        t14[v46 + 1] = SelectedKit
    end

    local v47 = #t14

    if p20.props.SelectedKit == BedwarsKit.NONE then
        v19 = false
    end

    if v19 then
        local selectedSkin = p20.state.selectedSkin
        local v48

        if selectedSkin then
            local v49 = if v25 == nil then v25 else v25.variantOfSkin

            if v49 then
                v48 = src.createElement(KitShopVariantSelect, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.55, 1),
                    SelectedSkin = p20.state.selectedSkin,
                    SetSelectedSkin = function(p23) -- SetSelectedSkin | line: 544
                        -- upvalues: p20 (copy)
                        p20:setState({
                            selectedSkin = p23
                        })
                    end,
                    store = p20.props.store
                })
            else
                v48 = v49
            end
        else
            v48 = selectedSkin
        end

        local t17 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.075)
        }
        local t18 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement(KitShopKitSkinToggle, {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.4, 1),
                UseKitSkin = p20.props.store.Bedwars.useKitSkin
            })
        }
        local v50 = #t18

        if v48 then
            t18[v50 + 1] = v48
        end

        v19 = src.createElement(Empty, t17, t18)
    end

    if v19 then
        t14[v47 + 1] = v19
    end

    local v51 = #t14

    t14.EquipButtonContainer = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.145)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(TrainingRoomKitSelectionEquipButton, {
            Size = UDim2.fromScale(v18 and 0.8 or 1, 1),
            Equipped = v28,
            EquipKit = function() -- EquipKit | line: 594
                -- upvalues: p20 (copy)
                p20:confirmKitSelection()
            end,
            ActiveRental = v12
        })
    })

    local v53 = v29 and src.createElement(Empty, {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.145)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.04, 0)
        })
    })

    if v53 then
        t14[v51 + 1] = v53
    end

    local _ = #t14

    t7.KitActions = src.createElement(Empty, t13, t14)
    t4.BottomSection = src.createElement(Empty, t6, t7)

    return src.createFragment({
        TrainingRoomKitSelectionRight = src.createElement("Frame", t3, t4)
    })
end

return {
    TrainingRoomKitSelectionRight = TrainingRoomKitSelectionRight
}
