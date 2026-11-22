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

        local v9 = table.create(#t2)

        for v10, v11 in t2 do
            local _ = v10 - 1

            v9[v10] = "enchanted_" .. v11
        end

        local v12 = #v9

        table.move(v9, 1, v12, v7 + 1, t3)

        local v13 = v7 + v12

        local function v14(p9) -- line: 65
            return p9 .. "_enchanted"
        end

        local v15 = table.create(#t2)

        for v16, v17 in t2 do
            local _ = v16 - 1

            v15[v16] = v17 .. "_enchanted"
        end

        local v18 = #v15

        table.move(v15, 1, v18, v13 + 1, t3)

        local v19 = v13 + v18
        local v20 = #t2

        table.move(t2, 1, v20, v19 + 1, t3)

        local v21 = v19 + v20

        t3[v21 + 1] = v4
        t3[v21 + 2] = p4
    end

    local function v22(p10) -- line: 93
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

    local v23

    for v24, v25 in t3 do
        local _ = v24 - 1
        local Assets = ReplicatedStorage:FindFirstChild("Assets")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild("Armor")

            if Assets ~= nil then
                Assets = Assets:FindFirstChild(v25)
            end
        end

        if Assets ~= nil == true then
            v23 = v25
            break
        end

        v23 = nil
    end

    if v23 == nil then
        v23 = p4
    end

    return v23
end

return {
    ArmorItemSkinUtil = t1
}
