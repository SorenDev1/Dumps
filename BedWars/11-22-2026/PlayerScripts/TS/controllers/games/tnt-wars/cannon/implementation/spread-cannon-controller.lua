-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SPREAD_CANNON_CONFIG = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "tnt-wars", "cannon-constants").SPREAD_CANNON_CONFIG
local BaseCannonController = RuntimeLib.import(script, script.Parent.Parent, "base-cannon-controller").BaseCannonController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SpreadCannonController"
    end,
    __index = BaseCannonController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: SPREAD_CANNON_CONFIG (copy), BaseCannonController (copy)
    BaseCannonController.constructor(p1, SPREAD_CANNON_CONFIG)
    p1.Name = "SpreadCannonController"
end

function self.onFire(_) -- line: 24
end

KnitClient.CreateController(self.new())

return {
    SpreadCannonController = self
}
