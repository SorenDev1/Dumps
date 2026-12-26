-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ComponentUtil, DeviceUtil, GameCoreClientSyncEvents = out.AudioCategory, out.ComponentUtil, out.DeviceUtil, out.GameCoreClientSyncEvents
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local InteractionCategory = RuntimeLib.import(script, script.Parent.Parent, "interaction", "interaction-registry-controller").InteractionCategory
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component").default
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local BedwarsShopCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-meta").BedwarsShopCategoryMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ShopItemLockCauseMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-item-lock-cause-meta").ShopItemLockCauseMeta
local ShopUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-util").ShopUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "beginner-tutorial-shop")
local BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE, getBeginnerTutorialPurchasedAttribute, isBeginnerTutorialShopItem = v1.BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE, v1.getBeginnerTutorialPurchasedAttribute, v1.isBeginnerTutorialShopItem
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "BedwarsShopController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 50
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsShopController"
    p1.alreadyPurchasedMap = {}
    p1.registeredShopItems = {}
    p1.randomlySelectedItems = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: Flamework (copy), ComponentUtil (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy), KnitClient2 (copy), InteractionCategory (copy), ClientStore (copy), BedwarsAppIds (copy), default (copy), default2 (copy)
    default2.Client:Get("RegisterShopItems"):Connect(function(p3) -- line: 58
        -- upvalues: p2 (copy)
        p2.registeredShopItems = p3.items
    end)
    default2.Client:Get("BulkSendPurchasedItems"):Connect(function(p4) -- line: 61
        -- upvalues: p2 (copy), ClientStore (copy)
        if p4.reset then
            table.clear(p2.alreadyPurchasedMap)
        end

        for v4, v5 in p4.purchasedItems do
            local _ = v4 - 1

            p2.alreadyPurchasedMap[v5] = true
        end

        ClientStore:dispatch({
            type = "BedwarsBulkAddItemPurchased",
            itemTypes = p4.purchasedItems,
            reset = p4.reset
        })
    end)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Item Shop",
        interactionObjectText = "Open",
        interactionTag = "BedwarsItemShop",
        instantActivation = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        category = InteractionCategory.OTHER,
        onInteracted = function(p5, p6) -- onInteracted | line: 87
            -- upvalues: p2 (copy), Flamework (copy), ComponentUtil (copy), KnitClient2 (copy), BedwarsAppIds (copy), default (copy), default2 (copy)
            local v6

            for v7, v8 in (ComponentUtil:getAllComponents(default)) do
                local _ = v7 - 1

                if v8.instance == p6 == true then
                    v6 = v8
                    break
                end

                v6 = nil
            end

            local TeamId = p6:GetAttribute("TeamId")
            local v9 = KnitClient2.Controllers.TeamController:getPlayerTeam(p5)

            if v9 ~= nil then
                v9 = v9.id
            end

            local v10, v11

            if v9 == "" then
                v11 = false
            elseif v9 and v9 == TeamId then
                v10 = KnitClient2.Controllers.ChestItemDisplayController:getTeamCrate()

                if v10 ~= nil then
                    v10 = v10:FindFirstChild("ChestFolderValue")
                end

                if v10 then
                    local Value = v10.Value

                    if Value then
                        default2.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(Value)
                    end
                end

                v11 = true
            else
                v11 = false
            end

            p2:closeAllShopApps()

            local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            local BEDWARS_ITEM_SHOP = BedwarsAppIds.BEDWARS_ITEM_SHOP

            if v6 ~= nil then
                v6 = v6.attributes.Id
            end

            local t5 = {
                shopId = v6
            }

            t5.IsHomeBase = v11
            v12:openApp(BEDWARS_ITEM_SHOP, t5)
        end
    })
    GameCoreClientSyncEvents.AppClose:connect(function(p7) -- line: 143
        -- upvalues: p2 (copy), BedwarsAppIds (copy), default2 (copy)
        if p7.appId ~= BedwarsAppIds.BEDWARS_ITEM_SHOP then
            return nil
        end

        p2:closeAllShopApps()
        default2.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(nil)
    end)
    default2.Client:Get("BedwarsShopItemsUpdate"):Connect(function(p8) -- line: 150
        -- upvalues: p2 (copy), ComponentUtil (copy), default (copy)
        local v13 = p2:getShopComponent(p8.shopId)

        if v13 then
            v13:setShopItems(p8.shopItems)
        else
            local v14 = ComponentUtil:componentAdded(default, function(p9) -- line: 157
                -- upvalues: p8 (copy)
                if p9.attributes.Id == p8.shopId then
                    p9:setShopItems(p8.shopItems)
                end
            end)

            task.delay(3, function() -- line: 162
                -- upvalues: v14 (copy)
                return v14
            end)
        end
    end)
    default2.Client:Get("BedwarsShopCategoriesUpdate"):Connect(function(p10) -- line: 167
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "GameSetUnlockedShopCategories",
            unlockedShopCategories = p10.unlockedShopCategories
        })
    end)
    default2.Client:Get("BedwarsShopRequestRandomlySelectedItems"):CallServerAsync():andThen(function(p11) -- line: 175
        -- upvalues: p2 (copy)
        if p11 then
            p2.randomlySelectedItems = p11
        end
    end)
