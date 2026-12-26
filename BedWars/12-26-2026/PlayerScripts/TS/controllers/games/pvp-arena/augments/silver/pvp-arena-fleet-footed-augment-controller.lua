-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "PvPArenaFleetFootedAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.FLEET_FOOTED)
    p1.Name = "PvPArenaFleetFootedAugmentController"
    p1.fleetFootStackCount = 0
end

function self.onGameInit(p2) -- line: 27
    -- upvalues: WatchCharacter (copy), Players (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.onGameInit(p2)
    WatchCharacter(function(p3) -- line: 29
        -- upvalues: p2 (copy), Players (copy)
        if p3 == Players.LocalPlayer and p2.fleetFootStackCount > 0 then
            p2:addSpeedModifier()
        end
    end)
end

function self.onActivated(p4) -- line: 35
    p4.fleetFootStackCount += 1
    p4:addSpeedModifier()
end

function self.addSpeedModifier(p5) -- line: 39
    -- upvalues: KnitClient (copy)
    if p5.speedModifier then
        KnitClient.Controllers.SprintController:getMovementStatusModifier():removeModifier(p5.speedModifier)
    end

    p5.speedModifier = {
        blockSprint = false,
        moveSpeedMultiplier = 1 + (p5.config.speedMultiplier - 1) * p5.fleetFootStackCount
    }
    KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(p5.speedModifier)
end

KnitClient.CreateController(self.new())

return nil
