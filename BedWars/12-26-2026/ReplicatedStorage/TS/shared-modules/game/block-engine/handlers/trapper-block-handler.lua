-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local PrefabBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").PrefabBlockHandler
local getItemSkins = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkins
local getTrapSkinConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-skin-util").getTrapSkinConfig
local isTrapperTrap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util").isTrapperTrap
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "TrapperBlockHandler"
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

function self.createNewInstance(p2, p3, p4) -- line: 25
    -- upvalues: PrefabBlockHandler (copy), getItemSkins (copy)
    local v3 = getItemSkins(p2.blockType)
    local v4 = if p4 ~= nil then p4 elseif v3 == nil then v3 else v3[p3 - 1 + 1]
    local v5 = PrefabBlockHandler.createNewInstance(p2, p3, v4)

    if v3 ~= nil then
        local v6

        for v7, v8 in v3 do
            local _ = v7 - 1

            if v8 == v4 == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        v3 = v6
    end

    v5:SetAttribute("ItemSkin", v3)
    v5.CanCollide = false
    v5.CanQuery = true

    for _, descendant in v5:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
        end
    end

    return v5
end

function self.place(p5, p6, p7, p8) -- line: 64
    -- upvalues: PrefabBlockHandler (copy), getTrapSkinConfig (copy), isTrapperTrap (copy), getPlayerKitSkin (copy)
    local v9 = if p8 == nil then p8 else p8.player
    local v10

    if v9 and isTrapperTrap(p5.blockType) then
        v10 = getTrapSkinConfig(p5.blockType, getPlayerKitSkin(p8.player))

        if v10 ~= nil then
            v10 = v10.model
        end
    end

    local t4 = {}

    if type(p8) == "table" then
        for v11, v12 in p8 do
            t4[v11] = v12
        end
    end

    local v13 = if p8 == nil then p8 else p8.blockSkin

    t4.blockSkin = if v13 ~= nil then v13 elseif v10 == nil then v10 else v10.Name

    local v14 = if p8 == nil then p8 else p8.yRot

    t4.yRot = if v14 == nil then 0 else v14

    return PrefabBlockHandler.place(p5, p6, p7, t4)
end

return {
    TrapperBlockHandler = self
}
