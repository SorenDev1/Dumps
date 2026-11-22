-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, GameQueryUtil, AudioManager = out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, ReplicatedStorage, RunService = services.Debris, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local _ = {
    AbilityId.SUPER_MELODY_AURA,
    AbilityId.SUPER_MELODY_ULT,
    AbilityId.SUPER_MELODY_HEAL
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "HalloweenMelodyController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenMelodyController"
    p1.maid = Maid.new()
    p1.inited = false
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 54
    -- upvalues: AudioManager (copy), Players (copy), AbilityId (copy), HalloweenKit (copy), ItemType (copy), default (copy), GameSound (copy)
    default.Client:Get("SpecialWeaponHit"):Connect(function(p4) -- line: 55
        -- upvalues: p3 (copy), AudioManager (copy), Players (copy), ItemType (copy), GameSound (copy)
        if p4.item ~= ItemType.SUPER_GUITAR or not p4.target then
            return
        end

        p3:attackEffect(p4.attacker, p4.target)

        local GUITAR_HEAL_1_ROCKSTAR = GameSound.GUITAR_HEAL_1_ROCKSTAR
        local v3 = p4.attacker == Players.LocalPlayer
        local Character

        if not v3 then
            Character = p4.attacker.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end
        end

        local t4 = {
            position = Character
        }

        t4.volumeMultiplier = v3 and 1 or 1.4
        AudioManager:playAudio(GUITAR_HEAL_1_ROCKSTAR, t4)
    end)
    default.Client:Get("SuperMelodyAbility"):Connect(function(p5) -- line: 84
        -- upvalues: p3 (copy), AbilityId (copy)
        if p5.abilityType == AbilityId.SUPER_MELODY_ULT then
            local user, targets, duration = p5.user, p5.targets, p5.duration

            if duration == nil then
                duration = 3
            end

            p3:ultEffect(user, targets, duration)
        elseif p5.abilityType == AbilityId.SUPER_MELODY_HEAL then
            p3:healEffect(p5.user, p5.targets)
        elseif p5.abilityType == AbilityId.SUPER_MELODY_AURA then
            p3:auraEffect(p5.user)
        end
    end)
    default.Client:Get("HalloweenSetKit"):Connect(function(p6) -- line: 100
        -- upvalues: p3 (copy), HalloweenKit (copy)
        if not p3.inited then
            if p6.kit == HalloweenKit.MELODY then
                p3:mountAbilities()
            end

            p3.inited = true
        end
    end)
end

function self.attackEffect(_, p8, p9) -- line: 109
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy)
    local v4 = not p9

    if not v4 then
        v4 = not (if p9 == nil then p9 else p9.PrimaryPart)
    end

    if v4 then
        return nil
    end

    local PrimaryPart = p9.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChild("RootRigAttachment")
    end

    if PrimaryPart == nil then
        PrimaryPart = make("Attachment", {
            Parent = p9.PrimaryPart
        })
    end

    local Character = p8.Character

    if Character ~= nil then
        Character = Character:FindFirstChild(ItemType.SUPER_GUITAR)

        if Character ~= nil then
            Character = Character:FindFirstChild("Handle")

            if Character ~= nil then
                Character = Character:FindFirstChild("HealBeamAttachment")
            end
        end
    end

    if not (PrimaryPart and Character) then
        return
    end

    if p8 == Players.LocalPlayer then
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_HEAL)
    end

    local t5 = {
        Size = Vector3.new(1, 1, 1)
    }
    local Character2 = p8.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.CFrame
        end
    end

    t5.CFrame = Character2
    t5.Transparency = 1
    t5.Anchored = true
    t5.CanCollide = false
    t5.Parent = Workspace.CurrentCamera

    local v5 = make("Part", t5)

    GameQueryUtil:setQueryIgnored(v5, true)

    local v6 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v6 then
        return nil
    end

    local v7 = v6:WaitForChild("Effects", 3)

    if not v7 then
        return nil
    end

    local v8 = v7:WaitForChild("GuitarHeal", 3)

    if not v8 then
        return nil
    end

    local clone = v8:Clone()

    clone.Parent = v5

    local v9 = Maid.new()

    v9:GiveTask(function() -- line: 183
        -- upvalues: v5 (copy), clone (copy), RuntimeLib (copy)
        clone.Enabled = false
        RuntimeLib.Promise.delay(3):andThen(function() -- line: 186
            -- upvalues: v5 (copy)
            v5:Destroy()
        end)
    end)

    local v10 = tick()

    v9:GiveTask(RunService.RenderStepped:Connect(function(_) -- line: 193
        -- upvalues: PrimaryPart (ref), Character (ref), v5 (copy), v9 (copy), v10 (copy)
        local v12 = math.min(1, (tick() - v10) / 0.8)

        v5.CFrame = Character.WorldCFrame:Lerp(PrimaryPart.WorldCFrame, v12)

        if v12 == 1 then
            v9:DoCleaning()
        end
    end))

    local v14 = make("Beam", {
        TextureSpeed = 10,
        Width0 = 0,
        Width1 = 0,
        FaceCamera = true,
        Attachment0 = Character,
        Attachment1 = PrimaryPart,
        Color = clone.Color,
        Parent = Workspace.CurrentCamera
    })

    TweenService:Create(v14, TweenInfo.new(0.2), {
        Width0 = 0.35,
        Width1 = 0.35
    }):Play()
    RuntimeLib.Promise.defer(function() -- line: 216
        -- upvalues: v14 (copy), Debris (copy), TweenService (copy)
        wait(0.2)
        TweenService:Create(v14, TweenInfo.new(0.4), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        Debris:AddItem(v14, 1)
    end)
end

function self.healEffect(p11, p12, p13) -- line: 226
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local Character = p12.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    AudioManager:playAudio(GameSound.GUITAR_HEAL_1, {
        volumeMultiplier = 1.4,
        position = Character
    })

    for _, v15 in p13 do
        p11:attackEffect(p12, v15)
    end

    AnimationUtil:playAnimation(p12, GameAnimationUtil:getAssetId(AnimationType.GUITAR_HEAL))
end

function self.auraEffect(p14, p15, p16) -- line: 247
    -- upvalues: AudioManager (copy), Players (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v16 = if p16 == nil then 5 else p16
    local Character = p15.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v17 = AudioManager:playAudioPlayer(GameSound.GUITAR_LOOP, {
        volumeMultiplier = 2,
        position = Character,
        parent = p15.Character.PrimaryPart
    })
    local v18 = GameAnimationUtil:playAnimation(p15, AnimationType.GUITAR_PLAY)

    if v17 then
        v17.TimePosition = 0
        v17.Looping = true
        TweenService:Create(v17, TweenInfo.new(2), {
            Volume = 1
        }):Play()
        task.delay(v16, function() -- line: 274
            -- upvalues: v17 (copy)
            v17:Stop()
            v17:Destroy()
        end)
    end

    task.delay(v16, function() -- line: 279
        -- upvalues: v18 (copy)
        if v18 ~= nil then
            v18:Stop()
        end

        if v18 ~= nil then
            v18:Destroy()
        end
    end)
    p14:mountAuraEffect(p15, v16, false)

    if p15 == Players.LocalPlayer then
        p14:setOnCommonCD(v16)
    end
end

function self.mountAbilities(p17) -- line: 294
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy), images (copy)
    local v19 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SUPER_MELODY_HEAL, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.melody.abilities.guitar_ability_icon
        }
    }):expect()
    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SUPER_MELODY_AURA, {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.MUSIC_SOLID
        }
    }):expect()
    local v21 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SUPER_MELODY_ULT, {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = images.kits.melody.abilities.super_melody_ultimate_icon
        }
    }):expect()

    p17.maid:GiveTask(function() -- line: 313
        -- upvalues: v19 (copy), v20 (copy), v21 (copy)
        v19.Destroy()
        v20.Destroy()
        v21.Destroy()
    end)
