-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "lightning-beams", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, Workspace = services.Lighting, services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent, "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {
    GameSound.WIZARD_LIGHTNING_STRIKE,
    GameSound.WIZARD_LIGHTNING_STRIKE_02,
    GameSound.WIZARD_LIGHTNING_STRIKE_03,
    GameSound.WIZARD_LIGHTNING_STRIKE_04
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "WizardLightningStrikeController"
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
    p1.Name = "WizardLightningStrikeController"
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("WizardLightningStrike", function(p3) -- line: 50
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy)
        local Character = p3.caster.Character

        if not Character then
            return nil
        end

        local v3 = KnitClient.Controllers.KitSkinController:getKitSkin(Character)
        local v4 = if v3 then BedwarsKitSkinMeta[v3] else nil
        local t5 = {}
        local v5 = if v4 == nil then v4 else v4.wizard
        local v6

        if v5 then
            local v7 = if v4 == nil then v4 else v4.wizard.lightingStrikeColor
            local v8 = if v4 == nil then v4 else v4.wizard.lightningStrikeOverlay

            if v8 ~= "" and v8 and t5 ~= nil then
                local v9 = if v4 ~= nil then v4.wizard.lightningStrikeOverlay else v4

                table.insert(t5, v9)
            end

            local v10 = if v4 == nil then v4 else v4.wizard.lightningStrikeStaticOverlay

            v6 = v7

            local v11

            if v10 == "" then
            elseif v10 and t5 ~= nil then
                v11 = if v4 ~= nil then v4.wizard.lightningStrikeStaticOverlay else v4
                table.insert(t5, v11)
            end
        end

        p2:playLightningEffects(p3.target, p3.caster == Players.LocalPlayer, p3.caster, v6, t5)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p4) -- line: 100
        -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p4:isCancelled() or p4.ability ~= AbilityId.LIGHTNING_STRIKE or p4.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WIZARD_LIGHTNING_STRIKE_CAST)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SWING_SWORD)
    end)
end

function self.playLightningEffects(p5, p6, p7, p8, p9, p10) -- line: 114
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), src (copy), Maid (copy), t1 (copy)
    local v12 = Maid.new()

    v12:GiveTask(AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        rollOffMaxDistance = 200,
        rollOffMinDistance = 35,
        volumeMultiplier = 0.7,
        position = p6
    }))

    if p10 then
        for v14, v15 in p10 do
            local _ = v14 - 1

            v12:GiveTask(AudioManager:playAudio(v15, {
                rollOffMaxDistance = 200,
                rollOffMinDistance = 35,
                volumeMultiplier = 0.7,
                position = p6,
                category = AudioCategory.GAMEPLAY
            }))
        end
    end

    v12:GiveTask(task.delay(0.15, function() -- line: 138
        -- upvalues: p5 (copy), p6 (copy), p7 (copy), p8 (copy), p9 (copy), v12 (copy)
        v12:GiveTask(p5:playStrikeImpactEffects(p6, p7, p8, p9))
    end))

    local n1 = 0
    local v16 = false

    while true do
        if v16 then
            n1 += 1
        else
            v16 = true
        end

        if not (n1 < 2) then
            break
        end

        local t6 = {
            WorldAxis = Vector3.new(1, 0, 0)
        }

        t6.WorldPosition = p6 + Vector3.new(0, 24, 0)

        local v17 = src.new(t6, {
            WorldAxis = Vector3.new(1, 0, 0),
            WorldPosition = p6
        }, 20)

        v17.PulseLength = 1.2
        v17.FadeLength = 0.2
        v17.PulseSpeed = 6.666666666666667
        v17.ColorOffsetSpeed = 1

        local v18 = if math.random() < 0.5 then 8 else -8

        v17.CurveSize0 = v18
        v17.CurveSize1 = v18
        v17.Color = p9 or ColorSequence.new(Color3.fromRGB(118, 156, 245), Color3.fromRGB(79, 166, 171))
    end

    return v12
end

function self.getLightningImpactEffect(_, p12) -- line: 177
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p12.Character then
        return nil
    end

    local v19 = KnitClient.Controllers.KitSkinController:getKitSkin(p12.Character)

    if not v19 then
        return nil
    end

    local v20 = BedwarsKitSkinMeta[v19]

    if not v20 then
        return nil
    end

    local wizard = v20.wizard

    if wizard ~= nil then
        wizard = wizard.lightningImpactEffect
    end

    if wizard then
        return v20.wizard.lightningImpactEffect:Clone()
    end
end

function self.playStrikeImpactEffects(p13, p14, p15, p16, p17) -- line: 197
    -- upvalues: Maid (copy)
    local v21 = Maid.new()

    v21:GiveTask(p13:playLightBlastImpactEffect(p14, if p17 == nil then p17 else p17.Keypoints[1].Value))
    v21:GiveTask(p13:scorchImpactPosition(p14, p17, p16))

    if p15 then
        p13:playBlurEffect()
        p13:playScreenShakeEffect(p14)
    end

    return v21
end

