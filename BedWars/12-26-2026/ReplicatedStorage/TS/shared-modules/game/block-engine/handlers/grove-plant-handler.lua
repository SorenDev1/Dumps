-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local getItemSkins = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkins
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "GrovePlantHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: PrefabBlockHandler (copy), ReplicatedStorage (copy), RunService (copy)
    PrefabBlockHandler.constructor(p1, ...)

    p1.getBlockSkin = function(p2) -- line: 26
        -- upvalues: p1 (copy), ReplicatedStorage (copy), RunService (copy)
        local v3 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p2)

        if v3 ~= nil then
            v3 = v3:FindFirstChild("Root")

            if v3 ~= nil then
                v3 = v3:Clone()
            end
        end

        if not v3 then
            return
        end

        v3.Name = p1:getBlockType()

        if RunService:IsServer() and RunService:IsRunning() then
            v3.CollisionGroup = "Blocks"
        end

        return v3
    end
end

function self.createNewInstance(p3, p4) -- line: 44
    -- upvalues: PrefabBlockHandler (copy), getItemSkins (copy)
    local v4 = getItemSkins(p3.blockType)

    if v4 ~= nil then
        v4 = v4[p4 - 1 + 1]
    end

    return (if v4 then p3.getBlockSkin(v4) else nil) or PrefabBlockHandler.createNewInstance(p3, p4)
end

function self.place(p5, p6, p7) -- line: 56
    -- upvalues: PrefabBlockHandler (copy)
    local v5 = PrefabBlockHandler.place(p5, p6, p7)

    v5.CanCollide = false

    for _, descendant in v5:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
        end
    end

    return v5
end

function self.getContainedPositions(_, p9) -- line: 66
    -- upvalues: BlockEngine (copy)
    return { (BlockEngine:getBlockPosition(p9.Position)) }
end

return {
    GrovePlantHandler = self
}
