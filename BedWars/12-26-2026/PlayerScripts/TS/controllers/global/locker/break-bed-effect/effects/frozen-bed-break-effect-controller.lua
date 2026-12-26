-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "FrozenBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.FROZEN)
    p1.Name = "FrozenBreakEffectController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 39
    p3:createEffect(p5, p7, p6)
end

function self.createEffect(p8, p9, _, p11) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
    p8.maid:GiveTask(task.spawn(function() -- line: 43
        -- upvalues: p8 (copy), p9 (copy), p11 (copy), KnitClient (copy), Workspace (copy)
        local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

        p8.maid:GiveTask(v3)

        if not v3 then
            return
        end

        v3.Name = "BedBreakEffectBedClone"
        v3:PivotTo(p9)
        v3.Parent = Workspace

        local Descendants = v3:GetDescendants()

        local function v4(p12) -- line: 51
            if p12:IsA("MeshPart") then
                p12.LocalTransparencyModifier = 0.5
            end
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("MeshPart") then
                v6.LocalTransparencyModifier = 0.5
            end
        end

        p8.maid:GiveTask(task.delay(3, function() -- line: 59
            -- upvalues: v3 (copy)
            v3:Destroy()
        end))
    end))

    local clone = ReplicatedStorage.Assets.Effects.FrostBedEffect:Clone()
    local Root = clone:FindFirstChild("Root")

    if not Root then
        return nil
    end

    local v7 = Root:FindFirstChild("ice shards")

    if v7 ~= nil then
        for v8, child in (v7:GetChildren()) do
            local _ = v8 - 1

            if child:IsA("Model") then
                p8:fade(child:GetChildren(), "out")
            end
        end
    end

    clone:PivotTo(p9)
    clone.Parent = Workspace
    p8.maid:GiveTask(clone)
    p8.maid:GiveTask(AudioManager:playAudio(GameSound.SEAHORSE_FREEZE, {
        position = p9.Position
    }))

    local n1 = 0

    if v7 ~= nil then
        for v9, child in (v7:GetChildren()) do
            local _ = v9 - 1

            if child:IsA("Model") then
                task.delay(n1 * 0.5, function() -- line: 94
                    -- upvalues: p8 (copy), child (copy)
                    p8:fade(child:GetChildren(), "in", 1.5)
                end)
                n1 += 1
            end
        end
    end

    n1 = 0
    p8.maid:GiveTask(task.delay(3, function() -- line: 105
        -- upvalues: p8 (copy), p9 (copy), v7 (copy), n1 (ref), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        if v7 == nil then
            return
        end

        local Children = v7:GetChildren()

        local function v11(p13) -- line: 109
            -- upvalues: p8 (copy), p9 (copy), n1 (ref), AudioCategory (copy), AudioManager (copy), GameSound (copy)
            if not p13:IsA("Model") then
                return
            end

            local Children = p13:GetChildren()

            local function v12(p14) -- line: 112
                -- upvalues: p8 (copy), p9 (copy), n1 (ref), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                if not p14:IsA("MeshPart") then
                    return
                end

                p8.maid:GiveTask(task.delay(n1 * 0.15, function() -- line: 114
                    -- upvalues: p14 (copy), p8 (copy), p9 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    p14.Anchored = false
                    p14:ApplyImpulse((Vector3.new(math.random(-50, 50), math.random(10, 50), math.random(-50, 50))))
                    p8.maid:GiveTask(AudioManager:playAudio(GameSound.BREAK_FROZEN_BLOCK, {
                        position = p9.Position,
                        category = AudioCategory.COSMETICS
                    }))
                end))
                n1 += 1
            end

            for v15, v16 in Children do
                v12(v16, v15 - 1, Children)
            end

            n1 += 1
        end

        for v17, v18 in Children do
            v11(v18, v17 - 1, Children)
        end
    end))
    p8.maid:GiveTask(task.delay(3, function() -- line: 136
        -- upvalues: clone (copy), Linear (copy), default (copy)
        default(1, Linear, function(p15) -- line: 137
            -- upvalues: clone (copy)
            local v19 = clone:FindFirstChild("BedCover", true)

            if v19 then
                v19.LocalTransparencyModifier = p15
            end
        end, 0, 1):Play()
    end))
    p8.maid:GiveTask(task.delay(6, function() -- line: 145
        -- upvalues: clone (copy)
        clone:Destroy()
        clone.Parent = nil
    end))
end

function self.fade(_, p17, p18, p19) -- line: 150
    -- upvalues: Linear (copy), default (copy)
    local function v20(p20) -- line: 152
        -- upvalues: p18 (copy), p19 (copy), Linear (copy), default (copy)
        if not p20:IsA("MeshPart") then
            return
        end

        local default2, v21, Linear2, v22, v23, v24

        if p19 == 0 then
            v24 = true
        elseif p19 == p19 and p19 then
            default2 = default
            v21 = p19
            Linear2 = Linear

            v22 = function(p21) -- line: 155
                -- upvalues: p20 (copy)
                p20.LocalTransparencyModifier = p21
            end

            v23 = if p18 == "in" then 1 else 0
            v24 = false
        else
            v24 = true
        end

        if not v24 then
            default2(v21, Linear2, v22, v23, p18 == "in" and 0 or 1):Play()
        else
            p20.LocalTransparencyModifier = p18 == "in" and 0 or 1
        end
    end

    for v25, v26 in p17 do
        v20(v26, v25 - 1, p17)
    end
end

KnitClient.CreateController(self.new())

return nil
