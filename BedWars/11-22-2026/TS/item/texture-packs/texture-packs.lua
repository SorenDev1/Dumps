-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DEFAULT = "default"
t1.default = "DEFAULT"
self.OG = "og"
t1.og = "OG"

local t4 = {
    [self.DEFAULT] = {
        asphaltAssetPath = "blocks",
        materialVariantsFolderName = "MaterialVariants"
    },
    [self.OG] = {
        asphaltAssetPath = "og_blocks",
        materialVariantsFolderName = "MaterialVariants_OG"
    }
}

return {
    TexturePack = self,
    TexturePackMeta = t4,
    getTexturePackMeta = function(p1) -- line: 23
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}
