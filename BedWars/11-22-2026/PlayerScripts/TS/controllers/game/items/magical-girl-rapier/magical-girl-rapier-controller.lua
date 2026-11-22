-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MagicalGirlRapierBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "magical-girl-rapier-balance").MagicalGirlRapierBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HERO_BASIC = 0
t1[0] = "HERO_BASIC"
self.HERO_ENHANCED = 1
t1[1] = "HERO_ENHANCED"
self.VILLAIN_BASIC = 2
t1[2] = "VILLAIN_BASIC"
self.VILLAIN_ENHANCED = 3
t1[3] = "VILLAIN_ENHANCED"

local t4 = {
    [self.HERO_BASIC] = {
        fpAnimation = {
            AnimationType.GREAT_HAMMER_SWING_1_FP,
            AnimationType.GREAT_HAMMER_SWING_2_FP
        },
        animation = {
            AnimationType.GREAT_HAMMER_SWING_1,
            AnimationType.GREAT_HAMMER_SWING_2
        },
        impactSound = {
            GameSound.RAPIER_HIT_1,
            GameSound.RAPIER_HIT_2,
            GameSound.RAPIER_HIT_3,
            GameSound.RAPIER_HIT_4
        },
        swingSound = {
            GameSound.HERO_RAPIER_SWING_1,
            GameSound.HERO_RAPIER_SWING_2,
            GameSound.HERO_RAPIER_SWING_3,
            GameSound.HERO_RAPIER_SWING_4
        }
    },
    [self.HERO_ENHANCED] = {
        fpAnimation = {
            AnimationType.FP_TWIRLBLADE_ATTACK_1,
            AnimationType.FP_TWIRLBLADE_ATTACK_2
        },
        animation = {
            AnimationType.RAPIER_THRUST_1,
            AnimationType.RAPIER_THRUST_2
        },
        impactSound = {
            GameSound.RAPIER_HIT_1,
            GameSound.RAPIER_HIT_2,
            GameSound.RAPIER_HIT_3,
            GameSound.RAPIER_HIT_4
        },
        swingSound = {
            GameSound.HERO_RAPIER_THRUST_1,
            GameSound.HERO_RAPIER_THRUST_2
        }
    },
    [self.VILLAIN_BASIC] = {
        fpAnimation = {
            AnimationType.GREAT_HAMMER_SWING_1_FP,
            AnimationType.GREAT_HAMMER_SWING_2_FP
        },
        animation = {
            AnimationType.GREAT_HAMMER_SWING_1,
            AnimationType.GREAT_HAMMER_SWING_2
        },
        impactSound = {
            GameSound.RAPIER_HIT_1,
            GameSound.RAPIER_HIT_2,
            GameSound.RAPIER_HIT_3,
            GameSound.RAPIER_HIT_4
        },
        swingSound = {
            GameSound.VILLAIN_RAPIER_SWING_1,
            GameSound.VILLAIN_RAPIER_SWING_2,
            GameSound.VILLAIN_RAPIER_SWING_3,
            GameSound.VILLAIN_RAPIER_SWING_4
        }
    },
    [self.VILLAIN_ENHANCED] = {
        fpAnimation = {
            AnimationType.FP_TWIRLBLADE_ATTACK_1,
            AnimationType.FP_TWIRLBLADE_ATTACK_2
        },
        animation = {
            AnimationType.RAPIER_THRUST_1,
            AnimationType.RAPIER_THRUST_2
        },
        impactSound = {
            GameSound.RAPIER_HIT_1,
            GameSound.RAPIER_HIT_2,
            GameSound.RAPIER_HIT_3,
            GameSound.RAPIER_HIT_4
        },
        swingSound = {
            GameSound.VILLAIN_RAPIER_THRUST_1,
            GameSound.VILLAIN_RAPIER_THRUST_2
        }
    }
}
local t5 = {
    AnimationType.GREAT_HAMMER_SWING_1_FP,
    AnimationType.GREAT_HAMMER_SWING_2_FP,
    AnimationType.FP_TWIRLBLADE_ATTACK_1,
    AnimationType.FP_TWIRLBLADE_ATTACK_2,
    AnimationType.GREAT_HAMMER_SWING_1,
    AnimationType.GREAT_HAMMER_SWING_2,
    AnimationType.RAPIER_THRUST_1,
    AnimationType.RAPIER_THRUST_2
}
local t6 = {
    GameSound.RAPIER_HIT_1,
    GameSound.RAPIER_HIT_2,
    GameSound.RAPIER_HIT_3,
    GameSound.RAPIER_HIT_4,
    GameSound.RAPIER_PROJECTILE_HIT,
    GameSound.HERO_RAPIER_SWING_1,
    GameSound.HERO_RAPIER_SWING_2,
    GameSound.HERO_RAPIER_SWING_3,
    GameSound.HERO_RAPIER_SWING_4,
    GameSound.HERO_RAPIER_THRUST_1,
    GameSound.HERO_RAPIER_THRUST_2,
    GameSound.VILLAIN_RAPIER_SWING_1,
    GameSound.VILLAIN_RAPIER_SWING_2,
    GameSound.VILLAIN_RAPIER_SWING_3,
    GameSound.VILLAIN_RAPIER_SWING_4,
    GameSound.VILLAIN_RAPIER_THRUST_1,
    GameSound.VILLAIN_RAPIER_THRUST_2
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 69
        return "MagicalGirlRapierController"
    end,
    __index = HandKnitController
})

