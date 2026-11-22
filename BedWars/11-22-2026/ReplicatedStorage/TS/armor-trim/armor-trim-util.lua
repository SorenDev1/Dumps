-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ArmorTrimEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-meta").ArmorTrimEffectMeta
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRankMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type")
local ArmorTrimPackType, ArmorTrimType = v2.ArmorTrimPackType, v2.ArmorTrimType
local armorTrimUnlockDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-unlock-definition").armorTrimUnlockDefinition
local t1 = {
    BLACK_LISTED_ARMOR_TRIM_KITS = {
        BedwarsKit.BIGMAN,
        BedwarsKit.TINKER,
        BedwarsKit.VOID_KNIGHT,
        BedwarsKit.RANDOM,
        BedwarsKit.SKELETON
    }
}

function t1.createArmorTrims(p1, p2, p3) -- line: 19
    -- upvalues: ReplicatedStorage (copy), ArmorTrimEffectRankMeta (copy)
    local t2 = {}
    local v3 = ReplicatedStorage:WaitForChild("Assets", 5)

    if v3 ~= nil then
        v3 = v3:WaitForChild("ArmorTrims", 5)

        if v3 ~= nil then
            v3 = v3:WaitForChild(p1, 5)
        end
    end

    if not v3 then
        return {}
    end

    local Descendants = v3:GetDescendants()

    local function v4(p4) -- line: 33
        return p4:IsA("Accessory")
    end

    local t3 = {}
    local n1 = 0

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("Accessory") == true then
            n1 += 1
            t3[n1] = v6
        end
    end

    local function v7(p5) -- line: 46
        -- upvalues: p2 (copy), p3 (copy), t2 (copy), ArmorTrimEffectRankMeta (copy)
        local clone = p5:Clone()
        local v8 = ArmorTrimEffectRankMeta[p3]

        for v9, descendant in (clone:GetDescendants()) do
            local _ = v9 - 1

            if descendant:IsA("BasePart") then
                descendant.Color = p2
                descendant.Transparency = 0
                descendant.Material = v8.material
            end
        end

        table.insert(t2, clone)
    end

    for v10, v11 in t3 do
        v7(v11, v10 - 1, t3)
    end

    return t2
end

local getUnlockableArmorTrims

function t1.getArmorTrimRate(p6, p7, p8) -- line: 70
    -- upvalues: armorTrimUnlockDefinition (copy), getUnlockableArmorTrims (ref)
    local v12 = getUnlockableArmorTrims(p7 or {}, p8)

    local function v13(p9, p10) -- line: 72
        -- upvalues: armorTrimUnlockDefinition (copy)
        local v14 = armorTrimUnlockDefinition[p10]

        if v14 ~= nil then
            v14 = v14.unlockWeight
        end

        if v14 == nil then
            v14 = 1
        end

        return p9 + v14
    end

    local n2 = 0

    for i = 1, #v12 do
        local v16 = v12[i]
        local _ = i - 1
        local v17 = armorTrimUnlockDefinition[v16]

        if v17 ~= nil then
            v17 = v17.unlockWeight
        end

        if v17 == nil then
            v17 = 1
        end

        n2 += v17
    end

    local v18 = armorTrimUnlockDefinition[p6]

    if v18 ~= nil then
        v18 = v18.unlockWeight
    end

    if v18 == nil then
        v18 = 1
    end

    if table.find(v12, p6) == nil or n2 == 0 then
        return 0
    end

    return (math.floor(v18 / n2 * 100))
end

function getUnlockableArmorTrims(p11, p12) -- line: 109
    -- upvalues: v1 (copy), ArmorTrimMeta (copy), ArmorTrimPackType (copy), ArmorTrimType (copy), armorTrimUnlockDefinition (copy)
    local v20 = v1.values(ArmorTrimType)

    local function v21(p13) -- line: 111
        -- upvalues: p11 (copy)
        local v22 = false

        for v23, v24 in p11 do
            local _ = v23 - 1

            if v24.trim == p13 then
                v22 = true
                break
            end
        end

        return not v22
    end

    local t4 = {}
    local n3 = 0

    for v25, v26 in v20 do
        if v21(v26, v25 - 1, v20) == true then
            n3 += 1
            t4[n3] = v26
        end
    end

    local t5 = {}
    local n4 = 0

    for v27, v28 in t4 do
        local _ = v27 - 1
        local v29 = armorTrimUnlockDefinition[v28]
        local v30 = false

        if v29 then
            local v31 = v29.requiredUnlockCount <= #p11
            local v32 = not v29.limited or v29.limited.endTime > os.time()
            local v33 = p12 == ArmorTrimPackType.ALL_RANDOM or ArmorTrimMeta[v28].packType == p12

            v30 = v31 and v32 and v33
        end

        if v30 == true then
            n4 += 1
            t5[n4] = v28
        end
    end

    return t5
