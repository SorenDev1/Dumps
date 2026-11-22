-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MapBoundsComponent"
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
    return "map-bounds-component"
end

Reflect.defineMetadata(self, "identifier", "shared/map/map-bounds-component@MapBoundsComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$c:init@Component", Component, {
    {
        tag = "map-bounds-component",
        defaults = {
            minX = 0,
            maxX = 0,
            minY = 0,
            maxY = 0,
            minZ = 0,
            maxZ = 0
        },
        attributes = {
            minX = t.number,
            maxX = t.number,
            minY = t.number,
            maxY = t.number,
            minZ = t.number,
            maxZ = t.number
        }
    }
})

return {
    MapBoundsComponent = self
}
