-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "GeneratorComponent"
    end,
    __index = GameComponent
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: GameComponent (copy)
    GameComponent.constructor(p1, ...)
end

function self.onStart(_) -- line: 25
end

function self.getTag(_) -- line: 27
    return "Generator"
end

Reflect.defineMetadata(self, "identifier", "shared/components/generator-component@GeneratorComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })

local t4 = {
    tag = "Generator"
}

t4.defaults = {
    Id = "",
    Cooldown = 20,
    MaxStackSize = 3,
    GeneratorLevel = 0,
    BlockPosition = Vector3.new()
}
t4.attributes = {
    Id = t.string,
    BlockPosition = t.Vector3,
    Cooldown = t.number,
    MaxStackSize = t.number,
    GeneratorLevel = t.number
}
t4.instanceGuard = t.instanceIsA("Part")
Reflect.decorate(self, "$c:init@Component", Component, { t4 })

return {
    default = self
}
