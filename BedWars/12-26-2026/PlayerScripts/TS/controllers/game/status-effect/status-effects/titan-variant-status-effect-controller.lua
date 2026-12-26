-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "TitanVariantStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 19
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TitanVariantStatusEffectController"
end

function self.KnitStart(p2) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

KnitClient.CreateController(self.new())

return nil
