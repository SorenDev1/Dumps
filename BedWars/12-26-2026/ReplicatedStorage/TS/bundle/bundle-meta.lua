-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local EmoteAssets = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").EmoteAssets
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType

local function isBundleAvailable(p1) -- line: 18
    -- upvalues: Workspace (copy)
    if p1.disabled then
        return false
    end

    if p1.limitedTimeEndTime == nil then
        return true
    end

    return Workspace:GetServerTimeNow() < p1.limitedTimeEndTime
end

local t1 = {}
local HOLIDAY_BUNDLE_2021 = BundleType.HOLIDAY_BUNDLE_2021
local t2 = {
    name = "Holiday Bundle 2021",
    price = 1499
}

t2.image = EmoteAssets[EmoteType.LUCKY_GIFT]
t2.gamepassId = Gamepass.HOLIDAY_BUNDLE_2021
t2.devProductId = DevProduct.HOLIDAY_BUNDLE_2021_GIFT
t2.rewards = {}
t2.disabled = true
t1[HOLIDAY_BUNDLE_2021] = t2
t1[BundleType.LUNAR_BUNDLE_2022] = {
    name = "Lunar Bundle 2022",
    price = 999,
    disabled = true,
    image = images.events.lunar.lunar_bundle_2022_image,
    gamepassId = Gamepass.LUNAR_BUNDLE_2022,
    devProductId = DevProduct.LUNAR_NEW_YEAR_BUNDLE_2022_GIFT,
    rewards = {}
}
t1[BundleType.MINER_BUNDLE] = {
    name = "Miner Bundle",
    price = 899,
    disabled = true,
    image = images.bundles.miner_bundle_image,
    gamepassId = Gamepass.MINER_BUNDLE,
    devProductId = DevProduct.MINER_BUNDLE_GIFT,
    rewards = {}
}
t1[BundleType.EMBER_LUMEN_KIT_BUNDLE] = {
    name = "Ember & Lumen Kit Bundle",
    price = 999,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.ember_lumen_kit_bundle_image,
    gamepassId = Gamepass.EMBER_LUMEN_KIT_BUNDLE,
    devProductId = DevProduct.EMBER_LUMEN_KIT_BUNDLE,
    rewards = {},
    kitShopBundle = {
        name = "Ember & Lumen Kit Bundle",
        description = "Purchase this limited time bundle to unlock the following:\n☀️ <b>LUMEN (Kit)</b>\n🔥 <b>EMBER (Kit)</b>\n- Unlocks limited lobby titles: <font color=\"rgb(140, 5, 56)\"><b>Infernal 🔥</b></font> & <font color=\"rgb(242, 209, 0)\"><b>Light 🔅</b></font>\n- Unlocks limited time lobby gadgets: Infernal Saber & Light Sword\n",
        disabled = true,
        image = images.bundles.ember_lumen_kit_bundle_image
    }
}
t1[BundleType.EMBER_LUMEN_KIT_BUNDLE_PERM] = {
    name = "Ember & Lumen Kit Bundle",
    price = 799,
    disabled = false,
    image = images.bundles.ember_lumen_kit_bundle_image,
    gamepassId = Gamepass.EMBER_LUMEN_KIT_BUNDLE_PERM,
    devProductId = DevProduct.EMBER_LUMEN_KIT_BUNDLE_PERM,
    rewards = {
        {
            kit = BedwarsKit.EMBER
        },
        {
            kit = BedwarsKit.LUMEN
        }
    },
    kitShopBundle = {
        name = "Ember & Lumen Kit Bundle",
        description = "This bundle unlocks the following:\n☀️ <b>LUMEN (Kit)</b>\n🔥 <b>EMBER (Kit)</b>",
        image = images.bundles.ember_lumen_kit_bundle_image
    },
    storeUI = {
        disableDisplay = true
    }
}
t1[BundleType.EVELYNN_BUNDLE] = {
    name = "Evelynn Bundle",
    price = 999,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.spirit_assassin_prismatic_bundle_image,
    gamepassId = Gamepass.EVELYNN_BUNDLE,
    devProductId = DevProduct.EVELYNN_BUNDLE,
    rewards = {},
    kitShopBundle = {
        name = "Evelynn Bundle",
        description = "This bundle unlocks the following:\n🗡️ <b>Evelynn (Kit)</b>\n🌈 <b>Prismatic Evelynn (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.spirit_assassin_prismatic_bundle_image
    }
}
t1[BundleType.HANNAH_BUNDLE] = {
    name = "Hannah Bundle",
    price = 999,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.hannah_bundle_image,
    gamepassId = Gamepass.HANNAH_BUNDLE,
    devProductId = DevProduct.HANNAH_BUNDLE,
    rewards = {},
    kitShopBundle = {
        name = "Hannah Bundle",
        description = "This bundle unlocks the following:\n🏴‍☠️ <b>Hannah (Kit)</b>\n👻 <b>Ghost Hannah (Kit Skin)</b>\n🏴‍☠️ <b>Corsair (Title)</b>\n🗡️ <b>Ghost Cutlass (Lobby Gadget)</b>\n🗡️ <b>Ghosted Hannah (Emote)</b>",
        disabled = true,
        image = images.bundles.hannah_bundle_image
    }
}

