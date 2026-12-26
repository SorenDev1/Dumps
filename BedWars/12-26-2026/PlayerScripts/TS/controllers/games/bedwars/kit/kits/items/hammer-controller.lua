-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local BlockFortifier = RuntimeLib.import(script, script.Parent, "block-fortifier").BlockFortifier
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "HammerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: HandKnitController (copy), BlockFortifier (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "HammerController"
    p1.blockFortifier = BlockFortifier.new()
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 30
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p4.itemType).fortifiesBlock ~= nil
end

function self.onEnable(p5, _) -- line: 33
    p5.blockFortifier:disable()
    p5.blockFortifier:enable()
end

function self.onDisable(p7) -- line: 37
    p7.blockFortifier:disable()
end

return {
    HammerController = KnitClient.CreateController(self.new())
}
