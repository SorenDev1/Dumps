-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventShopItemTier = v1.EventCurrencyType, v1.EventShopItemTier
local EventShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item").EventShopItem
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    EventShopItemMeta = {
        [EventShopItem.BED_COIN_100] = {
            name = "Bed Coins (100)",
            price = 1000,
            maxPurchasesPerEvent = 20,
            image = BedwarsImageId.BED_COIN_ICON,
            items = {
                {
                    bedCoins = 100
                }
            }
        },
        [EventShopItem.BED_COIN_1000] = {
            name = "Bed Coins (1000)",
            price = 100,
            maxPurchasesPerEvent = 5,
            image = BedwarsImageId.BED_COIN_ICON,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    bedCoins = 1000
                }
            }
        },
        [EventShopItem.DIAMOND_LUCKY_CRATE] = {
            price = 8000,
            maxPurchasesPerEvent = 2,
            name = CrateMeta[CrateType.DIAMOND_LUCKY_CRATE].displayName,
            image = CrateMeta[CrateType.DIAMOND_LUCKY_CRATE].image,
            items = {
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        },
        [EventShopItem.LUCKY_CRATE] = {
            price = 4000,
            maxPurchasesPerEvent = 2,
            name = CrateMeta[CrateType.LEVEL_UP_CRATE].displayName,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            items = {
                {
                    crate = CrateType.LEVEL_UP_CRATE
                }
            }
        },
        [EventShopItem.KIT_RENTAL_NORMAL_3] = {
            price = 4000,
            maxPurchasesPerEvent = 2,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_NORMAL).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_NORMAL).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_NORMAL
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_FIGHTER_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_FIGHTER_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_FIGHTER_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_FIGHTER_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_SUPPORT_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_SUPPORT_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_SUPPORT_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_SUPPORT_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_TANK_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_TANK_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_TANK_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_TANK_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_DEFENDER_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_DEFENDER_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_DEFENDER_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_DEFENDER_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_MOVEMENT_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_MOVEMENT_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_MOVEMENT_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_MOVEMENT_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_ECONOMY_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_ECONOMY_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_ECONOMY_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_ECONOMY_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_DESTROYER_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_DESTROYER_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_DESTROYER_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_DESTROYER_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_RANGED_7] = {
            price = 3000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_RANGED_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_RANGED_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_RANGED_7
                    }
                }
            }
        },
        [EventShopItem.KIT_RENTAL_LIMITED_7] = {
            price = 6000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.KIT_RENTAL_BATTLEPASS_7).displayName,
            image = getConsumableMeta(ConsumableType.KIT_RENTAL_BATTLEPASS_7).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                    }
                }
            }
        },
        [EventShopItem.BATTLE_PASS_2X] = {
            price = 2000,
            maxPurchasesPerEvent = 2,
            name = getConsumableMeta(ConsumableType.BATTLE_PASS_2X).displayName,
            image = getConsumableMeta(ConsumableType.BATTLE_PASS_2X).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.BATTLE_PASS_2X
                    }
                }
            }
        },
        [EventShopItem.BATTLE_PASS_3X] = {
            price = 4000,
            maxPurchasesPerEvent = 1,
            name = getConsumableMeta(ConsumableType.BATTLE_PASS_3X).displayName,
            image = getConsumableMeta(ConsumableType.BATTLE_PASS_3X).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.BATTLE_PASS_3X
                    }
                }
            }
        },
        [EventShopItem.AUTO_COMPLETE_DAILY_MISSION_TICKET] = {
            price = 3000,
            maxPurchasesPerEvent = 3,
            name = getConsumableMeta(ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET).displayName,
            image = getConsumableMeta(ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET
                    }
                }
            }
        },
        [EventShopItem.AUTO_COMPLETE_WEEKLY_MISSION_TICKET] = {
            price = 4000,
            maxPurchasesPerEvent = 2,
            name = getConsumableMeta(ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET).displayName,
            image = getConsumableMeta(ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET).image,
            items = {
                {
                    consumable = {
                        consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
                    }
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_1] = {
            price = 1000,
            name = TitleMeta[TitleType.ARRGH].text .. " Title",
            textImage = TitleMeta[TitleType.ARRGH].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.ARRGH
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_2] = {
            price = 2000,
            name = TitleMeta[TitleType.PIRATE].text .. " Title",
            textImage = TitleMeta[TitleType.PIRATE].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.PIRATE
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_3] = {
            price = 7000,
            name = TitleMeta[TitleType.CAPTAIN].text .. " Title",
            textImage = TitleMeta[TitleType.CAPTAIN].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.CAPTAIN
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_4] = {
            price = 5000,
            name = TitleMeta[TitleType.QUARTERMASTER].text .. " Title",
            textImage = TitleMeta[TitleType.QUARTERMASTER].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.QUARTERMASTER
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_5] = {
            price = 5000,
            name = TitleMeta[TitleType.FIRST_MATE].text .. " Title",
            textImage = TitleMeta[TitleType.FIRST_MATE].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.FIRST_MATE
                }
            }
        },
        [EventShopItem.PIRATE_TITLE_6] = {
            price = 2500,
            name = TitleMeta[TitleType.SAILOR].text .. " Title",
            textImage = TitleMeta[TitleType.SAILOR].text,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    title = TitleType.SAILOR
                }
            }
        },
        [EventShopItem.PIRATE_ATTACK_KILL_EFFECT] = {
            name = "Pirate Attack Kill Effect",
            price = 10000,
            image = KillEffectMeta[KillEffectType.PIRATE_SHIP_ATTACK].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    killEffect = KillEffectType.PIRATE_SHIP_ATTACK
                }
            }
        },
        [EventShopItem.PIRATE_GHOST_KILL_EFFECT] = {
            name = "Pirate Ghost Kill Effect",
            price = 13337,
            image = KillEffectMeta[KillEffectType.GHOST].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    killEffect = KillEffectType.GHOST
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_1] = {
            price = 2000,
            name = EmoteMeta[EmoteType.HANNAH_GHOST_MOMENT].name .. " Emote",
            image = EmoteMeta[EmoteType.HANNAH_GHOST_MOMENT].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.HANNAH_GHOST_MOMENT
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.HANNAH_SORRY_NOT].name .. " Emote",
            image = EmoteMeta[EmoteType.HANNAH_SORRY_NOT].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.HANNAH_SORRY_NOT
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_3] = {
            price = 2000,
            name = EmoteMeta[EmoteType.SMOKE_AGAIN].name .. " Emote",
            image = EmoteMeta[EmoteType.SMOKE_AGAIN].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.SMOKE_AGAIN
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.ZEPHYR_BEGONE].name .. " Emote",
            image = EmoteMeta[EmoteType.ZEPHYR_BEGONE].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.ZEPHYR_BEGONE
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_5] = {
            price = 2000,
            name = EmoteMeta[EmoteType.ZEPHYR_GOING_FAST].name .. " Emote",
            image = EmoteMeta[EmoteType.ZEPHYR_GOING_FAST].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.ZEPHYR_GOING_FAST
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_6] = {
            price = 4000,
            name = EmoteMeta[EmoteType.HANNAH_FIRED_UP].name .. " Emote",
            image = EmoteMeta[EmoteType.HANNAH_FIRED_UP].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.HANNAH_FIRED_UP
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_7] = {
            price = 2000,
            name = EmoteMeta[EmoteType.HANNAH_FEAR].name .. " Emote",
            image = EmoteMeta[EmoteType.HANNAH_FEAR].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.HANNAH_FEAR
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_8] = {
            price = 4000,
            name = EmoteMeta[EmoteType.SMOKE_DUDE].name .. " Emote",
            image = EmoteMeta[EmoteType.SMOKE_DUDE].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.SMOKE_DUDE
                }
            }
        },
        [EventShopItem.PIRATE_EMOTE_9] = {
            price = 4000,
            name = EmoteMeta[EmoteType.GHOST_DAVEY].name .. " Emote",
            image = EmoteMeta[EmoteType.GHOST_DAVEY].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.GHOST_DAVEY
                }
            }
        },
        [EventShopItem.PIRATE_ANIMATED_EMOTE_1] = {
            price = 5000,
            name = EmoteMeta[EmoteType.SEARCHING_FAR_AWAY].name .. " Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.SEARCHING_FAR_AWAY].animation.type],
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.SEARCHING_FAR_AWAY
                }
            }
        },
        [EventShopItem.PIRATE_ANIMATED_EMOTE_2] = {
            price = 5000,
            name = EmoteMeta[EmoteType.PIRATES_GOODBYE].name .. " Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.PIRATES_GOODBYE].animation.type],
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.PIRATES_GOODBYE
                }
            }
        },
        [EventShopItem.PIRATE_ANIMATED_EMOTE_3] = {
            price = 10000,
            name = EmoteMeta[EmoteType.COIN_TOSS].name .. " Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.COIN_TOSS].animation.type],
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    emote = EmoteType.COIN_TOSS
                }
            }
        },
        [EventShopItem.PIRATE_DAVEY_GHOST_SKIN] = {
            price = 10000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.DAVEY_GHOST].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.DAVEY_GHOST].renderImage,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    kitSkin = BedwarsKitSkin.DAVEY_GHOST
                }
            }
        },
        [EventShopItem.PIRATE_LOBBY_GADGET_1] = {
            price = 7000,
            name = LobbyGadgetMeta[LobbyGadgetType.BLUNDERBUSS].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.BLUNDERBUSS].image,
            currency = EventCurrencyType.DOUBLOONS,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.BLUNDERBUSS
                }
            }
        },
        [EventShopItem.HALLOWEEN_TITLE_1] = {
            price = 4000,
            name = TitleMeta[TitleType.NECROMANCER].text .. " Title",
            textImage = TitleMeta[TitleType.NECROMANCER].text,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    title = TitleType.NECROMANCER
                }
            }
        },
        [EventShopItem.HALLOWEEN_TITLE_2] = {
            price = 10000,
            name = TitleMeta[TitleType.PHANTOM].text .. " Title",
            textImage = TitleMeta[TitleType.PHANTOM].text,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    title = TitleType.PHANTOM
                }
            }
        },
        [EventShopItem.HALLOWEEN_TITLE_3] = {
            price = 7500,
            name = TitleMeta[TitleType.BLOODY].text .. " Title",
            textImage = TitleMeta[TitleType.BLOODY].text,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    title = TitleType.BLOODY
                }
            }
        },
        [EventShopItem.HALLOWEEN_TITLE_4] = {
            price = 2500,
            name = TitleMeta[TitleType.MUMMY].text .. " Title",
            textImage = TitleMeta[TitleType.MUMMY].text,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    title = TitleType.MUMMY
                }
            }
        },
        [EventShopItem.HALLOWEEN_TITLE_5] = {
            price = 2500,
            name = TitleMeta[TitleType.SKELETON].text .. " Title",
            textImage = TitleMeta[TitleType.SKELETON].text,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    title = TitleType.SKELETON
                }
            }
        },
        [EventShopItem.HALLOWEEN_EMOTE] = {
            price = 5000,
            name = EmoteMeta[EmoteType.SKELETON_PARTY].name .. " Emote",
            image = EmoteMeta[EmoteType.SKELETON_PARTY].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    emote = EmoteType.SKELETON_PARTY
                }
            }
        },
        [EventShopItem.HALLOWEEN_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TRICK_OR_TREAT].name .. " Emote",
            image = EmoteMeta[EmoteType.TRICK_OR_TREAT].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    emote = EmoteType.TRICK_OR_TREAT
                }
            }
        },
        [EventShopItem.HALLOWEEN_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.GRIM_THRILLER].name .. " Emote",
            image = EmoteMeta[EmoteType.GRIM_THRILLER].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    emote = EmoteType.GRIM_THRILLER
                }
            }
        },
        [EventShopItem.HALLOWEEN_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.NO_CANDY].name .. " Emote",
            image = EmoteMeta[EmoteType.NO_CANDY].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    emote = EmoteType.NO_CANDY
                }
            }
        },
        [EventShopItem.HALLOWEEN_LOBBY_GADGET] = {
            price = 10000,
            name = LobbyGadgetMeta[LobbyGadgetType.NECROMANCER_STAFF].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.NECROMANCER_STAFF].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.NECROMANCER_STAFF
                }
            }
        },
        [EventShopItem.HALLOWEEN_LASSY_MUMMY_SKIN] = {
            name = "Mummy Lassy Kit Skin",
            price = 15000,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.COWGIRL_MUMMY].renderImage,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.COWGIRL_MUMMY
                }
            }
        },
        [EventShopItem.HALLOWEEN_VULCAN_CYBER_VAMPIRE_SKIN] = {
            name = "Vampire Vulcan Kit Skin",
            price = 15000,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.VULCAN_VAMPIRE].renderImage,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.VULCAN_VAMPIRE
                }
            }
        },
        [EventShopItem.HALLOWEEN_GRAVESTONE_KILL_EFFECT] = {
            name = "Gravestone Kill Effect",
            price = 12000,
            image = KillEffectMeta[KillEffectType.GRAVESTONE].image,
            currency = EventCurrencyType.CANDY,
            items = {
                {
                    killEffect = KillEffectType.GRAVESTONE
                }
            }
        },
        [EventShopItem.CHRISTMAS_CRYPT_SKIN] = {
            name = "Cryptmas Kit Skin",
            price = 20000,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.NECROMANCER_CHRISTMAS].renderImage,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    kitSkin = BedwarsKitSkin.NECROMANCER_CHRISTMAS
                }
            }
        },
        [EventShopItem.CHRISTMAS_EVELYNN_SKIN] = {
            name = "Silent Night Evelynn Kit Skin",
            price = 20000,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.SILENT_NIGHT_SPIRIT_ASSASSIN].renderImage,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    kitSkin = BedwarsKitSkin.SILENT_NIGHT_SPIRIT_ASSASSIN
                }
            }
        },
        [EventShopItem.CHRISTMAS_TITLE_1] = {
            price = 10000,
            name = TitleMeta[TitleType.ICY].text .. " Title",
            textImage = TitleMeta[TitleType.ICY].text,
            currency = EventCurrencyType.XMAS_TOKEN_2023,
            items = {
                {
                    title = TitleType.ICY
                }
            }
        },
        [EventShopItem.CHRISTMAS_TITLE_2] = {
            price = 3000,
            name = TitleMeta[TitleType.JOLLY].text .. " Title",
            textImage = TitleMeta[TitleType.JOLLY].text,
            currency = EventCurrencyType.XMAS_TOKEN_2023,
            items = {
                {
                    title = TitleType.JOLLY
                }
            }
        },
        [EventShopItem.CHRISTMAS_TITLE_3] = {
            price = 5000,
            name = TitleMeta[TitleType.CHILL].text .. " Title",
            textImage = TitleMeta[TitleType.CHILL].text,
            currency = EventCurrencyType.XMAS_TOKEN_2023,
            items = {
                {
                    title = TitleType.CHILL
                }
            }
        },
        [EventShopItem.CHRISTMAS_TITLE_4] = {
            price = 3000,
            name = TitleMeta[TitleType.SNOWFLAKE_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SNOWFLAKE_EMOJI].text,
            currency = EventCurrencyType.XMAS_TOKEN_2023,
            items = {
                {
                    title = TitleType.SNOWFLAKE_EMOJI
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE] = {
            price = 5000,
            name = EmoteMeta[EmoteType.XMAS_AERY].name .. " Emote",
            image = EmoteMeta[EmoteType.XMAS_AERY].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.XMAS_AERY
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_2] = {
            price = 5000,
            name = EmoteMeta[EmoteType.XMAS_LASSY_CATCH].name .. " Emote",
            image = EmoteMeta[EmoteType.XMAS_LASSY_CATCH].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.XMAS_LASSY_CATCH
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_3] = {
            price = 5000,
            name = EmoteMeta[EmoteType.BARB_XMAS_LIGHTS].name .. " Emote",
            image = EmoteMeta[EmoteType.BARB_XMAS_LIGHTS].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.BARB_XMAS_LIGHTS
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_4] = {
            price = 3000,
            name = EmoteMeta[EmoteType.CHILLY].name .. " Emote",
            image = EmoteMeta[EmoteType.CHILLY].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.CHILLY
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_5] = {
            price = 3000,
            name = EmoteMeta[EmoteType.GINGERBREAD_COZY].name .. " Emote",
            image = EmoteMeta[EmoteType.GINGERBREAD_COZY].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.GINGERBREAD_COZY
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_6] = {
            price = 3000,
            name = EmoteMeta[EmoteType.BAKING_GINGERBREAD].name .. " Emote",
            image = EmoteMeta[EmoteType.BAKING_GINGERBREAD].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.BAKING_GINGERBREAD
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_7] = {
            price = 5000,
            name = EmoteMeta[EmoteType.BRUH].name .. " Emote",
            image = EmoteMeta[EmoteType.BRUH].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.BRUH
                }
            }
        },
        [EventShopItem.CHRISTMAS_EMOTE_8] = {
            price = 5000,
            name = EmoteMeta[EmoteType.CHRISTMAS_TREE].name .. " Emote",
            image = EmoteMeta[EmoteType.CHRISTMAS_TREE].image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    emote = EmoteType.CHRISTMAS_TREE
                }
            }
        },
        [EventShopItem.CHRISTMAS_SNOW_KILL_EFFECT] = {
            price = 15000,
            name = KillEffectMeta[KillEffectType.SNOWBALL].name .. " Kill Effect",
            image = getItemMeta(ItemType.SNOWBALL).image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    killEffect = KillEffectType.SNOWBALL
                }
            }
        },
        [EventShopItem.FROSTY_HAMMER_LOBBY_GADGET] = {
            price = 15000,
            name = LobbyGadgetMeta[LobbyGadgetType.FROSTY_HAMMER].name .. " Lobby Gadget",
            image = getItemMeta(ItemType.FROSTY_HAMMER).image,
            currency = EventCurrencyType.XMAS_TOKEN,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.FROSTY_HAMMER
                }
            }
        },
        [EventShopItem.TWO_YEAR_EMOTE_1] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TWO_YEAR_BAKER].name .. " Emote",
            image = EmoteMeta[EmoteType.TWO_YEAR_BAKER].image,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    emote = EmoteType.TWO_YEAR_BAKER
                }
            }
        },
        [EventShopItem.TWO_YEAR_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TWO_YEAR_LUCIA].name .. " Emote",
            image = EmoteMeta[EmoteType.TWO_YEAR_LUCIA].image,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    emote = EmoteType.TWO_YEAR_LUCIA
                }
            }
        },
        [EventShopItem.TWO_YEAR_EMOTE_3] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TWO_YEAR_BARB].name .. " Emote",
            image = EmoteMeta[EmoteType.TWO_YEAR_BARB].image,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    emote = EmoteType.TWO_YEAR_BARB
                }
            }
        },
        [EventShopItem.TWO_YEAR_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TWO_YEAR_SPIRIT].name .. " Emote",
            image = EmoteMeta[EmoteType.TWO_YEAR_SPIRIT].image,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    emote = EmoteType.TWO_YEAR_SPIRIT
                }
            }
        },
        [EventShopItem.TWO_YEAR_EMOTE_5] = {
            price = 2000,
            name = EmoteMeta[EmoteType.TWO_YEAR_BEE].name .. " Emote",
            image = EmoteMeta[EmoteType.TWO_YEAR_BEE].image,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    emote = EmoteType.TWO_YEAR_BEE
                }
            }
        },
        [EventShopItem.TWO_YEAR_TITLE_1] = {
            price = 6000,
            name = tostring(TitleMeta[TitleType.PARTY].name) .. " Title",
            textImage = TitleMeta[TitleType.PARTY].text,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    title = TitleType.PARTY
                }
            }
        },
        [EventShopItem.TWO_YEAR_TITLE_2] = {
            price = 2000,
            name = tostring(TitleMeta[TitleType.BIRTHDAY].name) .. " Title",
            textImage = TitleMeta[TitleType.BIRTHDAY].text,
            currency = EventCurrencyType.TWO_YEAR_COIN,
            items = {
                {
                    title = TitleType.BIRTHDAY
                }
            }
        },
        [EventShopItem.HW_2023_TITLE_1] = {
            price = 5000,
            name = TitleMeta[TitleType.PUMPKIN].text .. " Title",
            textImage = TitleMeta[TitleType.PUMPKIN].text,
            items = {
                {
                    title = TitleType.PUMPKIN
                }
            }
        },
        [EventShopItem.HW_2023_TITLE_2] = {
            price = 5000,
            name = TitleMeta[TitleType.CURSED].text .. " Title",
            textImage = TitleMeta[TitleType.CURSED].text,
            items = {
                {
                    title = TitleType.CURSED
                }
            }
        },
        [EventShopItem.HW_2023_TITLE_3] = {
            price = 10000,
            name = TitleMeta[TitleType.SKULL_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SKULL_EMOJI].text,
            items = {
                {
                    title = TitleType.SKULL_EMOJI
                }
            }
        },
        [EventShopItem.HW_2023_TITLE_4] = {
            price = 4000,
            name = TitleMeta[TitleType.WITCH].text .. " Title",
            textImage = TitleMeta[TitleType.WITCH].text,
            items = {
                {
                    title = TitleType.WITCH
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_1] = {
            price = 4000,
            name = EmoteMeta[EmoteType.CORRUPTED_RAGE_BLADE].name .. " Emote",
            image = EmoteMeta[EmoteType.CORRUPTED_RAGE_BLADE].image,
            items = {
                {
                    emote = EmoteType.CORRUPTED_RAGE_BLADE
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.GOMPY_ROCK].name .. " Emote",
            image = EmoteMeta[EmoteType.GOMPY_ROCK].image,
            items = {
                {
                    emote = EmoteType.GOMPY_ROCK
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.HW_YUZI_LAUGH].name .. " Emote",
            image = EmoteMeta[EmoteType.HW_YUZI_LAUGH].image,
            items = {
                {
                    emote = EmoteType.HW_YUZI_LAUGH
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_4] = {
            price = 4000,
            name = EmoteMeta[EmoteType.HW_YUZI_PIN].name .. " Emote",
            image = EmoteMeta[EmoteType.HW_YUZI_PIN].image,
            items = {
                {
                    emote = EmoteType.HW_YUZI_PIN
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_5] = {
            price = 2000,
            name = EmoteMeta[EmoteType.LUCIA_CANDY].name .. " Emote",
            image = EmoteMeta[EmoteType.LUCIA_CANDY].image,
            items = {
                {
                    emote = EmoteType.LUCIA_CANDY
                }
            }
        },
        [EventShopItem.HW_2023_EMOTE_6] = {
            price = 2000,
            name = EmoteMeta[EmoteType.PUMPKIN_BOMB].name .. " Emote",
            image = EmoteMeta[EmoteType.PUMPKIN_BOMB].image,
            items = {
                {
                    emote = EmoteType.PUMPKIN_BOMB
                }
            }
        },
        [EventShopItem.HW_2024_TITLE_1] = {
            price = 10000,
            name = TitleMeta[TitleType.SPIDER_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SPIDER_EMOJI].text,
            items = {
                {
                    title = TitleType.SPIDER_EMOJI
                }
            }
        },
        [EventShopItem.HW_2024_TITLE_2] = {
            price = 5000,
            name = TitleMeta[TitleType.MONSTER].text .. " Title",
            textImage = TitleMeta[TitleType.MONSTER].text,
            items = {
                {
                    title = TitleType.MONSTER
                }
            }
        },
        [EventShopItem.HW_2024_TITLE_3] = {
            price = 5000,
            name = TitleMeta[TitleType.ARACHNID].text .. " Title",
            textImage = TitleMeta[TitleType.ARACHNID].text,
            items = {
                {
                    title = TitleType.ARACHNID
                }
            }
        },
        [EventShopItem.HW_2024_TITLE_4] = {
            price = 4000,
            name = TitleMeta[TitleType.SCARY].text .. " Title",
            textImage = TitleMeta[TitleType.SCARY].text,
            items = {
                {
                    title = TitleType.SCARY
                }
            }
        },
        [EventShopItem.HW_2024_TITLE_5] = {
            price = 5000,
            name = TitleMeta[TitleType.SPIDER_SQUASHER].text .. " Title",
            textImage = TitleMeta[TitleType.SPIDER_SQUASHER].text,
            items = {
                {
                    title = TitleType.SPIDER_SQUASHER
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_1] = {
            price = 4000,
            name = EmoteMeta[EmoteType.WITCH_NOM].name .. " Emote",
            image = EmoteMeta[EmoteType.WITCH_NOM].image,
            items = {
                {
                    emote = EmoteType.WITCH_NOM
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.WRENS_NIGHTMARE].name .. " Emote",
            image = EmoteMeta[EmoteType.WRENS_NIGHTMARE].image,
            items = {
                {
                    emote = EmoteType.WRENS_NIGHTMARE
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.WITCHS_WRATH].name .. " Emote",
            image = EmoteMeta[EmoteType.WITCHS_WRATH].image,
            items = {
                {
                    emote = EmoteType.WITCHS_WRATH
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.WREN_LAUGH].name .. " Emote",
            image = EmoteMeta[EmoteType.WREN_LAUGH].image,
            items = {
                {
                    emote = EmoteType.WREN_LAUGH
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_5] = {
            price = 4000,
            name = EmoteMeta[EmoteType.MUMMY].name .. " Emote",
            image = EmoteMeta[EmoteType.MUMMY].image,
            items = {
                {
                    emote = EmoteType.MUMMY
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_6] = {
            price = 2000,
            name = EmoteMeta[EmoteType.CANDY_PLEASE].name .. " Emote",
            image = EmoteMeta[EmoteType.CANDY_PLEASE].image,
            items = {
                {
                    emote = EmoteType.CANDY_PLEASE
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_7] = {
            price = 2000,
            name = EmoteMeta[EmoteType.WITCH_LAUGH].name .. " Emote",
            image = EmoteMeta[EmoteType.WITCH_LAUGH].image,
            items = {
                {
                    emote = EmoteType.WITCH_LAUGH
                }
            }
        },
        [EventShopItem.HW_2024_EMOTE_8] = {
            price = 2000,
            name = EmoteMeta[EmoteType.WITHERED_ELDERTREE].name .. " Emote",
            image = EmoteMeta[EmoteType.WITHERED_ELDERTREE].image,
            items = {
                {
                    emote = EmoteType.WITHERED_ELDERTREE
                }
            }
        },
        [EventShopItem.MUMMY_NAZAR_KITSKIN] = {
            price = 15000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.MUMMY_NAZAR].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.MUMMY_NAZAR].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.MUMMY_NAZAR
                }
            }
        },
        [EventShopItem.GREAT_WOLF_SILAS_KITSKIN] = {
            price = 15000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.GREAT_WOLF_SILAS].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.GREAT_WOLF_SILAS].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.GREAT_WOLF_SILAS
                }
            }
        },
        [EventShopItem.HALLOWEEN_WREN_KITSKIN] = {
            price = 15000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.HALLOWEEN_WREN].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.HALLOWEEN_WREN].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.HALLOWEEN_WREN
                }
            }
        },
        [EventShopItem.WITCH_KAIDA] = {
            price = 15000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.WITCH_KAIDA].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.WITCH_KAIDA].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.WITCH_KAIDA
                }
            }
        },
        [EventShopItem.GHOSTIFY_BED_BREAK] = {
            price = 10000,
            name = BedBreakEffectMeta[BedBreakEffectType.GHOSTIFY].name .. " Bed Break",
            image = BedBreakEffectMeta[BedBreakEffectType.GHOSTIFY].image,
            items = {
                {
                    bedBreakEffect = BedBreakEffectType.GHOSTIFY
                }
            }
        },
        [EventShopItem.SPIDER_QUEEN_SPIDER_PET] = {
            price = 10000,
            name = LobbyGadgetMeta[LobbyGadgetType.HALLOWEEN_2024_SPIDER].name .. " Pet",
            image = LobbyGadgetMeta[LobbyGadgetType.HALLOWEEN_2024_SPIDER].image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.HALLOWEEN_2024_SPIDER
                }
            }
        },
        [EventShopItem.WEBBED_UP_KILL_EFFECT] = {
            name = "Webbed Up Kill Effect",
            price = 10000,
            image = KillEffectMeta[KillEffectType.WEBBED_UP].image,
            items = {
                {
                    killEffect = KillEffectType.WEBBED_UP
                }
            }
        },
        [EventShopItem.SKELETON_KILL_EFFECT] = {
            name = "Skeleton Kill Effect",
            price = 10000,
            image = KillEffectMeta[KillEffectType.SKELETON].image,
            items = {
                {
                    killEffect = KillEffectType.SKELETON
                }
            }
        },
        [EventShopItem.SOULLEAVE_KILL_EFFECT] = {
            name = "Soul Leave Kill Effect",
            price = 20000,
            image = KillEffectMeta[KillEffectType.SOUL_LEAVE].image,
            items = {
                {
                    killEffect = KillEffectType.SOUL_LEAVE
                }
            }
        },
        [EventShopItem.CORRUPTED_BARBARIAN_KITSKIN] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.BARBARIAN_CORRUPTED].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.BARBARIAN_CORRUPTED].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.BARBARIAN_CORRUPTED
                }
            }
        },
        [EventShopItem.XMAS_23_TITLE_1] = {
            price = 10000,
            name = TitleMeta[TitleType.FESTIVE].text .. " Title",
            textImage = TitleMeta[TitleType.FESTIVE].text,
            items = {
                {
                    title = TitleType.FESTIVE
                }
            }
        },
        [EventShopItem.XMAS_23_TITLE_2] = {
            price = 4000,
            name = TitleMeta[TitleType.CHEERFUL].text .. " Title",
            textImage = TitleMeta[TitleType.CHEERFUL].text,
            items = {
                {
                    title = TitleType.CHEERFUL
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_1] = {
            price = 2000,
            name = EmoteMeta[EmoteType.BAKER_HOLIDAY_EAT].name .. " Emote",
            image = EmoteMeta[EmoteType.BAKER_HOLIDAY_EAT].image,
            items = {
                {
                    emote = EmoteType.BAKER_HOLIDAY_EAT
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.COZY_MELODY_SMILE].name .. " Emote",
            image = EmoteMeta[EmoteType.COZY_MELODY_SMILE].image,
            items = {
                {
                    emote = EmoteType.COZY_MELODY_SMILE
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.FROSTY_BALLER].name .. " Emote",
            image = EmoteMeta[EmoteType.FROSTY_BALLER].image,
            items = {
                {
                    emote = EmoteType.FROSTY_BALLER
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.GINGERBREAD_MAN_RAGE].name .. " Emote",
            image = EmoteMeta[EmoteType.GINGERBREAD_MAN_RAGE].image,
            items = {
                {
                    emote = EmoteType.GINGERBREAD_MAN_RAGE
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_5] = {
            price = 2000,
            name = EmoteMeta[EmoteType.KRAMPUS_EMBER].name .. " Emote",
            image = EmoteMeta[EmoteType.KRAMPUS_EMBER].image,
            items = {
                {
                    emote = EmoteType.KRAMPUS_EMBER
                }
            }
        },
        [EventShopItem.XMAS_23_EMOTE_6] = {
            price = 4000,
            name = EmoteMeta[EmoteType.YETI_GIFT].name .. " Emote",
            image = EmoteMeta[EmoteType.YETI_GIFT].image,
            items = {
                {
                    emote = EmoteType.YETI_GIFT
                }
            }
        },
        [EventShopItem.ELDRIC_CHRISTMAS_SPIRIT_KITSKIN] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.WARLOCK_CHRISTMAS_SPIRIT].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.WARLOCK_CHRISTMAS_SPIRIT].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.WARLOCK_CHRISTMAS_SPIRIT
                }
            }
        },
        [EventShopItem.MILO_GRINCH_KITSKIN] = {
            price = 2,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.MILO_GRINCH].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.MILO_GRINCH].renderImage,
            currency = EventCurrencyType.XMAS_RED_TOKEN_2023,
            items = {
                {
                    kitSkin = BedwarsKitSkin.MILO_GRINCH
                }
            },
            tier = EventShopItemTier.LEGENDARY
        },
        [EventShopItem.MELODY_COZY_KITSKIN] = {
            name = "Holiday Cozy Melody Kit Skin",
            price = 20000,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.MELODY_HOLIDAY_COZY].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.MELODY_HOLIDAY_COZY
                }
            }
        },
        [EventShopItem.SUMMON_SNOW_ANIMATED_EMOTE] = {
            price = 15000,
            name = EmoteMeta[EmoteType.SUMMON_SNOW].name .. " Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.SUMMON_SNOW].animation.type],
            items = {
                {
                    emote = EmoteType.SUMMON_SNOW
                }
            }
        },
        [EventShopItem.PENGUIN_CRUSH_KILL_EFFECT] = {
            price = 15000,
            name = KillEffectMeta[KillEffectType.PENGUIN_CRUSH].name .. " Kill Effect",
            image = KillEffectMeta[KillEffectType.PENGUIN_CRUSH].image,
            items = {
                {
                    killEffect = KillEffectType.PENGUIN_CRUSH
                }
            }
        },
        [EventShopItem.SNOWBALL_LAUNCHER_LOBBY_GADGET] = {
            price = 15000,
            name = LobbyGadgetMeta[LobbyGadgetType.SNOWBALL_LAUNCHER].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.SNOWBALL_LAUNCHER].image,
            currency = EventCurrencyType.XMAS_TOKEN_2023,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.SNOWBALL_LAUNCHER
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_1] = {
            price = 4000,
            name = EmoteMeta[EmoteType.YUZI_FIRECRACKERS].name .. " Emote",
            image = EmoteMeta[EmoteType.YUZI_FIRECRACKERS].image,
            items = {
                {
                    emote = EmoteType.YUZI_FIRECRACKERS
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_2] = {
            price = 4000,
            name = EmoteMeta[EmoteType.LUNAR_DRAGON_ARCHER].name .. " Emote",
            image = EmoteMeta[EmoteType.LUNAR_DRAGON_ARCHER].image,
            items = {
                {
                    emote = EmoteType.LUNAR_DRAGON_ARCHER
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_3] = {
            price = 6000,
            name = EmoteMeta[EmoteType.LUNAR_XUROT_MEME].name .. " Emote",
            image = EmoteMeta[EmoteType.LUNAR_XUROT_MEME].image,
            items = {
                {
                    emote = EmoteType.LUNAR_XUROT_MEME
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_4] = {
            price = 4000,
            name = EmoteMeta[EmoteType.DRAGON_KIT_DUEL].name .. " Emote",
            image = EmoteMeta[EmoteType.DRAGON_KIT_DUEL].image,
            items = {
                {
                    emote = EmoteType.DRAGON_KIT_DUEL
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_5] = {
            price = 4000,
            name = EmoteMeta[EmoteType.LUNAR_FREIYA_CAT].name .. " Emote",
            image = EmoteMeta[EmoteType.LUNAR_FREIYA_CAT].image,
            items = {
                {
                    emote = EmoteType.LUNAR_FREIYA_CAT
                }
            }
        },
        [EventShopItem.LNY_24_EMOTE_6] = {
            price = 4000,
            name = EmoteMeta[EmoteType.LUNAR_FREIYA_CELEBRATION].name .. " Emote",
            image = EmoteMeta[EmoteType.LUNAR_FREIYA_CELEBRATION].image,
            items = {
                {
                    emote = EmoteType.LUNAR_FREIYA_CELEBRATION
                }
            }
        },
        [EventShopItem.LNY_24_TITLE_1] = {
            price = 4000,
            name = TitleMeta[TitleType.GOOD_LUCK].text .. " Title",
            textImage = TitleMeta[TitleType.GOOD_LUCK].text,
            items = {
                {
                    title = TitleType.GOOD_LUCK
                }
            }
        },
        [EventShopItem.LNY_24_TITLE_2] = {
            price = 6000,
            name = TitleMeta[TitleType.PROSPEROUS].text .. " Title",
            textImage = TitleMeta[TitleType.PROSPEROUS].text,
            items = {
                {
                    title = TitleType.PROSPEROUS
                }
            }
        },
        [EventShopItem.LNY_24_TITLE_3] = {
            price = 4000,
            name = TitleMeta[TitleType.LONGEVITY].text .. " Title",
            textImage = TitleMeta[TitleType.LONGEVITY].text,
            items = {
                {
                    title = TitleType.LONGEVITY
                }
            }
        },
        [EventShopItem.LNY_24_TITLE_4] = {
            price = 4000,
            name = TitleMeta[TitleType.RED_ENVELOPE].text .. " Title",
            textImage = TitleMeta[TitleType.RED_ENVELOPE].text,
            items = {
                {
                    title = TitleType.RED_ENVELOPE
                }
            }
        },
        [EventShopItem.LNY_24_TITLE_5] = {
            price = 4000,
            name = TitleMeta[TitleType.RED_PAPER_LANTERN].text .. " Title",
            textImage = TitleMeta[TitleType.RED_PAPER_LANTERN].text,
            items = {
                {
                    title = TitleType.RED_PAPER_LANTERN
                }
            }
        },
        [EventShopItem.LNY_24_KITSKIN_1] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.ARCHER_LUNAR_DRAGON].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.ARCHER_LUNAR_DRAGON].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.ARCHER_LUNAR_DRAGON
                }
            }
        },
        [EventShopItem.LNY_24_KILL_EFFECT_1] = {
            price = 15000,
            name = KillEffectMeta[KillEffectType.LUNAR_DRAGON].name .. " Kill Effect",
            image = KillEffectMeta[KillEffectType.LUNAR_DRAGON].image,
            items = {
                {
                    killEffect = KillEffectType.LUNAR_DRAGON
                }
            }
        },
        [EventShopItem.LNY_24_ANIMATED_EMOTE_1] = {
            price = 15000,
            name = EmoteMeta[EmoteType.COIN_FOUNTAIN].name .. " Animated Emote",
            image = images.locker.emotes.Event.lny_2024.lny_24_animated_emote_1_image,
            items = {
                {
                    emote = EmoteType.COIN_FOUNTAIN
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_BALLOON_LOBBY_GADGET] = {
            price = 15000,
            name = LobbyGadgetMeta[LobbyGadgetType.ANNIVERSARY_BALLOONS].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.ANNIVERSARY_BALLOONS].image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.ANNIVERSARY_BALLOONS
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_PARTY_HAT_LOBBY_GADGET] = {
            price = 15000,
            name = LobbyGadgetMeta[LobbyGadgetType.PARTY_HAT_LAUNCHER].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.PARTY_HAT_LAUNCHER].image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.PARTY_HAT_LAUNCHER
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_KILL_EFFECT_1] = {
            price = 15000,
            name = KillEffectMeta[KillEffectType.FLOAT_AWAY].name .. " Kill Effect",
            image = KillEffectMeta[KillEffectType.FLOAT_AWAY].image,
            items = {
                {
                    killEffect = KillEffectType.FLOAT_AWAY
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_TITLE_1] = {
            price = 2000,
            name = TitleMeta[TitleType.THREE_YEAR_ANNIVERSARY].text .. " Title",
            textImage = TitleMeta[TitleType.THREE_YEAR_ANNIVERSARY].text,
            items = {
                {
                    title = TitleType.THREE_YEAR_ANNIVERSARY
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_TITLE_2] = {
            price = 4000,
            name = TitleMeta[TitleType.SQUAD_UP].text .. " Title",
            textImage = TitleMeta[TitleType.SQUAD_UP].text,
            items = {
                {
                    title = TitleType.SQUAD_UP
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_TITLE_3] = {
            price = 4000,
            name = TitleMeta[TitleType.TRIPLE_THREAT].text .. " Title",
            textImage = TitleMeta[TitleType.TRIPLE_THREAT].text,
            items = {
                {
                    title = TitleType.TRIPLE_THREAT
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_CONGA_EMOTE] = {
            price = 15000,
            name = EmoteMeta[EmoteType.CONGA_LINE].name .. " Emote",
            image = EmoteMeta[EmoteType.CONGA_LINE].image,
            animation = ProdAnimations[EmoteMeta[EmoteType.CONGA_LINE].animation.type],
            items = {
                {
                    emote = EmoteType.CONGA_LINE
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BEKZAT] = {
            price = 4000,
            name = EmoteMeta[EmoteType.THREE_YEAR_BEKZAT].name .. " Emote",
            image = EmoteMeta[EmoteType.THREE_YEAR_BEKZAT].image,
            items = {
                {
                    emote = EmoteType.THREE_YEAR_BEKZAT
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BARBARIAN] = {
            price = 4000,
            name = EmoteMeta[EmoteType.THREE_YEAR_BARBARIAN].name .. " Emote",
            image = EmoteMeta[EmoteType.THREE_YEAR_BARBARIAN].image,
            items = {
                {
                    emote = EmoteType.THREE_YEAR_BARBARIAN
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_LYLA] = {
            price = 4000,
            name = EmoteMeta[EmoteType.THREE_YEAR_LYLA].name .. " Emote",
            image = EmoteMeta[EmoteType.THREE_YEAR_LYLA].image,
            items = {
                {
                    emote = EmoteType.THREE_YEAR_LYLA
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_CAKE_FACE] = {
            price = 4000,
            name = EmoteMeta[EmoteType.THREE_YEAR_CAKE_FACE].name .. " Emote",
            image = EmoteMeta[EmoteType.THREE_YEAR_CAKE_FACE].image,
            items = {
                {
                    emote = EmoteType.THREE_YEAR_CAKE_FACE
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_EMOTE_BAKER] = {
            price = 4000,
            name = EmoteMeta[EmoteType.THREE_YEAR_BAKER].name .. " Emote",
            image = EmoteMeta[EmoteType.THREE_YEAR_BAKER].image,
            items = {
                {
                    emote = EmoteType.THREE_YEAR_BAKER
                }
            }
        },
        [EventShopItem.THREE_YEAR_ANNIVERSARY_KIT_SKIN_1] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.WIZARD_ANNIVERSARY].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.WIZARD_ANNIVERSARY].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.WIZARD_ANNIVERSARY
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_1] = {
            price = 4000,
            name = EmoteMeta[EmoteType.VULCAN_ASK].name .. " Emote",
            image = EmoteMeta[EmoteType.VULCAN_ASK].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.VULCAN_ASK
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_2] = {
            price = 4000,
            name = EmoteMeta[EmoteType.VULCAN_BRAINFREEZE].name .. " Emote",
            image = EmoteMeta[EmoteType.VULCAN_BRAINFREEZE].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.VULCAN_BRAINFREEZE
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.MILO_SPLASH].name .. " Emote",
            image = EmoteMeta[EmoteType.MILO_SPLASH].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.MILO_SPLASH
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_4] = {
            price = 4000,
            name = EmoteMeta[EmoteType.MILO_SANDCASTLE].name .. " Emote",
            image = EmoteMeta[EmoteType.MILO_SANDCASTLE].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.MILO_SANDCASTLE
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_5] = {
            price = 4000,
            name = EmoteMeta[EmoteType.INFERNAL_SURFER_WINK].name .. " Emote",
            image = EmoteMeta[EmoteType.INFERNAL_SURFER_WINK].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.INFERNAL_SURFER_WINK
                }
            }
        },
        [EventShopItem.SUMMER_24_EMOTE_6] = {
            price = 4000,
            name = EmoteMeta[EmoteType.SHEILA_VOLLEYBALL].name .. " Emote",
            image = EmoteMeta[EmoteType.SHEILA_VOLLEYBALL].image,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.SHEILA_VOLLEYBALL
                }
            }
        },
        [EventShopItem.SUMMER_24_KIT_SKIN_1] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.MILO_AQUATIC].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.MILO_AQUATIC].renderImage,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.MILO_AQUATIC
                }
            }
        },
        [EventShopItem.SUMMER_24_KIT_SKIN_2] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.SHIELDER_SUMMER].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.SHIELDER_SUMMER].renderImage,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.SHIELDER_SUMMER
                }
            }
        },
        [EventShopItem.SUMMER_24_KIT_SKIN_3] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.MELODY_SIREN].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.MELODY_SIREN].renderImage,
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.MELODY_SIREN
                }
            }
        },
        [EventShopItem.SUMMER_24_ANIMATED_EMOTE_1] = {
            price = 15000,
            name = EmoteMeta[EmoteType.ICY_DELIGHT].name .. " Animated Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.ICY_DELIGHT].animation.type],
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.ICY_DELIGHT
                }
            }
        },
        [EventShopItem.SUMMER_24_ANIMATED_EMOTE_2] = {
            price = 15000,
            name = EmoteMeta[EmoteType.CRAB_DANCE].name .. " Animated Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.CRAB_DANCE].animation.type],
            currency = EventCurrencyType.SUMMER_2024_CURRENCY,
            items = {
                {
                    emote = EmoteType.CRAB_DANCE
                }
            }
        },
        [EventShopItem.SUMMER_24_KILL_EFFECT_1] = {
            name = "Summer Pet Kill Effect",
            price = 15000,
            image = KillEffectMeta[KillEffectType.SUMMER_PET_DANCE].image,
            items = {
                {
                    killEffect = KillEffectType.SUMMER_PET_DANCE
                }
            }
        },
        [EventShopItem.SUMMER_24_BEACHBALL_LOBBY_GADGET] = {
            price = 8000,
            name = LobbyGadgetMeta[LobbyGadgetType.BEACHBALL].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.BEACHBALL].image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.BEACHBALL
                }
            }
        },
        [EventShopItem.SUMMER_24_TITLE_1] = {
            price = 3000,
            name = TitleMeta[TitleType.SUNS_OUT_GUNS_OUT].text .. " Title",
            textImage = TitleMeta[TitleType.SUNS_OUT_GUNS_OUT].text,
            items = {
                {
                    title = TitleType.SUNS_OUT_GUNS_OUT
                }
            }
        },
        [EventShopItem.SUMMER_24_TITLE_2] = {
            price = 3000,
            name = TitleMeta[TitleType.SUNGLASSES_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SUNGLASSES_EMOJI].text,
            items = {
                {
                    title = TitleType.SUNGLASSES_EMOJI
                }
            }
        },
        [EventShopItem.SUMMER_24_TITLE_3] = {
            price = 3000,
            name = TitleMeta[TitleType.SALTY].text .. " Title",
            textImage = TitleMeta[TitleType.SALTY].text,
            items = {
                {
                    title = TitleType.SALTY
                }
            }
        },
        [EventShopItem.LNY_25_EMOTE_2] = {
            price = 2000,
            name = EmoteMeta[EmoteType.BUILDER_RED_ENVELOPE].name .. " Emote",
            image = EmoteMeta[EmoteType.BUILDER_RED_ENVELOPE].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.BUILDER_RED_ENVELOPE
                }
            }
        },
        [EventShopItem.LNY_25_EMOTE_3] = {
            price = 2000,
            name = EmoteMeta[EmoteType.YUZI_RED_ENVELOPE].name .. " Emote",
            image = EmoteMeta[EmoteType.YUZI_RED_ENVELOPE].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.YUZI_RED_ENVELOPE
                }
            }
        },
        [EventShopItem.LNY_25_EMOTE_4] = {
            price = 2000,
            name = EmoteMeta[EmoteType.LIAN_LNY_CELEBRATE].name .. " Emote",
            image = EmoteMeta[EmoteType.LIAN_LNY_CELEBRATE].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.LIAN_LNY_CELEBRATE
                }
            }
        },
        [EventShopItem.LNY_25_EMOTE_5] = {
            price = 2000,
            name = EmoteMeta[EmoteType.LUNAR_HANNAH_FIREWORKS].name .. " Emote",
            image = EmoteMeta[EmoteType.LUNAR_HANNAH_FIREWORKS].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.LUNAR_HANNAH_FIREWORKS
                }
            }
        },
        [EventShopItem.LNY_25_EMOTE_6] = {
            price = 2000,
            name = EmoteMeta[EmoteType.YUZI_LNY_LANTERNS].name .. " Emote",
            image = EmoteMeta[EmoteType.YUZI_LNY_LANTERNS].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.YUZI_LNY_LANTERNS
                }
            }
        },
        [EventShopItem.LNY_25_KIT_SKIN_1] = {
            price = 15000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.HANNAH_LUNAR].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.HANNAH_LUNAR].renderImage,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.HANNAH_LUNAR
                }
            }
        },
        [EventShopItem.LNY_25_ANIMATED_EMOTE_1] = {
            price = 10000,
            name = EmoteMeta[EmoteType.PAPER_LANTERN_RELEASE].name .. " Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.PAPER_LANTERN_RELEASE].animation.type],
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.PAPER_LANTERN_RELEASE
                }
            }
        },
        [EventShopItem.LNY_LOBBY_GADGET_1] = {
            price = 10000,
            name = LobbyGadgetMeta[LobbyGadgetType.LNY_2025_GOLDEN_SNAKE].name .. " Pet",
            image = LobbyGadgetMeta[LobbyGadgetType.LNY_2025_GOLDEN_SNAKE].image,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.LNY_2025_GOLDEN_SNAKE
                }
            }
        },
        [EventShopItem.LNY_25_TITLE_1] = {
            price = 2000,
            name = TitleMeta[TitleType.SNAKE_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SNAKE_EMOJI].text,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    title = TitleType.SNAKE_EMOJI
                }
            }
        },
        [EventShopItem.LNY_25_TITLE_2] = {
            price = 2000,
            name = TitleMeta[TitleType.VIPER].text .. " Title",
            textImage = TitleMeta[TitleType.VIPER].text,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    title = TitleType.VIPER
                }
            }
        },
        [EventShopItem.LNY_25_TITLE_3] = {
            price = 2000,
            name = TitleMeta[TitleType.VENOM].text .. " Title",
            textImage = TitleMeta[TitleType.VENOM].text,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    title = TitleType.VENOM
                }
            }
        },
        [EventShopItem.LNY_25_TITLE_4] = {
            price = 3000,
            name = TitleMeta[TitleType.FANG].text .. " Title",
            textImage = TitleMeta[TitleType.FANG].text,
            currency = EventCurrencyType.LNY_2025_CURRENCY,
            items = {
                {
                    title = TitleType.FANG
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_1] = {
            price = 4000,
            name = EmoteMeta[EmoteType.LIFEGUARD_LASSY_WARNING].name .. " Emote",
            image = EmoteMeta[EmoteType.LIFEGUARD_LASSY_WARNING].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.LIFEGUARD_LASSY_WARNING
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_2] = {
            price = 4000,
            name = EmoteMeta[EmoteType.MARTIN_HYDRATE].name .. " Emote",
            image = EmoteMeta[EmoteType.MARTIN_HYDRATE].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.MARTIN_HYDRATE
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_3] = {
            price = 4000,
            name = EmoteMeta[EmoteType.TIDAL_WREN_SHINY].name .. " Emote",
            image = EmoteMeta[EmoteType.TIDAL_WREN_SHINY].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.TIDAL_WREN_SHINY
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_4] = {
            price = 4000,
            name = EmoteMeta[EmoteType.CRYPTWRECKED_SALUTE].name .. " Emote",
            image = EmoteMeta[EmoteType.CRYPTWRECKED_SALUTE].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.CRYPTWRECKED_SALUTE
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_5] = {
            price = 4000,
            name = EmoteMeta[EmoteType.TIDAL_WREN_CHEERS].name .. " Emote",
            image = EmoteMeta[EmoteType.TIDAL_WREN_CHEERS].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.TIDAL_WREN_CHEERS
                }
            }
        },
        [EventShopItem.SUMMER_25_EMOTE_6] = {
            price = 4000,
            name = EmoteMeta[EmoteType.LIFEGUARD_LASSY_CHILLING].name .. " Emote",
            image = EmoteMeta[EmoteType.LIFEGUARD_LASSY_CHILLING].image,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.LIFEGUARD_LASSY_CHILLING
                }
            }
        },
        [EventShopItem.SUMMER_25_KIT_SKIN_1] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.CRYPTWRECKED].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.CRYPTWRECKED].renderImage,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.CRYPTWRECKED
                }
            }
        },
        [EventShopItem.SUMMER_25_KIT_SKIN_2] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.TIDAL_WREN].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.TIDAL_WREN].renderImage,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.TIDAL_WREN
                }
            }
        },
        [EventShopItem.SUMMER_25_KIT_SKIN_3] = {
            price = 20000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.BIGMAN_REEF].name .. " Kit Skin",
            image = BedwarsKitSkinMeta[BedwarsKitSkin.BIGMAN_REEF].renderImage,
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    kitSkin = BedwarsKitSkin.BIGMAN_REEF
                }
            }
        },
        [EventShopItem.SUMMER_25_ANIMATED_EMOTE_1] = {
            price = 15000,
            name = EmoteMeta[EmoteType.PIRATE_TREASURE].name .. " Animated Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.PIRATE_TREASURE].animation.type],
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.PIRATE_TREASURE
                }
            }
        },
        [EventShopItem.SUMMER_25_ANIMATED_EMOTE_2] = {
            price = 15000,
            name = EmoteMeta[EmoteType.BEACH_VOLLEY_BALL].name .. " Animated Emote",
            animation = ProdAnimations[EmoteMeta[EmoteType.BEACH_VOLLEY_BALL].animation.type],
            currency = EventCurrencyType.SUMMER_2025_CURRENCY,
            items = {
                {
                    emote = EmoteType.BEACH_VOLLEY_BALL
                }
            }
        },
        [EventShopItem.SUMMER_25_KILL_EFFECT_1] = {
            name = "Shark Bite Kill Effect",
            price = 15000,
            image = KillEffectMeta[KillEffectType.SHARK].image,
            items = {
                {
                    killEffect = KillEffectType.SHARK
                }
            }
        },
        [EventShopItem.SUMMER_25_BED_BREAK_EFFECT_1] = {
            price = 15000,
            name = BedBreakEffectMeta[BedBreakEffectType.CONFETTI].name .. " Bed Break",
            image = BedBreakEffectMeta[BedBreakEffectType.CONFETTI].image,
            items = {
                {
                    bedBreakEffect = BedBreakEffectType.CONFETTI
                }
            }
        },
        [EventShopItem.SUMMER_25_WATER_GUN_LOBBY_GADGET] = {
            price = 8000,
            name = LobbyGadgetMeta[LobbyGadgetType.WATER_GUN].name .. " Lobby Gadget",
            image = LobbyGadgetMeta[LobbyGadgetType.WATER_GUN].image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.WATER_GUN
                }
            }
        },
        [EventShopItem.SUMMER_25_TITLE_1] = {
            price = 3000,
            name = TitleMeta[TitleType.WAVEMAKER].text .. " Title",
            textImage = TitleMeta[TitleType.WAVEMAKER].text,
            items = {
                {
                    title = TitleType.WAVEMAKER
                }
            }
        },
        [EventShopItem.SUMMER_25_TITLE_2] = {
            price = 3000,
            name = TitleMeta[TitleType.TREASURE_HUNTER].text .. " Title",
            textImage = TitleMeta[TitleType.TREASURE_HUNTER].text,
            items = {
                {
                    title = TitleType.TREASURE_HUNTER
                }
            }
        },
        [EventShopItem.SUMMER_25_TITLE_3] = {
            price = 3000,
            name = TitleMeta[TitleType.CASTAWAY].text .. " Title",
            textImage = TitleMeta[TitleType.CASTAWAY].text,
            items = {
                {
                    title = TitleType.CASTAWAY
                }
            }
        },
        [EventShopItem.INCARNATION_GRIM_REAPER] = {
            name = "Incarnation: Grim Reaper Emote",
            price = 2000,
            animation = ProdAnimations[AnimationType.HEAVENLY_SWORD_SWING],
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    emote = EmoteType.INCARNATION_GRIM_REAPER
                }
            },
            tier = EventShopItemTier.LEGENDARY
        },
        [EventShopItem.UNDERWORLD_ENVOY_INTERN] = {
            name = "Underworld Envoy Trainee Title",
            price = 10,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    title = TitleType.REAPER_INTERN
                }
            }
        },
        [EventShopItem.UNDERWORLD_ENVOY_AGENT] = {
            name = "Underworld Envoy Agent Title",
            price = 200,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    title = TitleType.REAPER_AGENT
                }
            }
        },
        [EventShopItem.UNDERWORLD_ENVOY_EMISSARY] = {
            name = "Underworld Envoy Emissary Title",
            price = 600,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    title = TitleType.REAPER_EMISSARY
                }
            }
        },
        [EventShopItem.EMOTE_GRIM_SKULL_HARVESTER] = {
            price = 20,
            name = EmoteMeta[EmoteType.GRIM_SKULL_HARVESTER].name .. " Emote",
            image = EmoteMeta[EmoteType.GRIM_SKULL_HARVESTER].image,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    emote = EmoteType.GRIM_SKULL_HARVESTER
                }
            }
        },
        [EventShopItem.EMOTE_GRIM_SKULL_EMOJI] = {
            price = 20,
            name = EmoteMeta[EmoteType.GRIM_SKULL_EMOJI].name .. " Emote",
            image = EmoteMeta[EmoteType.GRIM_SKULL_EMOJI].image,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    emote = EmoteType.GRIM_SKULL_EMOJI
                }
            }
        },
        [EventShopItem.GRIM_REAPER_RENTAL] = {
            name = "Grim Reaper Rental Ticket (3 Days)",
            price = 30,
            maxPurchasesPerEvent = 1,
            image = images.consumables.kit_rentals.grim_reaper.grim_reaper_rental_image,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_GRIM_REAPER
                    }
                }
            }
        },
        [EventShopItem.SKULL_DROP_LUCKY_CRATE] = {
            name = "Lucky Crate",
            price = 20,
            maxPurchasesPerEvent = 2,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.SKULLS,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_ANIMATED_EMOTE_1] = {
            price = 15000,
            name = EmoteMeta[EmoteType.THRILLER].name .. " Emote",
            image = EmoteMeta[EmoteType.THRILLER].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.THRILLER
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_ANIMATED_EMOTE_2] = {
            price = 15000,
            name = EmoteMeta[EmoteType.HEADS_OFF].name .. " Emote",
            image = EmoteMeta[EmoteType.HEADS_OFF].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.HEADS_OFF
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_1] = {
            price = 5000,
            name = EmoteMeta[EmoteType.WREN_TRICK_OR_TREAT].name .. " Emote",
            image = EmoteMeta[EmoteType.WREN_TRICK_OR_TREAT].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.WREN_TRICK_OR_TREAT
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_2] = {
            price = 5000,
            name = EmoteMeta[EmoteType.ALCHEMIST_PUMPKIN_STEW].name .. " Emote",
            image = EmoteMeta[EmoteType.ALCHEMIST_PUMPKIN_STEW].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.ALCHEMIST_PUMPKIN_STEW
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_3] = {
            price = 5000,
            name = EmoteMeta[EmoteType.WREN_COFFIN].name .. " Emote",
            image = EmoteMeta[EmoteType.WREN_COFFIN].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.WREN_COFFIN
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_4] = {
            price = 5000,
            name = EmoteMeta[EmoteType.KAIDA_WITCH_APPLE].name .. " Emote",
            image = EmoteMeta[EmoteType.KAIDA_WITCH_APPLE].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.KAIDA_WITCH_APPLE
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_IMAGE_EMOTE_5] = {
            price = 5000,
            name = EmoteMeta[EmoteType.GOMPY_SCARED].name .. " Emote",
            image = EmoteMeta[EmoteType.GOMPY_SCARED].image,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    emote = EmoteType.GOMPY_SCARED
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_TITLE_1] = {
            price = 5000,
            name = TitleMeta[TitleType.SCARED_EMOJI].text .. " Title",
            textImage = TitleMeta[TitleType.SCARED_EMOJI].text,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    title = TitleType.SCARED_EMOJI
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_TITLE_2] = {
            price = 5000,
            name = TitleMeta[TitleType.BAT_EMOJIS].text .. " Title",
            textImage = TitleMeta[TitleType.BAT_EMOJIS].text,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    title = TitleType.BAT_EMOJIS
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_TITLE_3] = {
            price = 5000,
            name = TitleMeta[TitleType.UNDEAD].text .. " Title",
            textImage = TitleMeta[TitleType.UNDEAD].text,
            currency = EventCurrencyType.CANDY_2025,
            items = {
                {
                    title = TitleType.UNDEAD
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_BATEXPLOSION_KILLEFFECT] = {
            name = "Bat-Splode Kill Effect",
            price = 20000,
            image = KillEffectMeta[KillEffectType.BAT].image,
            items = {
                {
                    killEffect = KillEffectType.BAT
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_BATEXPLOSION_BEDBREAKEFFECT] = {
            name = "Bat-Splode Bed Break Effect",
            price = 20000,
            image = BedBreakEffectMeta[BedBreakEffectType.BAT].image,
            items = {
                {
                    bedBreakEffect = BedBreakEffectType.BAT
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_WITCHPOLYMOPRH_KILLEFFECT] = {
            name = "Witch Polymorph Kill Effect",
            price = 20000,
            image = KillEffectMeta[KillEffectType.POLYMORPH].image,
            items = {
                {
                    killEffect = KillEffectType.POLYMORPH
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_CENTIPEDE_BEDBREAKEFFECT] = {
            name = "Centipede Bed Break Effect",
            price = 20000,
            image = BedBreakEffectMeta[BedBreakEffectType.CENTIPEDE].image,
            items = {
                {
                    bedBreakEffect = BedBreakEffectType.CENTIPEDE
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_JIANG_SHI_LIAN_KIT_SKIN] = {
            price = 25000,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.DRAGON_SWORD_JIANG_SHI].name .. " Kit Skin",
            currency = EventCurrencyType.CANDY_2025,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.DRAGON_SWORD_JIANG_SHI].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.DRAGON_SWORD_JIANG_SHI
                }
            }
        },
        [EventShopItem.HALLOWEEN_2025_DEMON_TRITON_KIT_SKIN] = {
            price = 2,
            name = BedwarsKitSkinMeta[BedwarsKitSkin.DEMON_TRITON].name .. " Kit Skin",
            currency = EventCurrencyType.RARE_CANDY_2025,
            image = BedwarsKitSkinMeta[BedwarsKitSkin.DEMON_TRITON].renderImage,
            items = {
                {
                    kitSkin = BedwarsKitSkin.DEMON_TRITON
                }
            },
            tier = EventShopItemTier.LEGENDARY
        },
        [EventShopItem.HALLOWEEN_2025_SKELETON_KIT] = {
            price = 3,
            name = BedwarsKitMeta[BedwarsKit.SKELETON].name .. " Kit",
            currency = EventCurrencyType.RARE_CANDY_2025,
            items = {
                {
                    kit = BedwarsKit.SKELETON
                }
            },
            tier = EventShopItemTier.LEGENDARY
        },
        [EventShopItem.METEOR_LUCKY_CRATE_1] = {
            name = "Lucky Crate",
            price = 5,
            maxPurchasesPerEvent = 3,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.METEOR_LUCKY_CRATE_2] = {
            name = "Lucky Crate",
            price = 7,
            maxPurchasesPerEvent = 1,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.METEOR_LUCKY_CRATE_3] = {
            name = "Lucky Crate",
            price = 10,
            maxPurchasesPerEvent = 1,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.METEOR_STAFF_LOBBY_GADGET] = {
            name = "Meteor Caller Staff Lobby Gadget",
            price = 30,
            maxPurchasesPerEvent = 1,
            image = BedwarsImageId.METEOR_STAFF,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.METEOR_CALLER_STAFF
                }
            }
        },
        [EventShopItem.AGNI_RENTAL_TICKET] = {
            name = "Agni Rental Ticket (3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            image = BedwarsImageId.AGNI_RENTAL,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_AGNI
                    }
                }
            }
        },
        [EventShopItem.SHIELDER_RENTAL_TICKET] = {
            name = "Infernal Shielder Rental Ticket (3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            image = BedwarsImageId.SHIELDER_RENTAL,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_INFERNAL_SHIELDER
                    }
                }
            }
        },
        [EventShopItem.PYRO_RENTAL_TICKET] = {
            name = "Pyro Rental Ticket (3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            image = BedwarsImageId.PYRO_RENTAL,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_PYRO
                    }
                }
            }
        },
        [EventShopItem.METEOR_KILL_EFFECT] = {
            name = "Meteor Kill Effect",
            price = 25,
            maxPurchasesPerEvent = 1,
            image = BedwarsImageId.METEOR,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    killEffect = KillEffectType.METEOR
                }
            }
        },
        [EventShopItem.METEOR_BED_COIN_50] = {
            name = "Bed Coins (50)",
            price = 1,
            maxPurchasesPerEvent = 40,
            image = BedwarsImageId.BED_COIN_ICON,
            currency = EventCurrencyType.METEOR_SHARD,
            items = {
                {
                    bedCoins = 50
                }
            }
        },
        [EventShopItem.BABY_PENGUIN_PET] = {
            price = 30,
            shopDisplayOrder = 0,
            name = LobbyGadgetMeta[LobbyGadgetType.BABY_PENGUIN].name .. " Pet",
            image = LobbyGadgetMeta[LobbyGadgetType.BABY_PENGUIN].image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.BABY_PENGUIN
                }
            }
        },
        [EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_1] = {
            name = "Lucky Crate",
            price = 5,
            maxPurchasesPerEvent = 2,
            shopDisplayOrder = 2,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_2] = {
            name = "Lucky Crate",
            price = 7,
            maxPurchasesPerEvent = 2,
            shopDisplayOrder = 3,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.PENGUIN_CATCHING_LUCKY_CRATE_3] = {
            name = "Lucky Crate",
            price = 9,
            maxPurchasesPerEvent = 2,
            shopDisplayOrder = 4,
            image = CrateMeta[CrateType.LEVEL_UP_CRATE].image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LEVEL_UP_CRATE
                    }
                }
            }
        },
        [EventShopItem.PENGUIN_CATCHING_BED_COIN_50] = {
            name = "Bed Coins (50)",
            price = 3,
            maxPurchasesPerEvent = 40,
            shopDisplayOrder = 9,
            image = BedwarsImageId.BED_COIN_ICON,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    bedCoins = 50
                }
            }
        },
        [EventShopItem.WEB_SHOOTER_LOBBY_GADGET] = {
            name = "Web Launcher Lobby Gadget",
            price = 30,
            maxPurchasesPerEvent = 1,
            shopDisplayOrder = 1,
            image = images.weapons.big_web_launcher_image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.WEB_SHOOTER
                }
            }
        },
        [EventShopItem.FREIYA_RENTAL_TICKET] = {
            name = "Rental Ticket Freiya(3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            shopDisplayOrder = 5,
            image = images.consumables.kit_rentals.freiya_rental_ticket_image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_FREIYA
                    }
                }
            }
        },
        [EventShopItem.FROSTY_RENTAL_TICKET] = {
            name = "Rental Ticket Frosty (3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            shopDisplayOrder = 6,
            image = images.consumables.kit_rentals.frosty.frosty_rental_ticket_image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_FROSTY
                    }
                }
            }
        },
        [EventShopItem.YETI_RENTAL_TICKET] = {
            name = "Rental Ticket Yeti (3 Days)",
            price = 10,
            maxPurchasesPerEvent = 1,
            shopDisplayOrder = 7,
            image = images.consumables.kit_rentals.yeti.kit_rental_yeti_image,
            currency = EventCurrencyType.PENGUIN_COIN,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.KIT_RENTAL_YETI
                    }
                }
            }
        },
        [EventShopItem.LNY_2026_ENVELOPE] = {
            name = "Lunar New Year 2026 Envelope (Tier 1)",
            price = 5,
            maxPurchasesPerEvent = 500,
            shopDisplayOrder = 1,
            image = BedwarsImageId.LNY2026_FIRE_HORSE_RED_GOLD_ENVELOPE,
            currency = EventCurrencyType.LNY_2026_CURRENCY,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LNY_2026_ENVELOPE
                    }
                }
            }
        },
        [EventShopItem.LNY_2026_ENVELOPE_2] = {
            name = "Lunar New Year 2026 Envelope (Tier 2)",
            price = 10,
            maxPurchasesPerEvent = 20,
            shopDisplayOrder = 2,
            image = BedwarsImageId.LNY2026_FIRE_HORSE_FULL_RED_ENVELOPE,
            currency = EventCurrencyType.LNY_2026_CURRENCY,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LNY_2026_ENVELOPE_2
                    }
                }
            }
        },
        [EventShopItem.LNY_2026_ENVELOPE_3] = {
            name = "Lunar New Year 2026 Envelope (Tier 3)",
            price = 15,
            maxPurchasesPerEvent = 10,
            shopDisplayOrder = 3,
            image = BedwarsImageId.LNY2026_FIRE_HORSE_FULL_GOLD_ENVELOPE,
            currency = EventCurrencyType.LNY_2026_CURRENCY,
            items = {
                {
                    consumable = {
                        amount = 1,
                        consumableType = ConsumableType.LNY_2026_ENVELOPE_3
                    }
                }
            }
        }
    }
}
