-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "NewYearsExplosionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NewYearsExplosionController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), ExplosionType (copy), FireworkType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ExplosionEffect:connect(function(p3) -- line: 29
        -- upvalues: KnitClient (copy), ExplosionType (copy), FireworkType (copy)
        if p3.explosionType == ExplosionType.NEW_YEARS_PARTY_CANNON then
            KnitClient.Controllers.FireworkController:playFireworkEffect(p3.position, FireworkType.NEW_YEARS, {
                sizeMultiplier = 0.75,
                volumeMultiplier = 0.075
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
