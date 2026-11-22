-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local no_image = images.ui.common.placeholders.no_image
local t1 = {
    DEFAULT_MAP_IMAGE = no_image
}

function t1.getMapDisplayName(p1) -- line: 10
    return table.concat(string.split(string.split(p1, "_")[2], "-"), " ")
end

function t1.getMapType(p2) -- line: 14
    return string.split(p2, "_")[1]
end

function t1.getMapImage(p3) -- line: 18
    -- upvalues: getMapMeta (copy), no_image (copy)
    local v1 = getMapMeta(p3)
    local v2 = string.split(p3, "_")[1]

    if not (if v1 == nil then v1 else v1.mapImage) then
        return no_image
    end

    local v3

    if v2 then
        v3 = v1.mapImage[v2]

        if v3 == nil then
            v3 = no_image
        end
    else
        v3 = no_image
    end

    return v3
end

function t1.getMapCredits(p4) -- line: 44
    -- upvalues: getMapMeta (copy)
    local v4 = getMapMeta(p4)
    local v5 = string.split(p4, "_")[1]

    if v5 then
        if v4 ~= nil then
            v4 = v4.credits

            if v4 ~= nil then
                v4 = v4[v5]
            end
        end

        return v4
    end
end

return {
    MapDataUtil = t1
}