end

function self.getRegisteredShopItems(p12) -- line: 182
    return p12.registeredShopItems
end

function self.purchaseShopCategory(_, p14) -- line: 185
    -- upvalues: AudioCategory (copy), AudioManager (copy), default2 (copy), GameSound (copy)
    default2.Client:Get("BedwarsPurchaseShopCategoryUnlock"):CallServerAsync({
        category = p14
    }):andThen(function(p15) -- line: 189
        -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
        if p15 then
            AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                category = AudioCategory.UI
            })
        end
    end)
end

function self.getShopComponent(_, p17) -- line: 198
    -- upvalues: ComponentUtil (copy), default (copy)
    for v15, v16 in (ComponentUtil:getAllComponents(default)) do
        local _ = v15 - 1

        if v16.attributes.Id == p17 == true then
            return v16
        end
    end

    return nil
end

function self.isInLockedCategory(_, p19) -- line: 214
    -- upvalues: ClientStore (copy), BedwarsShopCategoryMeta (copy)
    if BedwarsShopCategoryMeta[p19.category].unlockable then
        return ClientStore:getState().Game.unlockedShopCategories[p19.category] == nil
    end

    return false
end

function self.getDisabledStatus(p20, p21, p22) -- line: 226
    -- upvalues: Players (copy), InventoryUtil (copy), getItemMeta (copy), ShopItemLockCauseMeta (copy), ShopUtil (copy), Theme (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy), getBeginnerTutorialPurchasedAttribute (copy), isBeginnerTutorialShopItem (copy)
    local v17 = p22 ~= nil and p22

    if not Players.LocalPlayer then
        return nil
    end

    if p20:isInLockedCategory(p21) then
        return {
            reason = "Locked"
        }
    end

    local v18 = ShopUtil:isItemLocked(Players.LocalPlayer, p21)

    if v18 then
        local v19 = ShopItemLockCauseMeta[v18]
        local purchaseButtonTitle = v19.purchaseButtonTitle

        if purchaseButtonTitle == nil then
            purchaseButtonTitle = "Locked"
        end

        return {
            reason = purchaseButtonTitle,
            buttonColor = v19.purchaseButtonColor,
            disabledIcon = v19.lockIcon,
            lockCause = v18
        }
    end

    getItemMeta(p21.itemType)

    local v20 = ShopUtil:getMaxStackForPlayer(Players.LocalPlayer, p21.itemType)

    if v20 ~= nil then
        local v21 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, p21.itemType)

        if (if v21 == nil then v21 else v21.amount) ~= nil and v20 <= v21.amount then
            return {
                reason = "Max Amount"
            }
        end
    end

    local v22 = v17 and not p21.canDowngrade
    local v23 = getBeginnerTutorialPurchasedAttribute(p21.itemType)

    if v23 ~= "" then
        v23 = v23 and Players.LocalPlayer:GetAttribute(v23) == true
    end

    if v23 ~= "" and v23 then
        v22 = true
    end

    if (p21.lockAfterPurchase or p21.tiered) and Players.LocalPlayer and InventoryUtil.hasEnough(Players.LocalPlayer, p21.itemType, 1) then
        v22 = true
    end

    local lockIfAttribute = p21.lockIfAttribute

    if lockIfAttribute ~= "" and lockIfAttribute then
        local Attribute = Players.LocalPlayer:GetAttribute(p21.lockIfAttribute)

        if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
            v22 = true
        end
    end

    if v22 then
        return {
            reason = "Purchased",
            buttonColor = Theme.backgroundPrimary
        }
    end

    local Attribute = Players.LocalPlayer:GetAttribute(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE)

    if Attribute ~= nil and isBeginnerTutorialShopItem(p21.itemType) and p21.itemType ~= Attribute then
        return {
            reason = "Buy Highlighted Item"
        }
    end

    if InventoryUtil.hasEnough(Players.LocalPlayer, p21.currency, p21.price) then
        return
    end

    return {
        reason = "Not Enough"
    }
