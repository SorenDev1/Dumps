-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ArmorTrimPackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimPackType
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local DailyStoreUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "daily-store-util").DailyStoreUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {}
local t2 = {}

t2[1] = {
    name = "Farmer Cletus Kit",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 18876495 or 18875964
    }
}
t2[3] = {
    name = "Barbarian",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19551065 or 19551065
    }
}
t2[4] = {
    name = "Builder",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19088340 or 19088340
    }
}
t2[5] = {
    name = "Baker",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19086951 or 19088230
    }
}
t2[6] = {
    name = "Archer",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19275795 or 19088230
    }
}
t2[7] = {
    name = "Infernal Shielder",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19546564 or 19546564
    }
}
t2[8] = {
    name = "Melody",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 19722364 or 19722364
    }
}
t2[9] = {
    name = "Pirate Davey",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 20030035 or 20030035
    }
}
t2[10] = {
    name = "Eldertree",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 20245233 or 20245233
    }
}
t2[11] = {
    name = "Lassy",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 20645574 or 20245233
    }
}
t2[12] = {
    name = "Grim Reaper",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 20872871
    }
}
t2[13] = {
    name = "Zeno (Wizard)",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 21261740
    }
}
t2[14] = {
    name = "Vulcan",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 21421966
    }
}
t2[15] = {
    name = "Trinity",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = PlaceUtil.isProduction() and 1207029649 or 1206777428
    }
}
t2[16] = {
    name = "Axolotl Amy",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 24393543
    }
}
t2[17] = {
    name = "Vanessa",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 24913310
    }
}
t2[18] = {
    name = "Freiya",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 25647124
    }
}
t2[19] = {
    name = "Yuzi",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 28594502
    }
}
t2[20] = {
    name = "Miner",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.MINER
    }
}
t2[21] = {
    name = "Cyber",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 42490369
    }
}
t2[22] = {
    name = "Evelynn",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.EVELYNN
    }
}
t2[23] = {
    name = "Hannah",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 83730490
    }
}
t2[24] = {
    name = "Crypt",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 97149830
    }
}
t2[25] = {
    name = "Zenith",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 104797973
    }
}
t2[26] = {
    name = "Adetunde",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 111620008
    }
}
t2[27] = {
    name = "Lyla",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 169772861
    }
}
t2[28] = {
    name = "Milo",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 255781462
    }
}
t2[29] = {
    name = "Eldric",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = 641095710
    }
}
t2[30] = {
    name = "Lian",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.LIAN
    }
}
t2[31] = {
    name = "Triton",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.TRITON
    }
}
t2[32] = {
    name = "Marina",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.MARINA_KIT
    }
}
t2[33] = {
    name = "Nazar",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.NAZAR_KIT
    }
}
t2[34] = {
    name = "Wren",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.WREN_KIT
    }
}
t2[35] = {
    name = "Death Adder",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.SORCERER_KIT
    }
}
t2[36] = {
    name = "Silas",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.SILAS_KIT
    }
}
t2[37] = {
    name = "Kaida",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.SUMMONER_KIT
    }
}
t2[38] = {
    name = "Randomized Armor Trim",
    cost = 1500,
    purchaseData = {
        productType = "RandomArmorTrim",
        packType = ArmorTrimPackType.ALL_RANDOM
    }
}
t2[39] = {
    name = "Arachne",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.ARACHNE_KIT
    }
}
t2[40] = {
    name = "Bekzat",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.BEKZAT_KIT
    }
}
t2[41] = {
    name = "Agni",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.AGNI_KIT
    }
}
t2[42] = {
    name = "Nyoka",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.NYOKA_KIT
    }
}
t2[43] = {
    name = "Hephaestus",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.HEPHAESTUS_KIT
    }
}
t2[44] = {
    name = "Styx",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.STYX_KIT
    }
}
t2[45] = {
    name = "Grove",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.GROVE_KIT
    }
}
t2[46] = {
    name = "Void Knight",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.VOID_KNIGHT_KIT
    }
}
t2[47] = {
    name = "Critter",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.SPIRIT_CRITTER_KIT
    }
}
t2[48] = {
    name = "Skoll",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.SKOLL_KIT
    }
}
t2[49] = {
    name = "Trixie",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = Gamepass.TRIXIE_KIT
    }
}
t2[50] = {
    name = "Rent Kit (Normal) (3 Days)",
    cost = 1500,
    purchaseData = {
        productType = "RentKit",
        rentalPass = ConsumableType.KIT_RENTAL_NORMAL
    }
}
t2[51] = {
    name = "Rent Kit (Battlepass) (3 Days)",
    cost = 2000,
    purchaseData = {
        productType = "RentKit",
        rentalPass = ConsumableType.KIT_RENTAL_BATTLEPASS_7
    }
}
t2[52] = {
    name = "Rent Kit (Limited) (3 Days)",
    cost = 2500,
    purchaseData = {
        productType = "RentKit",
        rentalPass = ConsumableType.KIT_RENTAL_ALL_7
    }
}
t2[53] = {
    name = "Ramil",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.SANDBENDER_KIT
    }
}
t2[54] = {
    name = "Nahla",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.OASIS_KIT
    }
}
t2[55] = {
    name = "Martin",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.CACTUS_KIT
    }
}
t2[56] = {
    name = "Abaddon",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.ABADDON_KIT
    }
}
t2[57] = {
    name = "Zarrah",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.ZARRAH_KIT
    }
}
t2[58] = {
    name = "Kit Contract Premium Tiers Unlock",
    cost = 5000,
    purchaseData = {
        productType = "KitContract"
    }
}
t2[59] = {
    name = "Common Emote",
    cost = 1700,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[60] = {
    name = "Common Lobby Gadget",
    cost = 2400,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[61] = {
    name = "Common Animated Emote",
    cost = 3600,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[62] = {
    name = "Common Bed Break Effect",
    cost = 4800,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[63] = {
    name = "Common Kill Effect",
    cost = 4800,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[64] = {
    name = "Daily Store Item Refresh",
    cost = DailyStoreUtil.BASE_REFRESH_COST,
    purchaseData = {
        productType = "DailyStoreItemRefresh"
    }
}
t2[65] = {
    name = "Common Bed Skin",
    cost = 6000,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[66] = {
    name = "Marrow",
    cost = 10000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.SKELETON_KIT
    }
}
t2[67] = {
    name = "Randomized Beginner Armor Trim",
    cost = 1500,
    purchaseData = {
        productType = "RandomArmorTrim",
        packType = ArmorTrimPackType.BEGINNER
    }
}
t2[68] = {
    name = "Randomized Elemental Armor Trim",
    cost = 3500,
    purchaseData = {
        productType = "RandomArmorTrim",
        packType = ArmorTrimPackType.ELEMENTAL
    }
}
t2[69] = {
    name = "Randomized Spirit vs. Void Armor Trim",
    cost = 3500,
    purchaseData = {
        productType = "RandomArmorTrim",
        packType = ArmorTrimPackType.SPIRIT_VS_VOID
    }
}
t2[70] = {
    name = "Randomized Halloween Armor Trim",
    cost = 3500,
    purchaseData = {
        productType = "RandomArmorTrim",
        packType = ArmorTrimPackType.HALLOWEEN
    }
}
t2[71] = {
    name = "Zola",
    cost = 12000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.SOUL_BROKER_KIT
    }
}
t2[72] = {
    name = "Warrior",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.WARRIOR_KIT
    }
}
t2[73] = {
    name = "Beekeeper Beatrix",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.BEEKEEPER_KIT
    }
}
t2[74] = {
    name = "Jack",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.OIL_MAN_KIT
    }
}
t2[75] = {
    name = "Jade",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.JADE_KIT
    }
}
t2[76] = {
    name = "Bounty Hunter",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.BOUNTY_HUNTER_KIT
    }
}
t2[77] = {
    name = "Raven",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.RAVEN_KIT
    }
}
t2[78] = {
    name = "Lucky Crate",
    cost = 700,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[79] = {
    name = "Item Skin",
    cost = 2400,
    purchaseData = {
        productType = "DailyStoreItem"
    }
}
t2[80] = {
    name = "Fisherman",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.FISHERMAN_KIT
    }
}
t2[81] = {
    name = "Trapper",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.TRAPPER_KIT
    }
}
t2[82] = {
    name = "Gompy",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.GHOST_CATCHER_KIT
    }
}
t2[83] = {
    name = "Spirit Catcher",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.SPIRIT_CATCHER_KIT
    }
}
t2[84] = {
    name = "Gregory",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.GARGOYLE_KIT
    }
}
t2[85] = {
    name = "Frosty",
    cost = 25000,
    purchaseData = {
        productType = "Kit",
        kitProductId = DevProduct.FROSTY_KIT
    }
}
t1.products = t2

function t1.getProductInfo(p1) -- line: 678
    -- upvalues: t2 (copy)
    return t2[p1]
end

return {
    BedCoinProductList = t1
}
