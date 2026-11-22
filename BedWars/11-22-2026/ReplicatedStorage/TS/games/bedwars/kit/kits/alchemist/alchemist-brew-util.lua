-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local recipes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "recipe", "recipe-meta").recipes
local t1 = {
    ItemType.SLEEP_SPLASH_POTION,
    ItemType.BIG_SHIELD,
    ItemType.POISON_SPLASH_POTION,
    ItemType.HEAL_SPLASH_POTION
}

local function ingredientCounts(p1) -- line: 6
    local t2 = {}

    for _, v1 in p1 do
        local v2 = t2[v1]

        if v2 == nil then
            v2 = 0
        end

        t2[v1] = v2 + 1
    end

    return t2
end

local function countMapsEqual(p2, p3) -- line: 17
    local n1 = 0

    for _ in p2 do
        n1 += 1
    end

    local n2 = 0

    for _ in p3 do
        n2 += 1
    end

    if n1 ~= n2 then
        return false
    end

    for v3, v4 in p2 do
        if p3[v3] ~= v4 then
            return false
        end
    end

    return true
end

local function getAlchemistFlaskRecipes() -- line: 41
    -- upvalues: recipes (copy), t1 (copy)
    local t3 = {}

    for _, v5 in t1 do
        local v6 = recipes[v5]

        if v6 and #v6.ingredients == 3 then
            table.insert(t3, v6)
        end
    end

    return t3
end

return {
    getAlchemistFlaskRecipes = getAlchemistFlaskRecipes,
    findAlchemistRecipeResult = function(p4) -- findAlchemistRecipeResult | line: 51
        -- upvalues: ingredientCounts (copy), getAlchemistFlaskRecipes (copy)
        if #p4 ~= 3 then
            return nil
        end

        local v7 = ingredientCounts(p4)

        for _, v8 in getAlchemistFlaskRecipes() do
            if v8.result ~= nil then
                local v9 = ingredientCounts(v8.ingredients)
                local n3 = 0

                for _ in v7 do
                    n3 += 1
                end

                local n4 = 0

                for _ in v9 do
                    n4 += 1
                end

                local v10

                if n3 == n4 then
                    local v11 = false

                    for v12, v13 in v7 do
                        if v9[v12] ~= v13 then
                            v10 = false
                            v11 = true
                            break
                        end
                    end

                    if not v11 then
                        v10 = true
                    end
                else
                    v10 = false
                end

                if v10 then
                    return v8.result
                end
            end
        end

        return nil
    end
}
