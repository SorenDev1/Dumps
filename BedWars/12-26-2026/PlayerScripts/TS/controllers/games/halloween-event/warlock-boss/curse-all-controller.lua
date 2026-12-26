-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameQueryUtil, AudioManager = out.ColorUtil, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutBack, OutCirc, OutQuad = v1.Linear, v1.OutBack, v1.OutCirc, v1.OutQuad
local OutQuint = v1.OutQuint
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "CurseAllController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_EVENT })
    p1.Name = "CurseAllController"
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: KnitClient (copy), Workspace (copy), GameKnitController (copy), default2 (copy)
    GameKnitController.KnitStart(p2)

    local function calculateMidpoint(p3, p4, p5) -- line: 46
        return (Vector3.new((p3.X + p4.X) / 2, p5, (p3.Z + p4.Z) / 2))
    end

    default2.Client:GetNamespace("WarlockBoss"):Get("WarlockCurseAll"):Connect(function(p6) -- line: 50
        -- upvalues: p2 (copy), KnitClient (copy), Workspace (copy)
        local fromPosition, altarPosition, altarShieldRadius, mapInfo = p6.fromPosition, p6.altarPosition, p6.altarShieldRadius, p6.mapInfo
        local v6 = p6.curseAtTime - Workspace:GetServerTimeNow()
        local v7 = p2:spinMagicCircle(fromPosition, v6)
        local v8 = p2:setupAltar(altarPosition, altarShieldRadius)

        KnitClient.Controllers.PoisonFogEffectController:enablePoisonCountdownSound(v6 / 15)

        local ArenaCorner1Position = mapInfo.ArenaCorner1.Position
        local ArenaCorner2Position = mapInfo.ArenaCorner2.Position
        local v9 = mapInfo.PlayerSpawn.Y - 3.2
        local v12 = Vector3.new((ArenaCorner1Position.X + ArenaCorner2Position.X) / 2, v9, (ArenaCorner1Position.Z + ArenaCorner2Position.Z) / 2)
        local v14 = p2:playDangerEffect(v12, (mapInfo.ArenaCorner1.Position - v12).Magnitude - 55, v6)

        task.delay(v6, function() -- line: 67
            -- upvalues: v7 (copy), v8 (copy), v14 (copy), KnitClient (copy)
            v14:DoCleaning()
            v7:DoCleaning()
            v8:DoCleaning()
            KnitClient.Controllers.PoisonFogEffectController:disablePoisonEffect()
        end)
    end)
end

