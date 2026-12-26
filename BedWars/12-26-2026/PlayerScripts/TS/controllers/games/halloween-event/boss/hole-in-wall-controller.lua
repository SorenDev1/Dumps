-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "HoleInWallController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HoleInWallController"
    p1.holeInWallMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitClient (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("SpawnGhostWall"):Connect(function(p3, p4, p5, p6, p7) -- line: 38
        -- upvalues: p2 (copy)
        p2:spawnWall(p3, p4, p5, p6, p7)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p8) -- line: 41
        -- upvalues: p2 (copy)
        if p8.entityInstance.Name ~= "HalloweenBoss" then
            return nil
        end

        p2.holeInWallMaid:DoCleaning()
    end)
end

function self.spawnWall(p9, p10, p11, p12, p13, p14) -- line: 48
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), default2 (copy), GameSound (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.HwBossWall:Clone()

    AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_FOG_LOOP, {
        rollOffMaxDistance = 400,
        volumeMultiplier = 0.8,
        parent = clone
    })

    local v7 = Vector3.new(math.abs(p12.X), math.abs(p12.Y), (math.abs(p12.Z)))
    local v8 = p10 - p11
    local v11 = Vector3.new(math.abs(v8.X), 0, (math.abs(v8.Z)))

    clone.Size = v7 * 3.2 + v11 + Vector3.new(0, 18, 0)

    local v14 = p10:Lerp(p11, 0.5) + Vector3.new(0, clone.Size.Y / 2, 0)

    clone.Position = v14

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Rate = descendant.Rate * v11.Magnitude / 400
        end
    end

    clone.Parent = Workspace
    GameQueryUtil:setQueryIgnored(clone, true)

    local v15 = p13 / p14
    local v16 = v14 + p12 * p13
    local v17 = default(v15, Linear, function(p15) -- line: 81
        -- upvalues: clone (copy), v14 (copy), v16 (copy)
        clone.Position = v14:Lerp(v16, p15)
    end)

    p9.holeInWallMaid:GiveTask(function() -- line: 84
        -- upvalues: v17 (copy)
        return v17:Cancel()
    end)

    local v18 = false

    v3:GiveTask(clone.Touched:Connect(function(p16) -- line: 88
        -- upvalues: v3 (copy), v18 (ref), Players (copy), default2 (copy)
        local Character = Players.LocalPlayer.Character

        if not Character or not p16:IsDescendantOf(Character) or v18 then
            return nil
        end

        v18 = true
        v3:DoCleaning()
        default2.Client:Get("HitGhostWall"):SendToServer()
    end))
    task.spawn(function() -- line: 103
        -- upvalues: v3 (copy), clone (copy), v17 (copy)
        v17:Wait()
        clone:Destroy()
        v3:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
