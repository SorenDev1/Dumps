-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "CrateAltarComponent"
    end,
    __index = GameComponent
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: GameComponent (copy)
    GameComponent.constructor(p1, ...)
end

function self.onStart(_) -- line: 26
end

function self.getCratesFolder(p3) -- line: 28
    -- upvalues: Workspace (copy)
    return Workspace:FindFirstChild("CrateAltar_" .. tostring(p3.attributes.id))
end

function self.getTag(_) -- line: 31
    return "InitializedCrateAltar"
end

Reflect.defineMetadata(self, "identifier", "shared/components/crate/crate-altar-component@CrateAltarComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$c:init@Component", Component, {
    {
        tag = "InitializedCrateAltar",
        defaults = {
            id = 0
        },
        attributes = {
            id = t.number
        },
        instanceGuard = t.intersection(t.instanceIsA("Model"), t.children({
            ProximityPart = t.intersection(t.instanceIsA("BasePart"), t.children({
                ChooseCratePrompt = t.instanceIsA("ProximityPrompt")
            })),
            Altars = t.intersection(t.instanceIsA("Folder"), t.children({
                Altar = t.instanceIsA("BasePart"),
                Altar2 = t.instanceIsA("BasePart"),
                Altar3 = t.instanceIsA("BasePart")
            })),
            Base = t.instanceIsA("BasePart"),
            Center = t.instanceIsA("BasePart"),
            Forcefield = t.instanceIsA("BasePart")
        }))
    }
})

return {
    CrateAltarComponent = self
}
