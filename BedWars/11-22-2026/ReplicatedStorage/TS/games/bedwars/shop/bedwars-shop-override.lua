-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local t1 = {}

return {
    getBedwarsShopOverrides = function() -- getBedwarsShopOverrides | line: 6
        -- upvalues: RuntimeLib (copy), v1 (copy), BedwarsShopOverride (copy), t1 (copy)
        if #t1 > 0 then
            return t1
        end

        for _, descendant in script.Parent:FindFirstChild("shop-overrides"):GetDescendants() do
            if descendant:IsA("ModuleScript") then
                local v2 = require(descendant)

                for _, v3 in v1.values(v2) do
                    if RuntimeLib.instanceof(v3, BedwarsShopOverride) then
                        table.insert(t1, v3)
                    end
                end
            end
        end

        return t1
    end
}
