-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinMeta, getItemSkins = v1.getItemSkinMeta, v1.getItemSkins
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "block-placement-rotation")
local decodeHorizontalBlockRotation, HORIZONTAL_ROTATION_STEP = v2.decodeHorizontalBlockRotation, v2.HORIZONTAL_ROTATION_STEP
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "CannonBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 31
    -- upvalues: PrefabBlockHandler (copy), ReplicatedStorage (copy), RunService (copy)
    PrefabBlockHandler.constructor(p1, ...)

    p1.getBlockSkin = function(p2) -- line: 33
        -- upvalues: p1 (copy), ReplicatedStorage (copy), RunService (copy)
        local v5 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p2)

        if v5 ~= nil then
            v5 = v5:FindFirstChild("Root")

            if v5 ~= nil then
                v5 = v5:Clone()
            end
        end

        if not v5 then
            return
        end

        v5.Name = p1:getBlockType()

        if RunService:IsServer() and RunService:IsRunning() then
            v5.CollisionGroup = "Blocks"
        end

        return v5
    end
end

function self.createNewInstance(p3, p4, p5) -- line: 51
    -- upvalues: PrefabBlockHandler (copy), getItemSkins (copy), decodeHorizontalBlockRotation (copy)
    local v6

    if p5 ~= nil then
        v6 = p5
    else
        local v7

        if decodeHorizontalBlockRotation(p4) == nil then
            v7 = getItemSkins(p3.blockType)

            if v7 ~= nil then
                v7 = v7[p4 - 1 + 1]
            end
        end

        v6 = v7
    end

    local v8 = if v6 ~= "" and v6 then p3.getBlockSkin(v6) else nil

    return v8 or PrefabBlockHandler.createNewInstance(p3, p4, p5)
end

function self.place(p6, p7, p8, p9) -- line: 73
    -- upvalues: PrefabBlockHandler (copy), decodeHorizontalBlockRotation (copy), HORIZONTAL_ROTATION_STEP (copy)
    local v9 = decodeHorizontalBlockRotation(p8)
    local v10 = if if p9 == nil then p9 else p9.player then p6:getPlayerBlockSkin(p9.player) else nil
    local t4 = {}

    if type(p9) == "table" then
        for v11, v12 in p9 do
            t4[v11] = v12
        end
    end

    t4.blockSkin = if v10 ~= nil then v10 elseif p9 == nil then p9 else p9.blockSkin

    if v9 ~= nil then
        t4.yRot = v9 * HORIZONTAL_ROTATION_STEP
    else
        local rotation

        if p9 ~= nil then
            rotation = p9.rotation

            if rotation ~= nil then
                rotation = rotation.Y
            end
        else
            rotation = p9
        end

        if rotation ~= nil then
            t4.yRot = rotation
        else
            local v13 = if p9 == nil then p9 else p9.yRot

            t4.yRot = if v13 == nil then 0 else v13
        end
    end

    local v14 = PrefabBlockHandler.place(p6, p7, p8, t4)

    v14.CanCollide = false

    for _, descendant in v14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
        end
    end

    return v14
end

function self.getContainedPositions(_, p11) -- line: 133
    -- upvalues: BlockEngine (copy)
    return { (BlockEngine:getBlockPosition(p11.Position)) }
end

function self.getPlayerBlockSkin(p12, p13) -- line: 137
    -- upvalues: getItemSkinMeta (copy), getItemSkins (copy), BedwarsKitSkinMeta (copy), getPlayerKitSkin (copy)
    local v15 = getItemSkins(p12.blockType)

    if not v15 then
        return nil
    end

    local v16 = getPlayerKitSkin(p13)
    local itemSkins = BedwarsKitSkinMeta[v16].itemSkins

    if itemSkins ~= nil then
        local v17

        for v18, v19 in itemSkins do
            local _ = v18 - 1
            local v20 = getItemSkinMeta(v19)
            local v21 = v20.itemType == p12.blockType

            if v21 then
                v21 = table.find(v15, v19) ~= nil

                if v21 then
                    local skinTag = v20.skinTag

                    v21 = string.find(v16, skinTag) ~= nil
                end
            end

            if v21 == true then
                v17 = v19
                break
            end

            v17 = nil
        end

        itemSkins = v17
    end

    return itemSkins
end

return {
    CannonBlockHandler = self
}
