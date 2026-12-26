-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local getGuidedProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getGuidedProjectileTypeByEncoding
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "GuidedMissileController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GuidedMissileController"
    p1.jumping = Instance.new("BoolValue")
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), getGuidedProjectileTypeByEncoding (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.GuidedProjectileDetonated:connect(function(p3) -- line: 35
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        if p3.guidedProjectileType == "guided_missile" then
            local clone = ReplicatedStorage.Assets.Effects.GuidedMissileExplosion:Clone()

            clone.Position = p3.position
            clone.Parent = Workspace
            clone.Debris1:Emit(5)
            clone.Debris2:Emit(5)
            clone.ExplosionFlames:Emit(50)
            AudioManager:playAudio(GameSound.GUIDED_MISSILE_EXPLOSION, {
                rollOffMaxDistance = 160,
                position = p3.position
            })
            task.delay(5, function() -- line: 47
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end
    end)
    EntityDamageEventZap.On(function(p4, _, _, _, p8, _, _, p11, _, _, _, _, _, _) -- line: 52
        -- upvalues: AudioManager (copy), Players (copy), getGuidedProjectileTypeByEncoding (copy), GameSound (copy)
        if not (p4.PrimaryPart and p8) then
            return
        end

        local v3 = Players:GetPlayerFromCharacter(p8) == Players.LocalPlayer and (if p11 == nil then p11 else p11.guidedProjectile)

        if v3 ~= 0 and v3 == v3 and v3 and getGuidedProjectileTypeByEncoding(p11.guidedProjectile) == "guided_missile" then
            AudioManager:playAudio(GameSound.ARROW_HIT, {
                volumeMultiplier = 0.3,
                rollOffMaxDistance = 150,
                position = p4.PrimaryPart.Position
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
