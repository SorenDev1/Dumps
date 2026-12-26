-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local AfkShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-item").AfkShopItem
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    AfkShopItemMeta = {
        [AfkShopItem.AFK_CRATE] = {
            price = 4000,
            maxPurchases = 1e999,
            name = CrateMeta[CrateType.AFK_CRATE].displayName,
            image = CrateMeta[CrateType.AFK_CRATE].image,
            items = {
                {
                    crate = CrateType.AFK_CRATE
                }
            }
        },
        [AfkShopItem.MINI_POTION] = {
            name = "Shrink Potion(Single Use)",
            price = 500,
            maxPurchases = 1e999,
            image = images.locker.lobby_gadgets.shrink_potion.lobby_shrink_potion_image,
            items = {},
            consumableItem = ConsumableType.MINI_POTION
        },
        [AfkShopItem.BIG_POTION] = {
            name = "Big Potion(Single Use)",
            price = 500,
            maxPurchases = 1e999,
            image = images.items.potions.big_potion_image,
            items = {},
            consumableItem = ConsumableType.BIG_POTION
        },
        [AfkShopItem.MINI_COPTER] = {
            name = "Helicopter (Single Use)",
            price = 5000,
            maxPurchases = 1e999,
            image = images.items.deployables.helicopter_deploy_image,
            items = {},
            consumableItem = ConsumableType.HELICOPTER_DEPLOY
        },
        [AfkShopItem.PILLOW] = {
            name = "Lobby Gadget Pillow",
            price = 120000,
            maxPurchases = 1,
            image = images.weapons.pillow_image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.PILLOW
                }
            }
        },
        [AfkShopItem.KING_OF_AFK_TITLE] = {
            name = "King Of AFK Title",
            textImage = "King Of AFK",
            price = 120000,
            maxPurchases = 1,
            items = {
                {
                    title = TitleType.THE_AFK_KING
                }
            }
        },
        [AfkShopItem.YAWN_EMOTE] = {
            name = "Yawn Emote",
            price = 50000,
            maxPurchases = 1,
            animation = GameAnimationUtil:getAssetId(AnimationType.YAWN),
            items = {
                {
                    emote = EmoteType.YAWN
                }
            }
        },
        [AfkShopItem.PILLOW_SMASH_EMOTE] = {
            name = "Pillow War Emote",
            price = 50000,
            maxPurchases = 1,
            animation = GameAnimationUtil:getAssetId(AnimationType.PILLOW_FIGHT),
            items = {
                {
                    emote = EmoteType.PILLOW_FIGHT
                }
            }
        },
        [AfkShopItem.BRB_SIGN] = {
            name = "Lobby Gadget: Brb Sign ",
            price = 50000,
            maxPurchases = 1,
            image = images.items.brb_sign_image,
            items = {
                {
                    lobbyGadget = LobbyGadgetType.BRB_SIGN
                }
            }
        },
        [AfkShopItem.AFK_EMOTE] = {
            name = "AFK",
            price = 12000,
            maxPurchases = 1,
            image = images.locker.emotes.afk_emote_image,
            items = {
                {
                    emote = EmoteType.AFK
                }
            }
        },
        [AfkShopItem.SLEEP_EMOTE] = {
            name = "Sleeping",
            price = 12000,
            maxPurchases = 1,
            image = images.locker.emotes.sleep_emote_image,
            items = {
                {
                    emote = EmoteType.SLEEP
                }
            }
        },
        [AfkShopItem.BRB_EMOTE] = {
            name = "brb",
            price = 12000,
            maxPurchases = 1,
            image = images.locker.emotes.brb_emote_image,
            items = {
                {
                    emote = EmoteType.BRB
                }
            }
        },
        [AfkShopItem.PILLOW_KILL_EFFECT] = {
            name = "Pillow Kill Effect",
            price = 120000,
            maxPurchases = 1,
            image = images.locker.kill_effects.pillow.pillow_kill_effect_image,
            items = {
                {
                    killEffect = KillEffectType.PILLOW_KILL_EFFECT
                }
            }
        },
        [AfkShopItem.PILLOW_BED_BREAK_EFFECT] = {
            name = "Pillow bed break Effect",
            price = 50000,
            maxPurchases = 1,
            image = images.locker.bed_break_effects.pillow.pillow_bed_break_effect_image,
            items = {
                {
                    bedBreakEffect = BedBreakEffectType.PILLOW
                }
            }
        }
    }
}
