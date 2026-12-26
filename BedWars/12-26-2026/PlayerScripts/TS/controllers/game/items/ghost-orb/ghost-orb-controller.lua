-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ProjectileImpactZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").ProjectileImpactZap
local GhostOrbBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "ghost-orb-balance").GhostOrbBalance
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GhostOrbController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GhostOrbController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: RuntimeLib (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), ProjectileImpactZap (copy), GhostOrbBalance (copy), PlayerEntity (copy), EntityUtil (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("GhostOrbStartGravity", function(p3) -- line: 40
        -- upvalues: p2 (copy)
        p2:startGravity(p3.player, p3.primaryPart)
    end)
    ProjectileImpactZap.On(function(p4, _, p6, _, _, _, _, _) -- line: 43
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GhostOrbBalance (copy), PlayerEntity (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
        if p6.Name ~= "ghost_orb" then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.GhostOrbEffect:Clone()

        clone.CFrame = CFrame.new(p4)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 2.5
        })
        AudioManager:playAudio(GameSound.GLITCHED_LUCKY_BLOCK_TELEPORT, {
            position = p4
        })

        for _, v3 in EntityUtil:getEntitiesNearPosition(p4, GhostOrbBalance.GHOST_ORB_SPLASH_RADIUS) do
            local v4 = EntityUtil:getEntity(v3)

            if not RuntimeLib.instanceof(v4, PlayerEntity) then
                return nil
            end

            local v5 = v4:getPlayer()
            local Character = v5.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character then
                return nil
            end

            local v6 = EntityUtil:getEntity(v5)

            if not v6 then
                return nil
            end

            p2:changeTransparency(v6, GhostOrbBalance.GHOST_ORB_TARGET_TRANSPARENCY)
            task.delay(GhostOrbBalance.GHOST_ORB_DURATION, function() -- line: 79
                -- upvalues: v6 (copy), p2 (copy)
                p2:changeTransparency(v6, 0)
            end)
        end
    end)
end

function self.startGravity(_, p13, p14) -- line: 116
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), make (copy), Workspace (copy), GhostOrbBalance (copy), GameSound (copy)
    local v7 = Maid.new()
    local v8 = true
    local Character = p13.Character

    if Character ~= nil then
        Character:FindFirstChild("Humanoid")
    end

    local v10 = make("BodyForce", {
        Parent = p14,
        Force = Vector3.new(0, GhostOrbBalance.GRAVITY_MULTIPLIER * Workspace.Gravity * p14.AssemblyMass, 0)
    })

    p14.AssemblyLinearVelocity = Vector3.new(0, GhostOrbBalance.GRAVITY_UPWARD_VELOCITY, 0)

    local v11 = AudioManager:playAudioPlayer(GameSound.GHOST_ORB_ACTIVE_LOOPED, {
        category = AudioCategory.EFFECTS
    })

    task.delay(GhostOrbBalance.GHOST_ORB_TIME_TO_BOBBING, function() -- line: 132
        -- upvalues: p14 (copy), v8 (ref), GhostOrbBalance (copy)
        while v8 do
            p14.AssemblyLinearVelocity = Vector3.new(0, math.clamp(GhostOrbBalance.GRAVITY_BOBBLE_AMPLITUDE * math.sin(GhostOrbBalance.GRAVITY_BOBBLE_FREQUENCY * tick()), -GhostOrbBalance.GRAVITY_BOBBLE_AMPLITUDE, GhostOrbBalance.GRAVITY_BOBBLE_AMPLITUDE), 0)
            task.wait(0.1)
        end
    end)
    v7:GiveTask(function() -- line: 140
        -- upvalues: p14 (copy), v8 (ref), v10 (copy), v11 (copy)
        v8 = false
        v10:Destroy()

        if v11 then
            v11:Stop()
        end

        p14.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    end)
    task.delay(GhostOrbBalance.GHOST_ORB_DURATION, function() -- line: 148
        -- upvalues: v7 (copy)
        v7:DoCleaning()
    end)
end

function self.changeTransparency(_, p16, p17) -- line: 152
    -- upvalues: GhostOrbBalance (copy)
    local Transparency = p16:getInstance():GetAttribute("Transparency")
    local v16 = Transparency

    if Transparency == nil then
        v16 = 0
    end

    local v17 = tick()
    local v18

    v18 = function() -- line: 159
        -- upvalues: v18 (ref), p16 (copy), p17 (copy), v16 (ref), v17 (copy), GhostOrbBalance (copy)
        local v20 = math.clamp((tick() - v17) / GhostOrbBalance.GHOST_ORB_TRANSPARENCY_TIME, 0, 1)
        local v21 = v16 + (p17 - v16) * v20

        p16:getInstance():SetAttribute("Transparency", v21)

        if v20 < 1 then
            task.wait(0.03)
            v18()
        end
    end

    v18()
end

KnitClient.CreateController(self.new())

return nil
