-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function resolveAsset(p1, p2) -- line: 5
    local v1 = p2[p1 .. "@2x"]

    if v1 == nil then
        v1 = p2[p1]
    end

    return v1
end

return {
    GetAsphaltAsset = function(p3, p4) -- GetAsphaltAsset | line: 12
        -- upvalues: images (copy)
        local v2 = if p4 == nil then images else p4
        local v3 = v2[p3 .. "@2x"]

        if v3 == nil then
            v3 = v2[p3]
        end

        if v3 == "" or not v3 then
            error(string.format("No asset by name %s", p3))
        end

        if type(v3) == "string" then
            return v3
        end

        error(string.format("Asset %s is a folder, not an image", p3))
    end,
    GetAsphaltAssetFromPath = function(p5) -- GetAsphaltAssetFromPath | line: 27
        -- upvalues: images (copy)
        local v4 = images

        for _, v5 in p5 do
            if type(v4) ~= "table" then
                return nil
            end

            local v6 = v4[v5 .. "@2x"]

            v4 = if v6 ~= nil then v6 else v4[v5]
        end

        if v4 == "" or not v4 then
            return nil
        end

        if type(v4) == "table" then
        end

        return v4
    end
}
