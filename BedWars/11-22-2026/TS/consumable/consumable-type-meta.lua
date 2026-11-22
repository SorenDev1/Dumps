-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableCategory, ConsumableType = v2.Consumable, v2.ConsumableCategory, v2.ConsumableType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function f(p1) -- line: 19
    return p1
end

local function getTable(p2) -- line: 22
    return p2
end

local function getRentableKits(p3) -- line: 32
    -- upvalues: v1 (copy), BedwarsKitMeta (copy)
    local v3 = v1.entries(BedwarsKitMeta)

    local function v4(p4) -- line: 34
        -- upvalues: p3 (copy)
        local v5 = p4[1]
        local v6 = p4[2]
        local limitedTime = v6.limitedTime
        local v7 = v6.battlepassSeason ~= nil or v6.unlockedInBattlePass

        if v6.disableKitRenting or v6.freeKit then
            return nil
        end

        local v8 = p3

        if p3 ~= nil then
            v8 = p3.includeLimiteds
        end

        if not v8 and limitedTime then
            return nil
        end

        local v9 = p3

        if p3 ~= nil then
            v9 = p3.includeBattlePass
        end

        if not v9 and v7 then
            return nil
        end

        local v10 = p3

        if p3 ~= nil then
            v10 = p3.onlyBattlePass
        end

        if v10 and not v7 then
            return nil
        end

        local v11 = p3

        if p3 ~= nil then
            v11 = p3.kitClass
        end

        local kitClass, v12
        local v13 = v11

        if v11 == 0 then
        elseif v11 == v11 and v11 then
            kitClass = v6.kitClass
            v12 = p3

            if p3 ~= nil then
                v12 = p3.kitClass
            end

            v13 = kitClass ~= v12
        end

        return if v13 == 0 or v13 ~= v13 or not v13 then v5 else nil
    end

    local t1 = {}
    local n1 = 0

    for v14, v15 in v3 do
        local v16 = v4(v15, v14 - 1, v3)

        if v16 ~= nil then
            n1 += 1
            t1[n1] = v16
        end
    end

    return t1
end

