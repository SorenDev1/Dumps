-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local JuggernautUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "JuggUltimateController"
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
    -- upvalues: Maid (copy), Players (copy), KnitController (copy), AnimationType (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggUltimateController"
    p1.maid = Maid.new()
    p1.defaultCameraMaxDistance = Players.LocalPlayer.CameraMaxZoomDistance
    p1.defaultCameraMinDistance = Players.LocalPlayer.CameraMinZoomDistance
    p1.animationList = {
        AnimationType.HEAVENLY_SWORD_SWING,
        AnimationType.JUGGERNAUT_SWING
    }
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), DamageType (copy), GameType (copy), default (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = p2.animationList,
        loadOnGameTypes = { GameType.JUGGERNAUT_V2 }
    })
    default.Client:Get("NewJuggernaut"):Connect(function(p3) -- line: 57
        -- upvalues: p2 (copy), Players (copy)
        if p3.player == Players.LocalPlayer then
            p2:mountAbility()
        else
            local Juggernaut = Players.LocalPlayer:GetAttribute("Juggernaut")

            if Juggernaut == 0 or Juggernaut ~= Juggernaut or Juggernaut == "" or not Juggernaut then
                p2:unmountAbility()
            end
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 67
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p4.entityInstance) == Players.LocalPlayer then
            p2:unmountAbility()
        end
    end)
    default.Client:Get("JuggernautStabGroundEvent"):Connect(function(p5) -- line: 73
        -- upvalues: p2 (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local Character = p5.player.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame().Position
        end

        if not Character then
            return nil
        end

        local v3 = AnimationUtil:playAnimation(p5.player, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_CHARGE))

        AudioManager:playAudio(GameSound.SPIRIT_DAGGER_CHARGE, {
            rollOffMaxDistance = 45,
            volumeMultiplier = 0.7,
            position = Character
        })

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart

            if Character2 ~= nil then
                Character2 = Character2.Position
            end
        end

        if Character2 and (Character2 - Character).Magnitude <= 40 then
            p2:shakeScreen(Character)
        end

        v3:AdjustSpeed(2)
        v3.Stopped:Connect(function() -- line: 106
            -- upvalues: p5 (copy), p2 (copy)
            p2:playTweenEffect(p5.player, p5.victims)
        end)
    end)
    default.Client:Get("JuggernautUseUltEvent"):Connect(function(p6) -- line: 110
        -- upvalues: p2 (copy)
        p2:stabGroundAnimation(p6.player)
        p2:playStabGroundEffect(p6.player)
    end)
    EntityDamageEventZap.On(function(p7, _, p9, _, _, _, _, _, _, _, _, _, _, _) -- line: 114
        -- upvalues: p2 (copy), Players (copy), DamageType (copy)
        if p9 ~= DamageType.JUGGERNAUT_ULT then
            return nil
        end

        local JuggUltSlash = p7:FindFirstChild("JuggUltSlash")
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7)

        if JuggUltSlash and PlayerFromCharacter then
            p2:playExplosionEffect(PlayerFromCharacter)
            JuggUltSlash:Destroy()
        end
    end)
end

function self.playStabGroundEffect(p21, p22) -- line: 126
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy)
    if p22 == Players.LocalPlayer then
        local Character = p22.Character
        local CurrentCamera = Workspace.CurrentCamera

        p21.cameraDistance = if CurrentCamera ~= nil then (CurrentCamera.CFrame.Position - Character.Head.Position).Magnitude else CurrentCamera
        Players.LocalPlayer.CameraMaxZoomDistance = p21.defaultCameraMaxDistance * 2
        Players.LocalPlayer.CameraMinZoomDistance = p21.defaultCameraMaxDistance * 2
        Players.LocalPlayer.CameraMinZoomDistance = p21.defaultCameraMinDistance
    end

    task.delay(0.7, function() -- line: 140
        -- upvalues: p21 (copy), p22 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        local Character = p22.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame()
        end

        if not Character then
            return nil
        end

        p21:playStomperEffects(Character + Character.LookVector.Unit * 3)

        local JUGGERNAUT_GROUND_SMASH = GameSound.JUGGERNAUT_GROUND_SMASH
        local Character2 = p22.Character

        if Character2 ~= nil then
            Character2 = Character2:GetPrimaryPartCFrame().Position
        end

        AudioManager:playAudio(JUGGERNAUT_GROUND_SMASH, {
            position = Character2,
            rollOffMaxDistance = 45,
            volumeMultiplier = 0.7,
            category = AudioCategory.EFFECTS
        })
    end)
