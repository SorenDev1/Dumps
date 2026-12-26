-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "OrionsBeltBowController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OrionsBeltBowController"
    p1.prevStar = {}
    p1.starNum = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 37
        -- upvalues: p2 (copy), KnitClient2 (copy)
        if p3:isCancelled() or p3.projectileType ~= "star_projectile" or not p3.shooter then
            return nil
        end

        if p2.starNum[p3.shooter] == nil then
            p2.starNum[p3.shooter] = 0
        end

        local v3 = p2.starNum[p3.shooter]

        if v3 == nil then
            v3 = 0
        end

        local v4 = v3 * 3.141592653589793 * 2
        local v7 = Vector3.new(math.cos(v4) * 10, 0, math.sin(v4) * 10)

        if p3.projectile.PrimaryPart then
            p3.projectile.PrimaryPart:ApplyImpulse(v7)
        end

        p2.starNum[p3.shooter] = v3 == 0 and 0.5 or 0

        if p2.prevStar[p3.shooter] ~= nil then
            local PrimaryPart = p3.projectile.PrimaryPart
            local v8 = p2.prevStar[p3.shooter]

            if PrimaryPart and v8 then
                if (PrimaryPart.Position - v8.Position).Magnitude < 80 then
                    KnitClient2.Controllers.BeamController:createBeam({
                        width0 = 1.5,
                        width1 = 1.5,
                        duration = 4,
                        source = PrimaryPart,
                        target = v8,
                        color = Color3.new(255, 255, 255)
                    })
                end

                p2.prevStar[p3.shooter] = PrimaryPart
            end
        elseif p3.projectile.PrimaryPart then
            p2.prevStar[p3.shooter] = p3.projectile.PrimaryPart
        end
    end)
    default.Client:OnEvent("StarExplode", function(p4) -- line: 105
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.StarExplosion:Clone()

        AudioManager:playAudio(GameSound.STAR_EXPLODE, {
            rollOffMaxDistance = 200,
            volumeMultiplier = 2,
            position = p4.position
        })
        clone.Parent = Workspace
        clone.Color = Color3.new(255, 255, 255)
        EffectUtil:playEffects({
            clone
        }, nil, {
            sizeMultiplier = 3
        })
        clone:PivotTo(CFrame.new(p4.position))
        task.delay(2, function() -- line: 118
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
