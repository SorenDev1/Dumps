-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ShieldBubbleController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ShieldBubbleController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: GameQueryUtil (copy), CollectionService (copy), HandKnitController (copy)
    HandKnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("ShielderBubble"):Connect(function(p3) -- line: 28
        -- upvalues: p2 (copy), GameQueryUtil (copy)
        if p2:isEnabled() then
            GameQueryUtil:setQueryIgnored(p3, false)
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 34
    -- upvalues: getItemMeta (copy)
    local v3 = getItemMeta(p5.itemType)

    return not not (v3.block or v3.breakBlock)
end

function self.onEnable(p6, _, _) -- line: 41
    p6:disableQuery()
end

function self.onDisable(p9) -- line: 44
    p9:enableQuery()
end

function self.disableQuery(_) -- line: 47
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local ShielderBubble = CollectionService:GetTagged("ShielderBubble")

    local function v4(p11) -- line: 49
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p11, true)
    end

    for v5, v6 in ShielderBubble do
        local _ = v5 - 1

        GameQueryUtil:setQueryIgnored(v6, true)
    end
end

function self.enableQuery(_) -- line: 56
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local ShielderBubble = CollectionService:GetTagged("ShielderBubble")

    local function v7(p13) -- line: 58
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p13, false)
    end

    for v8, v9 in ShielderBubble do
        local _ = v8 - 1

        GameQueryUtil:setQueryIgnored(v9, false)
    end
end

KnitClient.CreateController(self.new())

return nil
