-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local GumdropLaunchPadFace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "blocks", "gumdrop-launch-pad-face").GumdropLaunchPadFace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinMeta, getItemSkins = v1.getItemSkinMeta, v1.getItemSkins
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local t1 = {
    Color3.fromRGB(255, 180, 243),
    Color3.fromRGB(111, 225, 255),
    Color3.fromRGB(255, 221, 117),
    Color3.fromRGB(195, 156, 255),
    Color3.fromRGB(104, 255, 205)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GumdropBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 34
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4, p5) -- line: 37
    -- upvalues: PrefabBlockHandler (copy), GumdropLaunchPadFace (copy), ItemSkinType (copy), t1 (copy)
    local v4 = if if p5 == nil then p5 else p5.player then p2:getPlayerBlockSkin(p5.player) else nil
    local v5 = if v4 ~= nil then v4 elseif p5 == nil then p5 else p5.blockSkin
    local t5 = {}

    if type(p5) == "table" then
        for v6, v7 in p5 do
            t5[v6] = v7
        end
    end

    t5.blockSkin = v5

    local rotation

    if p5 ~= nil then
        rotation = p5.rotation

        if rotation ~= nil then
            rotation = rotation.Y
        end
    else
        rotation = p5
    end

    t5.yRot = if rotation == nil then 0 else rotation

    local v8 = PrefabBlockHandler.place(p2, p3, p4, t5)

    if v5 == ItemSkinType.GUMDROP_CHROMA then
        local v9 = v8:FindFirstChild("jelly", true)

        if if v9 == nil then v9 else v9:IsA("MeshPart") then
            v9.Color = t1[math.random(0, #t1 - 1) + 1]
        end
    end

    local v10 = GumdropLaunchPadFace.resolve(p3, p4)
    local v11 = GumdropLaunchPadFace.getLaunchDirection(v10)

    if v11 then
        p2:tipOver(v8, Vector3.FromNormalId(v10))
        v8:SetAttribute("Direction", v11)
    end

    v8:SetAttribute("IgnoreTeam", true)
    v8:SetAttribute("NoEnemyShield", true)

    return v8
end

function self.tipOver(_, p7, p8) -- line: 97
    local v12 = CFrame.new(p7.Position)
    local v13 = v12 * CFrame.fromAxisAngle((Vector3.new(0, 1, 0)):Cross(p8), 1.5707963267948966) * v12:Inverse()
    local Parent = p7.Parent
    local Model = Instance.new("Model")

    p7.Parent = Model
    Model.PrimaryPart = p7
    Model:PivotTo(v13 * Model:GetPivot())
    p7.Parent = Parent
    Model:Destroy()
end

function self.getContainedPositions(_, p10) -- line: 113
    -- upvalues: BlockEngine (copy)
    return { BlockEngine:getBlockPosition(p10.Position) }
end

function self.getPlayerBlockSkin(p11, p12) -- line: 116
    -- upvalues: getItemSkinMeta (copy), getItemSkins (copy), BedwarsKitSkinMeta (copy), getPlayerKitSkin (copy)
    local v14 = getItemSkins(p11.blockType)

    if not v14 then
        return nil
    end

    local v15 = getPlayerKitSkin(p12)
    local itemSkins = BedwarsKitSkinMeta[v15].itemSkins

    if itemSkins ~= nil then
        local v16

        for v17, v18 in itemSkins do
            local _ = v17 - 1
            local v19 = getItemSkinMeta(v18)
            local v20 = v19.itemType == p11.blockType

            if v20 then
                v20 = table.find(v14, v18) ~= nil

                if v20 then
                    local skinTag = v19.skinTag

                    v20 = string.find(v15, skinTag) ~= nil
                end
            end

            if v20 == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        itemSkins = v16
    end

    return itemSkins
end

return {
    GumdropBlockHandler = self
}
