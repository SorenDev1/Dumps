-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "NazarHalloweenStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NazarHalloweenStatusEffectController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AudioManager (copy), Linear (copy), Maid (copy), Players (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("Halloween2024Remotes"):Get("NazarEntityPunched"):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), default (copy), GameSound (copy)
        if not p3.target.PrimaryPart then
            return nil
        end

        Maid.new()

        local PrimaryPartPosition = p3.target.PrimaryPart.Position
        local Position = (p3.destination - PrimaryPartPosition).Position
        local Unit = Vector3.new(Position.X, 0, Position.Z).Unit
        local v3 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit) * CFrame.Angles(0, 3.141592653589793, 0)

        p3.target:GetPivot()

        local v4 = CFrame.new(PrimaryPartPosition) * v3
        local v5 = CFrame.new(p3.destination.Position) * v3

        default(p3.knockbackDuration, Linear, function(p4) -- line: 50
            -- upvalues: p3 (copy), v4 (copy), v5 (copy)
            if not p3.target.PrimaryPart then
                return nil
            end

            p3.target:PivotTo(v4:Lerp(v5, p4))
        end)

        local v6 = p3.target == Players.LocalPlayer.Character

        task.delay(math.max(0, p3.knockbackDuration - 0.1), function() -- line: 57
            -- upvalues: p3 (copy), v6 (copy), p2 (copy), AudioManager (copy), GameSound (copy)
            if not (v6 or p3.target.PrimaryPart) then
                return
            end

            local t4 = {
                position = if v6 then nil else p3.target:GetPrimaryPartCFrame().Position
            }
            local KALIYAH_WALL_HIT = GameSound.KALIYAH_WALL_HIT
            local t5 = {}

            for v8, v9 in t4 or {} do
                t5[v8] = v9
            end

            AudioManager:playAudio(KALIYAH_WALL_HIT, t5)

            local KALIYAH_EXPLOSION = GameSound.KALIYAH_EXPLOSION
            local t6 = {
                rollOffMaxDistance = 80,
                rollOffMinDistance = 30,
                volumeMultiplier = 0.5
            }

            for v10, v11 in t4 do
                t6[v10] = v11
            end

            AudioManager:playAudio(KALIYAH_EXPLOSION, t6)

            if p3.target.PrimaryPart then
                p2:playKnockbackStrikeEffect(p3.target.PrimaryPart.Position)
            end
        end)
    end)
end

function self.playKnockbackStrikeEffect(_, p6) -- line: 88
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.NazarKnockbackStrike:Clone()

    clone.Parent = Workspace
    clone.CFrame = CFrame.new(p6)
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1
    })
end

KnitClient.CreateController(self.new())

return nil
