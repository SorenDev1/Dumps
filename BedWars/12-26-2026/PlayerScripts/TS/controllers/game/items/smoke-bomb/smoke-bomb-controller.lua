-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SmokeStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "smoke", "smoke-status-effect-handler").SmokeStatusEffectHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SmokeBombController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SmokeBombController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), SmokeStatusEffectHandler (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.StatusEffectController:setHandler(StatusEffectType.SMOKE_INVISIBILITY, SmokeStatusEffectHandler)
end

KnitClient.CreateController(self.new())

return nil