function self.spinMagicCircle(_, p8, p9) -- line: 75
    -- upvalues: ColorUtil (copy), AudioManager (copy), OutCirc (copy), OutQuint (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), Theme (copy), EffectUtil (copy)
    local v15 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.Warlock.MagicCircle:Clone()
    local Descendants = clone:GetDescendants()

    local function v16(p10) -- line: 81
        if not p10:IsA("BasePart") then
            return
        end

        p10.CanCollide = false
        p10.CanQuery = false
        p10.CanTouch = false
    end

    for v17, v18 in Descendants do
        local _ = v17 - 1

        if v18:IsA("BasePart") then
            v18.CanCollide = false
            v18.CanQuery = false
            v18.CanTouch = false
        end
    end

    local Descendants2 = clone:GetDescendants()

    local function v19(p11) -- line: 92
        -- upvalues: ColorUtil (copy), Theme (copy)
        if p11:IsA("UIGradient") then
            p11.Color = ColorSequence.new(ColorUtil.brighten(Theme.mcGreen, 0.1), Theme.mcGreen)
        end
    end

    for v20, v21 in Descendants2 do
        local _ = v20 - 1

        if v21:IsA("UIGradient") then
            v21.Color = ColorSequence.new(ColorUtil.brighten(Theme.mcGreen, 0.1), Theme.mcGreen)
        end
    end

    local v22 = p8 + Vector3.new(-10, 0, 0)

    clone:PivotTo(CFrame.new(v22) * CFrame.Angles(0, 1.5707963267948966, 0))
    clone.Parent = Workspace
    AudioManager:playAudio(GameSound.MAGIC_CIRCLE_SPAWN, {
        rollOffMaxDistance = 300,
        playbackSpeedMultiplier = 2,
        volumeMultiplier = 4,
        position = p8
    })
    EffectUtil:playEffects({
        clone.ChargingEffect
    }, nil, {
        sizeMultiplier = 2,
        destroyAfterSec = p9 - 1
    })
    default(1.8, OutQuint, function(p12) -- line: 120
        -- upvalues: clone (copy)
        clone.Size = p12
    end, Vector3.new(0, 0, 0.1), (Vector3.new(23, 23, 0.1)))
    default(p9, OutCirc, function(p13) -- line: 124
        -- upvalues: clone (copy)
        clone.Rotation = Vector3.new(p13 * 360 * 2.5, clone.Rotation.Y, clone.Rotation.Z)
    end)
    task.delay(p9 - 1, function() -- line: 128
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:playInstanceEffects({
            clone.ReadyEffect
        }, {
            destroyAfterSec = 1,
            sizeMultiplier = 2
        })
    end)
    v15:GiveTask(function() -- line: 134
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:playInstanceEffects({
            clone.BlastEffect
        }, {
            destroyAfterSec = 0.5,
            sizeMultiplier = 2
        })
        task.delay(0.5, function() -- line: 139
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)

    return v15
end

function self.setupAltar(_, p15, p16) -- line: 145
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), OutBack (copy), OutQuad (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
    local v24 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.Warlock.Altar:Clone()
    local v25 = CFrame.new(p15) + Vector3.new(0, -5, 0)
    local v26 = CFrame.new(p15) + Vector3.new(0, 2.5, 0)

    clone:PivotTo(CFrame.new(p15) + Vector3.new(0, 2.5, 0))

    local Descendants = clone.forcefield:GetDescendants()

    local function v27(p17) -- line: 159
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p17, true)
    end

    for v28, v29 in Descendants do
        local _ = v28 - 1

        GameQueryUtil:setQueryIgnored(v29, true)
    end

    clone.Parent = Workspace
    clone.forcefield.Size = Vector3.new(p16 * 2, p16 * 2, p16 * 2)

    local v33 = AudioManager:playAudio(GameSound.ROCK_RUMBLE, {
        volumeMultiplier = 1.3,
        rollOffMaxDistance = 420,
        rollOffMinDistance = 90,
        fadeInTime = 0.1,
        fadeOutTime = 0.3,
        parent = clone
    })
    local v34 = AudioManager:playAudio(GameSound.WARLOCK_ALTAR_LOOP, {
        rollOffMaxDistance = 100,
        volumeMultiplier = 4,
        looped = true,
        position = clone:GetPivot().Position
    })

    default(2.5, OutQuad, function(p18) -- line: 181
        -- upvalues: clone (copy), v25 (copy), v26 (copy)
        clone:PivotTo(v25:Lerp(v26, p18))
    end)
    task.delay(2.5, function() -- line: 184
        -- upvalues: v33 (copy), AudioManager (copy)
        if v33 then
            AudioManager:tweenAudioVolume(v33, 0, 1)
        end
    end)
    v24:GiveTask(function() -- line: 189
        -- upvalues: clone (copy), v34 (copy), OutBack (copy), OutQuad (copy), default (copy)
        clone.Highlight.FillTransparency = 1
        default(0.6, OutQuad, function(p19) -- line: 193
            -- upvalues: clone (copy)
            if clone.forcefield then
                clone.forcefield.Size = p19
            end
        end, Vector3.new(30, 30, 30), (Vector3.new(0, 0, 0)))
        task.delay(0.7, function() -- line: 198
            -- upvalues: clone (copy)
            clone.forcefield:Destroy()
        end)
        default(2, OutBack, function(p20) -- line: 202
            -- upvalues: clone (copy)
            for v35, descendant in (clone:GetDescendants()) do
                local _ = v35 - 1

                if descendant:IsA("BasePart") then
                    descendant.Transparency = p20
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Transparency = NumberSequence.new(p20)
                elseif descendant:IsA("GuiObject") then
                    descendant.Transparency = p20
                end
            end
        end)
        task.delay(1, function() -- line: 217
            -- upvalues: v34 (copy)
            if v34 ~= nil then
                v34:Destroy()
            end
        end)
        task.delay(2.1, function() -- line: 223
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)

    return v24
end

function self.playDangerEffect(_, p22, p23, p24) -- line: 229
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v36 = Maid.new()
    local v39 = make("Part", {
        CFrame = CFrame.new(p22) * CFrame.Angles(0, 0, 1.5707963267948966),
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        Shape = Enum.PartType.Cylinder,
        Size = Vector3.new(0.5, p23 * 2, p23 * 2),
        Material = Enum.Material.ForceField,
        Transparency = 0.2,
        Color = Color3.fromRGB(255, 41, 0),
        Parent = Workspace
    })
    local clone = v39:Clone()

    clone.Material = Enum.Material.Neon
    clone.Size = Vector3.new(0.6, 0, 0)
    clone.Transparency = 0.6
    clone.Parent = Workspace
    default(p24, Linear, function(p25) -- line: 253
        -- upvalues: p23 (copy), clone (copy)
        if clone.Parent then
            clone.Size = Vector3.new(0.6, p25 * p23 * 2, p25 * p23 * 2)
        end
    end)
    v36:GiveTask(function() -- line: 258
        -- upvalues: p22 (copy), v39 (copy), clone (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
        local Children = ReplicatedStorage.Assets.Effects.Warlock.UnityCurseAura.Root.OnExplode:GetChildren()
        local t5 = {}
        local n1 = 0

        for v42, v43 in Children do
            local _ = v42 - 1
            local clone

            if v43:IsA("ParticleEmitter") then
                clone = v43:Clone()
                clone.Parent = v39
                clone:SetAttribute("EmitCount", 50)
            end

            if clone ~= nil then
                n1 += 1
                t5[n1] = clone
            end
        end

        v39.Transparency = 1
        v39.Transparency = 1
        EffectUtil:playInstanceEffects(t5, {
            destroyAfterSec = 1,
            sizeMultiplier = 2
        })
        AudioManager:playAudio(GameSound.CURSE_ACTIVATE, {
            rollOffMaxDistance = 300,
            rollOffMinDistance = 300,
            position = p22
        })
        KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
            magnitude = 2.2
        })
        task.delay(0.8, function() -- line: 294
            -- upvalues: v39 (copy), clone (copy)
            v39:Destroy()
            clone:Destroy()
        end)
    end)

    return v36
end

KnitClient.CreateController(self.new())

return nil
