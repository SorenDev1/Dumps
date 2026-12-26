-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local t1 = {}

local function getEnchantedArmorFolderName(p1, p2) -- line: 9
    -- upvalues: ArmorSlot (copy)
    local diamond = string.find(p1, "diamond")

    if diamond ~= 0 and diamond == diamond and diamond then
        if p2 == ArmorSlot.BOOTS then
            return "enchanted_diamond_boots"
        end

        if p2 == ArmorSlot.HELMET then
            return "enchanted_diamond_helmet"
        end

        return "enchanted_diamond_chestplate"
    end

    local emerald = string.find(p1, "emerald")

    if emerald == 0 or emerald ~= emerald or not emerald then
        return nil
    end

    if p2 == ArmorSlot.BOOTS then
        return "enchanted_emerald_boots"
    end

    if p2 == ArmorSlot.HELMET then
        return "enchanted_emerald_helmet"
    end

    return "enchanted_emerald_chestplate"
end

local function getArmorFolder(p3) -- line: 20
    -- upvalues: ReplicatedStorage (copy)
    local Assets = ReplicatedStorage:FindFirstChild("Assets")

    if Assets ~= nil then
        Assets = Assets:FindFirstChild("Armor")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild(p3)
        end
    end

    return Assets
end

function t1.getArmorFolderName(p4, p5, p6, p7) -- line: 30
    -- upvalues: ReplicatedStorage (copy), getItemSkinMeta (copy), getEnchantedArmorFolderName (copy)
    local v1 = p7 ~= nil and p7
    local t2 = {}

    if p5 ~= nil and p5 ~= "" then
        local v2 = getItemSkinMeta(p5)

        if (if v2 == nil then v2 else v2.itemType) == p4 then
            table.insert(t2, p5)
            table.insert(t2, p4 .. "_" .. v2.skinTag)
        end
    end

    local v4 = if v1 then getEnchantedArmorFolderName(p4, p6) else nil
    local t3 = {}

    if v4 == "" or not v4 then
        local v5 = #t3
        local v6 = #t2

        table.move(t2, 1, v6, v5 + 1, t3)
        t3[v5 + v6 + 1] = p4
    else
        local v7 = #t3

        local function v8(p8) -- line: 53
            return "enchanted_" .. p8
        end

        local v10 = table.create(#t2)

        for v11, v12 in t2 do
            local _ = v11 - 1

            v10[v11] = "enchanted_" .. v12
        end

        local v13 = #v10

        table.move(v10, 1, v13, v7 + 1, t3)

        local v14 = v7 + v13

        local function v15(p9) -- line: 65
            return p9 .. "_enchanted"
        end

        local v17 = table.create(#t2)

        for v18, v19 in t2 do
            local _ = v18 - 1

            v17[v18] = v19 .. "_enchanted"
        end

        local v20 = #v17

        table.move(v17, 1, v20, v14 + 1, t3)

        local v21 = v14 + v20
        local v22 = #t2

        table.move(t2, 1, v22, v21 + 1, t3)

        local v23 = v21 + v22

        t3[v23 + 1] = v4
        t3[v23 + 2] = p4
    end

    local function v24(p10) -- line: 93
        -- upvalues: ReplicatedStorage (copy)
        local Assets = ReplicatedStorage:FindFirstChild("Assets")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild("Armor")

            if Assets ~= nil then
                Assets = Assets:FindFirstChild(p10)
            end
        end

        return Assets ~= nil
    end

    local v25

    for v26, v27 in t3 do
        local _ = v26 - 1
        local Assets = ReplicatedStorage:FindFirstChild("Assets")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild("Armor")

            if Assets ~= nil then
                Assets = Assets:FindFirstChild(v27)
            end
        end

        if Assets ~= nil == true then
            v25 = v27
            break
        end

        v25 = nil
    end

    if v25 == nil then
        v25 = p4
    end

    return v25
end

return {
    ArmorItemSkinUtil = t1
}
