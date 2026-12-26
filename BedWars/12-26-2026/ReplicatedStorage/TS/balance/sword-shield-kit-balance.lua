-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    SwordsToExclude = {}
}
local t2 = {
    [ItemType.WOOD_SWORD] = ReplicatedStorage.Assets.Misc.WoodShield,
    [ItemType.STONE_SWORD] = ReplicatedStorage.Assets.Misc.StoneShield,
    [ItemType.IRON_SWORD] = ReplicatedStorage.Assets.Misc.IronShield,
    [ItemType.DIAMOND_SWORD] = ReplicatedStorage.Assets.Misc.DiamondShield,
    [ItemType.EMERALD_SWORD] = ReplicatedStorage.Assets.Misc.EmeraldShieldKit
}

t1.ShieldMap = t2
t1.DamageBlocked = {
    [ItemType.WOOD_SWORD] = 10,
    [ItemType.STONE_SWORD] = 15,
    [ItemType.IRON_SWORD] = 20,
    [ItemType.DIAMOND_SWORD] = 30,
    [ItemType.EMERALD_SWORD] = 1e999
}
t1.ShieldSounds = {
    WoodShield = {
        GameSound.WOOD_SHIELD_BREAK,
        GameSound.WOOD_SHIELD_REACTIVE
    },
    StoneShield = {
        GameSound.STONE_SHIELD_BREAK,
        GameSound.STONE_SHIELD_REACTIVE
    },
    IronShield = {
        GameSound.IRON_SHIELD_BREAK,
        GameSound.IRON_SHIELD_REACTIVE
    },
    DiamondShield = {
        GameSound.DIAMOND_SHIELD_BREAK,
        GameSound.DIAMOND_SHIELD_REACTIVE
    },
    EmeraldShield = {
        GameSound.EMERALD_SHIELD_BREAK,
        GameSound.EMERALD_SHIELD_REACTIVE
    }
}
t1.ShieldCooldown = 10

function t1.getEquivalentNormalSwordFromSpecialSword(p1) -- line: 43
    -- upvalues: v1 (copy), getItemMeta (copy), t2 (copy)
    local sword = getItemMeta(p1).sword

    if sword ~= nil then
        sword = sword.damage
    end

    if sword == nil then
        return nil
    end

    local v2 = v1.keys(t2)

    local function v3(p2, p3) -- line: 53
        -- upvalues: getItemMeta (copy)
        local v4 = getItemMeta(p2)
        local v5 = getItemMeta(p3)
        local sword = v4.sword

        if sword ~= nil then
            sword = sword.damage
        end

        if sword == nil then
            sword = 0
        end

        local sword2 = v5.sword

        if sword2 ~= nil then
            sword2 = sword2.damage
        end

        if sword2 == nil then
            sword2 = 0
        end

        return sword2 < sword
    end

    table.sort(v2, v3)

    for _, v6 in v2 do
        local v7 = getItemMeta(v6)

        if v7.sword ~= nil and v7.sword.damage <= sword then
            return v6
        end
    end

    return v2[#v2 - 1 + 1]
end

return {
    SwordShieldKitBalance = t1
}