local t2 = {
    [Consumable.BATTLE_PASS_1_5X] = {
        displayName = "1.5x BattlePass XP Boost",
        description = "Boosts the battlepass xp of your next (3 matches)",
        maxMatchUses = 3,
        stackMaxMatchUses = true,
        xpMultiplier = 1.5,
        category = ConsumableCategory.BATTLE_PASS_XP,
        image = BedwarsImageId.XP_BOOST,
        displayInLocker = {
            merge = true,
            usable = true
        },
        rarity = CrateItemRarity.ONE_STAR
    },
    [Consumable.BATTLE_PASS_2X] = {
        displayName = "2x BattlePass XP Boost",
        description = "Boosts the battlepass xp of your next (3 matches)",
        maxMatchUses = 3,
        stackMaxMatchUses = true,
        xpMultiplier = 2,
        category = ConsumableCategory.BATTLE_PASS_XP,
        image = BedwarsImageId.XP_BOOST,
        displayInLocker = {
            merge = true,
            usable = true
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.BATTLE_PASS_3X] = {
        displayName = "3x BattlePass XP Boost",
        description = "Boosts the battlepass xp of your next (3 matches)",
        maxMatchUses = 3,
        stackMaxMatchUses = true,
        xpMultiplier = 3,
        category = ConsumableCategory.BATTLE_PASS_XP,
        image = BedwarsImageId.XP_BOOST,
        displayInLocker = {
            merge = true,
            usable = true
        },
        rarity = CrateItemRarity.FOUR_STAR
    },
    [Consumable.ARMOR_TRIM_1_5X] = {
        displayName = "1.5x Armor Trim XP Boost",
        description = "Boosts the armor trim xp of your next (5 matches)",
        maxMatchUses = 5,
        stackMaxMatchUses = false,
        xpMultiplier = 1.5,
        timeToExpiration = 1209600,
        category = ConsumableCategory.ARMOR_TRIM_XP,
        image = BedwarsImageId.ARMOR_TRIM_XP_BOOST,
        displayInLocker = {
            usable = true
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.ARMOR_TRIM_2X] = {
        displayName = "2x Armor Trim XP Boost",
        description = "Boosts the armor trim xp of your next (5 matches)",
        maxMatchUses = 5,
        stackMaxMatchUses = false,
        xpMultiplier = 2,
        timeToExpiration = 1209600,
        category = ConsumableCategory.ARMOR_TRIM_XP,
        image = BedwarsImageId.ARMOR_TRIM_XP_BOOST,
        displayInLocker = {
            usable = true
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.ARMOR_TRIM_3X] = {
        displayName = "3x Armor Trim XP Boost",
        description = "Boosts the armor trim xp of your next (5 matches)",
        maxMatchUses = 5,
        stackMaxMatchUses = false,
        xpMultiplier = 3,
        timeToExpiration = 1209600,
        category = ConsumableCategory.ARMOR_TRIM_XP,
        image = BedwarsImageId.ARMOR_TRIM_XP_BOOST,
        displayInLocker = {
            usable = true
        },
        rarity = CrateItemRarity.FOUR_STAR
    },
    [Consumable.KIT_RENTAL_ALL_7] = {
        displayName = "Kit Rental Ticket (ANY)",
        description = "Unlocks any kit for (3 days), excluding limited time kits from bundles. Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            includeBattlePass = true,
            includeLimiteds = true
        }),
        image = BedwarsImageId.KIT_RENTAL_PASS_ALL,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.FIVE_STAR
    },
    [Consumable.KIT_RENTAL_BATTLEPASS_7] = {
        displayName = "Kit Rental Ticket (BattlePass)",
        description = "Unlocks a Battle Pass kit for (3 days), excluding kits from the current Battle Pass Season. Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            includeBattlePass = true,
            onlyBattlePass = true
        }),
        image = images.consumables.kit_rentals.kit_rental_battlepass_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.FOUR_STAR
    },
    [Consumable.KIT_RENTAL_DEFENDER_7] = {
        displayName = "Kit Rental Ticket (Defender)",
        description = "Unlocks any non-battlepass Defender kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.DEFENDER
        }),
        image = images.consumables.kit_rentals.defender.kit_rental_defender_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_ECONOMY_7] = {
        displayName = "Kit Rental Ticket (Economy)",
        description = "Unlocks any non-battlepass Economy kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.ECONOMY
        }),
        image = images.consumables.kit_rentals.kit_rental_economy_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_FIGHTER_7] = {
        displayName = "Kit Rental Ticket (Fighter)",
        description = "Unlocks any non-battlepass Fighter kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.FIGHTER
        }),
        image = images.consumables.kit_rentals.kit_rental_fighter_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_MOVEMENT_7] = {
        displayName = "Kit Rental Ticket (Movement)",
        description = "Unlocks any non-battlepass Movement kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.MOVEMENT
        }),
        image = images.consumables.kit_rentals.agni.kit_rental_agni_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_SUPPORT_7] = {
        displayName = "Kit Rental Ticket (Support)",
        description = "Unlocks any non-battlepass Support kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.SUPPORT
        }),
        image = images.consumables.kit_rentals.kit_rental_support_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_TANK_7] = {
        displayName = "Kit Rental Ticket (Tank)",
        description = "Unlocks any non-battlepass Tank kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.TANK
        }),
        image = images.consumables.kit_rentals.shielder.kit_rental_infernal_shielder_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_DESTROYER_7] = {
        displayName = "Kit Rental Ticket (Destroyer)",
        description = "Unlocks any non-battlepass Destroyer kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.DESTROYER
        }),
        image = images.consumables.kit_rentals.kit_rental_destroyer_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_RANGED_7] = {
        displayName = "Kit Rental Ticket (Ranged)",
        description = "Unlocks any non-battlepass Ranged kit for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            kitClass = BedwarsClass.RANGED
        }),
        image = images.consumables.kit_rentals.grim_reaper.grim_reaper_rental_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_GRIM_REAPER] = {
        displayName = "Kit Rental Ticket (Grim Reaper)",
        description = "Unlocks Grim Reaper for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.GRIM_REAPER },
        image = images.consumables.kit_rentals.grim_reaper.grim_reaper_rental_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_INFERNAL_SHIELDER] = {
        displayName = "Kit Rental Ticket (Infernal Shielder)",
        description = "Unlocks Infernal Shielder for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.SHIELDER },
        image = images.consumables.kit_rentals.shielder.kit_rental_infernal_shielder_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_AGNI] = {
        displayName = "Kit Rental Ticket (Agni)",
        description = "Unlocks Agni for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.AGNI },
        image = images.consumables.kit_rentals.agni.kit_rental_agni_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_PYRO] = {
        displayName = "Kit Rental Ticket (Pyro)",
        description = "Unlocks Pyro for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.PYRO },
        image = images.consumables.kit_rentals.kit_rental_fighter_7_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_FREIYA] = {
        displayName = "Kit Rental Ticket (Freiya)",
        description = "Unlocks Freiya for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.ICE_QUEEN },
        image = images.consumables.kit_rentals.freiya_rental_ticket_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_YETI] = {
        displayName = "Kit Rental Ticket (YETI)",
        description = "Unlocks Yeti for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.YETI },
        image = images.consumables.kit_rentals.yeti.kit_rental_yeti_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_FROSTY] = {
        displayName = "Kit Rental Ticket (Frosty)",
        description = "Unlocks Frosty for (3 days). Usable in the kit shop",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = { BedwarsKit.FROSTY },
        image = images.consumables.kit_rentals.frosty.frosty_rental_ticket_image,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.AUTO_COMPLETE_DAILY_MISSION_TICKET] = {
        displayName = "Auto-Complete Daily Mission Ticket",
        description = "Automatically completes any daily mission.",
        category = ConsumableCategory.MISSION_TICKET,
        image = BedwarsImageId.MISSION_TICKET_DAILY,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.AUTO_COMPLETE_WEEKLY_MISSION_TICKET] = {
        displayName = "Auto-Complete Weekly Mission Ticket",
        description = "Automatically completes any weekly mission.",
        category = ConsumableCategory.MISSION_TICKET,
        image = BedwarsImageId.MISSION_TICKET_WEEKLY,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.LEVEL_UP_CRATE] = {
        displayName = "Lucky Crate",
        description = "Use this crate at the golden altars in the lobby to unlock rewards! You earn a new lucky crate on every player level up.",
        category = ConsumableCategory.REWARD_CRATE,
        crateType = CrateType.LEVEL_UP_CRATE,
        image = BedwarsImageId.LUCKY_CRATE_RENDER,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.DIAMOND_LUCKY_CRATE] = {
        displayName = "Diamond Lucky Crate",
        description = "Use this crate at the golden altars in the lobby to unlock rewards! You earn this every 5 levels.",
        category = ConsumableCategory.REWARD_CRATE,
        crateType = CrateType.DIAMOND_LUCKY_CRATE,
        image = BedwarsImageId.DIAMOND_LUCKY_CRATE_RENDER,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.AFK_CRATE] = {
        displayName = "AFK Lucky Crate",
        description = "Use this crate at the golden altars in the lobby to unlock rewards! You earn this from afking in the afk area.",
        category = ConsumableCategory.REWARD_CRATE,
        crateType = CrateType.AFK_CRATE,
        image = BedwarsImageId.AFK_CRATE_RENDER,
        displayInLocker = {
            merge = true,
            usable = false
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_BEGINNER] = {
        displayName = "Kit Rental Ticket (Beginner)",
        description = "Unlocks a beginner kit for 7 days.",
        activeDuration = 604800,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = {
            BedwarsKit.BARBARIAN,
            BedwarsKit.ARCHER,
            BedwarsKit.BUILDER,
            BedwarsKit.FARMER_CLETUS
        },
        image = images.consumables.kit_rentals.kit_rental_beginner_image,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "View Kits"
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KIT_RENTAL_NORMAL] = {
        displayName = "Kit Rental Ticket (Normal)",
        description = "Unlocks non-limited/battlepass kits of any class for 3 days.",
        activeDuration = 259200,
        category = ConsumableCategory.KIT_RENTAL,
        rentableKits = getRentableKits({
            includeBattlePass = false,
            includeLimiteds = false
        }),
        displayInLocker = {
            merge = true,
            usable = false
        },
        image = BedwarsImageId.KIT_RENTAL_SILVER_ANY_CLASS,
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.RED_ENVELOPE] = {
        displayName = "Red Envelope",
        description = "Open for LNY 2025 event currency!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = images.events.lny_2025.red_envelope_image_2,
        redEnvelope = ReplicatedStorage.Assets.Misc.FullRedEnvelope,
        rewardTables = {
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 50,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 100,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 300,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.RED_GOLD_ENVELOPE] = {
        displayName = "Red & Gold Envelope",
        description = "Open for event currency and more!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = images.events.lny_2025.red_gold_envelope_image,
        redEnvelope = ReplicatedStorage.Assets.Misc.RedGoldEnvelope,
        rewardTables = {
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 150,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 300,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 1000,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 25
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 50
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 150
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.GOLDEN_ENVELOPE] = {
        displayName = "Golden Envelope",
        description = "Open for event currency and even more!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = images.events.lny_2025.golden_envelope_image,
        redEnvelope = ReplicatedStorage.Assets.Misc.FullGoldEnvelope,
        rewardTables = {
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 1000,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 3000,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            eventCurrency = {
                                amount = 5000,
                                currency = EventCurrencyType.LNY_2025_CURRENCY
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 100
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 300
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 1000
                        }
                    }
                }
            },
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                consumableType = ConsumableType.BATTLE_PASS_2X
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                consumableType = ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                            }
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.LNY_2026_ENVELOPE] = {
        displayName = "Fire Horse Envelope (Tier 1)",
        description = "Open for rewards!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = BedwarsImageId.LNY2026_FIRE_HORSE_RED_GOLD_ENVELOPE,
        redEnvelope = ReplicatedStorage.Assets.Misc.RedGoldEnvelope_Horse,
        rewardTables = {
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 1000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 2500,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 5000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 25
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 50
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 150
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.LNY_2026_ENVELOPE_2] = {
        displayName = "Fire Horse Envelope (Tier 2)",
        description = "Open for rewards!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = BedwarsImageId.LNY2026_FIRE_HORSE_FULL_RED_ENVELOPE,
        redEnvelope = ReplicatedStorage.Assets.Misc.FullRedEnvelope_Horse,
        rewardTables = {
            {
                {
                    weight = 40,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 2000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 20,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 5000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 10000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 7.5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_1_5X
                            }
                        }
                    }
                },
                {
                    weight = 5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_2X
                            }
                        }
                    }
                },
                {
                    weight = 2.5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_3X
                            }
                        }
                    }
                },
                {
                    weight = 7.5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_1_5X
                            }
                        }
                    }
                },
                {
                    weight = 5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_2X
                            }
                        }
                    }
                },
                {
                    weight = 2.5,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_3X
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 50
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 100
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 300
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.LNY_2026_ENVELOPE_3] = {
        displayName = "Fire Horse Envelope (Tier 3)",
        description = "Open for rewards!",
        category = ConsumableCategory.RED_ENVELOPE,
        image = BedwarsImageId.LNY2026_FIRE_HORSE_FULL_GOLD_ENVELOPE,
        redEnvelope = ReplicatedStorage.Assets.Misc.FullGoldEnvelope_Horse,
        rewardTables = {
            {
                {
                    weight = 60,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 3000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 7500,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            battlepassXP = {
                                amount = 15000,
                                battlepass = BattlePass.LNY_2026
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 57,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 75
                        }
                    }
                },
                {
                    weight = 30,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 150
                        }
                    }
                },
                {
                    weight = 10,
                    rewards = {
                        {
                            paid = false,
                            bedCoins = 450
                        }
                    }
                },
                {
                    weight = 3,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                            }
                        }
                    }
                }
            },
            {
                {
                    weight = 25,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_1_5X
                            }
                        }
                    }
                },
                {
                    weight = 22,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_2X
                            }
                        }
                    }
                },
                {
                    weight = 3,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.ARMOR_TRIM_3X
                            }
                        }
                    }
                },
                {
                    weight = 25,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_1_5X
                            }
                        }
                    }
                },
                {
                    weight = 22,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_2X
                            }
                        }
                    }
                },
                {
                    weight = 3,
                    rewards = {
                        {
                            paid = false,
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.BATTLE_PASS_3X
                            }
                        }
                    }
                }
            }
        },
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Open Envelope"
        },
        rarity = CrateItemRarity.TWO_STAR
    },
    [Consumable.MINI_POTION] = {
        displayName = "Shrink Potion",
        description = "Shrink Potion",
        category = ConsumableCategory.LOBBY_ITEM,
        image = images.locker.lobby_gadgets.shrink_potion.lobby_shrink_potion_image,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Retrieve From Locker",
            disableOpenSound = true
        },
        rarity = CrateItemRarity.ONE_STAR,
        giveItem = ItemType.SHRINK_POTION
    },
    [Consumable.BIG_POTION] = {
        displayName = "Big Potion",
        description = "Makes You Big Potion",
        category = ConsumableCategory.LOBBY_ITEM,
        image = images.items.potions.big_potion_image,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Retrieve From Locker",
            disableOpenSound = true
        },
        rarity = CrateItemRarity.ONE_STAR,
        giveItem = ItemType.GIANT_POTION
    },
    [Consumable.HELICOPTER_DEPLOY] = {
        displayName = "Helicopter",
        description = "Helicopter Deploy",
        category = ConsumableCategory.LOBBY_ITEM,
        image = images.items.deployables.helicopter_deploy_image,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Retrieve From Locker",
            disableOpenSound = true
        },
        rarity = CrateItemRarity.ONE_STAR,
        giveItem = ItemType.HELICOPTER_DEPLOY
    },
    [Consumable.UFO_DEPLOY] = {
        displayName = "Helicopter",
        description = "Helicopter Deploy",
        category = ConsumableCategory.LOBBY_ITEM,
        image = images.items.deployables.ufo_deploy_image,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Retrieve From Locker",
            disableOpenSound = true
        },
        rarity = CrateItemRarity.TWO_STAR,
        giveItem = ItemType.UFO_DEPLOY
    },
    [Consumable.KITSKIN_CRATE_FRAGMENT] = {
        displayName = "Skin Crate Fragment",
        description = "A fragment of a skin crate. Collect (10) fragments to craft a Skin Crate",
        mergeInventory = true,
        consumeCost = 10,
        category = ConsumableCategory.CURRENCY,
        image = BedwarsImageId.KIT_SKIN_CRATE_FRAGMENT,
        displayInLocker = {
            merge = true,
            usable = true,
            useButtonText = "Craft Crate",
            disableOpenSound = true
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [Consumable.KITSKIN_CRATE] = {
        displayName = "Skin Crate",
        description = "Open to unlock a random skin!",
        crateType = CrateType.KITSKIN_CRATE,
        category = ConsumableCategory.REWARD_CRATE,
        image = BedwarsImageId.KIT_SKIN_CRATE,
        rarity = CrateItemRarity.SIX_STAR,
        displayInLocker = {
            merge = true,
            usable = false
        }
    }
}

return {
    getConsumableMeta = function(p5) -- getConsumableMeta | line: 1087
        -- upvalues: t2 (copy)
        return t2[p5]
    end,
    ConsumableTypeMeta = t2
}