end

t1.getUnlockableArmorTrims = getUnlockableArmorTrims

local function getSelectableArmorTrimEffectTypes(p14) -- line: 161
    -- upvalues: ArmorTrimEffectType (copy), ArmorTrimMeta (copy)
    local effects = ArmorTrimMeta[p14].effects

    if effects ~= nil then
        effects = effects.definition
    end

    if not effects then
        return { ArmorTrimEffectType.DEFAULT }
    end

    local condition = effects.condition

    if condition == "None" then
        return { effects.effectType }
    end

    if condition == "Select" then
        local t6 = {}
        local v34 = #t6
        local effectType = effects.effectType

        table.move(effectType, 1, #effectType, v34 + 1, t6)

        return t6
    end

    if condition ~= "TrimColor" then
        return
    end

    local t7 = {}
    local t8 = {}

    for _, v35 in effects.selectablePreviewTrimColors do
        local v36 = effects.effectType(v35)

        if t8[v36] == nil then
            t8[v36] = true
            table.insert(t7, v36)
        end
    end

    return t7
end

t1.getSelectableArmorTrimEffectTypes = getSelectableArmorTrimEffectTypes

local function getArmorTrimEffectUnlockPool(p15) -- line: 197
    -- upvalues: ArmorTrimEffectMeta (copy), getSelectableArmorTrimEffectTypes (copy)
    local v37 = getSelectableArmorTrimEffectTypes(p15)

    local function v38(p16) -- line: 199
        -- upvalues: ArmorTrimEffectMeta (copy)
        return ArmorTrimEffectMeta[p16].unlockable == true
    end

    local t9 = {}
    local n5 = 0

    for v39, v40 in v37 do
        local _ = v39 - 1

        if ArmorTrimEffectMeta[v40].unlockable == true == true then
            n5 += 1
            t9[n5] = v40
        end
    end

    return t9
end

t1.getArmorTrimEffectUnlockPool = getArmorTrimEffectUnlockPool

function t1.isArmorTrimEffectGrantableForTrim(p17, p18) -- line: 215
    -- upvalues: ArmorTrimEffectType (copy), getArmorTrimEffectUnlockPool (copy)
    if p18 == ArmorTrimEffectType.DEFAULT then
        return false
    end

    local v41 = getArmorTrimEffectUnlockPool(p17)

    return table.find(v41, p18) ~= nil
end

local function isArmorTrimEffectUnlockedForTrim(p19, p20, p21) -- line: 224
    local v42

    if p19 ~= nil then
        v42 = p19[p20]

        if v42 ~= nil then
            v42 = table.find(v42, p21) ~= nil
        end
    else
        v42 = p19
    end

    if v42 == nil then
        v42 = false
    end

    if v42 then
        return v42
    end

    local allTrims

    if p19 ~= nil then
        allTrims = p19.allTrims

        if allTrims ~= nil then
            allTrims = table.find(allTrims, p21) ~= nil
        end
    else
        allTrims = p19
    end

    return allTrims ~= nil and allTrims
end

t1.isArmorTrimEffectUnlockedForTrim = isArmorTrimEffectUnlockedForTrim

function t1.canPlayerUseArmorTrimEffectOnTrim(p22, p23, p24) -- line: 256
    -- upvalues: ArmorTrimEffectMeta (copy), ArmorTrimEffectType (copy), getSelectableArmorTrimEffectTypes (copy), isArmorTrimEffectUnlockedForTrim (copy)
    if p23 == nil or p23 == ArmorTrimEffectType.DEFAULT then
        return true
    end

    if not p22 then
        return false
    end

    local v43 = getSelectableArmorTrimEffectTypes(p22.trim)

    if table.find(v43, p23) == nil then
        return false
    end

    if not ArmorTrimEffectMeta[p23].unlockable then
        return true
    end

    local effects = p22.effects

    if effects ~= nil then
        effects = table.find(effects, p23) ~= nil
    end

    if effects == nil then
        effects = false
    end

    return effects or isArmorTrimEffectUnlockedForTrim(p24, p22.trim, p23)
end

return {
    ArmorTrimUtil = t1
}
