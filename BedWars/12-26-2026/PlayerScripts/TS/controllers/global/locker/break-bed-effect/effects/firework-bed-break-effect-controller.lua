-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local BedBreakBedType = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-util-controller").BedBreakBedType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "FireworkBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.FIREWORK)
    p1.Name = "FireworkBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 40
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), FireworkType (copy), ItemType (copy), GameSound (copy), BedBreakBedType (copy)
    local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6, BedBreakBedType.SPIN)

    if not v3 then
        return
    end

    v3.Name = "BedBreakEffectBedClone"
    v3:PivotTo(p5)
    v3.Parent = Workspace
    p3.maid:GiveTask(v3)

    local PrimaryPart = v3.PrimaryPart
    local v4, v5

    if PrimaryPart.Rotation.Y == 0 or PrimaryPart.Rotation.Y == 180 then
        v5 = 1.5
        v4 = 3
    else
        v5 = 3
        v4 = 1.5
    end

    local t4 = {
        Vector3.new(v5, 0, v4),
        Vector3.new(-v5, 0, v4),
        Vector3.new(v5, 0, -v4),
        (Vector3.new(-v5, 0, -v4))
    }
    local v13 = false
    local n1 = 0

    while true do
        if v13 then
            n1 += 1
        else
            v13 = true
        end

        if not (n1 < 4) then
            break
        end

        local Items = ReplicatedStorage:FindFirstChild("Items")

        if Items ~= nil then
            Items = Items:FindFirstChild(ItemType.STICKY_FIREWORK)

            if Items ~= nil then
                Items = Items:FindFirstChild("Handle")

                if Items ~= nil then
                    Items = Items:Clone()
                end
            end
        end

        if Items then
            Items.Parent = v3

            local v14 = t4[n1 + 1]

            Items:PivotTo(CFrame.new(v3.PrimaryPart.Position + v14))
            make("WeldConstraint", {
                Part0 = Items,
                Part1 = v3.PrimaryPart,
                Parent = Items
            })

            local ParticleEmitter = Items:FindFirstChildWhichIsA("ParticleEmitter")

            if ParticleEmitter then
                ParticleEmitter.Enabled = true
            end
        end
    end

    AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
        position = p5.Position,
        category = AudioCategory.COSMETICS
    })

    local v15 = AudioManager:playAudio(GameSound.FIREWORK_TRAIL, {
        looped = true,
        position = p5.Position,
        category = AudioCategory.COSMETICS
    })

    if v15 then
        p3.maid:GiveTask(v15)
    end

    local _ = p5.Position + Vector3.new(0, 15, 0)

    v3.WorldPivot = p5 - p7
    default(2, Linear, function(p8) -- line: 110
        -- upvalues: p5 (copy), v3 (copy)
        local v21 = Vector3.new(math.sin(10 * p8) * 10, 15 * p8, math.cos(10 * p8) * 10)
        local v22 = CFrame.Angles(0, p8 * 6 * 3.141592653589793, 0)

        v3:PivotTo((p5 + v21) * v22)
        v3:ScaleTo(math.max(0, 1 - p8 * 0.7) + 0.3)
    end, 0, 1)
    p3.maid:GiveTask(task.delay(2, function() -- line: 119
        -- upvalues: p3 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
        p3:createBedDebris(v3.PrimaryPart, true)

        local GOO_SPLAT = GameSound.GOO_SPLAT
        local PrimaryPart = v3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local t5 = {
            position = PrimaryPart,
            rollOffMaxDistance = 45
        }

        t5.category = AudioCategory.COSMETICS
        AudioManager:playAudio(GOO_SPLAT, t5)
        KnitClient.Controllers.FireworkController:playFireworkEffect(v3.PrimaryPart.Position, FireworkType.NORMAL)
        v3:Destroy()
    end))
end

KnitClient.CreateController(self.new())

return nil
