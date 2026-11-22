-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "MeteorKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 33
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace

    local PrimaryPart = clone.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    if not PrimaryPart then
        clone:Destroy()

        return v3
    end

    KillEffect.hideCharacter(p3, p5)

    local v4 = Random.new(math.random())
    local v6 = p6.Position + Vector3.new(math.random(-20, 20), 45, math.random(-20, 20))
    local clone2 = ReplicatedStorage.Assets.Effects.Meteor:Clone()
    local v7 = CFrame.new(v6)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v8 = ServerTimeNow + 1

    clone2:PivotTo(v7)
    clone2.Parent = Workspace

    local v9 = make("Part", {
        Anchored = true,
        Name = "Meteor",
        Size = Vector3.new(4, 4, 4),
        CanCollide = false,
        CFrame = v7,
        Color = Color3.fromRGB(0, 0, 0),
        Material = Enum.Material.Rock,
        Parent = clone2
    })
    local v10 = AudioManager:playAudio(GameSound.METEOR_COSMIC_LOOP, {
        looped = true,
        position = p6.Position,
        category = AudioCategory.COSMETICS
    })

    if v10 then
        AudioManager:tweenAudioVolume(v10, 5, 1)
        v3:GiveTask(v10)
    end

    local v11 = v4:NextNumber(0.2, 0.5)
    local v12 = v4:NextNumber(0.2, 0.5)
    local v13 = v4:NextNumber(0.2, 0.5)
    local n1 = 0

    v3:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 87
        -- upvalues: p6 (copy), v3 (copy), clone2 (copy), v7 (copy), ServerTimeNow (copy), v8 (copy), v9 (copy), v11 (copy), v12 (copy), v13 (copy), n1 (ref), Workspace (copy)
        n1 += p7

        local v14 = v7:Lerp(p6, (Workspace:GetServerTimeNow() - ServerTimeNow) / (v8 - ServerTimeNow))
        local v15 = CFrame.new(v14.Position, p6.Position) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)

        clone2:PivotTo(v15)
        v9.CFrame = v15 * CFrame.Angles(n1 * 3.141592653589793 * 2 * v11, n1 * 3.141592653589793 * 2 * v12, n1 * 3.141592653589793 * 2 * v13)

        if Workspace:GetServerTimeNow() >= v8 then
            v3:DoCleaning()
        end
    end))
    v3:GiveTask(function() -- line: 102
        -- upvalues: p6 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        task.spawn(function() -- line: 103
            -- upvalues: p6 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            clone2:Destroy()
            clone:BreakJoints()

            local Descendants = clone:GetDescendants()

            local function v17(p8) -- line: 107
                if not (p8:IsA("Part") or p8:IsA("MeshPart")) then
                    return
                end

                p8.AssemblyLinearVelocity = Vector3.new(math.random(-45, 45), 15 + math.random() * 10, math.random(-45, 45))
            end

            for v20, v21 in Descendants do
                v17(v21, v20 - 1, Descendants)
            end

            local v22 = if Workspace.CurrentCamera then (p6.Position - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
            local clone3 = ReplicatedStorage.Assets.Effects.MeteorHitEffect:Clone()

            clone3.CFrame = p6
            clone3.Parent = Workspace
            EffectUtil:playEffects({
                clone3
            }, nil, {
                destroyAfterSec = 3,
                particleMultiplier = v22 > 200 and 0.2 or 1
            })
            AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                rollOffMaxDistance = 300,
                position = p6.Position,
                category = AudioCategory.COSMETICS
            })
            AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
                rollOffMaxDistance = 300,
                position = p6.Position,
                category = AudioCategory.COSMETICS
            })
            task.delay(1, function() -- line: 138
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
    end)

    return v3
end

return self
