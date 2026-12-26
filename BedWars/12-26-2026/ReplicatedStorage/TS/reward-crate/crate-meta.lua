-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local AFK_CRATE_ITEMS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-contents", "afk-crate-items").AFK_CRATE_ITEMS
local LUCKY_CRATE_ITEMS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-contents", "lucky-crate-items").LUCKY_CRATE_ITEMS
local CrateItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-items").CrateItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TIER_0 = 0
t1[0] = "TIER_0"
self.TIER_1 = 1
t1[1] = "TIER_1"
self.TIER_2 = 2
t1[2] = "TIER_2"
self.TIER_3 = 3
t1[3] = "TIER_3"

local t4 = {
    [CrateType.LEVEL_UP_CRATE] = {
        displayName = "Gold Lucky Crate",
        image = BedwarsImageId.LUCKY_CRATE_RENDER,
        model = ReplicatedStorage.Assets.Misc.RewardCrate,
        consumableRequirement = ConsumableType.LEVEL_UP_CRATE,
        items = LUCKY_CRATE_ITEMS,
        raritySettings = {
            [self.TIER_0] = {
                [CrateItemRarity.ONE_STAR] = 0.38,
                [CrateItemRarity.TWO_STAR] = 0.32,
                [CrateItemRarity.THREE_STAR] = 0.2,
                [CrateItemRarity.FOUR_STAR] = 0.0825,
                [CrateItemRarity.FIVE_STAR] = 0.015,
                [CrateItemRarity.SIX_STAR] = 0.0025
            },
            [self.TIER_1] = {
                [CrateItemRarity.ONE_STAR] = 0.18,
                [CrateItemRarity.TWO_STAR] = 0.4,
                [CrateItemRarity.THREE_STAR] = 0.25,
                [CrateItemRarity.FOUR_STAR] = 0.1425,
                [CrateItemRarity.FIVE_STAR] = 0.025,
                [CrateItemRarity.SIX_STAR] = 0.0025
            },
            [self.TIER_2] = {
                [CrateItemRarity.ONE_STAR] = 0.1,
                [CrateItemRarity.TWO_STAR] = 0.3,
                [CrateItemRarity.THREE_STAR] = 0.35,
                [CrateItemRarity.FOUR_STAR] = 0.2025,
                [CrateItemRarity.FIVE_STAR] = 0.045,
                [CrateItemRarity.SIX_STAR] = 0.0025
            },
            [self.TIER_3] = {
                [CrateItemRarity.ONE_STAR] = 0,
                [CrateItemRarity.TWO_STAR] = 0.2,
                [CrateItemRarity.THREE_STAR] = 0.47,
                [CrateItemRarity.FOUR_STAR] = 0.2575,
                [CrateItemRarity.FIVE_STAR] = 0.06,
                [CrateItemRarity.SIX_STAR] = 0.0125
            }
        }
    },
    [CrateType.DIAMOND_LUCKY_CRATE] = {
        displayName = "Diamond Lucky Crate",
        image = images.ui.rewards.diamond_lucky_crate_render,
        model = ReplicatedStorage.Assets.Misc.DiamondLuckyCrate,
        consumableRequirement = ConsumableType.DIAMOND_LUCKY_CRATE,
        items = LUCKY_CRATE_ITEMS,
        raritySettings = {
            [self.TIER_0] = {
                [CrateItemRarity.ONE_STAR] = 0.2,
                [CrateItemRarity.TWO_STAR] = 0.25,
                [CrateItemRarity.THREE_STAR] = 0.3,
                [CrateItemRarity.FOUR_STAR] = 0.15,
                [CrateItemRarity.FIVE_STAR] = 0.075,
                [CrateItemRarity.SIX_STAR] = 0.025
            },
            [self.TIER_1] = {
                [CrateItemRarity.ONE_STAR] = 0.1,
                [CrateItemRarity.TWO_STAR] = 0.2,
                [CrateItemRarity.THREE_STAR] = 0.4,
                [CrateItemRarity.FOUR_STAR] = 0.18,
                [CrateItemRarity.FIVE_STAR] = 0.09,
                [CrateItemRarity.SIX_STAR] = 0.03
            },
            [self.TIER_2] = {
                [CrateItemRarity.ONE_STAR] = 0,
                [CrateItemRarity.TWO_STAR] = 0.2,
                [CrateItemRarity.THREE_STAR] = 0.35,
                [CrateItemRarity.FOUR_STAR] = 0.3,
                [CrateItemRarity.FIVE_STAR] = 0.11,
                [CrateItemRarity.SIX_STAR] = 0.04
            },
            [self.TIER_3] = {
                [CrateItemRarity.ONE_STAR] = 0,
                [CrateItemRarity.TWO_STAR] = 0.2,
                [CrateItemRarity.THREE_STAR] = 0.25,
                [CrateItemRarity.FOUR_STAR] = 0.35,
                [CrateItemRarity.FIVE_STAR] = 0.15,
                [CrateItemRarity.SIX_STAR] = 0.05
            }
        }
    },
    [CrateType.AFK_CRATE] = {
        displayName = "AFK Crate",
        disableGlobalAnnouncements = true,
        image = BedwarsImageId.AFK_CRATE_RENDER,
        model = ReplicatedStorage.Assets.Misc.AFKLuckyCrate,
        consumableRequirement = ConsumableType.AFK_CRATE,
        items = AFK_CRATE_ITEMS,
        raritySettings = {
            [self.TIER_0] = {
                [CrateItemRarity.ONE_STAR] = 0.45,
                [CrateItemRarity.TWO_STAR] = 0.25,
                [CrateItemRarity.THREE_STAR] = 0.15,
                [CrateItemRarity.FOUR_STAR] = 0.0985,
                [CrateItemRarity.FIVE_STAR] = 0.05,
                [CrateItemRarity.SIX_STAR] = 0.0015
            },
            [self.TIER_1] = {
                [CrateItemRarity.ONE_STAR] = 0.35,
                [CrateItemRarity.TWO_STAR] = 0.3,
                [CrateItemRarity.THREE_STAR] = 0.18,
                [CrateItemRarity.FOUR_STAR] = 0.1185,
                [CrateItemRarity.FIVE_STAR] = 0.05,
                [CrateItemRarity.SIX_STAR] = 0.0015
            },
            [self.TIER_2] = {
                [CrateItemRarity.ONE_STAR] = 0.25,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.21,
                [CrateItemRarity.FOUR_STAR] = 0.1285,
                [CrateItemRarity.FIVE_STAR] = 0.06,
                [CrateItemRarity.SIX_STAR] = 0.0015
            },
            [self.TIER_3] = {
                [CrateItemRarity.ONE_STAR] = 0.2,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.24,
                [CrateItemRarity.FOUR_STAR] = 0.1385,
                [CrateItemRarity.FIVE_STAR] = 0.07,
                [CrateItemRarity.SIX_STAR] = 0.0015
            }
        }
    },
    [CrateType.MURDER_CRATE] = {
        displayName = "Mystery Crate",
        disableGlobalAnnouncements = true,
        image = "",
        model = ReplicatedStorage.Assets.Misc.RewardCrate,
        items = {
            {
                amount = 1,
                itemType = CrateItemType.SLEEP_SPLASH_POTION,
                rarity = CrateItemRarity.TWO_STAR
            },
            {
                amount = 1,
                itemType = CrateItemType.PIE,
                rarity = CrateItemRarity.TWO_STAR
            },
            {
                amount = 1,
                itemType = CrateItemType.WOOD_SWORD,
                rarity = CrateItemRarity.THREE_STAR
            },
            {
                amount = 1,
                itemType = CrateItemType.WOOD_BOW,
                rarity = CrateItemRarity.THREE_STAR,
                extraItems = {
                    {
                        amount = 8,
                        itemType = ItemType.ARROW
                    }
                }
            }
        },
        raritySettings = {
            [self.TIER_0] = {
                [CrateItemRarity.ONE_STAR] = 0.38,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.2,
                [CrateItemRarity.FOUR_STAR] = 0.05,
                [CrateItemRarity.FIVE_STAR] = 0.02,
                [CrateItemRarity.SIX_STAR] = 0
            },
            [self.TIER_1] = {
                [CrateItemRarity.ONE_STAR] = 0.38,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.2,
                [CrateItemRarity.FOUR_STAR] = 0.05,
                [CrateItemRarity.FIVE_STAR] = 0.02,
                [CrateItemRarity.SIX_STAR] = 0
            },
            [self.TIER_2] = {
                [CrateItemRarity.ONE_STAR] = 0.38,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.2,
                [CrateItemRarity.FOUR_STAR] = 0.05,
                [CrateItemRarity.FIVE_STAR] = 0.02,
                [CrateItemRarity.SIX_STAR] = 0
            },
            [self.TIER_3] = {
                [CrateItemRarity.ONE_STAR] = 0.38,
                [CrateItemRarity.TWO_STAR] = 0.35,
                [CrateItemRarity.THREE_STAR] = 0.2,
                [CrateItemRarity.FOUR_STAR] = 0.05,
                [CrateItemRarity.FIVE_STAR] = 0.02,
                [CrateItemRarity.SIX_STAR] = 0
            }
        }
    }
}
local KITSKIN_CRATE = CrateType.KITSKIN_CRATE
local t5 = {
    displayName = "Kit Skin Crate",
    disableGlobalAnnouncements = true,
    image = BedwarsImageId.KIT_SKIN_CRATE,
    model = ReplicatedStorage.Assets.Misc.KitSkinCrate,
    consumableRequirement = ConsumableType.KITSKIN_CRATE
}
local v3 = v1.entries(BedwarsKitSkinMeta)

