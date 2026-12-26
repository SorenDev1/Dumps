-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local PrefabBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").PrefabBlockHandler
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local getItemSkins = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkins
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BeehiveBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.createNewInstance(p2, p3) -- line: 25
    -- upvalues: PrefabBlockHandler (copy), getItemSkins (copy)
    local v3 = getItemSkins(p2.blockType)

    if v3 ~= nil then
        v3 = v3[p3 - 1 + 1]
    end

    return (if v3 then p2:getBlockSkin(v3) else nil) or PrefabBlockHandler.createNewInstance(p2, p3)
end

function self.getBlockSkin(p4, p5) -- line: 37
    -- upvalues: ReplicatedStorage (copy), RunService (copy)
    local v4 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p5)

    if v4 ~= nil then
        v4 = v4:FindFirstChild("Root")

        if v4 ~= nil then
            v4 = v4:Clone()
        end
    end

    if not v4 then
        return nil
    end

    v4.Name = p4:getBlockType()

    if RunService:IsServer() and RunService:IsRunning() then
        v4.CollisionGroup = "Blocks"
    end

    return v4
end

return {
    BeehiveBlockHandler = self
}
