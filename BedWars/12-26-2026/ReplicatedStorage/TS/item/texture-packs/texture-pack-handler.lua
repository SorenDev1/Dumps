-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "asphalt-helpers")
local GetAsphaltAsset, GetAsphaltAssetFromPath = v3.GetAsphaltAsset, v3.GetAsphaltAssetFromPath
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local getTexturePackMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "texture-packs", "texture-packs").getTexturePackMeta
local t1 = {
    t = 0,
    d = 1,
    l = 2,
    f = 3,
    r = 4,
    b = 5
}
local t2 = {}

t2.setupTexturePack = function(p1) -- line: 27
    -- upvalues: v1 (copy), v2 (copy), GetAsphaltAsset (copy), GetAsphaltAssetFromPath (copy), items (copy), getTexturePackMeta (copy), t1 (copy)
    local v4 = getTexturePackMeta(p1)

    if v4.blockTextures then
        return nil
    end

    local asphaltAssetPath = getTexturePackMeta(p1).asphaltAssetPath

    for _, v5 in v1.entries(items) do
        local v6 = v5[1]
        local v7 = v5[2]

        if v7.block and v7.block.greedyMesh then
            local v8 = GetAsphaltAssetFromPath({ asphaltAssetPath, v6 })

            if v8 ~= "" and v8 and type(v8) == "table" then
                local t3 = {}
                local n1 = 0
                local v9 = false

                while true do
                    if v9 then
                        n1 += 1
                    else
                        v9 = true
                    end

                    if n1 < 6 then
                        table.insert(t3, "")
                        continue
                    end

                    break
                end

                for _, v10 in v1.keys(v8) do
                    local image = v7.image

                    if image == "" then
                        image = false
                    end

                    if not image and v10 == "icon" then
                        v7.image = GetAsphaltAsset(v10, v8)
                    elseif v10 == "s" then
                        local v11 = GetAsphaltAsset(v10, v8)
                        local n2 = 0
                        local v12 = false

                        while true do
                            if v12 then
                                n2 += 1
                            else
                                v12 = true
                            end

                            if not (n2 < #t3) then
                                break
                            end

                            if t3[n2 + 1] == "" then
                                t3[n2 + 1] = v11
                            end
                        end
                    elseif type(v10) == "string" and string.match(v10, "^[tdlfrb]+$") ~= nil then
                        local v13 = GetAsphaltAsset(v10, v8)

                        for _, v14 in v1.keys(t1) do
                            if v2.includes(v10, v14) then
                                t3[t1[v14] + 1] = v13
                            end
                        end
                    end
                end

                if v4.blockTextures == nil then
                    v4.blockTextures = {}
                end

                v4.blockTextures[v6] = t3
            end
        end
    end

    for _, v15 in v1.entries(items) do
        local v16 = v15[1]
        local v17 = v15[2]

        if v17.block and v17.block.greedyMesh and #v17.block.greedyMesh.textures == 0 then
            warn("[Item Meta]: Missing block texture for: " .. v16)
        end
    end
end

return {
    TexturePackHandler = t2
}
