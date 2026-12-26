-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, ReplicatedStorage, Workspace = services.Debris, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local v1 = RuntimeLib.import(script, script.Parent, "glacial-roar-effects")
local playGlacialRoarBreath, playGlacialRoarBurst, playRoarDebris, playYetiNearsight = v1.playGlacialRoarBreath, v1.playGlacialRoarBurst, v1.playRoarDebris, v1.playYetiNearsight
local t1 = {
    form = {
        emitter = "Snow",
        scale = 0.35,
        lift = 2,
        count = 2,
        sound = GameSound.FROST_SHIELD_SUMMON,
        speed = NumberRange.new(6, 14)
    },
    melt = {
        emitter = "Flakes",
        scale = 0.65,
        lift = -0.4,
        count = 2,
        sound = GameSound.SNOW_FOOTSTEP_1,
        speed = NumberRange.new(1, 4)
    },
    shatter = {
        emitter = "Bits",
        scale = 0.65,
        lift = 0.4,
        count = 3,
        sound = GameSound.BREAK_FROZEN_BLOCK,
        speed = NumberRange.new(24, 42)
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 62
        return "YetiAbilityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 68
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 72
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "YetiAbilityController"
end

function self.KnitStart(p2) -- line: 76
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), PlayerEntity (copy), EntityUtil (copy), YetiBalance (copy), BedwarsKitSkinMeta (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy), playGlacialRoarBurst (copy), playYetiNearsight (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("YetiAbility", function(p3) -- line: 78
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Workspace (copy), PlayerEntity (copy), EntityUtil (copy), YetiBalance (copy), GameSound (copy), playGlacialRoarBurst (copy)
        local senderEntityInstance = p3.senderEntityInstance
        local v4

        if senderEntityInstance then
            local v5 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(senderEntityInstance)

            if v5 ~= nil then
                v5 = v5.yeti

                if v5 ~= nil then
                    v5 = v5.particlesThemeColor
                end
            end

            v4 = v5

            local v6 = EntityUtil:getEntity(senderEntityInstance)
            local v7 = if v6 == nil then v6 else v6:isLocalPlayer()

            if v7 == nil then
                v7 = false
            end

            local v8 = AudioManager:playAudio(GameSound.YETI_ROAR, {
                position = if v7 then nil else p3.position
            })

            if RuntimeLib.instanceof(v6, PlayerEntity) then
                local CurrentCamera = Workspace.CurrentCamera
                local v9 = CurrentCamera and (CurrentCamera.CFrame.Position - p3.position).Magnitude <= 120

                if v9 then
                    playGlacialRoarBurst(p3.position, YetiBalance.ROAR_RADIUS, v5)
                end

                if v9 or v7 then
                    local spawn = task.spawn
                    local v10 = v7
                    local v11 = v5

                    spawn(function() -- line: 119
                        -- upvalues: senderEntityInstance (copy), v8 (copy), v10 (copy), v11 (copy), p2 (copy)
                        return p2:playRoar(senderEntityInstance, v10, v8:getAudioPlayer(), v11)
                    end)
                end
            end
        else
            v4 = senderEntityInstance
        end

        KnitClient.Controllers.FreezeBlocksController:freezeBlocks(p3.position, p3.frozenBlocks, v4)
    end)

    local v12

    ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 128
        -- upvalues: v12 (ref), Players (copy), Workspace (copy), StatusEffectType (copy), StatusEffectUtil (copy), playYetiNearsight (copy)
        local entityInstance, statusEffect = p4.entityInstance, p4.statusEffect

        if statusEffect ~= StatusEffectType.YETI_NEARSIGHT or entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        local v13 = StatusEffectUtil:getActive(entityInstance, statusEffect)

        if (if v13 == nil then v13 else v13.expireTime) == nil then
            return nil
        end

        local v14 = v13.expireTime - Workspace:GetServerTimeNow()
        local extraNumbers = v13.extraNumbers

        if extraNumbers ~= nil then
            extraNumbers = extraNumbers[1]
        end

        if extraNumbers == nil then
            extraNumbers = 1
        end

        v12 = playYetiNearsight(v14, extraNumbers)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 153
        -- upvalues: v12 (ref), Players (copy), StatusEffectType (copy)
        local entityInstance = p5.entityInstance

        if p5.statusEffect ~= StatusEffectType.YETI_NEARSIGHT or entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        local v15 = v12

        if v15 ~= nil then
            v15:Destroy()
        end

        v12 = nil
    end)
    default.Client:OnEvent("YetiPrimalStrike", function(p6) -- line: 165
        -- upvalues: p2 (copy)
        return p2:playPrimalStrike(p6)
    end)
    default.Client:OnEvent("YetiSnowDen", function(p7) -- line: 168
        -- upvalues: p2 (copy), BedwarsKitSkinMeta (copy)
        local position, blocks, effect, silent = p7.position, p7.blocks, p7.effect, p7.silent
        local kitSkin = p7.kitSkin

        if kitSkin then
            local v16 = BedwarsKitSkinMeta[kitSkin]

            if v16 ~= nil then
                v16 = v16.yeti

                if v16 ~= nil then
                    v16 = v16.particlesThemeColor
                end
            end

            kitSkin = v16
        end

        p2:playDenEffect(position, blocks, effect, silent, kitSkin)
    end)
end

function self.playRoar(_, p9, p10, p11, p12) -- line: 189
    -- upvalues: RuntimeLib (copy), AnimationType (copy), GameAnimationUtil (copy), playGlacialRoarBreath (copy)
    if p11 and not p11.IsReady then
        RuntimeLib.Promise.fromEvent(p11:GetPropertyChangedSignal("IsReady")):timeout(0.4):await()
    end

    if p9.Parent then
        if p10 then
            local v17 = GameAnimationUtil:playAnimation(p9, AnimationType.YETI_ROAR, {
                looped = false,
                fadeSamePriorityTracks = false,
                restorePreviousTracks = false
            })

            if v17 ~= nil then
                v17:GetMarkerReachedSignal("breath"):Once(function() -- line: 210
                    -- upvalues: p9 (copy), p12 (copy), playGlacialRoarBreath (copy)
                    return playGlacialRoarBreath(p9, p12)
                end)
            end

            return
        end

        task.delay(0.48, function() -- line: 198
            -- upvalues: p9 (copy), p12 (copy), playGlacialRoarBreath (copy)
            return playGlacialRoarBreath(p9, p12)
        end)
    end

    return nil
end

function self.playPrimalStrike(_, p14) -- line: 215
    -- upvalues: AudioCategory (copy), AudioManager (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera and (CurrentCamera.CFrame.Position - p14).Magnitude > 120 then
        return nil
    end

    AudioManager:playAudio(GameSound.SNOWBALL_HIT, {
        rollOffMaxDistance = 120,
        position = p14,
        category = AudioCategory.EFFECTS
    })

    local Attachment = Instance.new("Attachment")

    Attachment.Parent = Workspace.Terrain
    Attachment.WorldPosition = p14

    for _, v18 in { "Snow", "Flakes" } do
        local v19 = ReplicatedStorage.Assets.Effects.SnowDebris:FindFirstChild(v18)

        if if v19 == nil then v19 else v19:IsA("ParticleEmitter") then
            local clone = v19:Clone()

            EffectUtil:scaleEffect({
                clone
            }, 0.45)
            clone.SpreadAngle = Vector2.new(180, 180)
            clone.Speed = NumberRange.new(7, 16)
            clone.Lifetime = NumberRange.new(0.2, 0.45)
            clone.Parent = Attachment
            clone:Emit(10)
        end
    end

    Debris:AddItem(Attachment, 0.55)
end

function self.playDenEffect(_, p16, p17, p18, p19, p20) -- line: 253
    -- upvalues: AudioCategory (copy), AudioManager (copy), Debris (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), YetiBalance (copy), EffectUtil (copy), playRoarDebris (copy), t1 (copy)
    local v20 = p19 ~= nil and p19
    local CurrentCamera = Workspace.CurrentCamera

    if #p17 == 0 or CurrentCamera and (CurrentCamera.CFrame.Position - p16).Magnitude > 120 then
        return nil
    end

    local v21 = t1[p18]

    if not v20 then
        AudioManager:playAudio(v21.sound, {
            rollOffMaxDistance = 120,
            volumeMultiplier = 0.7,
            position = p16,
            category = AudioCategory.EFFECTS
        })
    end

    local v22 = if p18 == "shatter" then playRoarDebris(p16, p17, p20) else p17

    if #v22 == 0 then
        return nil
    end

    local v23 = ReplicatedStorage.Assets.Effects.SnowDebris:FindFirstChild(v21.emitter)

    if not (if v23 == nil then v23 else v23:IsA("ParticleEmitter")) then
        return nil
    end

    local clone = v23:Clone()

    if p20 then
        clone.Color = p20
    end

    clone.Enabled = false
    EffectUtil:scaleEffect({
        clone
    }, v21.scale)
    clone.Speed = v21.speed
    clone.Lifetime = NumberRange.new(0.3, 0.6)

    for _, v24 in v22 do
        local v25 = (v24 - p16) / BLOCK_SIZE

        if not (v25.Magnitude < YetiBalance.DEN_THICKNESS) then
            local v29 = math.max(math.abs(v25.X), math.abs(v25.Y), (math.abs(v25.Z)))
            local v30 = v24 + v25 * (BLOCK_SIZE / (v29 * 2))
            local v31 = v25.Unit + Vector3.new(0, 1, 0) * v21.lift
            local Attachment = Instance.new("Attachment")

            Attachment.Parent = Workspace.Terrain
            Attachment.WorldCFrame = CFrame.lookAlong(v30, v31, if v25.Y == v29 then Vector3.new(0, 0, 1) else Vector3.new(0, 1, 0))

            local clone2 = clone:Clone()

            clone2.Parent = Attachment
            clone2:Emit(v21.count)
            Debris:AddItem(Attachment, clone2.Lifetime.Max + 0.1)
        end
    end

    clone:Destroy()
end

KnitClient.CreateController(self.new())

return nil