end

function self.playTweenEffect(p23, p24, p25) -- line: 168
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local Character = p24.Character

    Character.Archivable = true

    local clone = Character:Clone()

    clone.Parent = Workspace

    if p24 == Players.LocalPlayer then
        Workspace.CurrentCamera.CameraSubject = clone.Humanoid
    end

    p24.Character:SetAttribute("Transparency", 1)
    clone:PivotTo(Character:GetPrimaryPartCFrame())

    local Animator = clone.Humanoid.Animator
    local n1 = 0

    for _, v4 in p25 do
        local v5 = AnimationUtil:playAnimation(v4, GameAnimationUtil:getAssetId(AnimationType.DRAGON_SLAYER_LAUNCH_LOOP))

        task.delay(#p25 * 0.2 + 1.5, function() -- line: 182
            -- upvalues: v5 (copy)
            v5:Stop()
            v5:Destroy()
        end)
        clone.PrimaryPart.Anchored = false

        local v6 = TweenInfo.new(0.05)
        local v7 = TweenService:Create(clone.PrimaryPart, v6, {
            CFrame = CFrame.new(v4.Character.PrimaryPart.Position)
        })
        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(p23.animationList[n1 + 1]))

        n1 = if n1 == 1 then 0 else 1
        v7:Play()
        v7.Completed:Connect(function() -- line: 198
            -- upvalues: p23 (copy), clone (copy), v4 (copy), v7 (copy), track (copy)
            clone.PrimaryPart.Anchored = true
            track:AdjustSpeed(3)
            track:Play()
            v7:Destroy()
            task.delay(0.05, function() -- line: 203
                -- upvalues: p23 (copy), clone (copy), v4 (copy)
                p23:playSlashEffect(clone, v4.Character)
            end)
        end)
        task.wait(0.2)
    end

    local v8 = TweenInfo.new(0.05)
    local v9 = TweenService:Create(clone.PrimaryPart, v8, {
        CFrame = Character:GetPrimaryPartCFrame()
    })

    v9:Play()

    local v10 = AnimationUtil:playAnimation(p24, GameAnimationUtil:getAssetId(AnimationType.JUGGERNAUT_ULTIMATE))

    v10:GetMarkerReachedSignal("air2"):Connect(function() -- line: 215
        -- upvalues: v10 (copy)
        v10:AdjustSpeed(0)
        task.delay(0.25, function() -- line: 217
            -- upvalues: v10 (copy)
            v10:AdjustSpeed(1)
        end)
    end)
    v10:GetMarkerReachedSignal("slam"):Connect(function() -- line: 221
        -- upvalues: p23 (copy), p24 (copy), AudioManager (copy), GameSound (copy)
        local Character = p24.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame()
        end

        if Character ~= nil then
            Character += Character.LookVector.Unit * 3
        end

        if Character then
            p23:stabGroundExplosionEffect(Character)
        end

        local STOMPER_HIT = GameSound.STOMPER_HIT

        if Character ~= nil then
            Character = Character.Position
        end

        local t5 = {
            position = Character,
            rollOffMaxDistance = 45
        }

        t5.volumeMultiplier = 0.7
        AudioManager:playAudio(STOMPER_HIT, t5)
    end)
    v9.Completed:Connect(function() -- line: 249
        -- upvalues: p23 (copy), p24 (copy), Character (copy), clone (copy), Players (copy), Workspace (copy)
        if p24 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = Players.LocalPlayer.Character.Humanoid
        end

        clone:Destroy()
        Character:SetAttribute("Transparency", 0)
        task.delay(1.5, function() -- line: 255
            -- upvalues: p23 (copy), p24 (copy), Players (copy)
            local v11 = p24 == Players.LocalPlayer and p23.cameraDistance

            if v11 ~= 0 and v11 == v11 and v11 then
                Players.LocalPlayer.CameraMaxZoomDistance = p23.cameraDistance
                Players.LocalPlayer.CameraMaxZoomDistance = p23.defaultCameraMaxDistance
            end
        end)
    end)