function self.playScreenShakeEffect(_, p19) -- line: 214
    -- upvalues: GameQueryUtil (copy), Workspace (copy), ScreenShakeUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local v22, v23 = CurrentCamera:WorldToScreenPoint(p19)

    if not v23 then
        return nil
    end

    local X, Y = v22.X, v22.Y
    local _math = math
    local v24 = (p19 - CurrentCamera.CFrame.Position).Magnitude - 9
    local v25 = CurrentCamera:ScreenPointToRay(X, Y, (_math.max(v24, 0)))
    local v26 = GameQueryUtil:raycast(v25.Origin, v25.Direction)

    if v26 ~= nil then
        v26 = v26.Instance
    end

    if v26 then
        return nil
    end

    ScreenShakeUtil.shake(p19, Vector3.new(0, -1, 0), {
        duration = 0.22,
        magnitude = 0.25
    })
end

function self.playBlurEffect(_) -- line: 243
    -- upvalues: Linear (copy), make (copy), Lighting (copy), default (copy)
    local v27 = make("DepthOfFieldEffect", {
        Name = "WizardDepthOfField",
        InFocusRadius = 20,
        FocusDistance = 0,
        FarIntensity = 0,
        Parent = Lighting
    })
    local v28 = default(0.14, Linear, function(p21) -- line: 251
        -- upvalues: v27 (copy)
        v27.FarIntensity = (math.sqrt(p21) - p21) / 1.2 * 0.8
    end)

    task.spawn(function() -- line: 255
        -- upvalues: v27 (copy), v28 (copy)
        v28:Wait()
        v27:Destroy()
    end)
end

function self.playLightBlastImpactEffect(_, p23, p24) -- line: 260
    -- upvalues: Linear (copy), Maid (copy), make (copy), Workspace (copy), default (copy)
    local v29 = Maid.new()
    local v30 = make("Part", {
        CanCollide = false,
        CanQuery = false,
        Anchored = true,
        Transparency = 1,
        Position = p23,
        Parent = Workspace
    })

    v29:GiveTask(v30)

    local v31 = make("PointLight", {
        Range = 16.1,
        Brightness = 0,
        Color = p24 or Color3.fromRGB(26, 208, 240),
        Parent = v30
    })

    v29:GiveTask(v31)

    local v32 = default(0.24, Linear, function(p25) -- line: 278
        -- upvalues: v31 (copy)
        v31.Brightness = (math.sqrt(p25) - p25) / 1.2 * 4 * 8
    end)

    v29:GiveTask(function() -- line: 282
        -- upvalues: v32 (copy)
        return v32:Cancel()
    end)
    v29:GiveTask(task.spawn(function() -- line: 285
        -- upvalues: v30 (copy), v31 (copy), v32 (copy)
        v32:Wait()
        v31.Brightness = 0
        v31.Enabled = false
        v30:Destroy()
    end))

    return v29
end

function self.scorchImpactPosition(p26, p27, p28, p29) -- line: 294
    -- upvalues: Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), EffectUtil (copy)
    local v33 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.WizardImpact:Clone()

    if p29 then
        clone = p26:getLightningImpactEffect(p29) or clone
    end

    v33:GiveTask(clone)

    if clone.PrimaryPart then
        if p28 then
            clone.Crack.SurfaceGui.ImageLabel.UIGradient.Color = p28
        end

        local v35 = Vector3.new(0, clone.PrimaryPart.Size.Y / 2 + 0.5, 0)

        clone:PivotTo(CFrame.new(p27 + v35))
        clone.Parent = Workspace

        for v36, descendant in (clone:GetDescendants()) do
            local _ = v36 - 1

            if descendant:IsA("ParticleEmitter") and p28 then
                local Lightning = string.find(descendant.Name, "Lightning")

                if Lightning ~= 0 and Lightning == Lightning and Lightning then
                    descendant.Color = p28
                end
            end
        end

        EffectUtil:playEffects({
            clone
        }, nil)
        v33:GiveTask(task.delay(0.5, function() -- line: 328
            -- upvalues: clone (ref), Linear (copy), default (copy)
            local ImageLabel, Brightness = clone.Crack.SurfaceGui.ImageLabel, clone.Crack.SurfaceGui.Brightness

            default(0.5, Linear, function(p30) -- line: 332
                -- upvalues: ImageLabel (copy), Brightness (copy), clone (ref)
                local Crack = clone:FindFirstChild("Crack")

                if Crack ~= nil then
                    Crack = Crack:FindFirstChild("SurfaceGui")
                end

                if Crack then
                    Crack.Brightness = Brightness * (1 - p30)
                    ImageLabel.ImageTransparency = p30 * 0.4
                end
            end)
            task.wait(1.5)
            default(1.5, Linear, function(p31) -- line: 345
                -- upvalues: ImageLabel (copy)
                ImageLabel.ImageTransparency = 0.4 + p31 * 0.6
            end):Wait()
            clone:Destroy()
        end))
    end

    return v33
end

KnitClient.CreateController(self.new())

return nil