self2.__index = self2

function self2.new(...) -- line: 75
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 79
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MagicalGirlRapierController"
    p1.readyTime = -1
end

function self2.KnitStart(p2) -- line: 84
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), MagicalGirlRapierBalance (copy), EntityUtil (copy), ItemType (copy), default (copy), GameSound (copy), t5 (copy), t6 (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HERO_MAGICAL_GIRL_RAPIER, {
        animations = t5,
        sounds = t6
    })
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.VILLAIN_MAGICAL_GIRL_RAPIER, {
        animations = t5,
        sounds = t6
    })
    ClientSyncEvents.SwordSwing:connect(function(p3) -- line: 94
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), MagicalGirlRapierBalance (copy), EntityUtil (copy), ItemType (copy)
        if p3:isCancelled() or p2.readyTime > Workspace:GetServerTimeNow() then
            return nil
        end

        local v4 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v4 then
            return nil
        end

        local v5 = v4:getItemInHand()

        if not v5 or v5.Name ~= ItemType.HERO_MAGICAL_GIRL_RAPIER and v5.Name ~= ItemType.VILLAIN_MAGICAL_GIRL_RAPIER then
            return nil
        end

        local v6 = p2:isHero(v5.Name)

        p2.readyTime = Workspace:GetServerTimeNow() + MagicalGirlRapierBalance.RAPIER_ATTACK_COOLDOWN

        local RapierAttackIndex = Players.LocalPlayer:GetAttribute("RapierAttackIndex")

        if RapierAttackIndex == nil then
            RapierAttackIndex = 0
        end

        local v7 = RapierAttackIndex % 3

        p2:playAttackSequenceLocalAnimation(v7, v6)
        p2:playLocalSwingSound(v7, v6)
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p4) -- line: 124
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        if p4:isCancelled() or p4.projectileType ~= "hero_magical_girl_rapier_projectile" and p4.projectileType ~= "villain_magical_girl_rapier_projectile" or not p4.shooter then
            return nil
        end

        local hitCFramePosition = p4.hitData.hitCFrame.Position

        AudioManager:playAudio(GameSound.RAPIER_PROJECTILE_HIT, {
            volumeMultiplier = 0.6,
            position = hitCFramePosition
        })

        if p4.projectileType == "hero_magical_girl_rapier_projectile" then
            local clone = ReplicatedStorage.Assets.Effects.HeroRapierProjectileHit:Clone()

            clone.CFrame = p4.hitData.hitCFrame
            clone.Parent = Workspace

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(15)
                end
            end

            task.delay(4, function() -- line: 148
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        else
            local clone = ReplicatedStorage.Assets.Effects.VillainRapierProjectileHit:Clone()

            clone.CFrame = p4.hitData.hitCFrame
            clone.Parent = Workspace
            clone.Outline1:Emit(1)
            clone.DotsRotating:Emit(20)
            task.delay(4, function() -- line: 157
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end
    end)
    default.Client:OnEvent("RapierSwordHit", function(p5) -- line: 163
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy), ItemType (copy)
        local v8 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v8 then
            return nil
        end

        local v9 = v8:getItemInHand()

        if not v9 or v9.Name ~= ItemType.HERO_MAGICAL_GIRL_RAPIER and v9.Name ~= ItemType.VILLAIN_MAGICAL_GIRL_RAPIER then
            return nil
        end

        local v10 = p2:isHero(v9.Name)

        p2:playImpactSound(p5.player, p5.attackNumber, v10)
    end)
