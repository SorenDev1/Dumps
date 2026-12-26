-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players, Workspace = services.MarketplaceService, services.Players, services.Workspace
local ownsKitBundleRewards = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "kit-shop", "kit-bundle-util").ownsKitBundleRewards
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local confirmBundlePurchase = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "store", "bundle-confirmation").confirmBundlePurchase
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta")
local BundleMeta, isBundleAvailable = v1.BundleMeta, v1.isBundleAvailable
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "LobbyBundleController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyBundleController"
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: WatchCollectionTag (copy), KnitController (copy), BundleType (copy), BedwarsKitSkin (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("podium-purchase-prompt-1", function(p3) -- line: 50
        -- upvalues: p2 (copy), BundleType (copy)
        p2:setupLobbyBundlePrompt(p3, BundleType.WINTER_BUNDLE_2026)
    end)
    WatchCollectionTag("podium-purchase-prompt-3", function(p4) -- line: 55
        -- upvalues: p2 (copy), BedwarsKitSkin (copy)
        p2:setupKitSkinPrompt(p4, BedwarsKitSkin.SNOWDUST_COGSWORTH, {
            MaxActivationDistance = 12
        })
    end)
    WatchCollectionTag("podium-purchase-prompt-4", function(p5) -- line: 60
        -- upvalues: p2 (copy), BedwarsKitSkin (copy)
        p2:setupKitSkinPrompt(p5, BedwarsKitSkin.FESTIVE_UMBRA, {
            MaxActivationDistance = 12
        })
    end)
end

function self.setupLobbyBundlePrompt(p6, p7, p8, p9) -- line: 66
    -- upvalues: Flamework (copy), KnitClient2 (copy), Workspace (copy), ownsKitBundleRewards (copy), ClientStore (copy), BedwarsAppIds (copy), BundleMeta (copy), isBundleAvailable (copy)
    local v4 = BundleMeta[p8]

    if not isBundleAvailable(v4) then
        return nil
    end

    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t4 = {
        ActionText = (if p9 == nil then p9 else p9.giftOnly) and "Gift" or "Purchase",
        ObjectText = v4.name,
        HoldDuration = 0
    }
    local v5 = if p9 == nil then p9 else p9.maxActivationDistance

    t4.MaxActivationDistance = if v5 == nil then 12 else v5
    t4.RequiresLineOfSight = false

    local v6 = if p9 == nil then p9 else p9.promptConfig

    if type(v6) == "table" then
        for v7, v8 in v6 do
            t4[v7] = v8
        end
    end

    t4.Parent = p7

    local v9 = ProximityPromptController:createProximityPrompt(t4)

    if v4.limitedTimeEndTime ~= nil then
        task.delay(v4.limitedTimeEndTime - Workspace:GetServerTimeNow(), function() -- line: 104
            -- upvalues: v9 (copy)
            return v9:Destroy()
        end)
    end

    v9.Triggered:Connect(function(p10) -- line: 108
        -- upvalues: p6 (copy), p8 (copy), p9 (copy), v4 (copy), Flamework (copy), ownsKitBundleRewards (copy), ClientStore (copy), BedwarsAppIds (copy), isBundleAvailable (copy)
        if not isBundleAvailable(v4) then
            return nil
        end

        local Attribute = p10:GetAttribute("Purchased" .. p8)

        if not Attribute then
            local v10 = p9

            if p9 ~= nil then
                v10 = p9.giftOnly
            end

            Attribute = v10 or ownsKitBundleRewards(v4, ClientStore:getState())
        end

        if Attribute then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p8
            })
        else
            p6:purchaseBundle(p8)
        end
    end)
end

