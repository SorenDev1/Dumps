-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local canHitBurningAlly = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-ally-hit", "burning-ally-hit").canHitBurningAlly
local ProjectileAllyHit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-ally-hit", "projectile-ally-hit").ProjectileAllyHit
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local getProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getProjectileTypeByEncoding
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "FrostedSnowballController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FrostedSnowballController"
    p1.slowMaid = Maid.new()
    p1.vignetteMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), FrostyBalance (copy), canHitBurningAlly (copy), ProjectileAllyHit (copy), DamageType (copy), getProjectileTypeByEncoding (copy), GameSound (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ProjectileAllyHit.addRule(canHitBurningAlly)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 50
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.FROSTY_FROSTED then
            return nil
        end

        p2:addFrostedEffect(p3.entityInstance)
    end)
    ClientSyncEvents.StatusEffectChanged:connect(function(p4) -- line: 57
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.FROSTY_FROSTED then
            return nil
        end

        p2:updateLocalSlow(p4.entityInstance)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 63
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p5.statusEffect ~= StatusEffectType.FROSTY_FROSTED then
            return nil
        end

        p2:removeFrostedEffect(p5.entityInstance)
    end)
    EntityDamageEventZap.On(function(p6, _, p8, _, p10, _, _, p13) -- line: 69
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), DamageType (copy), getProjectileTypeByEncoding (copy), GameSound (copy)
        local projectileData

        if p13 ~= nil then
            projectileData = p13.projectileData

            if projectileData ~= nil then
                projectileData = projectileData.projectileType
            end
        else
            projectileData = p13
        end

        local v3 = projectileData ~= nil and getProjectileTypeByEncoding(projectileData) == "frosted_snowball"
        local v4 = p8 == DamageType.SNOW_BOULDER

        if not (v3 or v4) then
            return nil
        end

        p2:playFrostBurstVFX(p6, p10)

        local v5 = p10 ~= nil and p10 == Players.LocalPlayer.Character

        if v4 and v5 then
            AudioManager:playAudio(GameSound.SNOWBALL_HIT, {
                volumeMultiplier = 0.6,
                category = AudioCategory.EFFECTS
            })
        end
    end)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p14) -- line: 94
        -- upvalues: p2 (copy), Players (copy), FrostyBalance (copy)
        local PlayerByUserId

        if p14.projectile.Name ~= "frosted_snowball" or p14.hitEntity then
            return nil
        else
            PlayerByUserId = Players:GetPlayerByUserId(p14.projectile:GetAttribute("ProjectileShooter"))

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Character
            end
        end

        p2:playFrostBurst(CFrame.new(p14.hitPosition), PlayerByUserId, 1 / FrostyBalance.SLOW_MAX_STACKS)
    end)
end

function self.addFrostedEffect(p15, p16) -- line: 106
    -- upvalues: KnitClient (copy)
    if p16:FindFirstChild("UpperTorso") then
        KnitClient.Controllers.SnowballLauncherController:setFrostedEffects(p16, nil)
    end

    p15:showLocalVignette(p16)
    p15:updateLocalSlow(p16)
end

function self.showLocalVignette(p17, p18) -- line: 115
    -- upvalues: KnitClient (copy), Players (copy), VignetteType (copy), FrostyBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy), MathUtil (copy)
    if p18 ~= Players.LocalPlayer.Character then
        return nil
    end

    p17.vignetteMaid:DoCleaning()
    KnitClient.Controllers.VignetteController:createVignette(VignetteType.COLD, {
        transparencyMultiplier = function() -- transparencyMultiplier | line: 121
            -- upvalues: p18 (copy), FrostyBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy), MathUtil (copy)
            local v7 = StatusEffectUtil:getStacks(p18, StatusEffectType.FROSTY_FROSTED)

            return MathUtil.convertRange(v7, {
                1,
                FrostyBalance.SLOW_MAX_STACKS
            }, { 1.2, 0.8 })
        end
    })
    p17.vignetteMaid:GiveTask(function() -- line: 126
        -- upvalues: KnitClient (copy), VignetteType (copy)
        return KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.COLD)
    end)
end

function self.playFrostBurstVFX(p19, p20, p21) -- line: 130
    -- upvalues: FrostyBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local HumanoidRootPart = p20:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    local v9 = math.min(StatusEffectUtil:getStacks(p20, StatusEffectType.FROSTY_FROSTED) + 1, FrostyBalance.SLOW_MAX_STACKS)

    p19:playFrostBurst(HumanoidRootPart.CFrame, p21, v9 / FrostyBalance.SLOW_MAX_STACKS, p20)
end

function self.playFrostBurst(p22, p23, p24, p25, p26) -- line: 140
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local v10 = p24 and p22:getParticlesThemeColor(p24)
    local clone = ReplicatedStorage.Assets.Effects.FrostedSnowballHit:Clone()

    clone.Anchored = true
    clone.CanQuery = false
    clone.Transparency = 1
    clone.CFrame = p23
    clone.Parent = Workspace

    if v10 then
        EffectUtil:colorEffect({
            clone
        }, v10)
    end

    EffectUtil:playEffects({
        clone
    }, p26, {
        destroyAfterSec = 2,
        particleMultiplier = p25
    })
end

function self.getParticlesThemeColor(_, p28) -- line: 157
    -- upvalues: KnitClient (copy)
    local v11 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p28)

    if v11 ~= nil then
        v11 = v11.frosty

        if v11 ~= nil then
            v11 = v11.particlesThemeColor
        end
    end

    return v11
end

function self.updateLocalSlow(p29, p30) -- line: 167
    -- upvalues: KnitClient (copy), Players (copy), FrostyBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if p30 ~= Players.LocalPlayer.Character then
        return nil
    end

    local v12 = StatusEffectUtil:getStacks(p30, StatusEffectType.FROSTY_FROSTED)

    p29.slowMaid:DoCleaning()
    p29.slowMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 1 - FrostyBalance.SLOW_PER_STACK * v12
    }))
end

function self.removeFrostedEffect(p31, p32) -- line: 177
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.SnowballLauncherController:removeFrostedEffects(p32)

    if p32 ~= Players.LocalPlayer.Character then
        return nil
    end

    p31.slowMaid:DoCleaning()
    p31.vignetteMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
