-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsBPKits = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsBPKits
local t1 = {}
local t3 = {
    20
}
local t2 = {
    FreeKitLevelReq = t3
}
local t4 = {
    {
        playerLevelRequirement = 0,
        kitType = BedwarsKit.METAL_DETECTOR
    },
    {
        playerLevelRequirement = 0,
        kitType = BedwarsKit.STAR_COLLECTOR
    },
    {
        playerLevelRequirement = 0,
        kitType = BedwarsKit.SPIRIT_ASSASSIN
    },
    {
        playerLevelRequirement = t3[1],
        kitType = BedwarsKit.AERY
    }
}

t2.FreeKits = t4

function t2.kitAvailableThisWeek(p1, p2) -- line: 33
    -- upvalues: t4 (copy)
    local v1

    for v2, v3 in t4 do
        local _ = v2 - 1

        if (v3.kitType == p1 and v3.playerLevelRequirement <= p2) == true then
            v1 = v3
            break
        end

        v1 = nil
    end

    return v1 ~= nil
end

function t2.getFreeKitLevelReq(p3) -- line: 53
    -- upvalues: t4 (copy)
    local v4

    for v5, v6 in t4 do
        local _ = v5 - 1

        if v6.kitType == p3 == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    if v4 ~= nil then
        v4 = v4.playerLevelRequirement
    end

    return v4
end

function t2.getFreeKitSlotsUnlocked(p4) -- line: 77
    -- upvalues: t4 (copy)
    local t5 = {}
    local n1 = 0

    for v7, v8 in t4 do
        local _ = v7 - 1

        if v8.playerLevelRequirement <= p4 == true then
            n1 += 1
            t5[n1] = v8
        end
    end

    return #t5
end

function t2.getTotalFreeKitSlots() -- line: 98
    -- upvalues: t4 (copy)
    return #t4
end

t1.FreeKitRotation = t2

local t6 = {
    BedwarsKit.REGENT
}
local v9 = #t6
local season8 = BedwarsBPKits.season8
local v10 = #season8

table.move(season8, 1, v10, v9 + 1, t6)

local v11 = v9 + v10
local season7 = BedwarsBPKits.season7
local v12 = #season7

table.move(season7, 1, v12, v11 + 1, t6)

local v13 = v11 + v12
local season6 = BedwarsBPKits.season6
local v14 = #season6

table.move(season6, 1, v14, v13 + 1, t6)

local v15 = v13 + v14
local season5 = BedwarsBPKits.season5
local v16 = #season5

table.move(season5, 1, v16, v15 + 1, t6)

local v17 = v15 + v16
local season4 = BedwarsBPKits.season4
local v18 = #season4

table.move(season4, 1, v18, v17 + 1, t6)

local v19 = v17 + v18
local season3 = BedwarsBPKits.season3
local v20 = #season3

table.move(season3, 1, v20, v19 + 1, t6)

local v21 = v19 + v20
local season2 = BedwarsBPKits.season2
local v22 = #season2

table.move(season2, 1, v22, v21 + 1, t6)

local v23 = v21 + v22
local season1 = BedwarsBPKits.season1
local v24 = #season1

table.move(season1, 1, v24, v23 + 1, t6)

local v25 = v23 + v24