function self.setupBattlePassPrompt(_, p12, p13) -- line: 134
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
        for v11, v12 in p13 do
            t5[v11] = v12
        end
    end

    t5.Parent = p12
    ProximityPromptController:createProximityPrompt(t5).Triggered:Connect(function(p14) -- line: 155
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

function self.setupKitPrompt(_, p16, p17, p18) -- line: 171
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), BedwarsAppIds (copy), getBedwarsKitMeta (copy)
    local v13 = getBedwarsKitMeta(p17)
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t6 = {
        ActionText = "Purchase",
        HoldDuration = 0,
        MaxActivationDistance = 18,
        RequiresLineOfSight = false,
        ObjectText = v13.name .. " Kit"
    }

    if type(p18) == "table" then
        for v14, v15 in p18 do
            t6[v14] = v15
        end
    end

    t6.Parent = p16
    ProximityPromptController:createProximityPrompt(t6).Triggered:Connect(function(_) -- line: 188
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

function self.setupKitSkinPrompt(_, p21, p22, p23) -- line: 201
    -- upvalues: Flamework (copy), KnitClient2 (copy), src2 (copy), KitViewport (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsKitSkinMeta (copy)
    local v16 = BedwarsKitSkinMeta[p22]
    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t7 = {
        ActionText = "Purchase",
        HoldDuration = 0,
        MaxActivationDistance = 24,
        RequiresLineOfSight = false,
        ObjectText = v16.name
    }

    if type(p23) == "table" then
        for v17, v18 in p23 do
            t7[v17] = v18
        end
    end

    t7.Parent = p21
    ProximityPromptController:createProximityPrompt(t7).Triggered:Connect(function(_) -- line: 218
        -- upvalues: p22 (copy), v16 (copy), Flamework (copy), KnitClient2 (copy), src2 (copy), KitViewport (copy), ClientStore (copy), BedwarsAppIds (copy)
        local v19

        for v20, v21 in ClientStore:getState().Bedwars.ownedKitSkins do
            local _ = v20 - 1

            if v21 == p22 == true then
                v19 = v21
                break
            end

            v19 = nil
        end

        if v19 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p22,
                CustomImage = src2.createElement(KitViewport, {
                    SizeConstraint = "RelativeYY",
                    Kit = v16.kit,
                    Skin = p22,
                    Size = UDim2.fromScale(1, 1)
                })
            })
        elseif v16.kit then
            KnitClient2.Controllers.KitSkinController:purchaseKitSkin(p22, v16.kit)
        end
    end)
end

function self.setupMilestonePrompt(_, p26, p27, p28) -- line: 252
    -- upvalues: Flamework (copy), KnitClient2 (copy), BedwarsAppIds (copy), MilestoneRewards (copy)
    local v22

    for v23, v24 in MilestoneRewards do
        local _ = v23 - 1

        if v24.id == p27 == true then
            v22 = v24
            break
        end

        v22 = nil
    end

    local ProximityPromptController = KnitClient2.Controllers.ProximityPromptController
    local t8 = {
        ActionText = "Open Milestones App",
        HoldDuration = 0,
        MaxActivationDistance = 18,
        RequiresLineOfSight = false,
        ObjectText = if v22 then v22.description else "Free Reward"
    }

    if type(p28) == "table" then
        for v25, v26 in p28 do
            t8[v25] = v26
        end
    end

    t8.Parent = p26
    ProximityPromptController:createProximityPrompt(t8).Triggered:Connect(function(_) -- line: 283
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MILESTONES, {})
    end)
end

function self.purchaseBundle(_, p31) -- line: 287
    -- upvalues: MarketplaceService (copy), Players (copy), confirmBundlePurchase (copy), BundleMeta (copy)
    local v27 = BundleMeta[p31]

    confirmBundlePurchase(p31, function() -- line: 289
        -- upvalues: v27 (copy), MarketplaceService (copy), Players (copy)
        local gamepassId = v27.gamepassId

        if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, v27.gamepassId)
        else
            local devProductId = v27.devProductId

            if devProductId ~= 0 and devProductId == devProductId and devProductId then
                MarketplaceService:PromptProductPurchase(Players.LocalPlayer, v27.devProductId)
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
