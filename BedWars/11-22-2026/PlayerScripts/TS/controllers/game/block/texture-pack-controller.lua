-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local SetupItemMetaBlockTextures = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta-block-textures").SetupItemMetaBlockTextures
local TexturePackHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "texture-packs", "texture-pack-handler").TexturePackHandler
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "texture-packs", "texture-packs")
local getTexturePackMeta, TexturePack = v1.getTexturePackMeta, v1.TexturePack
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedwarsGreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "bedwars-greedy-block-handler").BedwarsGreedyBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "TexturePackController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy), TexturePack (copy)
    KnitController.constructor(p1)
    p1.Name = "TexturePackController"
    p1.texturePack = TexturePack.DEFAULT
    p1.hasTexturePackOverride = false
    p1.blockTextureConnections = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: WatchCollectionTag (copy), CollectionService (copy), KnitController (copy), items (copy), SetupItemMetaBlockTextures (copy), TexturePackHandler (copy), getTexturePackMeta (copy), default (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("block", function(p3) -- line: 39
        -- upvalues: p2 (copy)
        if p2.hasTexturePackOverride then
            p2:refreshBlockTextures(p3)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("block"):Connect(function(p4) -- line: 44
        -- upvalues: p2 (copy)
        local v4 = p2.blockTextureConnections[p4]

        if v4 ~= nil then
            v4:Disconnect()
        end

        p2.blockTextureConnections[p4] = nil
    end)
    default.Client:Get("SetPlayerTexturePack"):Connect(function(p5) -- line: 55
        -- upvalues: p2 (copy), items (copy), SetupItemMetaBlockTextures (copy), TexturePackHandler (copy), getTexturePackMeta (copy)
        local v5 = getTexturePackMeta(p5)

        TexturePackHandler.setupTexturePack(p5)
        SetupItemMetaBlockTextures(items, v5.asphaltAssetPath)
        p2.texturePack = p5
        p2.hasTexturePackOverride = true
        p2:refreshMapTextures()
    end)
end

function self.refreshMapTextures(p6) -- line: 64
    -- upvalues: CollectionService (copy)
    for _, v6 in CollectionService:GetTagged("block") do
        p6:refreshBlockTextures(v6)
    end
end

function self.refreshBlockTextures(p7, p8) -- line: 69
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), BedwarsGreedyBlockHandler (copy)
    if not p8:IsA("BasePart") then
        return nil
    end

    local v7 = BlockEngine:getHandlerRegistry():getHandler(p8.Name)

    if RuntimeLib.instanceof(v7, BedwarsGreedyBlockHandler) then
        if p7.blockTextureConnections[p8] == nil then
            p7.blockTextureConnections[p8] = p8.DescendantAdded:Connect(function(p9) -- line: 80
                -- upvalues: p8 (copy), v7 (copy)
                if p9:IsA("BasePart") then
                    v7:refreshTextures(p8)
                elseif p9:IsA("Texture") then
                    v7:refreshTextures(p8)
                elseif p9:IsA("ImageLabel") then
                    v7:refreshTextures(p8)
                end
            end)
        end

        v7:refreshTextures(p8)
    end
end

function self.getTexturePack(p10) -- line: 90
    return p10.texturePack
end

KnitClient.CreateController(self.new())

return nil
