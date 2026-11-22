-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "Anonymous"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 19
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 22
    -- upvalues: KnitClient (copy)
    return (KnitClient.Controllers.ExplosionController:playExplodeEffect(p5.Position, 0.5, {}))
end

return self