end

function self2.isRelevantItem(_, p7) -- line: 179
    -- upvalues: ItemType (copy)
    if p7.itemType == ItemType.HERO_MAGICAL_GIRL_RAPIER then
        return true
    end

    return p7.itemType == ItemType.VILLAIN_MAGICAL_GIRL_RAPIER
end

function self2.onEnable(_, _, _) -- line: 182
end

function self2.onDisable(_) -- line: 184
end

function self2.isHero(_, p13) -- line: 186
    -- upvalues: ItemType (copy)
    return p13 == ItemType.HERO_MAGICAL_GIRL_RAPIER
end

function self2.playAttackSequenceLocalAnimation(p14, p15, p16) -- line: 189
    -- upvalues: RandomUtil (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy), getItemMeta (copy), ItemType (copy)
    local v11 = p14:getEffects(p15, p16)

    if not v11 then
        return nil
    end

    if v11.fpAnimation then
        local v12 = RandomUtil.fromList(unpack(v11.fpAnimation))

        KnitClient.Controllers.ViewmodelController:playAnimation(v12)
    end

    local v13 = RandomUtil.fromList(unpack(v11.animation))
    local v14 = GameAnimationUtil:playAnimation(Players.LocalPlayer, v13)

    if not v14 then
        return nil
    end

    v14.Priority = Enum.AnimationPriority.Action4

    local sword = getItemMeta(ItemType.HERO_MAGICAL_GIRL_RAPIER).sword

    if sword ~= nil then
        sword = sword.attackSpeed
    end

    local v15 = if v14 == nil then v14 else v14.Length
    local v16 = if v15 == 0 then v15 elseif v15 == v15 then v15 and sword else v15

    if v16 ~= 0 and v16 == v16 and v16 and v14 ~= nil then
        v14:AdjustSpeed(v15 / sword)
    end
end

function self2.getEffects(_, p18, p19) -- line: 225
    -- upvalues: self (copy), t4 (copy)
    local v17 = if p18 < 0 or p18 >= 3 then 0 else p18
    local v18 = v17 == 0

    if v18 or v17 == 1 then
        if p19 then
            return t4[self.HERO_BASIC]
        end

        return t4[self.VILLAIN_BASIC]
    end

    local v19 = v17 == 2

    if not (v18 or v19) then
        return
    end

    if p19 then
        return t4[self.HERO_ENHANCED]
    end

    return t4[self.VILLAIN_ENHANCED]
end

function self2.playLocalSwingSound(p20, p21, p22) -- line: 255
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
    local v20 = p20:getEffects(p21, p22)

    if not v20 then
        return nil
    end

    local swingSound = v20.swingSound

    if not swingSound or #swingSound == 0 then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(swingSound)), {
        volumeMultiplier = 1,
        category = AudioCategory.EFFECTS
    })
end

function self2.playImpactSound(p23, p24, p25, p26) -- line: 270
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy)
    local Character = p24.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v22 = p23:getEffects(p25, p26)

    if not v22 then
        return nil
    end

    local impactSound = v22.impactSound

    if not impactSound or #impactSound == 0 then
        return nil
    end

    local v23 = RandomUtil.fromList(unpack(impactSound))

    if v23 == "" or not v23 then
        return nil
    end

    if p24 == Players.LocalPlayer then
        AudioManager:playAudio(v23, {
            volumeMultiplier = 0.85,
            category = AudioCategory.EFFECTS
        })
    else
        AudioManager:playAudio(v23, {
            rollOffMaxDistance = 25,
            volumeMultiplier = 0.85,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end
end

KnitClient.CreateController(self2.new())

return {
    RapierAttackMeta = t4
}
