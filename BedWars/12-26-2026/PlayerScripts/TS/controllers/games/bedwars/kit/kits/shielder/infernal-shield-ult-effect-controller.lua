-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "InfernalShieldUltEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "InfernalShieldUltEffectController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("ShieldUltEffect"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy)
        p2:shieldUltEffect(p3.player, p3.target)
    end)
end

function self.shieldUltEffect(p4, p5, p6) -- line: 43
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.ShieldUltMark:Clone()

    KnitClient.Controllers.InfernalShieldController:changeIndicatorColor(p5, clone)

    local Character = p5.Character
    local v3 = EntityUtil:getEntity(p5)

    if v3 ~= nil then
        v3:hideNametag()
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not (Character and PrimaryPart) then
        return nil
    end

    Character.Archivable = true

    local clone2 = Character:Clone()

    clone2:SetAttribute("Transparency", 0)
    clone2.Parent = Workspace

    if p5 == Players.LocalPlayer then
        Workspace.CurrentCamera.CameraSubject = clone2.Humanoid
    end

    local Animator = clone2.Humanoid.Animator

    if not clone2.PrimaryPart then
        return nil
    end

    Character:SetAttribute("Transparency", 1)

    local v4 = p4:getHighPoint(PrimaryPart, p6)
    local v5 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.INFERNAL_SHIELD_CHARGE))
    local v6 = KnitClient.Controllers.InfernalShieldController:getKitSkinMeta(p5)

    if v6 ~= nil then
        v6 = v6.shielder

        if v6 ~= nil then
            v6 = v6.sound
        end
    end

    local v7 = if v6 == nil then v6 else v6.launchSound
    local v8, v9

    if v7 == "" then
        v9 = true
    elseif v7 then
        v8 = if v6 ~= nil then v6.launchSound else v6
        v9 = false
    else
        v9 = true
    end

    if v9 then
        v8 = GameSound.SHIELDER_CHARGE_1
    end

    local v10 = if v6 == nil then v6 else v6.leapSound
    local v11, v12

    if v10 == "" then
        v12 = true
    elseif v10 then
        v11 = if v6 ~= nil then v6.leapSound else v6
        v12 = false
    else
        v12 = true
    end

    if v12 then
        v11 = GameSound.SHIELDER_LEAP
    end

    local v13 = if v6 == nil then v6 else v6.landingSound
    local v14, v15

    if v13 == "" then
        v15 = true
    elseif v13 then
        v14 = if v6 ~= nil then v6.landingSound else v6
        v15 = false
    else
        v15 = true
    end

    if v15 then
        v14 = GameSound.SHIELDER_SMASH_1
    end

    local Character2 = p5.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    local t4 = {
        position = Character2,
        rollOffMaxDistance = 220
    }

    t4.category = AudioCategory.EFFECTS
    AudioManager:playAudio(v8, t4)
    task.wait(1)

    if v5 ~= nil then
        v5:Destroy()
    end

    local v16 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.INFERNAL_SHIELD_LEAP))
    local v17
    local v18 = TweenInfo.new(0.5)
    local v19 = TweenService:Create(clone2.PrimaryPart, v18, {
        CFrame = CFrame.new(v4, p6)
    })

    v19:Play()

    local Character3 = p5.Character

    if Character3 ~= nil then
        Character3 = Character3.PrimaryPart

        if Character3 ~= nil then
            Character3 = Character3.Position
        end
    end

    local t5 = {
        position = Character3,
        rollOffMaxDistance = 220
    }

    t5.category = AudioCategory.EFFECTS
    AudioManager:playAudio(v11, t5)

    local PrimaryPart2 = clone2.PrimaryPart
    local v20 = TweenInfo.new(0.3)
    local PrimaryPart3 = Character.PrimaryPart

    if PrimaryPart3 ~= nil then
        PrimaryPart3 = PrimaryPart3.CFrame
    end

    local v21 = TweenService:Create(PrimaryPart2, v20, {
        CFrame = PrimaryPart3
    })

    task.delay(0.1, function() -- line: 185
        -- upvalues: p5 (copy), clone (copy), Workspace (copy)
        local Character = p5.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return
        end

        clone.Position = p5.Character.PrimaryPart.Position - Vector3.new(0, 2, 0)
        clone.Parent = Workspace
    end)
    task.delay(0.7, function() -- line: 201
        -- upvalues: p4 (copy), p5 (copy), v14 (ref), AudioCategory (copy), AudioManager (copy)
        p4:playParticleEffect(p5)

        local Character = p5.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local t7 = {
            position = Character,
            rollOffMaxDistance = 220
        }

        t7.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v14, t7)
    end)
    v19.Completed:Connect(function() -- line: 219
        -- upvalues: p5 (copy), Animator (copy), v16 (copy), v17 (ref), v21 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        v21:Play()

        if v16 ~= nil then
            v16:Destroy()
        end

        v17 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(AnimationType.INFERNAL_SHIELD_SLAM))
        AnimationUtil:playAnimation(p5, GameAnimationUtil:getAssetId(AnimationType.INFERNAL_SHIELD_SLAM))
    end)
    v21.Completed:Connect(function() -- line: 228
        -- upvalues: p5 (copy), clone (copy), Character (copy), v3 (copy), clone2 (copy), Players (copy), Workspace (copy)
        clone2:Destroy()
        Character:SetAttribute("Transparency", 0)

        if p5 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = Character.Humanoid
        end

        if v3 ~= nil then
            v3:showNametag()
        end

        clone:Destroy()
    end)
end

function self.getHighPoint(_, p8, p9) -- line: 241
    local v22 = (p8.X + p9.X) / 2
    local v23 = (p8.Z + p9.Z) / 2

    return (Vector3.new(v22, p8.Y + 50, v23))
end

function self.playParticleEffect(p10, p11) -- line: 247
    -- upvalues: KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p11.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local ShieldUltEffect = ReplicatedStorage.Assets.Effects.ShieldUltEffect
    local v25 = KnitClient.Controllers.InfernalShieldController:getKitSkinMeta(p11)

    if v25 ~= nil then
        v25 = v25.shielder

        if v25 ~= nil then
            v25 = v25.effect
        end
    end

    local clone = (v25 or ShieldUltEffect):Clone()
    local clone2 = ReplicatedStorage.Assets.Effects.GroudCrack:Clone()

    clone.Position = Character
    clone.Parent = Workspace
    clone2.Position = Character
    clone2.Parent = Workspace

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    if Character2 and (Character2 - Character).Magnitude <= 20 then
        p10:shakeScreen(Character)
    end

    local Descendants = clone:GetDescendants()

    local function v26(p12) -- line: 295
        if p12:IsA("ParticleEmitter") then
            p12:Emit(30)
        end
    end

    for v27, v28 in Descendants do
        local _ = v27 - 1

        if v28:IsA("ParticleEmitter") then
            v28:Emit(30)
        end
    end

    task.delay(1, function() -- line: 303
        -- upvalues: clone (copy), clone2 (copy)
        clone:Destroy()
        clone2:Destroy()
    end)
end

function self.shakeScreen(_, p14) -- line: 308
    -- upvalues: KnitClient (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if not Character then
        return nil
    end

    KnitClient.Controllers.ScreenShakeController:shake(p14, Character.LookVector, {
        magnitude = 5,
        cycles = 5,
        duration = 0.4
    })
end

KnitClient.CreateController(self.new())

return nil