end

function self.closeAllShopApps(_) -- line: 316
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if PlayerGui ~= nil then
        local Children = PlayerGui:GetChildren()

        local function v24(p24) -- line: 320
            return p24.Name == "ItemShop"
        end

        PlayerGui = {}

        local n1 = 0

        for v25, v26 in Children do
            local _ = v25 - 1

            if v26.Name == "ItemShop" == true then
                n1 += 1
                PlayerGui[n1] = v26
            end
        end
    end

    if PlayerGui and #PlayerGui > 0 then
        local function v27(p25) -- line: 337
            p25:Destroy()
        end

        for v28, v29 in PlayerGui do
            local _ = v28 - 1

            v29:Destroy()
        end
    end
end

function self.getRandomlySelectedItems(p26) -- line: 345
    return p26.randomlySelectedItems
end

function self.getRandomlySelectedItemsAsShopItems(p27) -- line: 348
    -- upvalues: Players (copy), BedwarsShop (copy)
    local t7 = {}

    for v30, v31 in p27.randomlySelectedItems do
        local _ = v30 - 1
        local v32 = BedwarsShop.getShopItem(v31, Players.LocalPlayer)

        if v32 then
            table.insert(t7, v32)
        end
    end

    return t7
end

function self.getRecommendedItems(_) -- line: 362
    -- upvalues: KnitClient2 (copy), Players (copy), GameType (copy), BedwarsShop (copy), InventoryUtil (copy), ItemType (copy), GamePlayerUtil (copy)
    local t8 = {}
    local v33 = KnitClient2.Controllers.MatchController:getQueueMeta()

    if v33 ~= nil then
        v33 = v33.game
    end

    local t9

    if v33 ~= GameType.BEDWARS then
        t9 = t8

        return t9
    end

    local t10 = if InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.EMERALD_CHESTPLATE, 1) then {} else {
        ItemType.LEATHER_CHESTPLATE,
        ItemType.IRON_CHESTPLATE,
        ItemType.DIAMOND_CHESTPLATE,
        ItemType.EMERALD_CHESTPLATE
    }
    local t11 = {}
    local v34 = #t11
    local v35 = #t8

    table.move(t8, 1, v35, v34 + 1, t11)

    local v36 = v34 + v35

    table.move(t10, 1, #t10, v36 + 1, t11)

    local t12 = if InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.EMERALD_SWORD, 1) then {} else {
        ItemType.STONE_SWORD,
        ItemType.IRON_SWORD,
        ItemType.DIAMOND_SWORD,
        ItemType.EMERALD_SWORD
    }

    t9 = {}

    local v37 = #t9
    local v38 = #t11

    table.move(t11, 1, v38, v37 + 1, t9)

    local v39 = v37 + v38

    table.move(t12, 1, #t12, v39 + 1, t9)

    local v40 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

    if v40 == nil then
        v40 = "0"
    end

    local v41 = BedwarsShop.getTeamWoolById(v40)

    if not InventoryUtil.hasEnough(Players.LocalPlayer, v41, 16) then
        table.insert(t9, ItemType.WOOL_WHITE)
    end

    if not InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.WOOD_BOW, 1) then
        table.insert(t9, ItemType.WOOD_BOW)
    end

    if InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.WOOD_BOW, 1) and not InventoryUtil.hasEnough(Players.LocalPlayer, ItemType.ARROW, 8) then
        table.insert(t9, ItemType.ARROW)
    end

    return t9
end

return {
    BedwarsShopController = KnitClient.CreateController(self.new())
}
