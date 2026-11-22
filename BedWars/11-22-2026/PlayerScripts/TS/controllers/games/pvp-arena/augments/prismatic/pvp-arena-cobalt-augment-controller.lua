-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PvPArenaCobaltAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.COBALT)
    p1.Name = "PvPArenaCobaltAugmentController"
end

function self.onActivated(_) -- line: 25
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.BatteryController:add(Players.LocalPlayer)
    KnitClient.Controllers.BatteryController:initKit(Players.LocalPlayer)
    KnitClient.Controllers.BatteryEffectsController:add(Players.LocalPlayer)
    KnitClient.Controllers.BatteryEffectsController:initKit(Players.LocalPlayer)
end

KnitClient.CreateController(self.new())

return nil
