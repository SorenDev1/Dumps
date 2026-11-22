-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, AudioManager, WatchPlayer = out.AudioCategory, out.ConstantManager, out.AudioManager, out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InOutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local AngelType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "angel", "angel-kit").AngelType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    P1XRange = NumberRange.new(-30, 30),
    P1YRange = NumberRange.new(-15, 15),
    P1ZRange = NumberRange.new(-15, 15)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "AngelEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "AngelEffectsController"
    p1.random = Random.new()
    p1.playerOrbTimeMap = {}
    p1.lastOrbSoundTime = 0
    p1.lastHealSoundTime = 0
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchPlayer (copy), KnitClient (copy), KnitClient2 (copy), InOutQuad (copy), Players (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), v1 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("AngelOrb", function(p3, p4, p5, p6, p7) -- line: 51
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InOutQuad (copy), Players (copy), Workspace (copy), default (copy), v1 (copy)
        KnitClient.Controllers.KitController:getKitSkin(p7)

        local v4 = p6 == Players.LocalPlayer
        local v5 = p7 == Players.LocalPlayer
        local v6 = Workspace:GetServerTimeNow() - p5
        local Character = p6.Character
        local Character2 = p7.Character

        if Character == nil or Character.PrimaryPart == nil or Character2 == nil or Character2.PrimaryPart == nil then
            return nil
        end

        local Position = Character2:GetPrimaryPartCFrame().Position
        local Position2 = (Character2:GetPrimaryPartCFrame() * CFrame.new(p2.random:NextNumber(v1.P1XRange.Min, v1.P1XRange.Max), p2.random:NextNumber(v1.P1YRange.Min, v1.P1YRange.Max), p2.random:NextNumber(v1.P1ZRange.Min, v1.P1ZRange.Max))):Lerp(Character:GetPrimaryPartCFrame(), 0.5).Position
        local clone = p2:getOrbModel(p7, p3):Clone()

        clone.Parent = Workspace
        clone:ScaleTo(0.6)

        if tick() - p2.lastOrbSoundTime > 0.25 then
            AudioManager:playAudio(p2:getOrbCreateSound(p7, p3), {
                rollOffMaxDistance = 100,
                volumeMultiplier = 0.5,
                position = Position,
                category = AudioCategory.EFFECTS
            })
        end

        default(p4 - v6, InOutQuad, function(p8) -- line: 83
            -- upvalues: Character (copy), Position (copy), Position2 (copy), clone (copy)
            if Character.PrimaryPart == nil then
                return nil
            end

            local Position3 = Character:GetPrimaryPartCFrame().Position
            local v8 = Position:Lerp(Position2, p8):Lerp(Position2:Lerp(Position3, p8), p8)

            clone:PivotTo(CFrame.new(v8) * CFrame.Angles(0, 6.283185307179586 * p8, 0))
        end, v6, 1):Wait()
        clone:Destroy()

        local v9 = p2:getParticle(p7, p3)

        if (v4 or v5) and tick() - p2.lastHealSoundTime > 0.25 then
            AudioManager:playAudio(p2:getOrbHealSound(p7, p3), {
                rollOffMaxDistance = 100,
                position = Character.PrimaryPart.Position,
                category = AudioCategory.EFFECTS
            })
            p2.lastHealSoundTime = tick()
        end

        for _, child in v9:GetChildren() do
            if child:IsA("ParticleEmitter") then
                local clone = child:Clone()

                clone.Parent = Character.PrimaryPart
                clone.Enabled = true
                clone.Size = NumberSequence.new(0.1)
                task.delay(0.5, function() -- line: 116
                    -- upvalues: clone (copy)
                    clone.Enabled = false
                    task.wait(3)
                    clone:Destroy()
                end)
            end
        end
    end)
    default2.Client:Get("AngelFirstTransform"):Connect(function(p9) -- line: 125
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy)
        local Character = p9.player.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame().Position
        end

        if Character == nil then
            return nil
        end

        AudioManager:playAudio(p2:getTransformSound(p9.player, p9.angelType), {
            rollOffMaxDistance = 150,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end)
    WatchPlayer(function(p10, p11) -- line: 156
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy)
        p11:GiveTask(p10:GetAttributeChangedSignal("AngelType"):Connect(function() -- line: 157
            -- upvalues: p10 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy)
            local AngelType = p10:GetAttribute("AngelType")
            local Character = p10.Character

            if Character ~= nil then
                Character = Character:GetPrimaryPartCFrame().Position
            end

            if Character == nil or AngelType == nil then
                return nil
            end

            AudioManager:playAudio(p2:getTransformSound(p10, AngelType), {
                rollOffMaxDistance = 150,
                position = Character,
                category = AudioCategory.EFFECTS
            })
            KnitClient2.Controllers.FancyExplosionController:createExplosion({
                radius = 0.5,
                randomSizeOffset = 0,
                randomPositionOffset = 0,
                inDuration = 0.25,
                outDuration = 0.4,
                position = Character,
                model = p2:getExplosionModel(p10, AngelType),
                simpleScaleParent = {
                    startScale = 0.7,
                    endScale = 0.9
                }
            })
        end))
    end)
