-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "LobbyBundleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyBundleController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: WatchCollectionTag (copy), KnitController (copy), BedwarsKit (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("podium-purchase-prompt-1", function(p3) -- line: 44
        -- upvalues: p2 (copy), BedwarsKit (copy)
        p2:setupKitPrompt(p3, BedwarsKit.SPIRIT_CATCHER, {
            MaxActivationDistance = 12
        })
    end)
    WatchCollectionTag("podium-purchase-prompt-2", function(p4) -- line: 49
        -- upvalues: p2 (copy), BedwarsKit (copy)
        p2:setupKitPrompt(p4, BedwarsKit.GHOST_CATCHER, {
            MaxActivationDistance = 12
        })
    end)
    WatchCollectionTag("podium-purchase-prompt-3", function(p5) -- line: 54
        -- upvalues: p2 (copy)
        p2:setupBattlePassPrompt(p5, {
            MaxActivationDistance = 12
        })
    end)
end

function self.setupLobbyBundlePrompt(_, p7, p8, p9) -- line: 65
    -- upvalues: Flamework (copy), KnitClient2 (copy), MarketplaceService (copy), BedwarsAppIds (copy), BundleMeta (copy)
    local v3 = BundleMeta[p8]
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t4 = {
        ActionText = (if p9 == nil then p9 else p9.giftOnly) and "Gift" or "Purchase",
        ObjectText = v3.name,
        HoldDuration = 0
    }
    local v4 = if p9 == nil then p9 else p9.maxActivationDistance

    t4.MaxActivationDistance = if v4 == nil then 12 else v4
    t4.RequiresLineOfSight = false

    local v5 = if p9 == nil then p9 else p9.promptConfig

    if type(v5) == "table" then
        for v6, v7 in v5 do
            t4[v6] = v7
        end
    end

    t4.Parent = p7
    ProximityPromptController:createProximityPrompt(t4).Triggered:Connect(function(p10) -- line: 99
        -- upvalues: p8 (copy), p9 (copy), v3 (copy), Flamework (copy), MarketplaceService (copy), BedwarsAppIds (copy)
        local Attribute = p10:GetAttribute("Purchased" .. p8)

        if not Attribute then
            local v8 = p9

            if p9 ~= nil then
                v8 = p9.giftOnly
            end

            Attribute = v8
        end

        if Attribute then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p8
            })
        else
            local gamepassId = v3.gamepassId

            if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
                MarketplaceService:PromptGamePassPurchase(p10, v3.gamepassId)
            else
                local devProductId = v3.devProductId

                if devProductId ~= 0 and devProductId == devProductId and devProductId then
                    MarketplaceService:PromptProductPurchase(p10, v3.devProductId)
                end
            end
        end
    end)
end

function self.setupBattlePassPrompt(_, p12, p13) -- line: 128
    -- upvalues: Flamework (copy), KnitClient2 (copy), MarketplaceService (copy), ClientStore (copy), BedwarsAppIds (copy), getBattlePassMetadata (copy), BattlePassUtils (copy), GiftType (copy)
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t5 = {
        ActionText = "Purchase"
    }
    local name = getBattlePassMetadata(BattlePassUtils.BATTLE_PASS_SEASON).name

    t5.ObjectText = if name == nil then "Battle Pass" else name
    t5.HoldDuration = 0
    t5.MaxActivationDistance = 24
    t5.RequiresLineOfSight = false

    if type(p13) == "table" then
        for v9, v10 in p13 do
            t5[v9] = v10
        end
    end

    t5.Parent = p12
    ProximityPromptController:createProximityPrompt(t5).Triggered:Connect(function(p14) -- line: 149
        -- upvalues: Flamework (copy), MarketplaceService (copy), ClientStore (copy), BedwarsAppIds (copy), BattlePassUtils (copy), GiftType (copy)
        if not BattlePassUtils.isActiveBattlePassPaid() then
            return nil
        end

        if ClientStore:getState().BattlePass.paid then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = GiftType.BattlePass
            })
        else
            MarketplaceService:PromptGamePassPurchase(p14, BattlePassUtils.BATTLE_PASS_SEASON_GAMEPASS)
        end
    end)
