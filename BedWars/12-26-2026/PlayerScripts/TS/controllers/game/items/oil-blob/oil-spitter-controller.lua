-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getOilAmount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "jack", "jack-util").getOilAmount
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local OilChargeProgressBar = RuntimeLib.import(script, script.Parent, "ui", "oil-charge-progress-bar").OilChargeProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "OilSpitterController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1)
    p1.Name = "OilSpitterController"
    p1.startChargingTIme = -1
    p1.isCharging = false
    p1.chargeMaid = Maid.new()
    p1.eatingMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 46
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.OIL_SPITTER
end

function self.KnitStart(p4) -- line: 49
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), ProjectileSourceController (copy), PlayerEntity (copy), getOilAmount (copy), ItemType (copy), GameSound (copy)
    ProjectileSourceController.KnitStart(p4)
    ClientSyncEvents.StartLaunchProjectile:connect(function(p5) -- line: 51
        -- upvalues: Players (copy), getOilAmount (copy)
        if p5.projectileType == "jack_oil_projectile" and getOilAmount(Players.LocalPlayer) < 10 then
            p5:setCancelled(true)
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p6) -- line: 58
        -- upvalues: Players (copy), getOilAmount (copy), ItemType (copy)
        if p6.handItem.itemType == ItemType.OIL_SPITTER and getOilAmount(Players.LocalPlayer) < 10 then
            p6:setCancelled(true)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p7) -- line: 65
        -- upvalues: p4 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), PlayerEntity (copy), GameSound (copy)
        if p7.projectileType == "oil_projectile" and RuntimeLib.instanceof(p7.shooter, PlayerEntity) then
            local v3 = p4:getSkinMeta(p7.shooter:getPlayer())

            if v3 ~= nil then
                v3 = v3.oilMan

                if v3 ~= nil then
                    v3 = v3.spitSound
                end
            end

            if v3 == nil then
                v3 = GameSound.GOO_SPIT
            end

            AudioManager:playAudio(v3, {
                rollOffMaxDistance = 150,
                position = p7.origin,
                category = AudioCategory.EFFECTS
            })
        end
    end)
end

function self.getChargeDuration(p8) -- line: 88
    -- upvalues: Workspace (copy)
    if p8.isCharging then
        return (math.clamp(math.floor((Workspace:GetServerTimeNow() - p8.startChargingTIme) / 0.5) * 0.5, 0, 3))
    end

    return 0
end

function self.getDisplayOilAmount(p9) -- line: 95
    -- upvalues: Players (copy)
    local OilAmount = Players.LocalPlayer:GetAttribute("OilAmount")

    if OilAmount == nil then
        OilAmount = 0
    end

    if not p9.isCharging then
        return OilAmount
    end

    return (math.max(0, OilAmount - 10 - p9:getChargeDuration() * 10))
end

function self.onEnable(p10, p11, p12) -- line: 107
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.onEnable(p10, p11, p12)
end

function self.onDisable(p13) -- line: 110
    -- upvalues: ClientSyncEvents (copy), ProjectileSourceController (copy)
    ProjectileSourceController.onDisable(p13)
    p13.isCharging = false
    ClientSyncEvents.OilSpitterCharging:fire(false)
    p13.chargeMaid:DoCleaning()
    p13.eatingMaid:DoCleaning()
end

function self.onStartCharging(p14) -- line: 117
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), src (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy), GameSound (copy), OilChargeProgressBar (copy)
    p14.startChargingTIme = Workspace:GetServerTimeNow()
    p14.isCharging = true
    default2.Client:Get("OilSpitterChargeStarted"):SendToServer()
    ClientSyncEvents.OilSpitterCharging:fire(true)

    local v7 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v7 then
        default.Warn("OilSpitterController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local ChargeMultiShot = src.mount(src.createElement("ScreenGui", {}, {
        src.createElement(OilChargeProgressBar, {
            chargeTime = 3
        })
    }), v7, "ChargeMultiShot")

    p14.chargeMaid:GiveTask(function() -- line: 132
        -- upvalues: ChargeMultiShot (copy), src (copy)
        src.unmount(ChargeMultiShot)
    end)

    local v8 = p14:getSkinMeta(Players.LocalPlayer)

    if v8 ~= nil then
        v8 = v8.oilMan

        if v8 ~= nil then
            v8 = v8.consumeSound
        end
    end

    if v8 == nil then
        v8 = GameSound.JACK_CONSUME
    end

    local v9 = AudioManager:playAudio(v8, {
        looped = true,
        volumeMultiplier = 2,
        category = AudioCategory.EFFECTS
    })

    if v9 then
        p14.eatingMaid:GiveTask(function() -- line: 153
            -- upvalues: v9 (copy)
            v9:Stop()
            v9:Destroy()
        end)
    end

    local v10 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OIL_EAT, {
        looped = true
    })

    if v10 then
        p14.eatingMaid:GiveTask(function() -- line: 162
            -- upvalues: v10 (copy)
            v10:Stop()
        end)
    end
end

function self.onStopCharging(p15) -- line: 167
    -- upvalues: Workspace (copy), ClientSyncEvents (copy)
    local _ = Workspace:GetServerTimeNow() - p15.startChargingTIme

    p15.isCharging = false
    ClientSyncEvents.OilSpitterCharging:fire(false)
    p15.chargeMaid:DoCleaning()
    p15.eatingMaid:DoCleaning()
end

function self.onLaunch(_, _) -- line: 174
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OIL_SPIT, {
        looped = false
    })
end

function self.onStartReload(_, _) -- line: 179
end

function self.getSkin(_, p21) -- line: 181
    -- upvalues: KnitClient (copy)
    return if p21.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p21.Character) else nil
end

function self.getSkinMeta(p22, p23) -- line: 188
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v11 = p22:getSkin(p23)

    return if v11 then BedwarsKitSkinMeta[v11] else nil
end

KnitClient.CreateController(self.new())

return nil