end

function self.cleanUp(p18) -- line: 319
    p18.maid:DoCleaning()
end

function self.ultEffect(p19, p20, p21, p22) -- line: 322
    -- upvalues: AudioManager (copy), Maid (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v22 = p22
    local v23 = p22

    if p22 == nil then
        v22 = 3
        v23 = 3
    end

    local Character = p20.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v24 = AudioManager:playAudioPlayer(GameSound.GUITAR_LOOP_ROCKSTAR, {
        volumeMultiplier = 2,
        position = Character,
        parent = p20.Character.PrimaryPart
    })

    Maid.new()

    local v25 = GameAnimationUtil:playAnimation(p20, AnimationType.GUITAR_PLAY)

    if v24 then
        v24.TimePosition = 0
        v24.Looping = true
        TweenService:Create(v24, TweenInfo.new(2), {
            Volume = 1
        }):Play()
        task.delay(v23, function() -- line: 350
            -- upvalues: v24 (copy)
            v24:Stop()
            v24:Destroy()
        end)
    end

    task.delay(v23, function() -- line: 355
        -- upvalues: v25 (copy)
        if v25 ~= nil then
            v25:Stop()
        end

        if v25 ~= nil then
            v25:Destroy()
        end
    end)

    for v26, v27 in p21 do
        local _ = v26 - 1
        local v28 = GameAnimationUtil:playAnimation(v27, AnimationType.DISCO_DANCE)

        task.delay(v22, function() -- line: 368
            -- upvalues: v28 (copy)
            if v28 ~= nil then
                v28:Stop()
            end

            if v28 ~= nil then
                v28:Destroy()
            end
        end)
    end

    p19:setOnCommonCD(v22)
    p19:mountAuraEffect(p20, v22, true)
end

function self.setOnCommonCD(_, p24) -- line: 385
    -- upvalues: Flamework (copy), CooldownId (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUPER_MELODY_AURA) < p24 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.SUPER_MELODY_AURA, p24)
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUPER_MELODY_ULT) < p24 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.SUPER_MELODY_ULT, p24)
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.SUPER_MELODY_HEAL) < p24 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.SUPER_MELODY_HEAL, p24)
    end
end

function self.mountAuraEffect(_, p26, p27, p28) -- line: 396
    -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local v29 = p27

    if p27 == nil then
        v29 = 5
    end

    local Character = p26.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local Character2 = Character

    if not Character then
        return nil
    end

    local clone = if p28 then ReplicatedStorage.Assets.Effects.AttackMusicAura:Clone() else ReplicatedStorage.Assets.Effects.HealMusicAura:Clone()
    local v30 = Maid.new()

    clone.Parent = Workspace
    clone:PivotTo(Character + Vector3.new(0, 2, 0))
    v30:GiveTask(clone)

    local n1 = 0

    v30:GiveTask(RunService.Heartbeat:Connect(function(p29) -- line: 431
        -- upvalues: v29 (ref), p26 (copy), Character2 (ref), clone (copy), v30 (copy), n1 (ref)
        local Character = p26.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame
            end
        end

        Character2 = Character

        if not Character2 or not clone or n1 > v29 then
            v30:DoCleaning()

            return nil
        end

        n1 += p29
        clone.Position = Character2.Position - Vector3.new(0, 1, 0)
    end))
end

KnitClient.CreateController(self.new())

return nil