end

function self.getKitSkinMeta(_, p13) -- line: 191
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local v10 = KnitClient.Controllers.KitSkinController:getKitSkin(p13)

    if v10 == nil then
        return nil
    end

    local v11 = BedwarsKitSkinMeta[v10]

    return if v11 ~= nil then v11 else nil
end

function self.getOrbCreateSound(p14, p15, p16) -- line: 202
    -- upvalues: AngelType (copy), GameSound (copy)
    local v12 = p14:getKitSkinMeta(p15)

    if v12 ~= nil then
        v12 = v12.trinity
    end

    if v12 then
        if p16 == AngelType.LIGHT then
            return v12.lightOrbCreateSound
        end

        if p16 == AngelType.VOID then
            return v12.darkOrbCreateSound
        end
    else
        if p16 == AngelType.LIGHT then
            return GameSound.TRINITY_LIGHT_ORB_CREATE
        end

        if p16 == AngelType.VOID then
            return GameSound.TRINITY_VOID_ORB_CREATE
        end
    end

    return GameSound.TRINITY_LIGHT_ORB_CREATE
end

function self.getOrbHealSound(p17, p18, p19) -- line: 223
    -- upvalues: AngelType (copy), GameSound (copy)
    local v13 = p17:getKitSkinMeta(p18)

    if v13 ~= nil then
        v13 = v13.trinity
    end

    if v13 then
        if p19 == AngelType.LIGHT then
            return v13.lightOrbHealSound
        end

        if p19 == AngelType.VOID then
            return v13.darkOrbHealSound
        end
    else
        if p19 == AngelType.LIGHT then
            return GameSound.TRINITY_LIGHT_ORB_HEAL
        end

        if p19 == AngelType.VOID then
            return GameSound.TRINITY_VOID_ORB_HEAL
        end
    end

    return GameSound.TRINITY_LIGHT_ORB_HEAL
end

function self.getTransformSound(p20, p21, p22) -- line: 244
    -- upvalues: AngelType (copy), GameSound (copy)
    local v14 = p20:getKitSkinMeta(p21)

    if v14 ~= nil then
        v14 = v14.trinity
    end

    if v14 then
        if p22 == AngelType.LIGHT then
            return v14.lightTransformSound
        end

        if p22 == AngelType.VOID then
            return v14.darkTransformSound
        end
    elseif p22 == AngelType.LIGHT or p22 == AngelType.VOID then
        return GameSound.SPIRIT_EXPLODE
    end

    return GameSound.SPIRIT_EXPLODE
end

function self.getOrbModel(p23, p24, p25) -- line: 265
    -- upvalues: ReplicatedStorage (copy), AngelType (copy)
    local v15 = p23:getKitSkinMeta(p24)

    if v15 ~= nil then
        v15 = v15.trinity
    end

    if p25 == AngelType.LIGHT then
        if if v15 == nil then v15 else v15.lightOrb then
            return v15.lightOrb
        end

        return ReplicatedStorage.Assets.Effects.AngelLightOrb
    end

    if if v15 == nil then v15 else v15.darkOrb then
        return v15.darkOrb
    end

    return ReplicatedStorage.Assets.Effects.AngelVoidOrb
end

function self.getExplosionModel(p26, p27, p28) -- line: 293
    -- upvalues: ReplicatedStorage (copy), AngelType (copy)
    local v16 = p26:getKitSkinMeta(p27)

    if v16 ~= nil then
        v16 = v16.trinity
    end

    if p28 == AngelType.LIGHT then
        if if v16 == nil then v16 else v16.lightExplosion then
            return v16.lightExplosion
        end

        return ReplicatedStorage.Assets.Effects.AngelLightExplosion
    end

    if if v16 == nil then v16 else v16.darkExplosion then
        return v16.darkExplosion
    end

    return ReplicatedStorage.Assets.Effects.AngelVoidExplosion
end

function self.getParticle(p29, p30, p31) -- line: 321
    -- upvalues: ReplicatedStorage (copy), AngelType (copy)
    local v17 = p29:getKitSkinMeta(p30)

    if v17 ~= nil then
        v17 = v17.trinity
    end

    if p31 == AngelType.LIGHT then
        if if v17 == nil then v17 else v17.lightParticle then
            return v17.lightParticle
        end

        return ReplicatedStorage.Assets.Effects.AngelLightParticles
    end

    if if v17 == nil then v17 else v17.darkParticle then
        return v17.darkParticle
    end

    return ReplicatedStorage.Assets.Effects.AngelVoidParticles
end

KnitClient.CreateController(self.new())

return nil
