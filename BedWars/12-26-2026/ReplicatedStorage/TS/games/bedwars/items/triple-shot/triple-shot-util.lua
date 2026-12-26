-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local t1 = {}

function t1.isTripleShot(p1, p2) -- line: 10
    -- upvalues: getItemMeta (copy), ItemType (copy), isUsingKit (copy), BedwarsKit (copy)
    local projectileSource = getItemMeta(p1).projectileSource

    if projectileSource ~= nil then
        projectileSource = projectileSource.multiShot
    end

    local v1 = projectileSource == true
    local v2 = false
    local v3 = false
    local v4 = false
    local v5 = false
    local v6

    if v1 then
        v6 = v1
        v5 = true
    else
        v2 = true
    end

    if v2 then
        if p1 == ItemType.WOOD_BOW then
            v4 = true
        else
            v3 = true
        end
    end

    v2 = false

    if v3 then
        if p1 == ItemType.WOOD_CROSSBOW then
            v4 = true
        else
            v2 = true
        end
    end

    v3 = false

    if v2 then
        if p1 == ItemType.HEADHUNTER then
            v4 = true
        else
            v3 = true
        end
    end

    v2 = false

    if v3 then
        if p1 == ItemType.FLOWER_BOW then
            v4 = true
        else
            v2 = true
        end
    end

    v3 = false

    if v2 then
        if p1 == ItemType.FLOWER_CROSSBOW then
            v4 = true
        else
            v3 = true
        end
    end

    v2 = false

    if v3 then
        if p1 == ItemType.FLOWER_HEADHUNTER then
            v4 = true
        else
            v2 = true
        end
    end

    v3 = false

    if v2 then
        if p1 == ItemType.TACTICAL_CROSSBOW then
            v4 = true
        else
            v3 = true
        end
    end

    v2 = false

    local v7

    if v3 then
        if p1 == ItemType.TACTICAL_HEADHUNTER then
            v4 = true
        else
            v7 = false
            v5 = false
        end
    end

    v3 = false

    if v4 then
        local v8 = isUsingKit(p2, BedwarsKit.TRIPLE_SHOT)

        if v8 then
            v7 = v8
            v5 = false
        else
            v3 = true
        end
    end

    v4 = false

    if v3 then
        if p2:GetAttribute("EnableTripleShot") == true then
            v2 = true
        else
            v4 = true
        end
    end

    if v4 then
        v7 = false
        v5 = false
    end

    if v2 then
        v7 = true
        v5 = false
    end

    if not v5 then
        v6 = v7
    end

    return v6
end

return {
    TripleShotUtil = t1
}
