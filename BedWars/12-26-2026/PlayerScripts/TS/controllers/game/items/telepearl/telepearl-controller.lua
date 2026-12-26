-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "TelepearlController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.maid = Maid.new()
    p1.Name = "TelepearlController"
end

function self.isRelevantItem(_, p3) -- line: 29
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.TELEPEARL
end

function self.onEnable(p4, _, _) -- line: 32
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy)
    local UseKitAbility = Players.LocalPlayer:GetAttribute("UseKitAbility")

    if UseKitAbility ~= 0 and UseKitAbility == UseKitAbility and UseKitAbility ~= "" and UseKitAbility then
        return nil
    end

    p4:setupDestroyableYield(function() -- line: 37
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.TELEPEARL, nil):expect()
    end)
end

function self.onDisable(p7) -- line: 41
    p7.maid:DoCleaning()
end

function self.KnitStart(p8) -- line: 44
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p8)
end

KnitClient.CreateController(self.new())

return nil