t6[v25 + 1] = BedwarsKit.EMBER
t6[v25 + 2] = BedwarsKit.LUMEN
t6[v25 + 3] = BedwarsKit.CYBER
t6[v25 + 4] = BedwarsKit.MINER
t6[v25 + 5] = BedwarsKit.DASHER
t6[v25 + 6] = BedwarsKit.ICE_QUEEN
t6[v25 + 7] = BedwarsKit.TRIPLE_SHOT
t6[v25 + 8] = BedwarsKit.AXOLOTL
t6[v25 + 9] = BedwarsKit.BARBARIAN
t6[v25 + 10] = BedwarsKit.ANGEL
t6[v25 + 11] = BedwarsKit.VULCAN
t6[v25 + 12] = BedwarsKit.WIZARD
t6[v25 + 13] = BedwarsKit.GRIM_REAPER
t6[v25 + 14] = BedwarsKit.COWGIRL
t6[v25 + 15] = BedwarsKit.BIGMAN
t6[v25 + 16] = BedwarsKit.DAVEY
t6[v25 + 17] = BedwarsKit.FARMER_CLETUS
t6[v25 + 18] = BedwarsKit.MELODY
t6[v25 + 19] = BedwarsKit.ARCHER
t6[v25 + 20] = BedwarsKit.SHIELDER
t6[v25 + 21] = BedwarsKit.BAKER
t6[v25 + 22] = BedwarsKit.BUILDER
t6[v25 + 23] = BedwarsKit.SPIRIT_ASSASSIN
t6[v25 + 24] = BedwarsKit.NECROMANCER
t6[v25 + 25] = BedwarsKit.HANNAH
t6[v25 + 26] = BedwarsKit.DISRUPTOR
t6[v25 + 27] = BedwarsKit.FROSTY_HAMMER
t6[v25 + 28] = BedwarsKit.SEAHORSE
t6[v25 + 29] = BedwarsKit.OWL
t6[v25 + 30] = BedwarsKit.LYLA
t6[v25 + 31] = BedwarsKit.TALIYAH
t6[v25 + 32] = BedwarsKit.MIMIC
t6[v25 + 33] = BedwarsKit.WARLOCK
t6[v25 + 34] = BedwarsKit.STEAM_ENGINEER
t6[v25 + 35] = BedwarsKit.SLIME_TAMER
t6[v25 + 36] = BedwarsKit.BLOCK_KICKER
t6[v25 + 37] = BedwarsKit.NINJA
t6[v25 + 38] = BedwarsKit.ELK_MASTER
t6[v25 + 39] = BedwarsKit.DRAGON_SWORD
t6[v25 + 40] = BedwarsKit.FALCONER
t6[v25 + 41] = BedwarsKit.NYOKA
t6[v25 + 42] = BedwarsKit.STYX
t6[v25 + 43] = BedwarsKit.TINKER
t6[v25 + 44] = BedwarsKit.AGNI
t6[v25 + 45] = BedwarsKit.HARPOON
t6[v25 + 46] = BedwarsKit.JELLYFISH
t6[v25 + 47] = BedwarsKit.OASIS
t6[v25 + 48] = BedwarsKit.SUMMONER
t6[v25 + 49] = BedwarsKit.BLACK_MARKET_TRADER
t6[v25 + 50] = BedwarsKit.NAZAR
t6[v25 + 51] = BedwarsKit.REBELLION_LEADER
t6[v25 + 52] = BedwarsKit.SORCERER
t6[v25 + 53] = BedwarsKit.SPIDER_QUEEN
t6[v25 + 54] = BedwarsKit.CAT
t6[v25 + 55] = BedwarsKit.VOID_HUNTER
t6[v25 + 56] = BedwarsKit.SPIRIT_SUMMONER
t6[v25 + 57] = BedwarsKit.VOID_KNIGHT
t6[v25 + 58] = BedwarsKit.SPIRIT_GARDENER
t6[v25 + 59] = BedwarsKit.GLACIAL_SKATER
t6[v25 + 60] = BedwarsKit.VOID_WALKER
t6[v25 + 61] = BedwarsKit.SWORD_SHIELD
t6[v25 + 62] = BedwarsKit.AIRBENDER
t6[v25 + 63] = BedwarsKit.CACTUS
t6[v25 + 64] = BedwarsKit.BERSERKER
t6[v25 + 65] = BedwarsKit.SCARAB
t6[v25 + 66] = BedwarsKit.DEFENDER
t6[v25 + 67] = BedwarsKit.GUN_BLADE
t6[v25 + 68] = BedwarsKit.SKELETON
t6[v25 + 69] = BedwarsKit.ICE_MAGE
t6[v25 + 70] = BedwarsKit.SOUL_BROKER
t6[v25 + 71] = BedwarsKit.GARGOYLE
t1.ShopKits = t6
t1.FeaturedKits = {
    BedwarsKit.CYBER,
    BedwarsKit.COWGIRL,
    BedwarsKit.DASHER,
    BedwarsKit.AXOLOTL
}
t1.BattlePassPodiumKits = {
    BedwarsKit.MAGE,
    BedwarsKit.VOID_DRAGON,
    BedwarsKit.DRAGON_SLAYER,
    BedwarsKit.JAILOR,
    BedwarsKit.PALADIN
}

return {
    BedwarsKitShop = t1
}