end

function self.setupKitPrompt(_, p16, p17, p18) -- line: 165
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), BedwarsAppIds (copy), getBedwarsKitMeta (copy)
    local v11 = getBedwarsKitMeta(p17)
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t6 = {
        ActionText = "Purchase",
        HoldDuration = 0,
        MaxActivationDistance = 18,
        RequiresLineOfSight = false,
        ObjectText = v11.name .. " Kit"
    }

    if type(p18) == "table" then
        for v12, v13 in p18 do
            t6[v12] = v13
        end
    end

    t6.Parent = p16
    ProximityPromptController:createProximityPrompt(t6).Triggered:Connect(function(_) -- line: 182
        -- upvalues: p17 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
        if KnitClient.Controllers.UnlockController:isKitOwned(p17) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p17
            })
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                SelectedKit = p17
            })
        end
    end)
end

function self.setupKitSkinPrompt(_, p21, p22, p23) -- line: 195
    -- upvalues: Flamework (copy), KnitClient2 (copy), src2 (copy), KitViewport (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsKitSkinMeta (copy)
    local v14 = BedwarsKitSkinMeta[p22]
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t7 = {
        ActionText = "Purchase",
        HoldDuration = 0,
        MaxActivationDistance = 24,
        RequiresLineOfSight = false,
        ObjectText = v14.name
    }

    if type(p23) == "table" then
        for v15, v16 in p23 do
            t7[v15] = v16
        end
    end

    t7.Parent = p21
    ProximityPromptController:createProximityPrompt(t7).Triggered:Connect(function(_) -- line: 212
        -- upvalues: p22 (copy), v14 (copy), Flamework (copy), KnitClient2 (copy), src2 (copy), KitViewport (copy), ClientStore (copy), BedwarsAppIds (copy)
        local v17

        for v18, v19 in ClientStore:getState().Bedwars.ownedKitSkins do
            local _ = v18 - 1

            if v19 == p22 == true then
                v17 = v19
                break
            end

            v17 = nil
        end

        if v17 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p22,
                CustomImage = src2.createElement(KitViewport, {
                    SizeConstraint = "RelativeYY",
                    Kit = v14.kit,
                    Skin = p22,
                    Size = UDim2.fromScale(1, 1)
                })
            })
        elseif v14.kit then
            KnitClient2.Controllers.KitSkinController:purchaseKitSkin(p22, v14.kit)
        end
    end)
end

function self.setupMilestonePrompt(_, p26, p27, p28) -- line: 246
    -- upvalues: Flamework (copy), KnitClient2 (copy), BedwarsAppIds (copy), MilestoneRewards (copy)
    local v20

    for v21, v22 in MilestoneRewards do
        local _ = v21 - 1

        if v22.id == p27 == true then
            v20 = v22
            break
        end

        v20 = nil
    end

    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t8 = {
        ActionText = "Open Milestones App",
        HoldDuration = 0,
        MaxActivationDistance = 18,
        RequiresLineOfSight = false,
        ObjectText = if v20 then v20.description else "Free Reward"
    }

    if type(p28) == "table" then
        for v23, v24 in p28 do
            t8[v23] = v24
        end
    end

    t8.Parent = p26
    ProximityPromptController:createProximityPrompt(t8).Triggered:Connect(function(_) -- line: 277
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MILESTONES, {})
    end)
end

function self.purchaseBundle(_, p31) -- line: 281
    -- upvalues: MarketplaceService (copy), Players (copy), BundleMeta (copy)
    local v25 = BundleMeta[p31]
    local gamepassId = v25.gamepassId

    if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
        MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v25.gamepassId)
    else
        local devProductId = v25.devProductId

        if devProductId ~= 0 and devProductId == devProductId and devProductId then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v25.devProductId)
        end
    end
end

KnitClient.CreateController(self.new())

return nil