local HOLIDAY_BUNDLE_2022 = BundleType.HOLIDAY_BUNDLE_2022
local t3 = {
    name = "Holiday Bundle 2022",
    price = 1499
}

t3.image = EmoteAssets[EmoteType.LUCKY_GIFT]
t3.gamepassId = Gamepass.HOLIDAY_BUNDLE_2022
t3.devProductId = DevProduct.HOLIDAY_BUNDLE_2022
t3.rewards = {}
t3.kitShopBundle = {
    name = "Holiday Bundle 2022",
    description = "🐟 Sheila kit (Limited)\n🧊 Winter Miner skin + Miner kit\n🎄 Christmas ElderTree skin + ElderTree kit\n🪢 Wrapped Up kill effect (Limited)\n🧊 Ice Block kill effect (Limited)\n🦤 Dodo bird mount lobby gadget (Limited)\n🏷️ “Iced Out” & “Bing Chilling 🥶🍧” lobby titles (Limited)",
    disabled = true,
    image = images.bundles.holiday_bundle_2022_kit_shop_bundle_image
}
t3.limitedTimeEndTime = 0
t3.disabled = true
t1[HOLIDAY_BUNDLE_2022] = t3
t1[BundleType.HOLIDAY_BUNDLE_2023] = {
    name = "Holiday Bundle 2023",
    price = 1499,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.elk_master_bundle_image,
    gamepassId = Gamepass.HOLIDAY_BUNDLE_2023,
    devProductId = DevProduct.HOLIDAY_BUNDLE_2023,
    rewards = {},
    kitShopBundle = {
        name = "Holiday Bundle 2023",
        description = "⛄ Sigrid kit (Limited)\n🔔 Krampus Ember skin + Ember kit + Lumen kit (Not Limited)\n❄️ Frost Queen Lyla skin + Lyla kit (Not Limited)\n💥 Antler Strike kill effect (Limited)\n🚂 Train win effect (Limited)\n🎠 Elk mount lobby gadget (Limited)\n🏷️ “Blizzard” & “🎁” lobby titles (Limited)",
        disabled = true,
        image = images.bundles.elk_master_bundle_image
    }
}
t1[BundleType.LUNAR_BUNDLE_2024] = {
    name = "Lunar Bundle 2024",
    price = 799,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.events.lunar.lunar_bundle_2024_image,
    gamepassId = Gamepass.LUNAR_BUNDLE_2024,
    devProductId = DevProduct.LUNAR_BUNDLE_2024_GIFT,
    rewards = {},
    kitShopBundle = {
        name = "Lunar Bundle 2024",
        description = "🗡️ Lian Kit (Not Limited)\n🐉 Lian Lunar Dragon Kit Skin (Not Limited)\n2 Titles (Limited)\n2 Emotes (Limited)\n",
        disabled = true,
        image = images.events.lunar.lunar_bundle_2024_image
    }
}
t1[BundleType.MARINA_BUNDLE] = {
    name = "Marina Kit Bundle",
    price = 999,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.marina_bundle_image,
    gamepassId = Gamepass.MARINA_BUNDLE,
    devProductId = DevProduct.MARINA_BUNDLE,
    rewards = {},
    kitShopBundle = {
        name = "Marina Kit Bundle",
        description = "💧 Marina Kit (Not Limited)\n🌈 Prismatic Marina Kit Skin (Limited)\n🏄 1 Jellyfish Mount Lobby Gadget (Limited)\n🐚 1 Title (Limited)\n🌊 2 Emotes (Limited)",
        disabled = true,
        image = images.bundles.marina_bundle_image
    }
}
t1[BundleType.HOLIDAY_BUNDLE_2024] = {
    name = "Holiday Bundle 2024",
    price = 1499,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.holiday_bundle_2024_image,
    gamepassId = Gamepass.HOLIDAY_BUNDLE_2024,
    devProductId = DevProduct.HOLIDAY_BUNDLE_2024,
    rewards = {},
    kitShopBundle = {
        name = "Holiday Bundle 2024 Bundle",
        description = "💧 Krystal Kit (Limited)\n🗡️ Festive Lumen (Not Limited)\n🎁 Jovial Wren (Not Limited)\n🛷 Flying Sleigh Lobby Gadget (Limited)\n🎄 Christmas Tree Sitting Area Lobby Gadget (Limited)\n❄️ Snow Globe Kill Effect (Limited)\n🍪 Gingerbread Kill Effect (Limited)\n🔥 Firewood Bed Break Effect (Limited)\n🏕️ Roasting Marshmallows Emote (Limited)\n⛸️ Ice Skating Emote (Limited)\n⛸️ Ice Skater Title (Limited)\n☀️ Lumen Kit\n🏪 Wren Kit\n",
        disabled = true,
        image = images.bundles.holiday_bundle_2024_image
    }
}
t1[BundleType.TRIXIE_BUNDLE] = {
    name = "Trixie Bundle",
    price = 999,
    limitedTimeEndTime = 0,
    disabled = true,
    image = images.bundles.trixie_bundle_image,
    gamepassId = Gamepass.TRIXIE_BUNDLE,
    devProductId = DevProduct.TRIXIE_BUNDLE,
    rewards = {},
    kitShopBundle = {
        name = "Trixie Bundle",
        description = "This bundle unlocks the following:\n💜 <b>Trixie (Kit)</b>\n🤡 <b>Harlequin Trixie (Kit Skin)</b>\n🏷️ <b>Trickster (Title)</b>\n🖼️ <b>Trixie Clown (Emote)</b>🖼️ <b>Trixie Peek (Emote)</b>",
        disabled = true,
        image = images.bundles.trixie_bundle_image
    }
}
t1[BundleType.NEW_PLAYER_BUNDLE] = {
    name = "New Player Starter Pack",
    price = 149,
    originalPrice = 1400,
    disabled = false,
    image = images.bundles.new_player_bundle_image,
    devProductId = DevProduct.NEW_PLAYER_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.AXOLOTL
        },
        {
            kit = BedwarsKit.BUILDER
        },
        {
            kit = BedwarsKit.ARCHER
        },
        {
            title = TitleType.SHARP
        },
        {
            consumable = {
                amount = 2,
                consumableType = ConsumableType.BATTLE_PASS_2X
            }
        },
        {
            consumable = {
                amount = 2,
                consumableType = ConsumableType.KIT_RENTAL_NORMAL
            }
        }
    }
}
t1[BundleType.ZARRAH_BUNDLE] = {
    name = "Zarrah Kit Bundle",
    price = 899,
    originalPrice = 1379,
    disabled = true,
    image = images.bundles.zarrah_bundle_image,
    devProductId = DevProduct.ZARRAH_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.GUN_BLADE
        },
        {
            kitSkin = BedwarsKitSkin.GUN_BLADE_SUMMER
        },
        {
            lobbyGadget = LobbyGadgetType.DIAMOND_GUN_BLADE
        },
        {
            emote = EmoteType.ZARRAH_SUMMER_RAD
        },
        {
            title = TitleType.GILDED
        }
    },
    kitShopBundle = {
        name = "Zarrah Kit Bundle",
        description = "This bundle unlocks the following:\n🔓 <b>Zarrah (Kit)</b>\n🔓 <b>Riptide Zarrah (Kit Skin)</b>\n🔓 <b>Gilded (Title)</b>\n🔓 <b>Zarrah Rad (Emote)</b>\n🔓 <b>Cutlass and Blunderbuss (Lobby Gadget)</b>",
        disabled = true,
        image = images.bundles.zarrah_bundle_image
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 138, 166)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 131, 254))
        })
    }
}
t1[BundleType.BED_SKINS_RELEASE] = {
    name = "Bed Skins Release Bundle",
    price = 249,
    limitedTimeEndTime = 1761343200,
    originalPrice = 549,
    disabled = true,
    image = images.locker.bed_skins.item_skin_racecar_bed_render,
    devProductId = DevProduct.BED_SKIN_RELEASE,
    rewards = {
        {
            bedSkin = ItemSkinType.RACECAR_BED
        },
        {
            bedSkin = ItemSkinType.BED_SKETCH
        },
        {
            title = TitleType.BED_EMOJI
        }
    }
}
t1[BundleType.HOLIDAY_BUNDLE_2025] = {
    name = "🎁 Holiday Bundle 2025",
    price = 1499,
    originalPrice = 4569,
    limitedTimeEndTime = 1767999600,
    disabled = true,
    image = images.bundles.ice_mage_bundle_image,
    devProductId = DevProduct.HOLIDAY_BUNDLE_2025,
    rewards = {
        {
            kit = BedwarsKit.ICE_MAGE
        },
        {
            kitSkin = BedwarsKitSkin.TALIYAH_PENGUIN_QUEEN
        },
        {
            kitSkin = BedwarsKitSkin.SNOW_OWL_ADETUNDE
        },
        {
            kit = BedwarsKit.TALIYAH
        },
        {
            kit = BedwarsKit.FROSTY_HAMMER
        },
        {
            bedCoins = 12000
        },
        {
            killEffect = KillEffectType.AURORA_BLAST
        },
        {
            winEffect = WinEffectType.SNOWBOARDER
        },
        {
            bedSkin = ItemSkinType.BED_PRESENT
        },
        {
            bedSkin = ItemSkinType.BED_SLEIGH
        },
        {
            lobbyGadget = LobbyGadgetType.ICE_MAGE_STAFF
        },
        {
            emote = EmoteType.SOPHIA_BRO
        },
        {
            emote = EmoteType.HAPPY_SOPHIA
        },
        {
            title = TitleType.AURORA
        },
        {
            title = TitleType.ICE_MAIDEN
        }
    },
    kitShopBundle = {
        name = "Holiday Bundle 2025",
        description = "❄️ Sophia Kit \n🔨 Snow Owl Adetunde \n☀️ Adetunde Kit\n🐧 Penguin Queen Taliyah \n🐣 Taliyah Kit\n🧊 Freezing Staff Lobby Gadget \n🏂 Snowboarder Win Effect \n🔮 Aurora Blast Kill Effect \n🛷 Sleigh Bed Skin \n🎄 Festive Bed Skin \n⛸️ 2 Image Emotes \n⛸️ 2 Titles \n🪙 12,000 Bed Coins \n",
        disabled = true,
        image = images.bundles.ice_mage_bundle_image
    },
    storeUI = {
        disableDisplay = true,
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 138, 166)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 131, 254))
        })
    }
}
t1[BundleType.DARK_HEART_SWORDS] = {
    name = "Dark Heart Skin Bundle",
    price = 999,
    limitedTimeEndTime = 1772233200,
    originalPrice = 1349,
    disabled = false,
    devProductId = DevProduct.DARK_HEART_SKINS,
    rewards = {
        {
            itemSkin = ItemSkinType.DARKVALENTINE_WOOD_SWORD
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_STONE_SWORD
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_IRON_SWORD
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_DIAMOND_SWORD
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_EMERALD_SWORD
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_WOOD_AXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_STONE_AXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_IRON_AXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_DIAMOND_AXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_WOOD_PICKAXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_STONE_PICKAXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_IRON_PICKAXE
        },
        {
            itemSkin = ItemSkinType.DARKVALENTINE_DIAMOND_PICKAXE
        }
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        disableDisplay = false,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 138, 166)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 131, 254))
        })
    }
}
t1[BundleType.CARDBOARD_SKINS] = {
    name = "Cardboard Skin Bundle",
    price = 999,
    originalPrice = 1648,
    disabled = true,
    image = images.bundles.cardboard_bundle_image,
    devProductId = DevProduct.CARDBOARD_SKINS,
    rewards = {
        {
            itemSkin = ItemSkinType.CARDBOARD_WOOD_SWORD
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_STONE_SWORD
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_IRON_SWORD
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_DIAMOND_SWORD
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_EMERALD_SWORD
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_WOOD_AXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_STONE_AXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_IRON_AXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_DIAMOND_AXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_WOOD_PICKAXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_STONE_PICKAXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_IRON_PICKAXE
        },
        {
            itemSkin = ItemSkinType.CARDBOARD_DIAMOND_PICKAXE
        },
        {
            bedSkin = ItemSkinType.BED_CARDBOARD
        }
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(99, 60, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(184, 137, 86))
        })
    }
}
t1[BundleType.SHORT_PIXEL_SKINS] = {
    name = "Short Pixel Skin Bundle",
    price = 999,
    disabled = true,
    image = images.bundles.pixel_bundle_image,
    devProductId = DevProduct.SHORT_PIXEL_SKINS,
    rewards = {
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_WOOD_SWORD
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_STONE_SWORD
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_IRON_SWORD
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_DIAMOND_SWORD
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_EMERALD_SWORD
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_WOOD_AXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_STONE_AXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_IRON_AXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_DIAMOND_AXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_WOOD_PICKAXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_STONE_PICKAXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_IRON_PICKAXE
        },
        {
            itemSkin = ItemSkinType.SHORT_PIXEL_DIAMOND_PICKAXE
        },
        {
            bedSkin = ItemSkinType.BED_PIXEL
        }
    },
    storeUI = {
        displayOrder = 0,
        rippleEffect = true
    }
}
t1[BundleType.WARRIOR_BUNDLE] = {
    name = "Warrior Bundle",
    price = 999,
    originalPrice = 1390,
    disabled = true,
    image = images.bundles.warrior_bundle_image,
    devProductId = DevProduct.WARRIOR_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.WARRIOR
        },
        {
            kitSkin = BedwarsKitSkin.ICE_VIKING_WARRIOR
        }
    },
    kitShopBundle = {
        name = "Warrior Bundle",
        description = "This bundle unlocks the following:\n🔓 <b>Warrior (Kit)</b>\n🔓 <b>Ice Viking Warrior (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.warrior_bundle_image
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(107, 163, 227))
        })
    }
}
t1[BundleType.BEEKEEPER_BUNDLE] = {
    name = "Beekeeper Beatrix Bundle",
    price = 999,
    originalPrice = 1390,
    disabled = true,
    image = images.bundles.beekeeper_bundle_image,
    devProductId = DevProduct.BEEKEEPER_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.BEEKEEPER
        },
        {
            kitSkin = BedwarsKitSkin.MEADOW_BEEKEEPER
        }
    },
    kitShopBundle = {
        name = "Beekeeper Beatrix Bundle",
        description = "This bundle unlocks the following:\n- <b>Beekeeper Beatrix (Kit)</b>\n- <b>Meadow Beekeeper Beatrix (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.beekeeper_bundle_image
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(84, 130, 94)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(245, 218, 118))
        })
    }
}
t1[BundleType.OIL_MAN_BUNDLE] = {
    name = "Jack Bundle",
    price = 999,
    originalPrice = 1390,
    disabled = true,
    image = images.bundles.oil_man_bundle_image,
    devProductId = DevProduct.OIL_MAN_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.OIL_MAN
        },
        {
            kitSkin = BedwarsKitSkin.OIL_MAN_VOID
        }
    },
    kitShopBundle = {
        name = "Jack Bundle",
        description = "This bundle unlocks the following:\n- <b>Jack (Kit)</b>\n- <b>Void Jack (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.oil_man_bundle_image
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 218, 118)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(125, 38, 173))
        })
    }
}
t1[BundleType.JADE_BUNDLE] = {
    name = "Jade Bundle",
    price = 999,
    originalPrice = 1398,
    disabled = true,
    image = images.bundles.jade_bundle,
    devProductId = DevProduct.JADE_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.JADE
        },
        {
            kitSkin = BedwarsKitSkin.JADE_FALLEN
        }
    },
    kitShopBundle = {
        name = "Jade Bundle",
        description = "This bundle unlocks the following:\n- <b>Jade (Kit)</b>\n- <b>Fallen Angel Jade (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.jade_bundle
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 146, 181))
        })
    }
}
t1[BundleType.BOUNTY_HUNTER_BUNDLE] = {
    name = "Bounty Hunter Bundle",
    price = 999,
    originalPrice = 1398,
    disabled = true,
    image = images.bundles.bounty_hunter_bundle,
    devProductId = DevProduct.BOUNTY_HUNTER_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.BOUNTY_HUNTER
        },
        {
            kitSkin = BedwarsKitSkin.WANDERER_BOUNTY_HUNTER
        }
    },
    kitShopBundle = {
        name = "Bounty Hunter Bundle",
        description = "This bundle unlocks the following:\n- <b>Bounty Hunter (Kit)</b>\n- <b>Wanderer (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.bounty_hunter_bundle
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 241, 207))
        })
    }
}
t1[BundleType.RAVEN_BUNDLE] = {
    name = "Raven Bundle",
    price = 999,
    originalPrice = 1398,
    disabled = true,
    image = images.bundles.raven_bundle,
    devProductId = DevProduct.RAVEN_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.RAVEN
        },
        {
            kitSkin = BedwarsKitSkin.RECON_RAVEN
        }
    },
    kitShopBundle = {
        name = "Raven Bundle",
        description = "This bundle unlocks the following:\n- <b>Raven (Kit)</b>\n- <b>Recon Raven (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.raven_bundle
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 30)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(64, 227, 56))
        })
    }
}
t1[BundleType.TRAPPER_BUNDLE] = {
    name = "Trapper Bundle",
    price = 999,
    originalPrice = 1398,
    disabled = true,
    image = images.bundles.trapper_bundle,
    devProductId = DevProduct.TRAPPER_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.TRAPPER
        },
        {
            kitSkin = BedwarsKitSkin.TRAPPER_PEARLESCENT
        }
    },
    kitShopBundle = {
        name = "Trapper Bundle",
        description = "This bundle unlocks the following:\n- <b>Trapper (Kit)</b>\n- <b>Pearlescent Trapper (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.trapper_bundle
    },
    storeUI = {
        displayOrder = 1,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 42, 52)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(233, 176, 225))
        })
    }
}
t1[BundleType.FISHERMAN_BUNDLE] = {
    name = "Fisherman Bundle",
    price = 999,
    originalPrice = 1398,
    disabled = true,
    image = images.bundles.fisherman_bundle,
    devProductId = DevProduct.FISHERMAN_BUNDLE,
    rewards = {
        {
            kit = BedwarsKit.FISHERMAN
        },
        {
            kitSkin = BedwarsKitSkin.FISHERMAN_SPIRIT
        }
    },
    kitShopBundle = {
        name = "Fisherman Bundle",
        description = "This bundle unlocks the following:\n- <b>Fisherman (Kit)</b>\n- <b>Spirit Fisherman (Kit Skin)</b>",
        disabled = true,
        image = images.bundles.fisherman_bundle
    },
    storeUI = {
        displayOrder = 2,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 25, 56)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 132, 250))
        })
    }
}
t1[BundleType.WINTER_BUNDLE_2026] = {
    name = "Winter Bundle",
    price = 1499,
    limitedTimeEndTime = 1798790340,
    disabled = false,
    image = images.bundles.winter_bundle_image,
    devProductId = DevProduct.WINTER_BUNDLE_2026,
    rewards = {
        {
            kit = BedwarsKit.FROSTY
        },
        {
            kit = BedwarsKit.SANTA
        },
        {
            kit = BedwarsKit.YETI
        },
        {
            kit = BedwarsKit.GINGERBREAD_MAN
        },
        {
            itemSkin = ItemSkinType.SNOWFLAKE_WOOD_SWORD
        },
        {
            itemSkin = ItemSkinType.SNOWFLAKE_STONE_SWORD
        },
        {
            itemSkin = ItemSkinType.SNOWFLAKE_IRON_SWORD
        },
        {
            itemSkin = ItemSkinType.SNOWFLAKE_DIAMOND_SWORD
        },
        {
            itemSkin = ItemSkinType.SNOWFLAKE_EMERALD_SWORD
        },
        {
            itemSkin = ItemSkinType.CANDLE_WOOD_AXE
        },
        {
            itemSkin = ItemSkinType.CANDLE_STONE_AXE
        },
        {
            itemSkin = ItemSkinType.CANDLE_IRON_AXE
        },
        {
            itemSkin = ItemSkinType.CANDLE_DIAMOND_AXE
        },
        {
            itemSkin = ItemSkinType.REINDEER_WOOD_PICKAXE
        },
        {
            itemSkin = ItemSkinType.REINDEER_STONE_PICKAXE
        },
        {
            itemSkin = ItemSkinType.REINDEER_IRON_PICKAXE
        },
        {
            itemSkin = ItemSkinType.REINDEER_DIAMOND_PICKAXE
        },
        {
            bedSkin = ItemSkinType.BED_CHOCOLATE
        }
    },
    kitShopBundle = {
        name = "Winter Bundle",
        description = "Unlock <b>Frosty, Santa, Yeti, and Gingerbread Man</b> plus 14 winter skins!\n- <b>5 Snowflake Sword Skins</b>\n- <b>4 Candle Axe Skins</b>\n- <b>4 Reindeer Pickaxe Skins</b>\n- <b>Chocolate Bed</b>",
        image = images.bundles.winter_bundle_image
    },
    storeUI = {
        displayOrder = -4,
        rippleEffect = true,
        backgroundGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(23, 65, 133)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 174, 212))
        })
    }
}

return {
    isBundleAvailable = isBundleAvailable,
    BundleMeta = t1
}
