-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GuidedProjectileSourceController = RuntimeLib.import(script, script.Parent, "guided-projectile-source-controller").GuidedProjectileSourceController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "DefaultGuidedProjectileSourceController"
    end,
    __index = GuidedProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: GuidedProjectileSourceController (copy)
    GuidedProjectileSourceController.constructor(p1, ...)
    p1.Name = "DefaultGuidedProjectileSourceController"
end

function self.isRelevantItem(_, p3) -- line: 25
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p3.itemType).guidedProjectileSource ~= nil
end

function self.onLaunch(_) -- line: 29
end

return {
    DefaultGuidedProjectileSourceController = KnitClient.CreateController(self.new())
}