end

function self.mountAbility(p26) -- line: 264
    -- upvalues: Flamework (copy), AbilityId (copy), JuggernautUtil (copy), CooldownId (copy), BedwarsImageId (copy)
    local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.JUGGERNAUT_ULTIMATE, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.JUGG_BARB_ULT
        }
    }):expect()

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.JUGGERNAUT_ULT, JuggernautUtil.ULT_COOLDOWN)
    p26.maid:GiveTask(function() -- line: 272
        -- upvalues: v12 (copy)
        v12.Destroy()
    end)
end

function self.unmountAbility(p27) -- line: 276
    p27.maid:DoCleaning()
end

function self.playSlashEffect(_, p29, p30) -- line: 279
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), GameSound (copy)
    local PrimaryPartCFrame = p29:GetPrimaryPartCFrame()

    if not PrimaryPartCFrame then
        return nil
    end

    AudioManager:playAudio(GameSound.SPIRIT_DAGGER_SLASH, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.7,
        position = PrimaryPartCFrame.Position
    })

    local clone = ReplicatedStorage.Assets.Effects.JuggernautSwing:Clone()

    clone.Name = "JuggUltSlash"
    clone:PivotTo(PrimaryPartCFrame)
    clone.Parent = p30
    clone:PivotTo(PrimaryPartCFrame * CFrame.new(0, 0, -2))
end

function self.playExplosionEffect(_, p32) -- line: 298
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.JuggernautUltExplosion:Clone()
    local Character = p32.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    clone.Position = Character
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v13(p33) -- line: 314
        if p33:IsA("ParticleEmitter") then
            p33:Emit(30)
        end
    end

    for v14, v15 in Descendants do
        local _ = v14 - 1

        if v15:IsA("ParticleEmitter") then
            v15:Emit(30)
        end
    end

    task.delay(1, function() -- line: 322
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playStomperEffects(_, p35) -- line: 326
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Stomper:Clone()

    if not clone.PrimaryPart then
        return nil
    end

    clone:PivotTo(p35)
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)
    task.delay(0.5, function() -- line: 335
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.stabGroundExplosionEffect(_, p37) -- line: 339
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local Position = p37.Position
    local clone = ReplicatedStorage.Assets.Effects.NewJuggernaut:Clone()

    clone.Position = Position
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v16(p38) -- line: 345
        if p38:IsA("ParticleEmitter") then
            p38:Emit(30)
        end
    end

    for v17, v18 in Descendants do
        local _ = v17 - 1

        if v18:IsA("ParticleEmitter") then
            v18:Emit(30)
        end
    end

    task.delay(1, function() -- line: 353
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.stabGroundAnimation(_, p40) -- line: 357
    -- upvalues: AnimationUtil (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    AnimationUtil:playAnimation(p40, GameAnimationUtil:getAssetId(AnimationType.JUGGERNAUT_STAB_GROUND))

    if p40 == Players.LocalPlayer then
        KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.JUGGERNAUT_GROUND_STAB_FP)
    end
end

function self.shakeScreen(_, p42) -- line: 363
    -- upvalues: KnitClient (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if not Character then
        return nil
    end

    KnitClient.Controllers.ScreenShakeController:shake(p42, Character.LookVector, {
        magnitude = 5,
        cycles = 5,
        duration = 0.4
    })
end

KnitClient.CreateController(self.new())

return nil
