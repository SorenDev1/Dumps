-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v1.EventCurrencyType, v1.EventType
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local CheckInSystem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system").CheckInSystem
local t1 = {
    [CheckInSystem.XMAS_2024] = {
        interval = 86400,
        disabled = true,
        rewards = {
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.BATTLE_PASS_2X
                }
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.BATTLE_PASS_3X
                }
            },
            {
                paid = false,
                emote = EmoteType.GINGERBREADS_NIGHTMARE
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                }
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                }
            },
            {
                paid = false,
                emote = EmoteType.BUILDER_NUTCRACKER_LETHAL
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                kitSkin = BedwarsKitSkin.WRANGLER_REINDEER_LASSY
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ALL_7
                }
            }
        }
    },
    [CheckInSystem.LNY_2025] = {
        interval = 86400,
        event = EventType.LNY_2025,
        rewards = {
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 1000,
                    currency = EventCurrencyType.LNY_2025_CURRENCY
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                emote = EmoteType.LIAN_DUMPLING_EAT
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.GOLDEN_ENVELOPE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 1000,
                    currency = EventCurrencyType.LNY_2025_CURRENCY
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.GOLDEN_ENVELOPE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.RED_GOLD_ENVELOPE
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 1000,
                    currency = EventCurrencyType.LNY_2025_CURRENCY
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = false,
                bedBreakEffect = BedBreakEffectType.SNAKE
            }
        }
    },
    [CheckInSystem.FOUR_YEAR_ANNIVERSARY] = {
        interval = 86400,
        event = EventType.FOUR_YEAR_ANNIVERSARY,
        rewards = {
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.BATTLE_PASS_2X
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                bedCoins = 1500
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                emote = EmoteType.STELLA_BIRTHDAY
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                bedCoins = 1500
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.BATTLE_PASS_3X
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                bedCoins = 3000
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = false,
                kitSkin = BedwarsKitSkin.DODO_EVELYNN
            }
        }
    },
    [CheckInSystem.SUMMER_2025] = {
        interval = 86400,
        autoCheckinOnMatchStart = true,
        event = EventType.SUMMER_2025,
        rewards = {
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 6000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 6000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 6000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 3000,
                    currency = EventCurrencyType.SUMMER_2025_CURRENCY
                }
            },
            {
                paid = false,
                kitSkin = BedwarsKitSkin.LIFEGUARD_LASSY
            }
        }
    },
    [CheckInSystem.HW_2025] = {
        interval = 86400,
        autoCheckinOnMatchStart = true,
        event = EventType.HALLOWEEN_2025,
        rewards = {
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 1,
                    currency = EventCurrencyType.RARE_CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 2,
                    currency = EventCurrencyType.RARE_CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 4000,
                    currency = EventCurrencyType.CANDY_2025
                }
            },
            {
                paid = false,
                eventCurrency = {
                    amount = 10000,
                    currency = EventCurrencyType.CANDY_2025
                }
            }
        },
        timePeriod = {
            startTime = 1761318000,
            endTime = 1763161200
        }
    },
    [CheckInSystem.XMAS_2025] = {
        interval = 86400,
        autoCheckinOnMatchStart = true,
        event = EventType.XMAS_2025,
        rewards = {
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.BATTLE_PASS_2X
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_SUPPORT_7
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                emote = EmoteType.HOLIDAY_SHEEPHERDER_BELL
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.BATTLE_PASS_2X
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                emote = EmoteType.MOAI_YETI
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 5000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ECONOMY_7
                }
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 10000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                bedCoins = 2000
            },
            {
                paid = false,
                battlepassXP = {
                    amount = 10000,
                    battlepass = BattlePass.XMAS_2025
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ALL_7
                }
            }
        },
        timePeriod = {
            endTime = 1767999600,
            startTime = (not PlaceUtil.isProduction() or RunService:IsStudio()) and 1764630000 or 1764975600
        }
    },
    [CheckInSystem.XMAS_2026] = {
        interval = 86400,
        autoCheckinOnMatchStart = true,
        event = EventType.XMAS_2026,
        rewards = {
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                itemSkin = ItemSkinType.GINGERBREAD_WOOD_AXE
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                itemSkin = ItemSkinType.GINGERBREAD_STONE_AXE
            },
            {
                paid = false,
                bedCoins = 500
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                itemSkin = ItemSkinType.GINGERBREAD_IRON_AXE
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                itemSkin = ItemSkinType.GINGERBREAD_DIAMOND_AXE
            },
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.DIAMOND_LUCKY_CRATE
                }
            },
            {
                paid = false,
                consumable = {
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            },
            {
                paid = false,
                bedCoins = 2000
            },
            {
                paid = false,
                itemSkin = ItemSkinType.BED_GINGERBREAD
            },
            {
                paid = false,
                bedCoins = 2000
            },
            {
                paid = false,
                kitSkin = BedwarsKitSkin.SLEIGH_CONDUCTOR_CYBER
            }
        }
    }
}

return {
    getCheckInSystemMeta = function(p1) -- getCheckInSystemMeta | line: 708
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    CheckInSystemMeta = t1
}
