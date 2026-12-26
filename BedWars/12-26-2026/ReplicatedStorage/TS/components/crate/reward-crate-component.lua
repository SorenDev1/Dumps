-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "RewardCrateComponent"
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

function self.setOpenCratePrompt(p3, p4) -- line: 28
    p3.openCratePrompt = p4
end

function self.getOpenCratePrompt(p5) -- line: 31
    return p5.openCratePrompt
end

function self.getTag(_) -- line: 34
    return "RewardCrate"
end

Reflect.defineMetadata(self, "identifier", "shared/components/crate/reward-crate-component@RewardCrateComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })

local t4 = {
    tag = "RewardCrate"
}

t4.defaults = {
    crateId = "",
    crateType = CrateType.LEVEL_UP_CRATE
}
t4.attributes = {
    crateId = t.string,
    crateType = t.literal("level_up_crate", "diamond_lucky_crate", "afk_crate", "murder_crate", "kitskin_crate"),
    promptObjectLabel = t.optional(t.string),
    promptActionText = t.optional(t.string),
    altarId = t.optional(t.number),
    owner = t.optional(t.number)
}
t4.instanceGuard = t.instanceIsA("Model")
Reflect.decorate(self, "$c:init@Component", Component, { t4 })

return {
    RewardCrateComponent = self
}
