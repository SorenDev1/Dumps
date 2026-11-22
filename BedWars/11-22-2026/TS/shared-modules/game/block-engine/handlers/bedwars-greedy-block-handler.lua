-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").GreedyBlockHandler
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, RandomUtil = out.ColorUtil, out.RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MaterialService, RunService, ServerStorage = services.MaterialService, services.RunService, services.ServerStorage
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local getTexturePackMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "texture-packs", "texture-packs").getTexturePackMeta
local t1 = {
    Enum.NormalId.Top,
    Enum.NormalId.Bottom,
    Enum.NormalId.Left,
    Enum.NormalId.Front,
    Enum.NormalId.Right,
    Enum.NormalId.Back
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BedwarsGreedyBlockHandler"
    end,
    __index = GreedyBlockHandler
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 34
    -- upvalues: GreedyBlockHandler (copy)
    GreedyBlockHandler.constructor(p1, ...)
end

function self.setFaceVisible(p2, p3, p4, p5) -- line: 37
    -- upvalues: GreedyBlockHandler (copy)
    local greedyMesh = p2.blockMeta.greedyMesh

    if greedyMesh ~= nil then
        greedyMesh = greedyMesh.material
    end

    local v3 = greedyMesh == nil

    if v3 then
        local greedyMesh = p2.blockMeta.greedyMesh

        if greedyMesh ~= nil then
            greedyMesh = greedyMesh.emissiveTextureBrightness
        end

        v3 = greedyMesh == nil
    end

    if v3 then
        GreedyBlockHandler.setFaceVisible(p2, p3, p4, p5)

        return nil
    end

    if p5 then
        if p3:FindFirstChild(p4.Name) then
            return nil
        end

        local v4 = p2:createMaterialTextureFace(p4)

        if v4 then
            v4.Parent = p3
        end
    else
        local v5 = p3:FindFirstChild(p4.Name)

        if v5 ~= nil then
            v5:Destroy()
        end
    end
end

function self.createNewInstance(p6, p7) -- line: 69
    -- upvalues: ColorUtil (copy), RandomUtil (copy), KnitClient (copy), KnitServer (copy), make (copy), RunService (copy), BLOCK_SIZE (copy), ItemType (copy), getTexturePackMeta (copy)
    local t5 = {
        Name = p6:getBlockType(),
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Material = p6.blockMeta.greedyMesh.material or Enum.Material.Fabric
    }
    local greedyMesh = p6.blockMeta.greedyMesh

    if greedyMesh ~= nil then
        greedyMesh = greedyMesh.materialColor

        if greedyMesh ~= nil then
            greedyMesh = #greedyMesh
        end
    end

    if greedyMesh == nil then
        greedyMesh = false
    end

    t5.Color = if greedyMesh ~= 0 and greedyMesh == greedyMesh and greedyMesh then RandomUtil.fromList(unpack(p6.blockMeta.greedyMesh.materialColor)) else ColorUtil.WHITE
    t5.CanCollide = true
    t5.Anchored = true

    local v6 = make("Part", t5)

    if p6.blockMeta.greedyMesh.material == nil and p6.blockMeta.greedyMesh.emissiveTextureBrightness == nil then
        local blockTextures = getTexturePackMeta(if RunService:IsClient() then KnitClient.Controllers.TexturePackController:getTexturePack() else KnitServer.Services.TexturePackService:getServerTexturePack()).blockTextures

        if blockTextures ~= nil then
            blockTextures = blockTextures[p6.blockType]
        end

        if blockTextures == nil then
            blockTextures = p6.blockMeta.greedyMesh.textures
        end

        local v8 = true

        for v9, v10 in blockTextures do
            local v11 = v9 - 1

            if v11 ~= #blockTextures - 1 and v10 ~= blockTextures[v11 + 1 + 1] then
                v8 = false
            end
        end

        local v12, v13

        if v8 then
            v12 = blockTextures[1]

            local v14 = p6:getMaterialVariant(v12)

            if v14 then
                if p6.blockType == ItemType.SNOW then
                    v6.Material = v14.BaseMaterial
                end

                v13 = true
                v6.MaterialVariant = v12
            else
                v13 = false
            end
        else
            v13 = false
        end

        if not v13 then
            v6.Transparency = 1
            v6:SetAttribute("BlockCamera", true)

            for _, v15 in Enum.NormalId:GetEnumItems() do
                local v16 = p6:createFace(v6, p7, v15)

                if v16 then
                    v16.Parent = v6
                end
            end
        end

        return v6
    end

    for _, v17 in Enum.NormalId:GetEnumItems() do
        local v18 = p6:createMaterialTextureFace(v17)

        if v18 then
            v18.Parent = v6
        end
    end

    return v6
end

function self.refreshTextures(p8, p9) -- line: 151
    if p9.MaterialVariant ~= "" then
        local v19 = p8:getTextureId(Enum.NormalId.Top)

        if v19 ~= "" and v19 then
            p9.MaterialVariant = v19
        end
    end

    for _, v20 in Enum.NormalId:GetEnumItems() do
        local v21 = p8:getTextureId(v20)
        local v22 = p9:FindFirstChild(v20.Name)

        if v21 ~= "" and v21 and v22 then
            if v22:IsA("Texture") then
                v22.Texture = v21
            else
                local BasePart = v22:IsA("BasePart")

                if BasePart then
                    local greedyMesh = p8.blockMeta.greedyMesh

                    if greedyMesh ~= nil then
                        greedyMesh = greedyMesh.emissiveTextureBrightness
                    end

                    BasePart = greedyMesh == nil
                end

                if BasePart then
                    v22.MaterialVariant = v21
                else
                    for _, descendant in v22:GetDescendants() do
                        if descendant:IsA("ImageLabel") then
                            descendant.Image = v21
                        end
                    end
                end
            end
        end
    end
end

function self.createMaterialTextureFace(p10, p11) -- line: 187
    -- upvalues: make (copy), BLOCK_SIZE (copy)
    local v23 = p10:getTextureId(p11)
    local greedyMesh, v24

    if v23 == "" then
        v24 = true
    elseif v23 then
        greedyMesh = p10.blockMeta.greedyMesh

        if greedyMesh ~= nil then
            greedyMesh = greedyMesh.emissiveTextureBrightness
        end

        v24 = false
    else
        v24 = true
    end

    if v24 then
        return nil
    end

    if greedyMesh == nil then
        return make("Texture", {
            Name = p11.Name,
            Face = p11,
            StudsPerTileU = BLOCK_SIZE,
            StudsPerTileV = BLOCK_SIZE,
            Texture = v23
        })
    end

    return p10:createEmissiveTextureFace(p11, v23, greedyMesh)
end

function self.getMaterialVariant(_, p13) -- line: 208
    -- upvalues: KnitServer (copy), MaterialService (copy), RunService (copy), ServerStorage (copy), getTexturePackMeta (copy)
    local v25 = MaterialService:FindFirstChild(p13)
    local materialVariantsFolderName
    local v26 = v25

    if v25 then
    elseif RunService:IsServer() then
        local v27 = KnitServer.Services.TexturePackService:getServerTexturePack()

        if v27 then
            materialVariantsFolderName = getTexturePackMeta(v27).materialVariantsFolderName

            if materialVariantsFolderName == nil then
                materialVariantsFolderName = "MaterialVariants"
            end
        else
            materialVariantsFolderName = "MaterialVariants"
        end

        local Assets = ServerStorage:FindFirstChild("Assets")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild(materialVariantsFolderName)

            if Assets ~= nil then
                Assets = Assets:FindFirstChild(p13)
            end
        end

        if Assets == nil then
            local Assets2 = ServerStorage:FindFirstChild("Assets")

            if Assets2 ~= nil then
                Assets2 = Assets2:FindFirstChild("MaterialVariants")

                if Assets2 ~= nil then
                    Assets2 = Assets2:FindFirstChild(p13)
                end
            end

            Assets = Assets2
        end

        v26 = Assets

        if Assets then
            Assets.Parent = MaterialService
        end
    end

    return v26
end

function self.getTextureId(p14, p15) -- line: 248
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), getTexturePackMeta (copy), t1 (copy)
    local v28 = if RunService:IsClient() then KnitClient.Controllers.TexturePackController:getTexturePack() else KnitServer.Services.TexturePackService:getServerTexturePack()
    local v29

    if v28 then
        local blockTextures = getTexturePackMeta(v28).blockTextures

        if blockTextures ~= nil then
            blockTextures = blockTextures[p14.blockType]
        end

        if blockTextures ~= nil then
            v29 = blockTextures
        else
            local greedyMesh = p14.blockMeta.greedyMesh

            if greedyMesh ~= nil then
                greedyMesh = greedyMesh.textures
            end

            v29 = greedyMesh
        end
    else
        v29 = p14.blockMeta.greedyMesh

        if v29 ~= nil then
            v29 = v29.textures
        end
    end

    if not v29 then
        return nil
    end

    if #v29 > 1 then
        return v29[(table.find(t1, p15) or 0) - 1 + 1]
    end

    return v29[1]
end

return {
    BedwarsGreedyBlockHandler = self
}
