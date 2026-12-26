-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass

return {
    BattlePassRewards = {
        [BattlePass.HALLOWEEN_2026] = {
            {
                paid = false,
                level = 1,
                emote = EmoteType.MARROW_WHAT
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.CHAINSAW
            },
            {
                paid = true,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 2,
                bedCoins = 500
            },
            {
                paid = true,
                level = 2,
                itemSkin = ItemSkinType.GRAVEGLOW_WOOD_PICKAXE
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = true,
                level = 3,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 4,
                itemSkin = ItemSkinType.GRAVEGLOW_WOOD_AXE
            },
            {
                paid = false,
                level = 4,
                bedCoins = 500
            },
            {
                paid = true,
                level = 4,
                itemSkin = ItemSkinType.GRAVEGLOW_WOOD_SWORD
            },
            {
                paid = false,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 5,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 6,
                bedCoins = 500
            },
            {
                paid = true,
                level = 6,
                emote = EmoteType.SAD_WITCH
            },
            {
                paid = false,
                level = 7,
                emote = EmoteType.SUS_DRINK
            },
            {
                paid = false,
                level = 7,
                bedCoins = 500
            },
            {
                paid = true,
                level = 7,
                itemSkin = ItemSkinType.GRAVEGLOW_STONE_PICKAXE
            },
            {
                paid = false,
                level = 8,
                bedCoins = 500
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 9,
                bedCoins = 500
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.BREWING_KAIDA
            },
            {
                paid = false,
                level = 10,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 10,
                itemSkin = ItemSkinType.GRAVEGLOW_STONE_SWORD
            },
            {
                paid = true,
                level = 10,
                bedCoins = 500
            },
            {
                paid = false,
                level = 11,
                itemSkin = ItemSkinType.GRAVEGLOW_STONE_AXE
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = true,
                level = 11,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 12,
                bedCoins = 500
            },
            {
                paid = true,
                level = 12,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.DECAYED_FORTUNA_HURR
            },
            {
                paid = true,
                level = 13,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 14,
                bedCoins = 500
            },
            {
                paid = true,
                level = 14,
                itemSkin = ItemSkinType.GRAVEGLOW_IRON_PICKAXE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 15,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 16,
                bedCoins = 500
            },
            {
                paid = true,
                level = 16,
                kitSkin = BedwarsKitSkin.MILO_VAMPIRE
            },
            {
                paid = false,
                level = 17,
                bedCoins = 500
            },
            {
                paid = true,
                level = 17,
                emote = EmoteType.DRACULA_MILO
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.ZOMBIE_WALK
            },
            {
                paid = false,
                level = 18,
                bedCoins = 500
            },
            {
                paid = true,
                level = 18,
                itemSkin = ItemSkinType.GRAVEGLOW_IRON_SWORD
            },
            {
                paid = false,
                level = 19,
                bedCoins = 500
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                bedSkin = ItemSkinType.BED_LANTERNS_LAST_REST
            },
            {
                paid = true,
                level = 20,
                bedCoins = 500
            },
            {
                paid = false,
                level = 21,
                bedCoins = 500
            },
            {
                paid = true,
                level = 21,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 22,
                itemSkin = ItemSkinType.GRAVEGLOW_IRON_AXE
            },
            {
                paid = false,
                level = 22,
                bedCoins = 500
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.VAMPIRE_MILO_CHARMING
            },
            {
                paid = false,
                level = 23,
                bedCoins = 500
            },
            {
                paid = true,
                level = 23,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 24,
                emote = EmoteType.SCARECROW_MELODY
            },
            {
                paid = true,
                level = 24,
                itemSkin = ItemSkinType.GRAVEGLOW_DIAMOND_PICKAXE
            },
            {
                paid = false,
                level = 25,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 25,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 26,
                bedCoins = 500
            },
            {
                paid = true,
                level = 26,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 27,
                bedCoins = 500
            },
            {
                paid = true,
                level = 27,
                kitSkin = BedwarsKitSkin.WENDI_CROCOWOLF
            },
            {
                paid = false,
                level = 28,
                bedCoins = 500
            },
            {
                paid = true,
                level = 28,
                itemSkin = ItemSkinType.GRAVEGLOW_DIAMOND_SWORD
            },
            {
                paid = false,
                level = 29,
                bedCoins = 500
            },
            {
                paid = true,
                level = 29,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 30,
                kitSkin = BedwarsKitSkin.MELODY_SCARECROW
            },
            {
                paid = false,
                level = 30,
                bedCoins = 500
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                bedCoins = 500
            },
            {
                paid = false,
                level = 31,
                bedCoins = 500
            },
            {
                paid = true,
                level = 31,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 32,
                itemSkin = ItemSkinType.GRAVEGLOW_DIAMOND_AXE
            },
            {
                paid = false,
                level = 32,
                bedCoins = 500
            },
            {
                paid = true,
                level = 32,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 33,
                bedCoins = 500
            },
            {
                paid = true,
                level = 33,
                itemSkin = ItemSkinType.GRAVEGLOW_EMERALD_SWORD
            },
            {
                paid = false,
                level = 34,
                bedCoins = 500
            },
            {
                paid = true,
                level = 34,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 35,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 35,
                kit = BedwarsKit.GARGOYLE
            }
        },
        [BattlePass.SUMMER_2026] = {
            {
                paid = false,
                level = 20,
                kitSkin = BedwarsKitSkin.MINER_SUMMER
            },
            {
                paid = false,
                level = 1,
                emote = EmoteType.SWIMMING_EMOTE
            },
            {
                paid = false,
                level = 3,
                emote = EmoteType.SUMMER_MINER_BE_COOL
            },
            {
                paid = false,
                level = 7,
                emote = EmoteType.SUMMER_BEEKEEPER_CATCH
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_FIH
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.SUMMER_SPIRIT_CATCHER_SPIRIT_SCARE
            },
            {
                paid = false,
                level = 18,
                title = TitleType.HOT
            },
            {
                paid = false,
                level = 4,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 8,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 12,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 16,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 10,
                bedCoins = 500
            },
            {
                paid = false,
                level = 15,
                bedCoins = 500
            }
        },
        [BattlePass.EASTER_2026] = {
            {
                paid = true,
                level = 20,
                kit = BedwarsKit.SOUL_BROKER
            },
            {
                paid = false,
                level = 41,
                kit = BedwarsKit.SOUL_BROKER
            },
            {
                paid = true,
                level = 35,
                bedSkin = ItemSkinType.BED_EASTER_RABBIT
            },
            {
                paid = true,
                level = 7,
                title = TitleType.EGG_EMOJI
            },
            {
                paid = false,
                level = 39,
                title = TitleType.YOLKED
            },
            {
                paid = true,
                level = 39,
                title = TitleType.AWAKENED
            },
            {
                paid = true,
                level = 23,
                title = TitleType.BLOOMED
            },
            {
                paid = false,
                level = 2,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 14,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 27,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 31,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 31,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 2,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 14,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 27,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 38,
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 6,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 9,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 18,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 21,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 36,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 36,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 40,
                crate = CrateType.KITSKIN_CRATE
            },
            {
                paid = false,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_1_5X
                }
            },
            {
                paid = false,
                level = 15,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_1_5X
                }
            },
            {
                paid = false,
                level = 34,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 34,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 12,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 29,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_3X
                }
            },
            {
                paid = false,
                level = 33,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_FIGHTER_7
                }
            },
            {
                paid = false,
                level = 3,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_MOVEMENT_7
                }
            },
            {
                paid = true,
                level = 33,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_FIGHTER_7
                }
            },
            {
                paid = true,
                level = 3,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                level = 37,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = true,
                level = 37,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ALL_7
                }
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 8,
                bedCoins = 500
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = false,
                level = 13,
                bedCoins = 500
            },
            {
                paid = false,
                level = 19,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 22,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 32,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 38,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 32,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 28,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 24,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 5,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 11,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 13,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 22,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 24,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 28,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.ROTTEN_EGG
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.BUNNY_BARBARIAN_QUESTION
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.EASTER_FREIYA_DANGER
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.EASTER_GROVE_AWE
            },
            {
                paid = false,
                level = 12,
                emote = EmoteType.EASTER_FREIYA_OMG
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.EASTER_GRIM_QUIET
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.EASTER_UMA_HAPPY
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.EASTER_UMA_LOVE
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.TALIYAH_MISCHIEVOUS
            },
            {
                paid = true,
                level = 25,
                killEffect = KillEffectType.BEE_STING
            },
            {
                paid = true,
                level = 20,
                killEffect = KillEffectType.POP
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.EGG_HATCH
            },
            {
                paid = false,
                level = 10,
                killEffect = KillEffectType.CARROT_SPLOSION
            },
            {
                paid = false,
                level = 25,
                killEffect = KillEffectType.FLOWER_SPLOSION
            },
            {
                paid = false,
                level = 35,
                bedBreakEffect = BedBreakEffectType.POP
            },
            {
                paid = true,
                level = 15,
                bedBreakEffect = BedBreakEffectType.BALLOONS
            },
            {
                paid = false,
                level = 20,
                bedBreakEffect = BedBreakEffectType.FLOWER_SPLOSION
            },
            {
                paid = false,
                level = 11,
                itemSkin = ItemSkinType.RABBIT_BEAM_WOOD_SWORD
            },
            {
                paid = false,
                level = 16,
                itemSkin = ItemSkinType.RABBIT_BEAM_STONE_SWORD
            },
            {
                paid = false,
                level = 21,
                itemSkin = ItemSkinType.RABBIT_BEAM_IRON_SWORD
            },
            {
                paid = false,
                level = 26,
                itemSkin = ItemSkinType.RABBIT_BEAM_DIAMOND_SWORD
            },
            {
                paid = false,
                level = 30,
                itemSkin = ItemSkinType.RABBIT_BEAM_EMERALD_SWORD
            },
            {
                paid = true,
                level = 40,
                itemSkin = ItemSkinType.PIXEL_WOOD_SWORD
            },
            {
                paid = true,
                level = 40,
                itemSkin = ItemSkinType.PIXEL_STONE_SWORD
            },
            {
                paid = true,
                level = 40,
                itemSkin = ItemSkinType.PIXEL_IRON_SWORD
            },
            {
                paid = true,
                level = 40,
                itemSkin = ItemSkinType.PIXEL_DIAMOND_SWORD
            },
            {
                paid = true,
                level = 40,
                itemSkin = ItemSkinType.PIXEL_EMERALD_SWORD
            },
            {
                paid = true,
                level = 41,
                kitSkin = BedwarsKitSkin.GRIM_REAPER_EASTER
            }
        },
        [BattlePass.LNY_2026] = {
            {
                paid = false,
                level = 2,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 16,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 14,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 27,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 2,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 16,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 27,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 10,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 21,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 27,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 29,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 30,
                crate = CrateType.KITSKIN_CRATE
            },
            {
                paid = false,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_1_5X
                }
            },
            {
                paid = true,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 12,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 18,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 23,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_3X
                }
            },
            {
                paid = false,
                level = 33,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = false,
                level = 15,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_FIGHTER_7
                }
            },
            {
                paid = false,
                level = 3,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_MOVEMENT_7
                }
            },
            {
                paid = true,
                level = 3,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                level = 29,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = true,
                level = 28,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ALL_7
                }
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 7,
                bedCoins = 500
            },
            {
                paid = false,
                level = 29,
                bedCoins = 500
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 8,
                bedCoins = 500
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = false,
                level = 13,
                bedCoins = 500
            },
            {
                paid = false,
                level = 19,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 22,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 26,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 28,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 24,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 6,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 11,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 13,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 24,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 28,
                bedCoins = 2000
            },
            {
                paid = false,
                level = 20,
                killEffect = KillEffectType.FIRE_CRACKERS
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.SHOT_BY_CUPID
            },
            {
                paid = false,
                level = 15,
                bedBreakEffect = BedBreakEffectType.FIREWORK
            },
            {
                paid = true,
                level = 5,
                bedBreakEffect = BedBreakEffectType.ROSE
            },
            {
                paid = true,
                level = 18,
                lobbyGadget = LobbyGadgetType.LOVE_CHAIR
            },
            {
                paid = false,
                level = 5,
                itemSkin = ItemSkinType.HEARTBEAM_WOOD_SWORD
            },
            {
                paid = false,
                level = 10,
                itemSkin = ItemSkinType.HEARTBEAM_STONE_SWORD
            },
            {
                paid = false,
                level = 15,
                itemSkin = ItemSkinType.HEARTBEAM_IRON_SWORD
            },
            {
                paid = false,
                level = 20,
                itemSkin = ItemSkinType.HEARTBEAM_DIAMOND_SWORD
            },
            {
                paid = false,
                level = 25,
                itemSkin = ItemSkinType.HEARTBEAM_EMERALD_SWORD
            },
            {
                paid = true,
                level = 1,
                itemSkin = ItemSkinType.VALENTINE_WOOD_SWORD
            },
            {
                paid = true,
                level = 5,
                itemSkin = ItemSkinType.VALENTINE_STONE_SWORD
            },
            {
                paid = true,
                level = 10,
                itemSkin = ItemSkinType.VALENTINE_IRON_SWORD
            },
            {
                paid = true,
                level = 20,
                itemSkin = ItemSkinType.VALENTINE_DIAMOND_SWORD
            },
            {
                paid = true,
                level = 25,
                itemSkin = ItemSkinType.VALENTINE_EMERALD_SWORD
            },
            {
                paid = true,
                level = 1,
                itemSkin = ItemSkinType.VALENTINE_WOOD_PICKAXE
            },
            {
                paid = true,
                level = 5,
                itemSkin = ItemSkinType.VALENTINE_STONE_PICKAXE
            },
            {
                paid = true,
                level = 10,
                itemSkin = ItemSkinType.VALENTINE_IRON_PICKAXE
            },
            {
                paid = true,
                level = 20,
                itemSkin = ItemSkinType.VALENTINE_DIAMOND_PICKAXE
            },
            {
                paid = true,
                level = 1,
                itemSkin = ItemSkinType.VALENTINE_WOOD_AXE
            },
            {
                paid = true,
                level = 5,
                itemSkin = ItemSkinType.VALENTINE_STONE_AXE
            },
            {
                paid = true,
                level = 10,
                itemSkin = ItemSkinType.VALENTINE_IRON_AXE
            },
            {
                paid = true,
                level = 20,
                itemSkin = ItemSkinType.VALENTINE_DIAMOND_AXE
            },
            {
                paid = true,
                level = 25,
                kitSkin = BedwarsKitSkin.SPIRIT_ASSASSIN_KURO
            },
            {
                paid = true,
                level = 30,
                kitSkin = BedwarsKitSkin.BARBARIAN_DYNASTY
            },
            {
                paid = true,
                level = 30,
                title = TitleType.HARMONY
            },
            {
                paid = false,
                level = 21,
                title = TitleType.GOLDEN
            },
            {
                paid = true,
                level = 7,
                title = TitleType.HEART_ARROW_EMOJI
            },
            {
                paid = true,
                level = 1,
                title = TitleType.HEART_SYMBOL
            },
            {
                paid = false,
                level = 26,
                title = TitleType.HEARTLESS
            },
            {
                paid = false,
                level = 9,
                title = TitleType.BROKEN_HEART_SYMBOL
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.BUILDER_CRY
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.EVELYNN_DENIAL
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.EVELYNN_HEARTBREAK
            },
            {
                paid = false,
                level = 12,
                emote = EmoteType.MELODY_FLOWERS_FOR_YOU
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.LOVE_STRUCK_VANESSA
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.VALENTINE_AERY_LOVE
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.VALENTINE_AERY_QUEEN
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.MISCHIEF_VALENTINES_EVELYNN
            }
        },
        [BattlePass.XMAS_2025] = {
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.SNOWBOARD
            },
            {
                paid = false,
                level = 2,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 16,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 28,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 2,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 11,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 16,
                consumable = {
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = true,
                level = 24,
                consumable = {
                    amount = 2,
                    consumableType = ConsumableType.KITSKIN_CRATE_FRAGMENT
                }
            },
            {
                paid = false,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_1_5X
                }
            },
            {
                paid = true,
                level = 4,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 12,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_2X
                }
            },
            {
                paid = true,
                level = 23,
                consumable = {
                    consumableType = ConsumableType.ARMOR_TRIM_3X
                }
            },
            {
                paid = false,
                level = 14,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_FIGHTER_7
                }
            },
            {
                paid = false,
                level = 7,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_MOVEMENT_7
                }
            },
            {
                paid = true,
                level = 3,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_NORMAL
                }
            },
            {
                paid = false,
                level = 29,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_BATTLEPASS_7
                }
            },
            {
                paid = true,
                level = 28,
                consumable = {
                    consumableType = ConsumableType.KIT_RENTAL_ALL_7
                }
            },
            {
                paid = true,
                level = 20,
                killEffect = KillEffectType.SLEIGH_RAN_OVER
            },
            {
                paid = false,
                level = 25,
                killEffect = KillEffectType.SNOWBALL_RAN_OVER
            },
            {
                paid = true,
                level = 10,
                bedBreakEffect = BedBreakEffectType.SNOWBALL
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.CHRISTMAS_CAROL
            },
            {
                paid = true,
                level = 25,
                kitSkin = BedwarsKitSkin.STARRYSOLDIER_VULCAN
            },
            {
                paid = true,
                level = 30,
                kitSkin = BedwarsKitSkin.SUBZERO_MARCEL
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 10,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 21,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 27,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 30,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 29,
                crate = CrateType.KITSKIN_CRATE
            },
            {
                paid = true,
                level = 30,
                title = TitleType.FROZEN
            },
            {
                paid = false,
                level = 21,
                title = TitleType.HOLLY
            },
            {
                paid = true,
                level = 7,
                title = TitleType.SNOWBOARDER_EMOJI
            },
            {
                paid = false,
                level = 14,
                title = TitleType.SEND_IT
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.COOKIE_TREE
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.NOGIFT_LASSY
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.GRINCH_MILO
            },
            {
                paid = false,
                level = 12,
                emote = EmoteType.INJURED_GINGERBREAD
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.NUTCRACKER_BUILDER_PANIC
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.REINDEER_LASSY
            },
            {
                paid = false,
                level = 27,
                emote = EmoteType.WRENS_GIFT
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.FROSTY_FURY
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 9,
                bedCoins = 500
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = false,
                level = 13,
                bedCoins = 500
            },
            {
                paid = false,
                level = 19,
                bedCoins = 500
            },
            {
                paid = false,
                level = 22,
                bedCoins = 500
            },
            {
                paid = false,
                level = 24,
                bedCoins = 500
            },
            {
                paid = false,
                level = 26,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 23,
                bedCoins = 500
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 6,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 12,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 14,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 25,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 28,
                bedCoins = 2000
            }
        },
        [BattlePass.season13] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 53,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 51,
                emote = EmoteType.I_SEE_YOU
            },
            {
                paid = false,
                level = 52,
                emote = EmoteType.NALHA_PROWLER
            },
            {
                paid = true,
                level = 54,
                title = TitleType.PRIDE_RGB
            },
            {
                paid = true,
                level = 53,
                bedCoins = 3000
            },
            {
                paid = true,
                level = 55,
                kitSkin = BedwarsKitSkin.SHARK_RAMIL
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 10,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 25,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 40,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 35,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 50,
                title = TitleType.OASIS
            },
            {
                paid = true,
                level = 21,
                title = TitleType.SAND_BENDER
            },
            {
                paid = true,
                level = 18,
                title = TitleType.ONE_OF_A_KIND
            },
            {
                paid = true,
                level = 2,
                title = TitleType.SKILL_ISSUE
            },
            {
                paid = false,
                level = 5,
                title = TitleType.WANDERER
            },
            {
                paid = false,
                level = 46,
                title = TitleType.MIRAGE
            },
            {
                paid = true,
                level = 32,
                title = TitleType.CACTUS_EMOJI
            },
            {
                paid = true,
                level = 47,
                title = TitleType.YAPPER
            },
            {
                paid = false,
                level = 37,
                title = TitleType.IN_YOUR_HEAD
            },
            {
                paid = true,
                level = 41,
                title = TitleType.DODO_TAMER
            },
            {
                paid = true,
                level = 13,
                emote = EmoteType.IM_OKAY
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.SANDBENDER_SAD
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.OASIS_WATER_SPLASH
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.COBALT_LOW_BATTERY
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.SANDBENDER_PEACE
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.KRYSTAL_BROKEN_HEART
            },
            {
                paid = false,
                level = 44,
                emote = EmoteType.MELODY_BROKE
            },
            {
                paid = true,
                level = 37,
                emote = EmoteType.YAMINI_POINT
            },
            {
                paid = false,
                level = 14,
                emote = EmoteType.BUILDER_RAGE
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.CLETUS_BURNED_CROPS
            },
            {
                paid = false,
                level = 24,
                emote = EmoteType.BAKER_COOKING
            },
            {
                paid = true,
                level = 46,
                emote = EmoteType.SKOLL_LET_ME_THINK
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.OASIS_L
            },
            {
                paid = false,
                level = 27,
                emote = EmoteType.MERCHANT_MARCO_QUICK_SAND
            },
            {
                paid = true,
                level = 38,
                emote = EmoteType.STELLA_NU_UH
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.SKOLL_WOLF_TREAT
            },
            {
                paid = true,
                level = 19,
                emote = EmoteType.OASIS_RELAXED
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.TRIXIE_HAHA
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.TOO_MUCH_YAPPING
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.TALIYAH_MIZU5
            },
            {
                paid = false,
                level = 35,
                emote = EmoteType.TALIYAH_EAT
            },
            {
                paid = false,
                level = 15,
                emote = EmoteType.THIRSTY
            },
            {
                paid = true,
                level = 5,
                emote = EmoteType.WALK_LIKE_EGYPTIAN
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.RAIN_DANCE
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.MUMMY
            },
            {
                paid = true,
                level = 25,
                killEffect = KillEffectType.GENIE_LAMP
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.SARCOPHAGUS
            },
            {
                paid = true,
                level = 30,
                bedBreakEffect = BedBreakEffectType.UFO
            },
            {
                paid = false,
                level = 40,
                bedBreakEffect = BedBreakEffectType.SARCOPHAGUS
            },
            {
                paid = true,
                level = 50,
                kitSkin = BedwarsKitSkin.SPIRIT_AGNI
            },
            {
                paid = true,
                level = 45,
                winEffect = WinEffectType.DUST_DEVIL
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.EGYPTIAN_CAT
            },
            {
                paid = true,
                level = 20,
                lobbyGadget = LobbyGadgetType.FLYING_CARPET
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = false,
                level = 6,
                bedCoins = 500
            },
            {
                paid = false,
                level = 9,
                bedCoins = 750
            },
            {
                paid = false,
                level = 12,
                bedCoins = 500
            },
            {
                paid = false,
                level = 16,
                bedCoins = 500
            },
            {
                paid = false,
                level = 20,
                bedCoins = 500
            },
            {
                paid = false,
                level = 23,
                bedCoins = 500
            },
            {
                paid = false,
                level = 26,
                bedCoins = 500
            },
            {
                paid = false,
                level = 29,
                bedCoins = 500
            },
            {
                paid = false,
                level = 33,
                bedCoins = 750
            },
            {
                paid = false,
                level = 36,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 39,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 42,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 45,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 48,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 50,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 3,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 6,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 9,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 12,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 16,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 20,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 23,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 26,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 29,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 33,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 36,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 39,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 42,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 45,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 48,
                bedCoins = 2000
            }
        },
        [BattlePass.season12] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 53,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 53,
                emote = EmoteType.BRAIN_LOADING
            },
            {
                paid = true,
                level = 51,
                title = TitleType.HUNTER_RGB
            },
            {
                paid = true,
                level = 55,
                kitSkin = BedwarsKitSkin.BONE_SKOLL
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 10,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 40,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 35,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 50,
                title = TitleType.DIMENSION_TRAVELER
            },
            {
                paid = true,
                level = 3,
                title = TitleType.BLUE_HEART
            },
            {
                paid = false,
                level = 6,
                title = TitleType.HUNTER
            },
            {
                paid = true,
                level = 9,
                title = TitleType.SPIRIT_WARRIOR
            },
            {
                paid = false,
                level = 4,
                title = TitleType.VOIDLING
            },
            {
                paid = false,
                level = 16,
                title = TitleType.SPIRIT_WHISPERER
            },
            {
                paid = true,
                level = 21,
                title = TitleType.PURPLE_HEART
            },
            {
                paid = false,
                level = 28,
                title = TitleType.GARDENER
            },
            {
                paid = true,
                level = 32,
                title = TitleType.RIFTWALKER
            },
            {
                paid = true,
                level = 47,
                title = TitleType.ABSOLUTE_CINEMA
            },
            {
                paid = false,
                level = 25,
                title = TitleType.FINGERS_POINTING_INWARD
            },
            {
                paid = true,
                level = 41,
                title = TitleType.CORRUPTED
            },
            {
                paid = true,
                level = 44,
                title = TitleType.VOID_KNIGHT
            },
            {
                paid = false,
                level = 46,
                title = TitleType.SPIRIT_ISLAND_RESIDENT
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.COGSWORTH_CHARMED
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.TRINITY_TWO_SIDES
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.TERRA_INTIMIDATION
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.COGSWORTH_SORRY
            },
            {
                paid = false,
                level = 44,
                emote = EmoteType.SPIRIT_CRITTER_WHATCHU_DOIN
            },
            {
                paid = true,
                level = 36,
                emote = EmoteType.SPIRIT_GARDENER_TAKE_THEM_PLEASE
            },
            {
                paid = true,
                level = 13,
                emote = EmoteType.SPIRIT_GARDENER_FLOWER_BASKET
            },
            {
                paid = false,
                level = 14,
                emote = EmoteType.SPIRIT_CRITTER_WOW
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.WHISPER_SPEECH
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.TALIYAH_HEART_HANDS
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.SPIRIT_CRITTER_PLEASE
            },
            {
                paid = true,
                level = 46,
                emote = EmoteType.VOID_KNIGHT_SWORD
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.SPIRIT_CATCHER_STARE
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.SPIRIT_CRITTER_STARE
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.KALIYAH_PUNCH
            },
            {
                paid = false,
                level = 27,
                emote = EmoteType.IGNIS_BRIDGE_SUMMON
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.EVELYNN_I_FEEL_AMAZING
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.METAL_DETECTOR_LETS_GO_LOOTING
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.FISHERMAN_ABSOLUTE_CINEMA
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.WHISPER_UNAMUSED
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.EVELYNN_SHOCK
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.SPIRIT_GARDENER_SOB
            },
            {
                paid = true,
                level = 39,
                emote = EmoteType.VOID_SLIME_PAT
            },
            {
                paid = false,
                level = 36,
                emote = EmoteType.TERRA_PING
            },
            {
                paid = true,
                level = 2,
                emote = EmoteType.FARMER_CLETUS_FARM_SPAMMING
            },
            {
                paid = false,
                level = 41,
                emote = EmoteType.SPIRIT_CATCHER_PHONE_SHOCK
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.EVELYNN_STRESSED
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.KAIDA_DOMAIN_EXPANSION
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.RABBIT_HAT_TRICK
            },
            {
                paid = false,
                level = 21,
                emote = EmoteType.TAKE_SELFIE
            },
            {
                paid = true,
                level = 35,
                emote = EmoteType.VOID_MEDITATION
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.DUCK_WALK
            },
            {
                paid = false,
                level = 12,
                killEffect = KillEffectType.DYNAMITE
            },
            {
                paid = true,
                level = 23,
                killEffect = KillEffectType.TUCK_IN
            },
            {
                paid = true,
                level = 33,
                killEffect = KillEffectType.PAPER
            },
            {
                paid = true,
                level = 10,
                bedBreakEffect = BedBreakEffectType.CUBE_SPLIT
            },
            {
                paid = true,
                level = 43,
                bedBreakEffect = BedBreakEffectType.BUTTERFLY_SWARM
            },
            {
                paid = false,
                level = 30,
                bedBreakEffect = BedBreakEffectType.PET
            },
            {
                paid = true,
                level = 50,
                winEffect = WinEffectType.SPIRIT_BLOSSOM
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.POGO_STICK
            },
            {
                paid = false,
                level = 8,
                lobbyGadget = LobbyGadgetType.BANANARANG
            },
            {
                paid = false,
                level = 18,
                lobbyGadget = LobbyGadgetType.KAIDA_CLAW
            },
            {
                paid = true,
                level = 27,
                lobbyGadget = LobbyGadgetType.SHRINK_POTION
            },
            {
                paid = true,
                level = 38,
                lobbyGadget = LobbyGadgetType.SPRING_PUNCH
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 9,
                bedCoins = 750
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = false,
                level = 13,
                bedCoins = 500
            },
            {
                paid = false,
                level = 20,
                bedCoins = 500
            },
            {
                paid = false,
                level = 22,
                bedCoins = 750
            },
            {
                paid = false,
                level = 24,
                bedCoins = 500
            },
            {
                paid = false,
                level = 26,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 29,
                bedCoins = 500
            },
            {
                paid = false,
                level = 32,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 34,
                bedCoins = 500
            },
            {
                paid = false,
                level = 39,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 42,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 47,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 49,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 6,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 12,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 15,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 25,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 28,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 31,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 40,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 37,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 42,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 45,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 48,
                bedCoins = 2000
            }
        },
        [BattlePass.season11] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 53,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 53,
                emote = EmoteType.BLAH_BLAH_ANIMATED
            },
            {
                paid = true,
                level = 51,
                title = TitleType.POISON_RGB
            },
            {
                paid = true,
                level = 55,
                kitSkin = BedwarsKitSkin.PRISMATIC_KAIDA
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 7,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 40,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 35,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 50,
                title = TitleType.ROYAL
            },
            {
                paid = true,
                level = 3,
                title = TitleType.SPARKLES_EMOJI
            },
            {
                paid = false,
                level = 6,
                title = TitleType.ALCHEMIST
            },
            {
                paid = true,
                level = 9,
                title = TitleType.RAVEN
            },
            {
                paid = false,
                level = 4,
                title = TitleType.MAGICAL
            },
            {
                paid = false,
                level = 16,
                title = TitleType.TANK
            },
            {
                paid = true,
                level = 21,
                title = TitleType.MASK_EMOJI
            },
            {
                paid = false,
                level = 28,
                title = TitleType.SUMMONER
            },
            {
                paid = true,
                level = 32,
                title = TitleType.SORCERER
            },
            {
                paid = false,
                level = 38,
                title = TitleType.ASSASSIN
            },
            {
                paid = false,
                level = 25,
                title = TitleType.REBEL
            },
            {
                paid = true,
                level = 41,
                title = TitleType.NAH_ID_WIN
            },
            {
                paid = true,
                level = 44,
                title = TitleType.RANKED_ONLY
            },
            {
                paid = false,
                level = 46,
                title = TitleType.UNSTOPPABLE
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.SORCERER_AURA
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.TRADER_HUH
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.RAVEN_OK
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.SUMMONER_DRAGON_BUDDY
            },
            {
                paid = false,
                level = 10,
                emote = EmoteType.AGNI_BOOM
            },
            {
                paid = false,
                level = 40,
                emote = EmoteType.SORCERER_OOPS
            },
            {
                paid = true,
                level = 13,
                emote = EmoteType.TRAPPER_WARNING
            },
            {
                paid = false,
                level = 14,
                emote = EmoteType.BUILDER_READY
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.TRADER_DONATE
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.SORCERY_DUO
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.FRIENDSHIP_SLIMES
            },
            {
                paid = false,
                level = 19,
                emote = EmoteType.TRAPPER_POINT
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.RAVEN_HMM
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.BAKER_SERIOUSLY
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.LASSY_HEAL
            },
            {
                paid = false,
                level = 27,
                emote = EmoteType.DRAGON_ROAR
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.MARINA_PANIC
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.ALCHEMIST_DIZZY
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.SMOKE_RED_FLAG
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.ELDERTREE_FURY
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.DAVEY_WIN
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.TRAPPER_PROUD
            },
            {
                paid = true,
                level = 39,
                emote = EmoteType.YOURE_WANTED
            },
            {
                paid = false,
                level = 36,
                emote = EmoteType.NOELLE_BUTTERFLY
            },
            {
                paid = true,
                level = 2,
                emote = EmoteType.REBELLION_LEADER_DODO
            },
            {
                paid = false,
                level = 41,
                emote = EmoteType.SUMMONER_SUMMON
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.TERRA_BUFF
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.KALIYAH_FIRED_UP
            },
            {
                paid = false,
                level = 44,
                emote = EmoteType.ZEPHYR_YELLING
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.SORCERER_LAUGH
            },
            {
                paid = false,
                level = 48,
                emote = EmoteType.MONK_MEDITATION
            },
            {
                paid = false,
                level = 50,
                emote = EmoteType.SORCERER_RAGE
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.GRIDDY
            },
            {
                paid = false,
                level = 21,
                emote = EmoteType.GOODNIGHT_DANCE
            },
            {
                paid = true,
                level = 36,
                emote = EmoteType.FUNKY_DANCE
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.SWORD_TWIRL
            },
            {
                paid = false,
                level = 12,
                killEffect = KillEffectType.DISMANTLE
            },
            {
                paid = true,
                level = 23,
                killEffect = KillEffectType.RAVEN_EXPLOSION
            },
            {
                paid = true,
                level = 33,
                killEffect = KillEffectType.ALCHEMY_CIRCLE
            },
            {
                paid = true,
                level = 10,
                bedBreakEffect = BedBreakEffectType.METEOR
            },
            {
                paid = true,
                level = 43,
                bedBreakEffect = BedBreakEffectType.CRYSTALLIZE
            },
            {
                paid = false,
                level = 30,
                bedBreakEffect = BedBreakEffectType.VOID_PORTAL
            },
            {
                paid = true,
                level = 40,
                kitSkin = BedwarsKitSkin.SORCERER_ICE_QUEEN
            },
            {
                paid = true,
                level = 50,
                winEffect = WinEffectType.STATUE_OF_TRIUMPH
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.CLOAK
            },
            {
                paid = false,
                level = 8,
                lobbyGadget = LobbyGadgetType.SKY_SCYTHE
            },
            {
                paid = false,
                level = 18,
                lobbyGadget = LobbyGadgetType.BEACHBALL
            },
            {
                paid = true,
                level = 27,
                lobbyGadget = LobbyGadgetType.INVISIBILITY_POTION
            },
            {
                paid = true,
                level = 38,
                lobbyGadget = LobbyGadgetType.HOT_AIR_BALLOON
            },
            {
                paid = true,
                level = 46,
                lobbyGadget = LobbyGadgetType.LASSO
            },
            {
                paid = false,
                level = 1,
                bedCoins = 500
            },
            {
                paid = false,
                level = 3,
                bedCoins = 500
            },
            {
                paid = false,
                level = 5,
                bedCoins = 500
            },
            {
                paid = false,
                level = 9,
                bedCoins = 750
            },
            {
                paid = false,
                level = 11,
                bedCoins = 500
            },
            {
                paid = false,
                level = 13,
                bedCoins = 500
            },
            {
                paid = false,
                level = 20,
                bedCoins = 500
            },
            {
                paid = false,
                level = 22,
                bedCoins = 750
            },
            {
                paid = false,
                level = 24,
                bedCoins = 500
            },
            {
                paid = false,
                level = 26,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 29,
                bedCoins = 500
            },
            {
                paid = false,
                level = 32,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 34,
                bedCoins = 500
            },
            {
                paid = false,
                level = 39,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 42,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 47,
                bedCoins = 1000
            },
            {
                paid = false,
                level = 49,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 1,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 6,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 8,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 12,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 15,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 17,
                bedCoins = 1000
            },
            {
                paid = true,
                level = 19,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 25,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 28,
                bedCoins = 1500
            },
            {
                paid = true,
                level = 31,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 35,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 37,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 42,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 45,
                bedCoins = 2000
            },
            {
                paid = true,
                level = 48,
                bedCoins = 2000
            }
        },
        [BattlePass.season10] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 51,
                emote = EmoteType.FARMER_CLETUS_WATER_GUN
            },
            {
                paid = false,
                level = 53,
                emote = EmoteType.AGNI_WARMING
            },
            {
                paid = true,
                level = 53,
                title = TitleType.FLOW
            },
            {
                paid = true,
                level = 55,
                bedBreakEffect = BedBreakEffectType.LIGHTNING_STRIKE
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = false,
                level = 35,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 50,
                kitSkin = BedwarsKitSkin.FISH_TANK_TINKER
            },
            {
                paid = false,
                level = 10,
                kit = BedwarsKit.AGNI
            },
            {
                paid = true,
                level = 20,
                kit = BedwarsKit.STYX
            },
            {
                paid = false,
                level = 30,
                kit = BedwarsKit.NYOKA
            },
            {
                paid = true,
                level = 40,
                kit = BedwarsKit.FALCONER
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.TINKER
            },
            {
                paid = true,
                level = 50,
                title = TitleType.GODLY
            },
            {
                paid = true,
                level = 3,
                title = TitleType.HALO_EMOJI
            },
            {
                paid = false,
                level = 6,
                title = TitleType.BLESSED
            },
            {
                paid = true,
                level = 9,
                title = TitleType.LIL_BRO
            },
            {
                paid = false,
                level = 12,
                title = TitleType.ON_FIRE
            },
            {
                paid = false,
                level = 16,
                title = TitleType.MARKED
            },
            {
                paid = true,
                level = 22,
                title = TitleType.ORACLE
            },
            {
                paid = false,
                level = 28,
                title = TitleType.MECHANIC
            },
            {
                paid = true,
                level = 32,
                title = TitleType.TOILET
            },
            {
                paid = false,
                level = 36,
                title = TitleType.PYROMANIAC
            },
            {
                paid = true,
                level = 39,
                title = TitleType.FIRE_EMOJI
            },
            {
                paid = true,
                level = 44,
                title = TitleType.ANGEL
            },
            {
                paid = false,
                level = 46,
                title = TitleType.IMMORTAL
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.AGNI_ANGRY
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.NYX_ANGY
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.SANDWICH_FARMER
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.VOID_TERRA_THUMBS_UP
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.TRINITY_TOILET
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.EVELYNN_ADORE
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.NOELLE_WELL_DONE
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.MILO_GOD
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.FREIYA_NYAN_CAT
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.CAT_GUN
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.NYX_BOBA
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.CLETUS_AEUGH
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.AERY_SOB
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.YUZI_COPIUM
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.TRINITY_THUMBS_UP
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.BAKER_SAD
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.STYX_SAD
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.MILO_BUG_SPRAY
            },
            {
                paid = true,
                level = 37,
                emote = EmoteType.ELEKTRA_POWER_UP
            },
            {
                paid = false,
                level = 48,
                emote = EmoteType.TRINITY_PUNCH
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.BARB_MENACING
            },
            {
                paid = false,
                level = 41,
                emote = EmoteType.GOMPY_CAUGHT_IN_4K
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.STYX_RELAX
            },
            {
                paid = true,
                level = 50,
                emote = EmoteType.TINKER_AMAZING
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.SILLY_LEGS_DANCE
            },
            {
                paid = false,
                level = 24,
                emote = EmoteType.PUSH_UP_GLASSSES
            },
            {
                paid = true,
                level = 45,
                emote = EmoteType.DROPPED_THIS_CROWN
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.BLASTING_OFF
            },
            {
                paid = false,
                level = 19,
                killEffect = KillEffectType.TOILET
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.BLESSED_HEAVEN
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.ARES_SPEAR
            },
            {
                paid = false,
                level = 15,
                lobbyGadget = LobbyGadgetType.MENDING_CANOPY_STAFF_TIER_3
            },
            {
                paid = false,
                level = 38,
                lobbyGadget = LobbyGadgetType.DIAMOND_CHAKRAM
            },
            {
                paid = true,
                level = 25,
                lobbyGadget = LobbyGadgetType.FALCONER_BOW
            },
            {
                paid = true,
                level = 43,
                lobbyGadget = LobbyGadgetType.NOCTURNE
            }
        },
        [BattlePass.season9] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 53,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.DIAMOND_LUCKY_CRATE
            },
            {
                paid = true,
                level = 51,
                emote = EmoteType.YAMINI_CAT_LOAF
            },
            {
                paid = true,
                level = 53,
                title = TitleType.LIT_RGB
            },
            {
                paid = true,
                level = 55,
                kitSkin = BedwarsKitSkin.BLOCK_KICKER_VOID
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 35,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 30,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                kit = BedwarsKit.NINJA
            },
            {
                paid = true,
                level = 20,
                kit = BedwarsKit.CAT
            },
            {
                paid = false,
                level = 30,
                kit = BedwarsKit.STEAM_ENGINEER
            },
            {
                paid = true,
                level = 40,
                kit = BedwarsKit.SLIME_TAMER
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.BLOCK_KICKER
            },
            {
                paid = true,
                level = 50,
                title = TitleType.MARTIAL_EMOJI
            },
            {
                paid = true,
                level = 3,
                title = TitleType.GENIUS
            },
            {
                paid = false,
                level = 6,
                title = TitleType.CHEF
            },
            {
                paid = true,
                level = 9,
                title = TitleType.LIT
            },
            {
                paid = false,
                level = 12,
                title = TitleType.SLIME_TAMER
            },
            {
                paid = false,
                level = 16,
                title = TitleType.MARTIAL_ARTIST
            },
            {
                paid = true,
                level = 22,
                title = TitleType.INVENTOR
            },
            {
                paid = false,
                level = 28,
                title = TitleType.TINKERER
            },
            {
                paid = true,
                level = 32,
                title = TitleType.ZOOM
            },
            {
                paid = false,
                level = 36,
                title = TitleType.STEALTHY
            },
            {
                paid = true,
                level = 39,
                title = TitleType.RAWR
            },
            {
                paid = true,
                level = 44,
                title = TitleType.BOOP
            },
            {
                paid = false,
                level = 46,
                title = TitleType.CAT_EMOJI
            },
            {
                paid = true,
                level = 48,
                title = TitleType.CRIMSON
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.DODO_PLUMP
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.UMBRA_VILLAIN
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.CAT_FRIEND
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.FREIYA_SALAD_MEME
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.YUZI_BEE_SWARM
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.ROBO_SPARKLE
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.TALIYAH_SPARKLE
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.CAT_DEAL
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.STAR_COLLECTOR_DAZED
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.MARCO_INSPECT
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.LYLA_POPCORN
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.SMOKE_PEACE_OUT
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.NOELLE_SLIMES
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.MILO_CRAZY
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.KICKER_ANGRY
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.MILO_SNACK
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.MELODY_SURPRISED
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.CAT_CUTE
            },
            {
                paid = true,
                level = 37,
                emote = EmoteType.METAL_DETECTOR_EGG
            },
            {
                paid = false,
                level = 38,
                emote = EmoteType.MILO_SLEEP
            },
            {
                paid = false,
                level = 40,
                emote = EmoteType.CAT_AUTUMN
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.GOMPY_SCARY
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.FREIYA_SUS
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.HEAL_SLIME_SAD
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.ROBO_WORK
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.CAMERA
            },
            {
                paid = false,
                level = 24,
                emote = EmoteType.POPCORN
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.STURDY
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.HEADHUNTER
            },
            {
                paid = false,
                level = 37,
                lobbyGadget = LobbyGadgetType.HUNTERS_ECHO
            },
            {
                paid = true,
                level = 25,
                lobbyGadget = LobbyGadgetType.CAN_OF_BEANS
            },
            {
                paid = true,
                level = 45,
                lobbyGadget = LobbyGadgetType.FLYING_BROOM
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.GIANT_GLOVE
            },
            {
                paid = false,
                level = 19,
                killEffect = KillEffectType.BROOM
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.PORTAL
            }
        },
        [BattlePass.season8] = {
            {
                paid = false,
                level = 51,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 52,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 53,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 54,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 55,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 51,
                emote = EmoteType.BEE_KEEPER_PEACE
            },
            {
                paid = true,
                level = 55,
                title = TitleType.SUPER
            },
            {
                paid = true,
                level = 53,
                emote = EmoteType.DIAMOND_GUARDIAN
            },
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 15,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 20,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 1,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 49,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 50,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 25,
                kit = BedwarsKit.IGNIS
            },
            {
                paid = false,
                level = 35,
                kit = BedwarsKit.CARD
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.ELEKTRA
            },
            {
                paid = true,
                level = 50,
                title = TitleType.ELECTRIFY
            },
            {
                paid = true,
                level = 9,
                title = TitleType.WHO_LET_EM_COOK
            },
            {
                paid = false,
                level = 6,
                title = TitleType.SUMMER_STRIKER
            },
            {
                paid = false,
                level = 16,
                title = TitleType.RADIANT
            },
            {
                paid = true,
                level = 22,
                title = TitleType.SUNSHINE
            },
            {
                paid = true,
                level = 32,
                title = TitleType.WAVE_RIDER
            },
            {
                paid = false,
                level = 28,
                title = TitleType.JESTER
            },
            {
                paid = true,
                level = 39,
                title = TitleType.CLOWN_EMOJI
            },
            {
                paid = true,
                level = 3,
                title = TitleType.BLAZING
            },
            {
                paid = true,
                level = 48,
                title = TitleType.VOLT_EMOJI
            },
            {
                paid = false,
                level = 36,
                title = TitleType.NERD_EMOJI
            },
            {
                paid = false,
                level = 12,
                title = TitleType.VIRTUOSO
            },
            {
                paid = true,
                level = 44,
                title = TitleType.GIGACHAD
            },
            {
                paid = true,
                level = 37,
                title = TitleType.LET_EM_COOK
            },
            {
                paid = true,
                level = 1,
                title = TitleType.SURF_EMOJI
            },
            {
                paid = false,
                level = 46,
                title = TitleType.CARRY
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.AMY_HELLO
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.AERY_HMPH
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.BLACKHOLE
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.BEE_KEEPER_STARE
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.CLETUS_NERD
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.CAUGHT_YOU
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.CAITLYN_ROCK
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.CLETUS_PLUSHIE
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.GHOST_CELEBRATE
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.CRYPT_SKULL
            },
            {
                paid = false,
                level = 40,
                emote = EmoteType.MELODY_NOTED
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.KILLER_AMY
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.HANNAH_ANGRY
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.SHEILA_SING
            },
            {
                paid = false,
                level = 38,
                emote = EmoteType.STELLA_BORED
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.STELLA_IDOL
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.MEAN_GIRLS
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.STELLA_OMG
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.TABLET_KIDS
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.WASNT_ME
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.ZEPHYR_STRESSED
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.ZEPHYR_WHAT
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.CARD
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.PYRO_CELEBRATE
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.LUXURY_CHAIR
            },
            {
                paid = false,
                level = 30,
                emote = EmoteType.FACE_PALM
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.KAZOTSKY_KICK
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.MYTHIC_GREAT_HAMMER
            },
            {
                paid = true,
                level = 45,
                lobbyGadget = LobbyGadgetType.IMPULSE_GUN
            },
            {
                paid = false,
                level = 24,
                lobbyGadget = LobbyGadgetType.LEATHER_HELMET
            },
            {
                paid = true,
                level = 30,
                lobbyGadget = LobbyGadgetType.RAINBOW_STAFF
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.STARS
            },
            {
                paid = false,
                level = 20,
                killEffect = KillEffectType.BUBBLES
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.BOXING_GLOVE
            }
        },
        [BattlePass.season7] = {
            {
                paid = true,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 5,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = true,
                level = 25,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 45,
                crate = CrateType.LEVEL_UP_CRATE
            },
            {
                paid = false,
                level = 10,
                kit = BedwarsKit.DRILL
            },
            {
                paid = true,
                level = 20,
                kit = BedwarsKit.QUEEN_BEE
            },
            {
                paid = false,
                level = 35,
                kit = BedwarsKit.HATTER
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.BLOOD_ASSASSIN
            },
            {
                paid = true,
                level = 50,
                title = TitleType.TITAN
            },
            {
                paid = false,
                level = 9,
                title = TitleType.GOOD_FORTUNE
            },
            {
                paid = false,
                level = 6,
                title = TitleType.POTATO
            },
            {
                paid = false,
                level = 16,
                title = TitleType.ROBOT
            },
            {
                paid = true,
                level = 24,
                title = TitleType.ROBOT_EMOJI
            },
            {
                paid = true,
                level = 32,
                title = TitleType.SNEAKY
            },
            {
                paid = false,
                level = 28,
                title = TitleType.GEN_CAMPER
            },
            {
                paid = false,
                level = 39,
                title = TitleType.INFECTED
            },
            {
                paid = true,
                level = 3,
                title = TitleType.SHARP_SHOOTER
            },
            {
                paid = true,
                level = 42,
                title = TitleType.UNDEFEATED
            },
            {
                paid = false,
                level = 34,
                title = TitleType.GLOOP
            },
            {
                paid = true,
                level = 12,
                title = TitleType.HATS_OFF
            },
            {
                paid = true,
                level = 44,
                title = TitleType.ON_THE_GRIND
            },
            {
                paid = false,
                level = 37,
                title = TitleType.SPEED_DEMON
            },
            {
                paid = true,
                level = 1,
                title = TitleType.SLAY
            },
            {
                paid = false,
                level = 22,
                title = TitleType.BIG_EGO
            },
            {
                paid = true,
                level = 19,
                title = TitleType.WHAT_FACE
            },
            {
                paid = false,
                level = 46,
                title = TitleType.BLOCK_FACE
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.AFK_TEAMMATE
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.BARB_ANGRY
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.BARB_PIN
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.BATHING_IN_MONEY
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.BING_CHILLING
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.BONGO_CAT_FREIYA
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.BOUNTY_HUNTER_HUNT
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.BUILDER_IDEA
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.BURNING_THE_BED
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.MIC_UP
            },
            {
                paid = true,
                level = 36,
                emote = EmoteType.GET_TRAPPED
            },
            {
                paid = false,
                level = 40,
                emote = EmoteType.VULCAN_GET_REAL
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.HATTER_GG
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.HATTER_HEART
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.HATTER_SHY
            },
            {
                paid = false,
                level = 38,
                emote = EmoteType.JADE_BONKING
            },
            {
                paid = false,
                level = 12,
                emote = EmoteType.JADE_SAD
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.KALIYAH_ANGRY
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.LANI_IDK
            },
            {
                paid = false,
                level = 20,
                emote = EmoteType.LANI_POINT
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.LASSY_SIDE_EYE
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.LUCIA_WHATS_POPPIN
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.LUMEN_REVERSE_CARD
            },
            {
                paid = false,
                level = 48,
                emote = EmoteType.MARCO_DIAMOND_SWORD
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.SHEEP_HERDER_LOVE
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.SHEILA_COZY
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.SPIRIT_COUPLE
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.SURPRISE_ATTACK
            },
            {
                paid = true,
                level = 49,
                emote = EmoteType.TNT
            },
            {
                paid = true,
                level = 39,
                emote = EmoteType.VANESSA_DESERVE
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.WHAT_DID_I_SEE
            },
            {
                paid = true,
                level = 50,
                emote = EmoteType.ASSASSIN
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.DISCO
            },
            {
                paid = false,
                level = 30,
                emote = EmoteType.CHEERS_BOTTLE
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.SLOW_CLAP
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.LASER_SWORD
            },
            {
                paid = true,
                level = 45,
                lobbyGadget = LobbyGadgetType.VOID_AXE
            },
            {
                paid = false,
                level = 25,
                lobbyGadget = LobbyGadgetType.GLITCH_GUITAR
            },
            {
                paid = true,
                level = 30,
                lobbyGadget = LobbyGadgetType.TENNIS_RACKET
            },
            {
                paid = true,
                level = 10,
                killEffect = KillEffectType.ATOMIC
            },
            {
                paid = false,
                level = 15,
                killEffect = KillEffectType.RAVE
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.SWORD
            }
        },
        [BattlePass.season6] = {
            {
                paid = false,
                level = 15,
                kit = BedwarsKit.PALADIN
            },
            {
                paid = false,
                level = 25,
                kit = BedwarsKit.MAGE
            },
            {
                paid = true,
                level = 35,
                kit = BedwarsKit.VOID_DRAGON
            },
            {
                paid = false,
                level = 45,
                kit = BedwarsKit.JAILOR
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.DRAGON_SLAYER
            },
            {
                paid = false,
                level = 15,
                killEffect = KillEffectType.KNIFE_RAIN
            },
            {
                paid = true,
                level = 30,
                killEffect = KillEffectType.BUTTERFLY
            },
            {
                paid = true,
                level = 40,
                killEffect = KillEffectType.MIRROR
            },
            {
                paid = false,
                level = 5,
                lobbyGadget = LobbyGadgetType.TOY_HAMMER
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.TWIRL_BLADE
            },
            {
                paid = true,
                level = 20,
                lobbyGadget = LobbyGadgetType.GRENADE_LAUNCHER
            },
            {
                paid = true,
                level = 49,
                lobbyGadget = LobbyGadgetType.ROCKET_BELT
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.KNIGHTS_BOW
            },
            {
                paid = true,
                level = 48,
                emote = EmoteType.ZEN_HOVER
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.BOOK_READ
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.ALCHEMIST_SAD
            },
            {
                paid = false,
                level = 14,
                emote = EmoteType.AMY_SILENT
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.AMY_EASTER_NO_IRON
            },
            {
                paid = false,
                level = 8,
                emote = EmoteType.BAKER_PROFIT
            },
            {
                paid = false,
                level = 11,
                emote = EmoteType.BEE_KEEPER_THANKS
            },
            {
                paid = true,
                level = 19,
                emote = EmoteType.BUILDER_LEAVE_DOOR
            },
            {
                paid = false,
                level = 39,
                emote = EmoteType.BUILDER_SHEESH
            },
            {
                paid = false,
                level = 21,
                emote = EmoteType.COBALT_CHARGED
            },
            {
                paid = false,
                level = 17,
                emote = EmoteType.CROCOWOLF_YOU_CANT_RUN
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.FARMER_CRY
            },
            {
                paid = true,
                level = 13,
                emote = EmoteType.DOM_IM_DONE
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.FARMER_NOT_BAD
            },
            {
                paid = true,
                level = 25,
                emote = EmoteType.MAGE_ELEMENTAL
            },
            {
                paid = false,
                level = 29,
                emote = EmoteType.FIRE_DRAGON_SIP
            },
            {
                paid = true,
                level = 50,
                emote = EmoteType.FIRE_DRAGON_WHAT
            },
            {
                paid = true,
                level = 38,
                emote = EmoteType.FIRE_DRAGON_WIN_STREAK
            },
            {
                paid = false,
                level = 32,
                emote = EmoteType.FISHERMAN_GOLD
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.FREIYA_POP_CAT
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.GHOST_CATCHER_IN_LOVE
            },
            {
                paid = true,
                level = 44,
                emote = EmoteType.LUCIA_PATHETIC
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.MARCO_VILLAGER
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.MELODY_FACE_PALM
            },
            {
                paid = true,
                level = 10,
                emote = EmoteType.MELODY_PEACE_OUT
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.METAL_DETECTOR_BORING
            },
            {
                paid = true,
                level = 45,
                emote = EmoteType.PENGUIN_SLEEP
            },
            {
                paid = true,
                level = 5,
                emote = EmoteType.PINANTA_PARTY_TIME
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.STELLA_HEART
            },
            {
                paid = true,
                level = 35,
                emote = EmoteType.VOID_DRAGON_ANGRY
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.VOID_DRAGON_ART
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.YUZI_ANGRY
            },
            {
                paid = true,
                level = 47,
                emote = EmoteType.ZEPHYR_SMUG
            },
            {
                paid = false,
                level = 18,
                title = TitleType.MAGE
            },
            {
                paid = false,
                level = 3,
                title = TitleType.KNIGHT
            },
            {
                paid = true,
                level = 50,
                title = TitleType.DRAGON
            },
            {
                paid = false,
                level = 12,
                title = TitleType.PALADIN
            },
            {
                paid = true,
                level = 43,
                title = TitleType.DRAGON_EMOJI
            },
            {
                paid = false,
                level = 36,
                title = TitleType.SHAPE_SHIFTER
            },
            {
                paid = true,
                level = 42,
                title = TitleType.QUEEN
            },
            {
                paid = true,
                level = 39,
                title = TitleType.KING
            },
            {
                paid = true,
                level = 24,
                title = TitleType.CROWN_EMOJI
            },
            {
                paid = true,
                level = 48,
                title = TitleType.RULER
            },
            {
                paid = false,
                level = 41,
                title = TitleType.FANCY
            },
            {
                paid = false,
                level = 46,
                title = TitleType.CLEAN
            },
            {
                paid = false,
                level = 23,
                title = TitleType.MID
            },
            {
                paid = true,
                level = 29,
                title = TitleType.SCARED
            },
            {
                paid = true,
                level = 33,
                title = TitleType.BAIT
            },
            {
                paid = false,
                level = 27,
                title = TitleType.GENERATOR
            },
            {
                paid = false,
                level = 31,
                title = TitleType.NOOB
            },
            {
                paid = true,
                level = 16,
                title = TitleType.CASUAL
            },
            {
                paid = true,
                level = 7,
                title = TitleType.COMPETITIVE
            }
        },
        [BattlePass.season5] = {
            {
                paid = false,
                level = 10,
                kit = BedwarsKit.MERCHANT
            },
            {
                paid = true,
                level = 30,
                kit = BedwarsKit.BATTERY
            },
            {
                paid = false,
                level = 40,
                kit = BedwarsKit.STAR_COLLECTOR
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.WIND_WALKER
            },
            {
                paid = false,
                level = 20,
                kit = BedwarsKit.DINO_TAMER
            },
            {
                paid = true,
                level = 5,
                kit = BedwarsKit.PINATA
            },
            {
                paid = false,
                level = 29,
                killEffect = KillEffectType.BEACH_BALL
            },
            {
                paid = true,
                level = 47,
                killEffect = KillEffectType.GLITCH
            },
            {
                paid = true,
                level = 5,
                killEffect = KillEffectType.LIFE_RING
            },
            {
                paid = true,
                level = 35,
                lobbyGadget = LobbyGadgetType.GRAPPLING_HOOK
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.VOID_SWORD
            },
            {
                paid = false,
                level = 15,
                lobbyGadget = LobbyGadgetType.SCYTHE
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.BEACH_VACATION
            },
            {
                paid = false,
                level = 25,
                emote = EmoteType.WIGGLE
            },
            {
                paid = false,
                level = 45,
                emote = EmoteType.ROCK_PAPER_SCISSORS
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.VULCAN_OVERHEAT
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.SMOKE_WAVE
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.DINO_HAI
            },
            {
                paid = false,
                level = 5,
                emote = EmoteType.JADE_IM_THE_BEST
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.RAVEN_RIP
            },
            {
                paid = true,
                level = 8,
                emote = EmoteType.FREIYA_HEARTS
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.TESLA_DANGER
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.CYBER_DAB
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.CLETUS_TROLL
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.BAKER_PROTECTION
            },
            {
                paid = true,
                level = 19,
                emote = EmoteType.BAKER_PIECE_OF_CAKE
            },
            {
                paid = true,
                level = 20,
                emote = EmoteType.DINO_RAWR
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.SPIRIT_DUO_EZ
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.MELODY_YOU_ROCK
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.METAL_DETECTOR
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.BARB_U_SHALL_NOT_PASS
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.CYBER_MAD
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.LV50_DUO_WOMBO_COMBO
            },
            {
                paid = true,
                level = 31,
                emote = EmoteType.STAR_COLLECTOR_FUN
            },
            {
                paid = true,
                level = 32,
                emote = EmoteType.REAPER_GOT_EM
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.TIGER_WELL_PLAYED
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.RAINING_GEMS
            },
            {
                paid = true,
                level = 39,
                emote = EmoteType.BUILDER_HELP_PLS
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.OH_MY_STARS
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.CYBER_DEFENSE
            },
            {
                paid = true,
                level = 46,
                emote = EmoteType.LUMEN_PAIN
            },
            {
                paid = true,
                level = 49,
                emote = EmoteType.DINO_YIPEEE
            },
            {
                paid = true,
                level = 3,
                title = TitleType.SUMMER
            },
            {
                paid = true,
                level = 7,
                title = TitleType.DINOSAUR
            },
            {
                paid = false,
                level = 9,
                title = TitleType.DEAL_OR_NO_DEAL
            },
            {
                paid = false,
                level = 12,
                title = TitleType.SPECIALIST
            },
            {
                paid = true,
                level = 13,
                title = TitleType.BEACH_EMOJI
            },
            {
                paid = true,
                level = 14,
                title = TitleType.HARD_STUCK
            },
            {
                paid = true,
                level = 17,
                title = TitleType.SUMMER_EMOJI
            },
            {
                paid = false,
                level = 22,
                title = TitleType.BEACH_DAY
            },
            {
                paid = true,
                level = 27,
                title = TitleType.BAITED
            },
            {
                paid = false,
                level = 34,
                title = TitleType.VOID
            },
            {
                paid = true,
                level = 36,
                title = TitleType.CHAD
            },
            {
                paid = true,
                level = 38,
                title = TitleType.STAR
            },
            {
                paid = true,
                level = 41,
                title = TitleType.SHARK
            },
            {
                paid = false,
                level = 42,
                title = TitleType.HARD_CARRY
            },
            {
                paid = true,
                level = 44,
                title = TitleType.TRADE_OFFER
            },
            {
                paid = false,
                level = 48,
                title = TitleType.SUNGLASSES
            },
            {
                paid = true,
                level = 50,
                title = TitleType.ZEPHYR
            }
        },
        [BattlePass.season4] = {
            {
                paid = false,
                level = 10,
                kit = BedwarsKit.ALCHEMIST
            },
            {
                paid = true,
                level = 30,
                kit = BedwarsKit.BEAST
            },
            {
                paid = false,
                level = 40,
                kit = BedwarsKit.CONQUEROR
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.MIDNIGHT
            },
            {
                paid = false,
                level = 20,
                kit = BedwarsKit.SHEEP_HERDER
            },
            {
                paid = true,
                level = 5,
                kit = BedwarsKit.METAL_DETECTOR
            },
            {
                paid = false,
                level = 12,
                kitSkin = BedwarsKitSkin.FREIYA_TIGER_BRAWLER
            },
            {
                paid = true,
                level = 40,
                kitSkin = BedwarsKitSkin.BAKER_SPIRIT
            },
            {
                paid = false,
                level = 29,
                killEffect = KillEffectType.BIRD
            },
            {
                paid = true,
                level = 47,
                killEffect = KillEffectType.ROCKET
            },
            {
                paid = true,
                level = 5,
                killEffect = KillEffectType.BLACKHOLE
            },
            {
                paid = true,
                level = 35,
                lobbyGadget = LobbyGadgetType.JADE_HAMMER
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.FREIYA_ICE_SWORD
            },
            {
                paid = false,
                level = 15,
                lobbyGadget = LobbyGadgetType.RAVEN
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.ROCK_OUT
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.PARTY_UP
            },
            {
                paid = false,
                level = 45,
                emote = EmoteType.SIDE_TO_SIDE
            },
            {
                paid = false,
                level = 25,
                emote = EmoteType.BOUNTY_MAD
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.YUZI_HYPE
            },
            {
                paid = false,
                level = 1,
                emote = EmoteType.WARRIOR_UPDATE_DAY
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.ACADEMY_AERY_GL
            },
            {
                paid = true,
                level = 1,
                emote = EmoteType.ACADEMY_AERY_READ
            },
            {
                paid = true,
                level = 45,
                emote = EmoteType.NICE
            },
            {
                paid = true,
                level = 30,
                emote = EmoteType.SLAY
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.AERY_PRO
            },
            {
                paid = false,
                level = 2,
                emote = EmoteType.AERY_WINSTREAK
            },
            {
                paid = false,
                level = 43,
                emote = EmoteType.AMY_NO
            },
            {
                paid = false,
                level = 37,
                emote = EmoteType.ARCHER_THUMBS_DOWN
            },
            {
                paid = true,
                level = 49,
                emote = EmoteType.BARBARIAN_ENRAGED
            },
            {
                paid = false,
                level = 5,
                emote = EmoteType.BARBARIAN_WAVE
            },
            {
                paid = true,
                level = 6,
                emote = EmoteType.BUILDER_SPEECHLESS
            },
            {
                paid = true,
                level = 3,
                emote = EmoteType.CLAN_INVITE
            },
            {
                paid = true,
                level = 8,
                emote = EmoteType.DE_VANESSA_SPEECHLESS
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.DONT_RUSH_ME_PLS
            },
            {
                paid = true,
                level = 32,
                emote = EmoteType.DUCK_CELEBRATION
            },
            {
                paid = true,
                level = 19,
                emote = EmoteType.ELDER_TREE_INJURED
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.FARMER_ANGRY
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.FREIYA_SURPRISED
            },
            {
                paid = false,
                level = 23,
                emote = EmoteType.GRIM_REAPER_GG
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.GRIM_REAPER_STICKER
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.JADE_GG
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.JADE_HEART
            },
            {
                paid = true,
                level = 31,
                emote = EmoteType.LASSY_CELEBRATION
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.LASSY_GRAB
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.MINER_UWU
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.MINER_LAUGH
            },
            {
                paid = false,
                level = 48,
                emote = EmoteType.SPACE_MINER_RAGE
            },
            {
                paid = true,
                level = 37,
                emote = EmoteType.SPIRIT_CATACHER_LOL
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.SPIRIT_TEAMWORK
            },
            {
                paid = false,
                level = 16,
                emote = EmoteType.TO_BATTLE
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.VULCAN_LOADING
            },
            {
                paid = false,
                level = 47,
                title = TitleType.CRACKED
            },
            {
                paid = true,
                level = 44,
                title = TitleType.DUCK
            },
            {
                paid = true,
                level = 14,
                title = TitleType.SKYWARS_MAIN
            },
            {
                paid = false,
                level = 28,
                title = TitleType.RABBIT
            },
            {
                paid = true,
                level = 39,
                title = TitleType.RABBIT_EMOJI
            },
            {
                paid = false,
                level = 34,
                title = TitleType.HAPPY_EASTER
            },
            {
                paid = false,
                level = 9,
                title = TitleType.BLOSSOM
            },
            {
                paid = true,
                level = 2,
                title = TitleType.FLOWERS_EMOJI
            },
            {
                paid = false,
                level = 6,
                title = TitleType.BORK
            },
            {
                paid = true,
                level = 38,
                title = TitleType.ARROW_MAGNET
            },
            {
                paid = false,
                level = 21,
                title = TitleType.SPIRIT_SPAMMER
            },
            {
                paid = true,
                level = 23,
                title = TitleType.EMOTIONAL_DAMAGE
            },
            {
                paid = true,
                level = 33,
                title = TitleType.JUGGERNAUT
            },
            {
                paid = true,
                level = 17,
                title = TitleType.ENCHANTER
            },
            {
                paid = true,
                level = 50,
                title = TitleType.MIDNIGHT
            },
            {
                paid = true,
                level = 20,
                title = TitleType.SHEEP_EMOJI
            },
            {
                paid = true,
                level = 36,
                title = TitleType.POTTER
            },
            {
                paid = false,
                level = 50,
                title = TitleType.BEAST
            },
            {
                paid = true,
                level = 46,
                title = TitleType.EMPEROR
            },
            {
                paid = false,
                level = 41,
                title = TitleType.BLOCK_CLUTCHER
            },
            {
                paid = true,
                level = 7,
                title = TitleType.COMBO_MASTER
            }
        },
        [BattlePass.season3] = {
            {
                paid = true,
                level = 25,
                kit = BedwarsKit.SMOKE
            },
            {
                paid = false,
                level = 40,
                kit = BedwarsKit.FROSTY
            },
            {
                paid = true,
                level = 10,
                kit = BedwarsKit.SANTA
            },
            {
                paid = false,
                level = 30,
                kit = BedwarsKit.YETI
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.AERY
            },
            {
                paid = false,
                level = 20,
                kit = BedwarsKit.GINGERBREAD_MAN
            },
            {
                paid = false,
                level = 25,
                killEffect = KillEffectType.BLIMP
            },
            {
                paid = true,
                level = 15,
                killEffect = KillEffectType.JELLY
            },
            {
                paid = true,
                level = 33,
                killEffect = KillEffectType.GIFT
            },
            {
                paid = false,
                level = 43,
                killEffect = KillEffectType.SNOWMAN
            },
            {
                paid = true,
                level = 1,
                lobbyGadget = LobbyGadgetType.SPEED_BOOTS
            },
            {
                paid = false,
                level = 35,
                lobbyGadget = LobbyGadgetType.JUMP_BOOTS
            },
            {
                paid = true,
                level = 50,
                lobbyGadget = LobbyGadgetType.SNOW_BALL
            },
            {
                paid = true,
                level = 20,
                lobbyGadget = LobbyGadgetType.RAGEBLADE
            },
            {
                paid = false,
                level = 45,
                emote = EmoteType.ANGRY_BUILDER
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.ARCHER
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.ARSON
            },
            {
                paid = false,
                level = 9,
                emote = EmoteType.AXOLOTL_SLEEPING
            },
            {
                paid = true,
                level = 46,
                emote = EmoteType.AXOLOTLS
            },
            {
                paid = true,
                level = 5,
                emote = EmoteType.BAKER_THUMBS_UP
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.BALLOONS
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.BEE
            },
            {
                paid = true,
                level = 8,
                emote = EmoteType.STOCKING
            },
            {
                paid = false,
                level = 1,
                emote = EmoteType.CHRISTMAS_ROCKET
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.DUO
            },
            {
                paid = true,
                level = 17,
                emote = EmoteType.EMERALD_ARMOR
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.FREIYA
            },
            {
                paid = false,
                level = 19,
                emote = EmoteType.FREIYA_2
            },
            {
                paid = true,
                level = 3,
                emote = EmoteType.FREIYA_SNOWMAN
            },
            {
                paid = true,
                level = 29,
                emote = EmoteType.HEART
            },
            {
                paid = true,
                level = 2,
                emote = EmoteType.LUCKY_GIFT
            },
            {
                paid = true,
                level = 34,
                emote = EmoteType.PYRO_COAL
            },
            {
                paid = true,
                level = 36,
                emote = EmoteType.RAVEN_SKETCH
            },
            {
                paid = true,
                level = 22,
                emote = EmoteType.REAPER_GIFT
            },
            {
                paid = true,
                level = 40,
                emote = EmoteType.SAD_GOMPY
            },
            {
                paid = true,
                level = 48,
                emote = EmoteType.SELFIE
            },
            {
                paid = true,
                level = 18,
                emote = EmoteType.BOO
            },
            {
                paid = true,
                level = 42,
                emote = EmoteType.TEAMWORK
            },
            {
                paid = true,
                level = 26,
                emote = EmoteType.WINSTREAK
            },
            {
                paid = true,
                level = 38,
                emote = EmoteType.WORM_FARMER
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.FREIYA_3
            },
            {
                paid = true,
                level = 44,
                emote = EmoteType.ELDERTREE_GG
            },
            {
                paid = false,
                level = 7,
                emote = EmoteType.CHRISTMAS_DODO
            },
            {
                paid = false,
                level = 32,
                emote = EmoteType.CHRISTMAS_TREE
            },
            {
                paid = false,
                level = 49,
                title = TitleType.SWAG
            },
            {
                paid = false,
                level = 50,
                title = TitleType.CHRISTMAS_TREE
            },
            {
                paid = true,
                level = 23,
                title = TitleType.SANTA_CLAUS
            },
            {
                paid = true,
                level = 16,
                title = TitleType.SNOWMAN
            },
            {
                paid = true,
                level = 35,
                title = TitleType.THUMBSUP
            },
            {
                paid = false,
                level = 47,
                title = TitleType.RAD
            },
            {
                paid = false,
                level = 22,
                title = TitleType.AYOO
            },
            {
                paid = false,
                level = 36,
                title = TitleType.BING_BONG
            },
            {
                paid = false,
                level = 8,
                title = TitleType.FROSTY
            },
            {
                paid = false,
                level = 15,
                title = TitleType.SNOWFLAKE
            },
            {
                paid = false,
                level = 16,
                title = TitleType.COLD
            },
            {
                paid = false,
                level = 27,
                title = TitleType.BIGBRAIN
            },
            {
                paid = false,
                level = 42,
                title = TitleType.CLUTCHGOD
            },
            {
                paid = true,
                level = 32,
                title = TitleType.BOWMASTER
            },
            {
                paid = false,
                level = 28,
                title = TitleType.MICCHECK
            },
            {
                paid = false,
                level = 45,
                title = TitleType.LUCKY
            },
            {
                paid = false,
                level = 33,
                title = TitleType.COZY
            },
            {
                paid = false,
                level = 37,
                title = TitleType.DERP
            },
            {
                paid = false,
                level = 39,
                title = TitleType.BEAR
            },
            {
                paid = false,
                level = 31,
                title = TitleType.SWORD
            },
            {
                paid = false,
                level = 4,
                title = TitleType.QUIRKY
            },
            {
                paid = false,
                level = 21,
                title = TitleType.JACK_FROST
            },
            {
                paid = false,
                level = 12,
                title = TitleType.ICE_QUEEN
            },
            {
                paid = true,
                level = 7,
                title = TitleType.MERRY_CHRISTMAS
            }
        },
        [BattlePass.season2] = {
            {
                paid = true,
                level = 1,
                emote = EmoteType.SPOOKY
            },
            {
                paid = false,
                level = 1,
                title = TitleType.BOO
            },
            {
                paid = true,
                level = 2,
                title = TitleType.TEAM_PLAYER
            },
            {
                paid = true,
                level = 3,
                kit = BedwarsKit.TRAPPER
            },
            {
                paid = false,
                level = 4,
                emote = EmoteType.SURRENDER
            },
            {
                paid = true,
                level = 5,
                title = TitleType.UMM
            },
            {
                paid = false,
                level = 6,
                emote = EmoteType.READY_UP
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.VULCAN_ERROR
            },
            {
                paid = false,
                level = 8,
                title = TitleType.OBSIDIAN_OP
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.BEE_CUTE
            },
            {
                paid = false,
                level = 10,
                emote = EmoteType.WAITING_ON_IRON
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.REAPER_SMILE
            },
            {
                paid = false,
                level = 12,
                title = TitleType.ZOMBIE
            },
            {
                paid = true,
                level = 13,
                emote = EmoteType.ZOMBIE_BARBARIAN
            },
            {
                paid = false,
                level = 14,
                title = TitleType.GAMER
            },
            {
                paid = true,
                level = 15,
                emote = EmoteType.RAVEN_KNIFE
            },
            {
                paid = false,
                level = 16,
                emote = EmoteType.BABY_DODO
            },
            {
                paid = true,
                level = 17,
                title = TitleType.CAT_FACE_2
            },
            {
                paid = false,
                level = 18,
                title = TitleType.SURFER
            },
            {
                paid = true,
                level = 19,
                emote = EmoteType.HAPPY_GOMPY
            },
            {
                paid = false,
                level = 20,
                kit = BedwarsKit.GHOST_CATCHER
            },
            {
                paid = true,
                level = 21,
                emote = EmoteType.NO_BULLY
            },
            {
                paid = false,
                level = 22,
                title = TitleType.RIP
            },
            {
                paid = true,
                level = 23,
                title = TitleType.CRANK_90
            },
            {
                paid = false,
                level = 24,
                emote = EmoteType.JADE_VAMPIRE
            },
            {
                paid = true,
                level = 25,
                kit = BedwarsKit.FISHERMAN
            },
            {
                paid = false,
                level = 26,
                title = TitleType.SUPER_STAR
            },
            {
                paid = true,
                level = 27,
                emote = EmoteType.CONTROLLING_REAPER
            },
            {
                paid = false,
                level = 28,
                title = TitleType.YOU_FR
            },
            {
                paid = false,
                level = 27,
                title = TitleType.OKAY
            },
            {
                paid = true,
                level = 28,
                title = TitleType.RICH
            },
            {
                paid = false,
                level = 29,
                title = TitleType.HAUNTED
            },
            {
                paid = true,
                level = 30,
                emote = EmoteType.RAVEN_FLOWER
            },
            {
                paid = false,
                level = 31,
                emote = EmoteType.FISHERMAN
            },
            {
                paid = true,
                level = 32,
                title = TitleType.WOOF
            },
            {
                paid = false,
                level = 33,
                emote = EmoteType.BED_KING
            },
            {
                paid = true,
                level = 34,
                title = TitleType.SHRUG
            },
            {
                paid = true,
                level = 35,
                title = TitleType.EBOY
            },
            {
                paid = true,
                level = 36,
                emote = EmoteType.VULCAN_GRAVE
            },
            {
                paid = false,
                level = 37,
                title = TitleType.DODO
            },
            {
                paid = true,
                level = 38,
                title = TitleType.EGIRL
            },
            {
                paid = false,
                level = 39,
                title = TitleType.TRICK_OR_TREAT
            },
            {
                paid = false,
                level = 40,
                kit = BedwarsKit.OIL_MAN
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.BEEKEEPER_EMERALD
            },
            {
                paid = false,
                level = 42,
                emote = EmoteType.BOUNTY_HUNTER
            },
            {
                paid = true,
                level = 43,
                emote = EmoteType.HEADLESS_CLETUS
            },
            {
                paid = false,
                level = 44,
                emote = EmoteType.ZOMBIE_MELODY
            },
            {
                paid = true,
                level = 45,
                emote = EmoteType.BED_BREAKER
            },
            {
                paid = false,
                level = 46,
                title = TitleType.XD
            },
            {
                paid = true,
                level = 47,
                title = TitleType.GHOST
            },
            {
                paid = false,
                level = 48,
                title = TitleType.GGANBU
            },
            {
                paid = true,
                level = 49,
                title = TitleType.UWU
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.SPEARMAN
            }
        },
        [BattlePass.season1] = {
            {
                paid = true,
                level = 1,
                emote = EmoteType.CLETUS_CARROT
            },
            {
                paid = false,
                level = 1,
                title = TitleType.UPDATE_HYPE
            },
            {
                paid = true,
                level = 2,
                title = TitleType.BOT
            },
            {
                paid = false,
                level = 3,
                emote = EmoteType.BUILDER_HAMMER
            },
            {
                paid = true,
                level = 4,
                emote = EmoteType.MELODY_TUNES
            },
            {
                paid = false,
                level = 4,
                title = TitleType.AGGRO
            },
            {
                paid = false,
                level = 5,
                title = TitleType.ISLANDS_MAIN
            },
            {
                paid = true,
                level = 5,
                killEffect = KillEffectType.EXPLODE
            },
            {
                paid = true,
                level = 6,
                title = TitleType.INVITE_ME
            },
            {
                paid = true,
                level = 7,
                emote = EmoteType.PIRATE_BALLOONS
            },
            {
                paid = false,
                level = 7,
                title = TitleType.GOD_BRIDGER
            },
            {
                paid = true,
                level = 8,
                title = TitleType.FARMER
            },
            {
                paid = false,
                level = 8,
                title = TitleType.SNIPER
            },
            {
                paid = true,
                level = 9,
                emote = EmoteType.LASSY_EMERALDS
            },
            {
                paid = true,
                level = 10,
                kit = BedwarsKit.WARRIOR
            },
            {
                paid = false,
                level = 10,
                title = TitleType.ONE_V_ONE_ME
            },
            {
                paid = true,
                level = 11,
                emote = EmoteType.CHUNKY_ELDER_TREE
            },
            {
                paid = true,
                level = 12,
                title = TitleType.SMILE
            },
            {
                paid = false,
                level = 13,
                emote = EmoteType.ARCHER_CHEERS
            },
            {
                paid = true,
                level = 14,
                emote = EmoteType.BUILDER_SPARKLE
            },
            {
                paid = false,
                level = 15,
                killEffect = KillEffectType.HEART
            },
            {
                paid = false,
                level = 16,
                kit = BedwarsKit.BOUNTY_HUNTER
            },
            {
                paid = true,
                level = 16,
                emote = EmoteType.GRIM_REAPER_LANTERN
            },
            {
                paid = false,
                level = 17,
                title = TitleType.WINNABLE
            },
            {
                paid = false,
                level = 18,
                emote = EmoteType.ELDER_TREE
            },
            {
                paid = true,
                level = 19,
                title = TitleType.EMERALD_HOARDER
            },
            {
                paid = true,
                level = 20,
                kit = BedwarsKit.BEEKEEPER
            },
            {
                paid = false,
                level = 20,
                emote = EmoteType.EMERALD_CHEST
            },
            {
                paid = true,
                level = 21,
                title = TitleType.CAMPER
            },
            {
                paid = false,
                level = 22,
                emote = EmoteType.LASSY_CAPTURE
            },
            {
                paid = true,
                level = 23,
                emote = EmoteType.VULCAN_HEART
            },
            {
                paid = true,
                level = 24,
                emote = EmoteType.MELODY_DIAMOND
            },
            {
                paid = true,
                level = 25,
                killEffect = KillEffectType.STATUE
            },
            {
                paid = false,
                level = 25,
                title = TitleType.EXTREME
            },
            {
                paid = false,
                level = 26,
                emote = EmoteType.SHIELDER_CLAP
            },
            {
                paid = true,
                level = 27,
                title = TitleType.BOW_SPAMMER
            },
            {
                paid = true,
                level = 28,
                emote = EmoteType.VULCAN_GG
            },
            {
                paid = false,
                level = 28,
                title = TitleType.DEFENDER
            },
            {
                paid = true,
                level = 29,
                title = TitleType.RUSHER
            },
            {
                paid = false,
                level = 30,
                kit = BedwarsKit.JADE
            },
            {
                paid = true,
                level = 30,
                title = TitleType.SWEATY
            },
            {
                paid = true,
                level = 31,
                title = TitleType.ANTI_BOW_SPAMMER
            },
            {
                paid = true,
                level = 32,
                emote = EmoteType.BANANA_BARBARIAN
            },
            {
                paid = false,
                level = 32,
                title = TitleType.LATE_GAME
            },
            {
                paid = false,
                level = 33,
                title = TitleType.MLG
            },
            {
                paid = true,
                level = 34,
                title = TitleType.TELEPEARLER
            },
            {
                paid = true,
                level = 35,
                killEffect = KillEffectType.CONFETTI
            },
            {
                paid = false,
                level = 36,
                title = TitleType.LFG
            },
            {
                paid = true,
                level = 37,
                title = TitleType.EXPLOSIVES_EXPERT
            },
            {
                paid = true,
                level = 38,
                emote = EmoteType.CUTE_GRIM_REAPER
            },
            {
                paid = false,
                level = 38,
                title = TitleType.LONE_WOLF
            },
            {
                paid = true,
                level = 39,
                title = TitleType.SUS
            },
            {
                paid = false,
                level = 40,
                emote = EmoteType.VULCAN_LETS_GO
            },
            {
                paid = true,
                level = 40,
                kit = BedwarsKit.RAVEN
            },
            {
                paid = true,
                level = 41,
                emote = EmoteType.WINSTREAK_PLUS_ONE
            },
            {
                paid = false,
                level = 42,
                title = TitleType.SUPER_CPS
            },
            {
                paid = true,
                level = 43,
                emote = EmoteType.CRY_ABOUT_IT
            },
            {
                paid = false,
                level = 44,
                title = TitleType.DEDICATED
            },
            {
                paid = true,
                level = 45,
                killEffect = KillEffectType.ASCEND
            },
            {
                paid = false,
                level = 45,
                kit = BedwarsKit.SPIRIT_CATCHER
            },
            {
                paid = true,
                level = 46,
                title = TitleType.BUILT_DIFFERENT
            },
            {
                paid = true,
                level = 47,
                title = TitleType.CAT_FACE
            },
            {
                paid = false,
                level = 47,
                title = TitleType.OUTPLAYED
            },
            {
                paid = true,
                level = 48,
                emote = EmoteType.WIZARD_READING_YOU
            },
            {
                paid = false,
                level = 48,
                title = TitleType.EXTREME
            },
            {
                paid = true,
                level = 49,
                title = TitleType.ONE_V_THIRTY
            },
            {
                paid = true,
                level = 50,
                kit = BedwarsKit.PYRO
            },
            {
                paid = false,
                level = 50,
                title = TitleType.SPICY
            }
        }
    }
}
