-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local OutCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutCubic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SkeletonKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 30
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 34
    -- upvalues: AudioCategory (copy), AudioManager (copy), OutCubic (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()
    local t4 = {}
    local v4 = make("Part", {
        Anchored = true,
        Transparency = 1,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Position = p6.Position,
        Parent = Workspace
    })

    v3:GiveTask(v4)

    local clone = ReplicatedStorage.Assets.Effects.SmokePuff:Clone()

    table.insert(t4, clone)
    clone.Parent = v4

    local clone2 = ReplicatedStorage.Assets.Effects.MagicSmoke:Clone()

    table.insert(t4, clone2)
    clone2.Parent = v4
    EffectUtil:playEffects(t4, nil, {
        destroyAfterSec = 1,
        sizeMultiplier = 0.25
    })
    AudioManager:playAudio(GameSound.GHOST_PILLAR_ERUPT, {
        playbackSpeedMultiplier = 1.7,
        rollOffMaxDistance = 40,
        position = p6.Position,
        category = AudioCategory.COSMETICS
    })
    AudioManager:playAudio(GameSound.CLUE_DISCOVERED, {
        playbackSpeedMultiplier = 2,
        rollOffMaxDistance = 40,
        position = p6.Position,
        category = AudioCategory.COSMETICS
    })
    default(0.5, OutCubic, function(p7) -- line: 72
        -- upvalues: p5 (copy)
        for v5, descendant in (p5:GetDescendants()) do
            local _ = v5 - 1

            if descendant:IsA("BasePart") then
                descendant.Transparency = p7
            end
        end
    end, 0, 1)

    local clone3 = ReplicatedStorage.Assets.Misc.Skeleton:Clone()

    v3:GiveTask(clone3)

    local TeamIndicator = clone3:FindFirstChild("TeamIndicator")

    if TeamIndicator ~= nil then
        TeamIndicator:Destroy()
    end

    local v6 = clone3:FindFirstChild("3DClothing")

    if v6 ~= nil then
        local Head = v6:FindFirstChild("Head")

        if Head ~= nil then
            local Neon = Head:FindFirstChild("Neon")

            if Neon ~= nil then
                Neon:Destroy()
            end
        end
    end

    clone3:PivotTo(p6)
    p3:scaleModel(clone3, 1.15, TweenInfo.new(0))

    local Descendants = clone3:GetDescendants()

    local function v7(p8) -- line: 103
        if not p8:IsA("BasePart") then
            return
        end

        p8.CollisionGroup = "ItemDrops"
        p8.CanCollide = true
        p8.Anchored = true
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9:IsA("BasePart") then
            v9.CollisionGroup = "ItemDrops"
            v9.CanCollide = true
            v9.Anchored = true
        end
    end

    clone3.Parent = Workspace
    task.delay(0.5, function() -- line: 114
        -- upvalues: p6 (copy), v3 (copy), clone3 (copy), AudioManager (copy), GameSound (copy)
        local Descendants = clone3:GetDescendants()

        local function v10(p9) -- line: 117
            if p9:IsA("Motor6D") or p9:IsA("WeldConstraint") then
                p9:Destroy()
            elseif p9:IsA("BasePart") then
                p9.Anchored = false
            end
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            if v12:IsA("Motor6D") or v12:IsA("WeldConstraint") then
                v12:Destroy()
            elseif v12:IsA("BasePart") then
                v12.Anchored = false
            end
        end

        AudioManager:playAudio(GameSound.ROCK_CRUMBLE_3, {
            rollOffMaxDistance = 40,
            position = p6.Position
        })
        task.delay(3, function() -- line: 131
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)

    return v3
end

return self
