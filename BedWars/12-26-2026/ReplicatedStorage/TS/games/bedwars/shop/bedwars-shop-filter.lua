-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local t1 = {}

local function getBedwarsShopFilters() -- line: 6
    -- upvalues: RuntimeLib (copy), v1 (copy), BedwarsShopFilter (copy), t1 (copy)
    if #t1 ~= 0 then
        return t1
    end

    local Descendants = script.Parent:FindFirstChild("shop-filters"):GetDescendants()

    local function v2(p1) -- line: 11
        return p1:IsA("ModuleScript")
    end

    local t2 = {}
    local n1 = 0

    for v3, v4 in Descendants do
        local _ = v3 - 1

        if v4:IsA("ModuleScript") == true then
            n1 += 1
            t2[n1] = v4
        end
    end

    local function v5(p2) -- line: 24
        -- upvalues: RuntimeLib (copy), v1 (copy), BedwarsShopFilter (copy), t1 (copy)
        local v6 = require(p2)

        for _, v7 in v1.values(v6) do
            if RuntimeLib.instanceof(v7, BedwarsShopFilter) then
                table.insert(t1, v7)
            end
        end
    end

    for v8, v9 in t2 do
        v5(v9, v8 - 1, t2)
    end

    return t1
end

return {
    getBedwarsShopFilters = getBedwarsShopFilters,
    applyBedwarsShopFilters = function(p3, p4) -- applyBedwarsShopFilters | line: 37
        -- upvalues: getBedwarsShopFilters (copy)
        for v11, v12 in (getBedwarsShopFilters()) do
            local _ = v11 - 1

            p4 = v12:apply(p3, p4)
        end

        return p4
    end
}