local function v4(p1) -- line: 227
    -- upvalues: CrateItemRarity (copy)
    local v5 = p1[1]
    local v6 = p1[2]

    return if v6.product ~= nil and not v6.hideInShop then {
        amount = 1,
        itemType = v5,
        rarity = CrateItemRarity.SIX_STAR
    } else nil
end

local t6 = {}
local n1 = 0

for v7, v8 in v3 do
    local _ = v7 - 1
    local v9 = v8[1]
    local v10 = v8[2]
    local t7 = if v10.product == nil or v10.hideInShop then nil else {
        amount = 1,
        itemType = v9,
        rarity = CrateItemRarity.SIX_STAR
    }

    if t7 ~= nil then
        n1 += 1
        t6[n1] = t7
    end
end

t5.items = t6
t5.raritySettings = {
    [self.TIER_0] = {
        [CrateItemRarity.ONE_STAR] = 0,
        [CrateItemRarity.TWO_STAR] = 0,
        [CrateItemRarity.THREE_STAR] = 0,
        [CrateItemRarity.FOUR_STAR] = 0,
        [CrateItemRarity.FIVE_STAR] = 0,
        [CrateItemRarity.SIX_STAR] = 1
    },
    [self.TIER_1] = {
        [CrateItemRarity.ONE_STAR] = 0,
        [CrateItemRarity.TWO_STAR] = 0,
        [CrateItemRarity.THREE_STAR] = 0,
        [CrateItemRarity.FOUR_STAR] = 0,
        [CrateItemRarity.FIVE_STAR] = 0,
        [CrateItemRarity.SIX_STAR] = 1
    },
    [self.TIER_2] = {
        [CrateItemRarity.ONE_STAR] = 0,
        [CrateItemRarity.TWO_STAR] = 0,
        [CrateItemRarity.THREE_STAR] = 0,
        [CrateItemRarity.FOUR_STAR] = 0,
        [CrateItemRarity.FIVE_STAR] = 0,
        [CrateItemRarity.SIX_STAR] = 1
    },
    [self.TIER_3] = {
        [CrateItemRarity.ONE_STAR] = 0,
        [CrateItemRarity.TWO_STAR] = 0,
        [CrateItemRarity.THREE_STAR] = 0,
        [CrateItemRarity.FOUR_STAR] = 0,
        [CrateItemRarity.FIVE_STAR] = 0,
        [CrateItemRarity.SIX_STAR] = 1
    }
}
t4[KITSKIN_CRATE] = t5

return {
    AltarUpgradeTier = self,
    CrateMeta = t4
}
