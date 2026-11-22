-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil

return {
    ClanKitShop = {
        maxStock = 3,
        reqClanLevel = 3,
        reqRank = ClanMemberRank.ADMIN,
        priceMultiplier = 7,
        kitPool = {
            BedwarsKit.FARMER_CLETUS,
            BedwarsKit.GRIM_REAPER,
            BedwarsKit.BARBARIAN,
            BedwarsKit.BAKER,
            BedwarsKit.ARCHER,
            BedwarsKit.ANGEL,
            BedwarsKit.BIGMAN,
            BedwarsKit.COWGIRL,
            BedwarsKit.WIZARD,
            BedwarsKit.SHIELDER,
            BedwarsKit.BUILDER,
            BedwarsKit.DASHER,
            BedwarsKit.DAVEY,
            BedwarsKit.MELODY,
            BedwarsKit.SPIRIT_ASSASSIN,
            BedwarsKit.CYBER,
            BedwarsKit.MINER,
            BedwarsKit.ICE_QUEEN,
            BedwarsKit.AXOLOTL,
            BedwarsKit.NECROMANCER,
            BedwarsKit.HANNAH,
            BedwarsKit.TALIYAH
        },
        getKitShopKitPrice = function(p1) -- getKitShopKitPrice | line: 36
            -- upvalues: ClanUtil (copy)
            return ClanUtil.calcClanMaxDailyCoins(p1) * 7
        end
    }
}
