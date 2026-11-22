-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "MeteorsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MeteorsController"
    p1.meteorsFolder = make("Folder", {
        Name = "Meteors",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("Disaster"):OnEvent("SpawnMeteor", function(p3, p4, p5, p6, p7, p8) -- line: 39
        -- upvalues: p2 (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v3 = Random.new(p7)
        local v4 = Maid.new()
        local v5 = CFrame.new(p3) * CFrame.Angles(v3:NextNumber() * 3.141592653589793 * 2, v3:NextNumber() * 3.141592653589793 * 2, v3:NextNumber() * 3.141592653589793 * 2)
        local v6 = CFrame.new(p4)
        local clone = ReplicatedStorage.Assets.Effects.Meteor:Clone()

        clone:PivotTo(v5)
        clone.Parent = p2.meteorsFolder

        local v7 = make("Part", {
            Anchored = true,
            Name = "Meteor",
            Size = Vector3.new(4, 4, 4),
            CanCollide = false,
            CFrame = v5,
            Color = Color3.fromRGB(0, 0, 0),
            Material = Enum.Material.Rock,
            Parent = clone
        })

        if p8 then
            AudioManager:playAudio(GameSound.METEOR_LOOP, {
                rollOffMinDistance = 175,
                rollOffMaxDistance = 350,
                parent = v7
            })
        end

        local v8 = v3:NextNumber(0.2, 0.5)
        local v9 = v3:NextNumber(0.2, 0.5)
        local v10 = v3:NextNumber(0.2, 0.5)
        local n1 = 0

        v4:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 73
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), v4 (copy), v5 (copy), v6 (copy), clone (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), n1 (ref), Workspace (copy)
            n1 += p9

            local v11 = v5:Lerp(v6, (Workspace:GetServerTimeNow() - p5) / (p6 - p5))
            local v12 = CFrame.new(v11.Position, p4) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966)

            clone:PivotTo(v12)
            v7.CFrame = v12 * CFrame.Angles(n1 * 3.141592653589793 * 2 * v8, n1 * 3.141592653589793 * 2 * v9, n1 * 3.141592653589793 * 2 * v10)

            if Workspace:GetServerTimeNow() >= p6 then
                v4:DoCleaning()
            end
        end))
        v4:GiveTask(function() -- line: 88
            -- upvalues: p4 (copy), v6 (copy), clone (copy), p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            task.spawn(function() -- line: 89
                -- upvalues: p4 (copy), v6 (copy), clone (copy), p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                clone:Destroy()

                local v14 = if Workspace.CurrentCamera then (p4 - Workspace.CurrentCamera.CFrame.Position).Magnitude else 0
                local clone2 = ReplicatedStorage.Assets.Effects.MeteorHitEffect:Clone()

                clone2.CFrame = v6
                clone2.Parent = p2.meteorsFolder
                EffectUtil:playEffects({
                    clone2
                }, nil, {
                    destroyAfterSec = 3,
                    particleMultiplier = v14 > 200 and 0.2 or 1
                })
                AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                    rollOffMaxDistance = 300,
                    position = p4
                })
                AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
                    rollOffMaxDistance = 300,
                    position = p4
                })
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
