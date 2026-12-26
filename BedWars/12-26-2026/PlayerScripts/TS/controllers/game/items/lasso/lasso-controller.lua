-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local ProjectileImpactZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").ProjectileImpactZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local LassoUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-types").LassoUpgradeType
local LassoWarsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-util").LassoWarsUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local LassoUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "lasso", "lasso-util").LassoUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "LassoController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 38
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "LassoController"
    p1.stopChargingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ProjectileSourceController (copy), ProjectileImpactZap (copy), CooldownId (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), LassoUpgradeType (copy), LassoWarsUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    ProjectileSourceController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 45
        -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), CooldownId (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), LassoUpgradeType (copy), LassoWarsUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
        if not p3:isLocalShooter() or p3.projectileType ~= "lasso" then
            return
        end

        local LASSO_THROW = GameSound.LASSO_THROW
        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3:getInstance()
        end

        if v3 then
            local v5 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v3)]

            if v5.lassy then
                LASSO_THROW = v5.lassy.lassoThrowSound
            end
        end

        AudioManager:playAudio(LASSO_THROW, {
            category = AudioCategory.GAMEPLAY
        })

        local fireDelaySec = getItemMeta(ItemType.LASSO).projectileSource.fireDelaySec
        local v6

        if LassoWarsUtil.isInLassoWarsMode() then
            local v7 = LassoWarsUtil.getModifiedLassoCooldown(0)
            local v8 = KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(Players.LocalPlayer)

            if v8 ~= nil then
                v8 = v8[LassoUpgradeType.COOLDOWN]
            end

            v6 = if v8 then LassoWarsUtil.getModifiedLassoCooldown(v8.level) else v7
        else
            v6 = fireDelaySec
        end

        local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(v6).cooldown

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.LASSO_THROW, cooldown)
    end)
    ProjectileImpactZap.On(function(_, p5, p6, _, _, p9, _, _) -- line: 81
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        if p6.Name ~= "lasso" then
            return nil
        end

        if p9 ~= Players.LocalPlayer or p5 ~= 1 then
            return
        end

        local LASSO_HIT = GameSound.LASSO_HIT
        local v9 = EntityUtil:getEntity(Players.LocalPlayer)

        if v9 ~= nil then
            v9 = v9:getInstance()
        end

        if v9 then
            local v11 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v9)]

            if v11.lassy then
                LASSO_HIT = v11.lassy.lassoHitSound
            end
        end

        AudioManager:playAudio(LASSO_HIT, {
            category = AudioCategory.GAMEPLAY
        })
    end)
end

function self.isRelevantItem(_, p13) -- line: 108
    -- upvalues: ItemType (copy)
    return p13.itemType == ItemType.LASSO
end

function self.onEnable(p14, p15, p16) -- line: 111
    -- upvalues: Flamework (copy), Maid (copy), ProjectileSourceController (copy), CooldownId (copy)
    ProjectileSourceController.onEnable(p14, p15, p16)
    p14:setupYield(function() -- line: 113
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v12 = Maid.new()

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):unmountCooldownBar(CooldownId.LASSO_THROW)

        local v13 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(CooldownId.LASSO_THROW)

        if v13 then
            v13.barMounted = false
        end

        v12:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.LASSO_THROW))

        return function() -- line: 121
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end
    end)
end

function self.onStartCharging(p17) -- line: 126
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    local v14 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.LASSO_CHARGE, {
        looped = true
    })
    local LASSO_SWING = GameSound.LASSO_SWING
    local v15 = EntityUtil:getEntity(Players.LocalPlayer)

    if v15 ~= nil then
        v15 = v15:getInstance()
    end

    if v15 then
        local v17 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v15)]

        if v17.lassy then
            LASSO_SWING = v17.lassy.lassoSwingSound
        end
    end

    if not v14 then
        return
    end

    local v18 = AudioManager:playAudio(LASSO_SWING, {
        looped = true,
        category = AudioCategory.GAMEPLAY
    })

    p17.stopChargingMaid:GiveTask(function() -- line: 148
        -- upvalues: v18 (copy)
        return v18:Stop()
    end)
    p17.stopChargingMaid:GiveTask(function() -- line: 151
        -- upvalues: v14 (copy)
        v14:Stop()
    end)
end

function self.onStopCharging(p18) -- line: 156
    p18.stopChargingMaid:DoCleaning()
end

function self.onLaunch(_) -- line: 159
    return true
end

function self.onStartReload(_) -- line: 162
end

function self.getProjectileOverrides(_) -- line: 164
    -- upvalues: Players (copy), LassoUtil (copy)
    return LassoUtil.getProjectileOverrides(Players.LocalPlayer)
end

KnitClient.CreateController(self.new())

return nil
