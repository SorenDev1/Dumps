-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PvpArenaAugmentAbilityKeybindController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.PVP_ARENA })
    p1.Name = "PvpArenaAugmentAbilityController"
    p1.abilityKeybindMap = {}
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.registerAbilities(p3, p4) -- line: 29
    for v4, v5 in p4 do
        local _ = v4 - 1
        local v6 = p3:getNextAvailableKeybind()

        if v6 then
            p3.abilityKeybindMap[v5] = v6
        end
    end
end

function self.getAbilityType(p5, p6) -- line: 44
    return p5.abilityKeybindMap[p6]
end

function self.getNextAvailableKeybind(p7) -- line: 49
    -- upvalues: v1 (copy)
    for _, v7 in { "KitPrimary", "KitSecondary", "KitTertiary", "MiscPrimary", "MiscSecondary" } do
        if table.find(v1.values(p7.abilityKeybindMap), v7) == nil then
            return v7
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
