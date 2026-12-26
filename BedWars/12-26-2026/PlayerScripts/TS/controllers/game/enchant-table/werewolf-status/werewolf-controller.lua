-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WerewolfStatusEffectHandler = RuntimeLib.import(script, script.Parent, "werewolf-status-controller").WerewolfStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "WerewolfController"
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
    p1.Name = "WerewolfController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), KnitController (copy), StatusEffectType (copy), WerewolfStatusEffectHandler (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.StatusEffectController:setHandler(StatusEffectType.WEREWOLF, WerewolfStatusEffectHandler)
end

KnitClient.CreateController(self.new())

return nil
