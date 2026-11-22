-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, ColorUtil, PressMode = out.AbilityState, out.ColorUtil, out.PressMode
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file")
local BalanceFile, DinoTamerBalance = v1.BalanceFile, v1.DinoTamerBalance
local BlackMarketeerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "black-marketeer-balance").BlackMarketeerBalance
local CatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local FrostyHammerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local JadeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "jade-balance").JadeBalance
local JuggernautUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v2.SorcererBalance, v2.SorcererTier
local VoidRegentBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-regent-balance").VoidRegentBalance
local WerewolfTailBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "werewolf-tail-balance").WerewolfTailBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local AgniKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "agni", "agni-util").AgniKitUtil
local BeastKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "beast", "beast-util").BeastKit
local BlockKickerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-balance").BlockKickerKitBalance
local CardConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util").CardConstants
local DragonSlayerConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "dragon-slayer", "dragon-slayer-constants").DragonSlayerConstants
local SEND_BIRD_COOLDOWN = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "falconer", "falcon-constants").SEND_BIRD_COOLDOWN
local GlacialSkaterBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "glacial-skater-balance").GlacialSkaterBalance
local NazarKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nazar", "nazar-kit-balance").NazarKitBalance
local QueenBeeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "queen-bee", "queen-bee-util").QueenBeeUtil
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CactusBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cactus-balance").CactusBalance
local GunBladeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gun-blade-balance").GunBladeBalance
local AirbenderKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "airbender", "airbender-kit-balance").AirbenderKitBalance
local BerserkerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "berserker", "berserker-kit-balance").BerserkerKitBalance
local MelodyKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "melody", "melody-kit-balance").MelodyKitBalance
local RavenKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "raven", "raven-balance").RavenKitBalance
local SkeletonKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "skeleton", "skeleton-kit-balance").SkeletonKitBalance
local SpiritCatcherBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance").SpiritCatcherBalance
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local GatherBotBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "steam-engineer", "gather-bot-constants").GatherBotBalance
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants")
local TrapperBalance, TrapperTrapMeta = v3.TrapperBalance, v3.TrapperTrapMeta
local VoidHunterKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-hunter", "void-hunter-kit-balance").VoidHunterKitBalance
local VoidWalkerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-walker", "void-walker-kit-balance").VoidWalkerKitBalance
local VulcanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "vulcan", "vulcan-util").VulcanUtil
local BlockHuntConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-config").BlockHuntConfig
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-currency-categories")
local getHiderCurrency, HiderScoreType = v4.getHiderCurrency, v4.HiderScoreType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local FireworkBackpackBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "firework-backpack", "firework-backpack-balance").FireworkBackpackBalance
local OasisBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "oasis", "oasis-constants").OasisBalance
local ElkConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-constants", "elk-constants").ElkConstants
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WormholeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "wormhole", "wormhole-util").WormholeUtil
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local t1 = {
    [AbilityId.SPIRIT_CATCHER_RECALL] = {
        actionBarName = "Recall Spirits",
        actionBarDescription = "Return your unused spirits within " .. tostring(SpiritCatcherBalance.RecallRange / BLOCK_SIZE) .. " blocks to the jar.",
        cooldown = {
            id = "spirit_catcher_recall",
            duration = SpiritCatcherBalance.RecallCooldown
        },
        blockingStatusEffects = { StatusEffectType.SILENCE },
        triggerConfig = {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = images.kits.spirit_catcher.spirit_image
            }
        }
    },
    [AbilityId.TRAPPER_SWITCH] = {
        actionBarName = "Switch Trap",
        cooldown = {
            id = "trapper_switch",
            duration = TrapperBalance.SwitchCooldown
        },
        triggerConfig = {
            abilityType = "KitSecondary",
            abilityButton = {
                icon = BedwarsImageId.SWAP_MOBILE
            }
        }
    },
    [AbilityId.TRAPPER_THROW] = {
        actionBarName = "Throw Trap",
        actionBarDescription = "Hold to aim, then release to throw a trap.",
        cooldown = {
            id = "trapper_throw",
            duration = TrapperBalance.ThrowCooldown
        },
        blockingStatusEffects = { StatusEffectType.SILENCE },
        triggerConfig = {
            abilityType = "KitPrimary",
            abilityButton = {
                icon = TrapperTrapMeta[ItemType.SNAP_TRAP].image,
                mobilePressMode = PressMode.FREE_MOVING_HOLD
            },
            inputStateToActivateAbilityOverride = Enum.UserInputState.End
        }
    },
    [AbilityId.TRAPPER_DETONATE] = {
        actionBarName = "Detonate Traps",
        actionBarDescription = "Detonate all your armed explosive traps.",
        cooldown = {
            id = "trapper_detonate",
            duration = TrapperBalance.DetonateCooldown
        },
        blockingStatusEffects = { StatusEffectType.SILENCE },
        triggerConfig = {
            abilityType = "KitTertiary",
            abilityButton = {
                icon = TrapperTrapMeta[ItemType.EXPLOSIVE_TRAP].image
            }
        }
    },
    [AbilityId.TRAPPER_ITEM_DETONATE] = {
        actionBarName = "Detonate Traps",
        actionBarDescription = "Detonate all your armed explosive traps.",
        cooldown = {
            id = "trapper_detonate",
            duration = TrapperBalance.DetonateCooldown
        },
        blockingStatusEffects = { StatusEffectType.SILENCE },
        triggerConfig = {
            abilityType = "KitTertiary",
            abilityButton = {
                icon = TrapperTrapMeta[ItemType.EXPLOSIVE_TRAP].image
            }
        }
    },
    [AbilityId.RECALL] = {
        actionBarName = "Go to base",
        cooldown = {
            id = CooldownId.WORMHOLE,
            duration = WormholeUtil.WORMHOLE_COOLDOWN
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.SUPER_JUMP] = {
        actionBarName = "Super Jump",
        cooldown = {
            duration = 3,
            id = CooldownId.SUPER_JUMP
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.TRUMPET_PLAY] = {
        actionBarName = "Trumpet Play",
        cooldown = {
            duration = 1,
            id = CooldownId.TRUMPET
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.PARTY_POPPER] = {
        actionBarName = "Party Popper",
        cooldown = {
            duration = 1,
            id = CooldownId.PARTY_POPPER
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.GLITCH_TRUMPET_PLAY] = {
        actionBarName = "Trumpet Play",
        cooldown = {
            duration = 1,
            id = CooldownId.GLITCH_TRUMPET
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.OASIS_HEAL_PROJECTILE] = {
        actionBarName = "Oasis Heal Projectile",
        cooldown = {
            id = CooldownId.OASIS_PROJECTILE,
            duration = OasisBalance.ProjectileCooldown
        },
        blockingStatusEffects = {}
    },
    [AbilityId.OASIS_BUFF_PROJECTILE] = {
        actionBarName = "Oasis Buff Projectile",
        cooldown = {
            id = CooldownId.OASIS_PROJECTILE,
            duration = OasisBalance.ProjectileCooldown
        },
        blockingStatusEffects = {}
    },
    [AbilityId.OASIS_SWAP_STAFF] = {
        actionBarName = "Oasis Swap Staff",
        cooldown = {
            duration = 1,
            id = CooldownId.NYOKA_SWAP
        }
    },
    [AbilityId.OASIS_HEAL_VEIL] = {
        actionBarName = "Oasis Heal Veil",
        cooldown = {
            duration = 20,
            id = CooldownId.OASIS_HEAL_VEIL
        },
        blockingStatusEffects = {}
    },
    [AbilityId.SELF_DAMAGE] = {
        actionBarName = "Self Damage",
        usableProgress = {
            progressNeededPerUse = 3
        }
    },
    [AbilityId.MIDNIGHT] = {
        actionBarName = "Midnight",
        usableProgress = {
            progressNeededPerUse = 120,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.hexColor(13558527)),
                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(12904703))
            })
        },
        blockingStatusEffects = { StatusEffectType.SILENCE }
    },
    [AbilityId.DASH] = {
        actionBarName = "Dash",
        usableProgress = {
            progressNeededPerUse = 2,
            stacks = 4,
            initialProgress = 8,
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.hexColor(13558527)),
                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(12904703))
            })
        },
        blockingStatusEffects = {
            StatusEffectType.GROUNDED,
            StatusEffectType.FROSTED,
            StatusEffectType.SILENCE
        }
    },
    [AbilityId.VOID_AXE_JUMP] = {
        actionBarName = "Void Slam",
        cooldown = {
            id = CooldownId.VOID_AXE,
            duration = VoidRegentBalance.AXE_COOLDOWN
        },
        blockingStatusEffects = {
            StatusEffectType.GROUNDED,
            StatusEffectType.FROSTED,
            StatusEffectType.SILENCE
        }
    },
    [AbilityId.JADE_HAMMER_JUMP] = {
        actionBarName = "Hammer Leap",
        cooldown = {
            id = CooldownId.JADE_HAMMER,
            duration = JadeBalance.HAMMER_COOLDOWN
        },
        blockingStatusEffects = {
            StatusEffectType.GROUNDED,
            StatusEffectType.FROSTED,
            StatusEffectType.SILENCE
        }
    }
}
local DINO_CHARGE = AbilityId.DINO_CHARGE
local t3 = {
    actionBarName = "Charge Attack",
    cooldown = {
        id = CooldownId.DINO_ATTACK,
        duration = if RunService:IsStudio() then 5 else DinoTamerBalance.DINO_CHARGE_COOLDOWN
    }
}
local image = getItemMeta(ItemType.DINO_DEPLOY).image

if image == nil then
    image = ""
end

local t5 = {
    abilityButton = {
        icon = image
    }
}

t5.abilityType = "KitPrimary"
t3.triggerConfig = t5
t3.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
t1[DINO_CHARGE] = t3
t1[AbilityId.VOID_TURRET_FIRE] = {
    actionBarName = "Void Laser",
    cooldown = {
        duration = 2.4,
        id = CooldownId.VOID_LASER
    }
}
t1[AbilityId.VULCAN_ARTILLERY_MARK] = {
    actionBarName = "Artillery Mark",
    actionBarDescription = "Mark an enemy causing up to 3 nearby turrets to fire at them. Will not have an effect if there are no turrets nearby.",
    cooldown = {
        id = CooldownId.VULCAN_ARTILLERY_MARK,
        duration = VulcanUtil.ARTILLERY_MARK_COOLDOWN
    },
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.TURRET_CROSSHAIR
        }
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}

local VULCAN_TABLET_TURRET_CONTROL = AbilityId.VULCAN_TABLET_TURRET_CONTROL
local t7 = {
    actionBarName = "Turret Link",
    cooldown = {
        duration = 1,
        id = CooldownId.VULCAN_TABLET_TURRET_CONTROL
    }
}
local image2 = getItemMeta(ItemType.TABLET).image

if image2 == nil then
    image2 = ""
end

local t8 = {
    abilityButton = {
        icon = image2
    }
}

t8.abilityType = "ItemSecondary"
t7.triggerConfig = t8
t7.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
t1[VULCAN_TABLET_TURRET_CONTROL] = t7
t1[AbilityId.ROCKET_BELT] = {
    actionBarName = "Rocket Belt",
    cooldown = {
        duration = 15,
        id = CooldownId.ROCKET_BELT
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.HEALING_BACKPACK] = {
    actionBarName = "First Aid",
    cooldown = {
        duration = 20,
        id = CooldownId.HEALING_BELT
    }
}
t1[AbilityId.PUMPKIN_BACKPACK] = {
    actionBarName = "Trigger",
    cooldown = {
        duration = 20,
        id = CooldownId.HEALING_BELT
    }
}
t1[AbilityId.DETONATE_BOMB] = {
    actionBarName = "Detonate",
    cooldown = {
        duration = 1,
        id = CooldownId.DETONATE_BOMB
    }
}
t1[AbilityId.PIRATE_TELESCOPE] = {
    actionBarName = "Telescope",
    cooldown = {
        duration = 20,
        id = CooldownId.PIRATE_TELESCOPE
    }
}
t1[AbilityId.END_DRAGON] = {
    actionBarName = "Exit Dragon Form",
    cooldown = {
        duration = 5,
        id = CooldownId.DRAGON_BREATH
    }
}
t1[AbilityId.PALADIN_ABILITY] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 1,
        id = CooldownId.PALADIN_ABILITY
    }
}
t1[AbilityId.TREASURE_BACKPACK] = {
    actionBarName = "Open Shop",
    cooldown = {
        duration = 0,
        id = CooldownId.BACKPACK
    }
}
t1[AbilityId.THRUSTER_BACKPACK] = {
    actionBarName = "Open Shop",
    cooldown = {
        duration = 10,
        id = CooldownId.THRUSTER
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.SPIRIT_ASSASSIN_TELEPORT] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 10,
        id = CooldownId.NO_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.TELEPEARL] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 10,
        id = CooldownId.NO_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.JUGGERNAUT_ULTIMATE] = {
    actionBarName = "Ult",
    cooldown = {
        id = CooldownId.JUGGERNAUT_ULT,
        duration = JuggernautUtil.ULT_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
t1[AbilityId.JUGGERNAUT_SPIN] = {
    actionBarName = "SPIN",
    cooldown = {
        id = CooldownId.JUGGERNAUT_SPIN,
        duration = JuggernautUtil.SPIN_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
t1[AbilityId.JUGGERNAUT_DASH] = {
    actionBarName = "DASH",
    cooldown = {
        id = CooldownId.JUGGERNAUT_DASH,
        duration = JuggernautUtil.DASH_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
t1[AbilityId.FROST_SHIELD] = {
    actionBarName = "Permafrost Shield",
    cooldown = {
        id = CooldownId.FROST_SHIELD,
        duration = FrostyHammerBalance.SHIELD_COOLDOWN,
        config = {
            playSounds = true
        }
    },
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.FROST_SHIELD,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(66, 232, 255)
            }
        }
    }
}
t1[AbilityId.FROST_HAMMER_SLAM] = {
    actionBarName = "Arctic Slam",
    cooldown = {
        id = CooldownId.FROST_SLAM,
        duration = FrostyHammerBalance.SLAM_COOLDOWN
    },
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.FROST_HAMMER_SLAM,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(66, 232, 255)
            }
        }
    }
}
t1[AbilityId.NOXIOUS_SLEDGEHAMMER_SLAM] = {
    actionBarName = "Crush",
    clientPredictUseAbility = true,
    usableProgress = {
        progressNeededPerUse = 2,
        stacks = 3,
        initialProgress = 6,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.hexColor(9371415)),
            ColorSequenceKeypoint.new(1, ColorUtil.hexColor(7274240))
        })
    }
}
t1[AbilityId.USE_CONFETTI_CANNON] = {
    actionBarName = "Confetti Cannon",
    cooldown = {
        duration = 20,
        id = CooldownId.NO_COOLDOWN
    }
}
t1[AbilityId.HATTER_TELEPORT] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 3,
        id = CooldownId.HATTER_TELEPORT
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.ui.abilities.trigger_config_ability_button_icon_2,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(235, 95, 180)
            }
        }
    }
}
t1[AbilityId.HATTER_PEEK] = {
    actionBarName = "Peek",
    cooldown = {
        duration = 1,
        id = CooldownId.NO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.ui.abilities.trigger_config_ability_button_icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(235, 95, 180)
            }
        }
    }
}
t1[AbilityId.HATTER_TARGET_ALERT] = {
    actionBarName = "Alert Hatter",
    cooldown = {
        duration = 5,
        id = CooldownId.NO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = images.ui.abilities.trigger_config_ability_button_icon_3,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(235, 95, 180)
            }
        }
    }
}
t1[AbilityId.HOVERBOARD_LONG_JUMP] = {
    actionBarName = "A Trick!",
    cooldown = {
        duration = 3,
        id = CooldownId.HOVERBOARD_LONG_JUMP
    }
}
t1[AbilityId.SUMMON_OWL] = {
    actionBarName = "Summon Owl",
    cooldown = {
        duration = 3,
        id = CooldownId.SUMMON_OWL
    }
}
t1[AbilityId.DEACTIVE_OWL] = {
    actionBarName = "Deactive Owl",
    cooldown = {
        duration = 3,
        id = CooldownId.SUMMON_OWL
    }
}
t1[AbilityId.OWL_LIFT] = {
    actionBarName = "Owl Lift",
    cooldown = {
        id = CooldownId.OWL_LIFT,
        duration = OwlBalance.OWL_LIFT_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.OWL_WINGS
        }
    }
}
t1[AbilityId.OWL_HEAL] = {
    actionBarName = "Heal + Speed",
    cooldown = {
        id = CooldownId.OWL_HEAL,
        duration = OwlBalance.OWL_HEAL_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.OWL_HEAL
        }
    }
}
t1[AbilityId.BLOOD_ASSASSIN_MENU] = {
    actionBarName = "Contracts",
    clientPredictUseAbility = true
}
t1[AbilityId.RAINBOW_AXE] = {
    actionBarName = "Activate",
    cooldown = {
        id = CooldownId.RAINBOW_AXE,
        duration = BalanceFile.RAINBOW_AXE_ABILITY_COOLDOWN,
        config = {
            cooldownBar = {
                color = Color3.fromRGB(247, 133, 212)
            }
        }
    }
}
t1[AbilityId.MURDERER_DAGGER_KILL] = {
    actionBarName = "Kill",
    cooldown = {
        duration = 0.5,
        id = CooldownId.MURDERER_KILL
    }
}
t1[AbilityId.QUEEN_BEE_GLIDE] = {
    actionBarName = "Glide",
    cooldown = {
        id = CooldownId.QUEEN_BEE_GLIDE,
        duration = QueenBeeUtil.GLIDE_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.ACTIVE_SHIELDER_INDICATOR] = {
    actionBarName = "Leap",
    cooldown = {
        duration = 1,
        id = CooldownId.ACTIVE_SHIELDER_INDICATOR
    }
}
t1[AbilityId.DEACTIVE_SHIELDER_INDICATOR] = {
    actionBarName = "Leap",
    cooldown = {
        duration = 1,
        id = CooldownId.ACTIVE_SHIELDER_INDICATOR
    }
}
t1[AbilityId.SHIELDER_ULT] = {
    actionBarName = "Leap",
    cooldown = {
        duration = 1,
        id = CooldownId.ACTIVE_SHIELDER_INDICATOR
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.WIZARD_MANA] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 2,
        stacks = 4,
        initialProgress = 8,
        gradientRotation = 0,
        stacksBarDividerTransparency = 0.4,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 205, 205)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 161, 247))
        }),
        stacksBarDividerColor = ColorUtil.WHITE
    }
}
t1[AbilityId.WIZARD_MANA_2] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 2,
        stacks = 5,
        initialProgress = 10,
        gradientRotation = 0,
        stacksBarDividerTransparency = 0.4,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 205, 205)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 161, 247))
        }),
        stacksBarDividerColor = ColorUtil.WHITE
    }
}
t1[AbilityId.WIZARD_MANA_3] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 2,
        stacks = 6,
        initialProgress = 12,
        gradientRotation = 0,
        stacksBarDividerTransparency = 0.4,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 205, 205)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 161, 247))
        }),
        stacksBarDividerColor = ColorUtil.WHITE
    }
}
t1[AbilityId.LIGHTNING_STRIKE] = {
    actionBarName = "Lightning Strike",
    cooldown = {
        duration = 0.8,
        id = CooldownId.LIGHTNING_STRIKE
    }
}
t1[AbilityId.CLOUD_LIGHTNING_STRIKE] = {
    actionBarName = "Lightning Strike",
    cooldown = {
        duration = 2,
        id = CooldownId.CLOUD_LIGHTNING_STRIKE
    }
}
t1[AbilityId.SHOCKWAVE] = {
    actionBarName = "Shockwave",
    cooldown = {
        duration = 15,
        id = CooldownId.SHOCKWAVE
    }
}
t1[AbilityId.LIGHTNING_STORM] = {
    actionBarName = "Lightning Storm",
    cooldown = {
        duration = 30,
        id = CooldownId.LIGHTNING_STORM
    }
}
t1[AbilityId.ELECTRIC_DASH] = {
    actionBarName = "Electric Dash",
    clientPredictUseAbility = true,
    actionBarDescription = "Dash through enemies to deal electric damage. Hold up to two dash charges, which recharge every " .. tostring(BalanceFile.ELEKTRA.ELECTRIC_DASH_SECONDS_PER_CHARGE) .. " seconds. Killing an enemy with your dash restores all charges.",
    usableProgress = {
        displayProgressOnButton = true,
        progressNeededPerUse = 1,
        stacks = 2,
        initialProgress = 0
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.ELECTRIC_DASH_ICON
        }
    }
}
t1[AbilityId.CARD_THROW] = {
    actionBarName = "Card Throw",
    cooldown = {
        id = CooldownId.CARD_THROW,
        duration = CardConstants.BASE_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CARD_THROW,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(70, 53, 26)
            }
        }
    }
}
t1[AbilityId.CARD_UPGRADES] = {
    actionBarName = "See Current Upgrades",
    triggerConfig = {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = BedwarsImageId.CARD_UPGRADE,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(70, 53, 26)
            }
        }
    }
}
t1[AbilityId.IMPULSE_GUN] = {
    actionBarName = "Impulse Gun",
    cooldown = {
        duration = 3,
        id = CooldownId.IMPULSE_GUN
    }
}
t1[AbilityId.HOT_AIR_BALLOON_TNT] = {
    actionBarName = "Drop TNT",
    cooldown = {
        duration = 3,
        id = CooldownId.HOT_AIR_BALLOON_TNT
    }
}
t1[AbilityId.DAGGER_DASH] = {
    actionBarName = "Dash",
    cooldown = {
        duration = 1,
        id = CooldownId.NO_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.SCYTHE_DASH_AND_SPIN] = {
    actionBarName = "Reap",
    cooldown = {
        duration = 1,
        id = CooldownId.NO_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.SPIRIT_BRIDGE] = {
    actionBarName = "Spirit Bridge",
    cooldown = {
        duration = 60,
        id = CooldownId.SPIRIT_BRIDGE
    }
}
t1[AbilityId.WORLD_EDIT_RADIAL_WHEEL] = {
    actionBarName = "World Edit",
    clientPredictUseAbility = true
}
t1[AbilityId.CONDIMENT_GUN_CYCLE] = {
    actionBarName = "Switch Condiment"
}
t1[AbilityId.BLOCK_PICKER] = {
    actionBarName = "Get current highlighted block.",
    cooldown = {
        duration = 0.25,
        id = CooldownId.NO_COOLDOWN
    }
}
t1[AbilityId.VOID_KNIGHT_CONSUME_IRON] = {
    actionBarName = "Consume Iron",
    actionBarDescription = "Consume iron to feed the Void Corruption within you and grow stronger.",
    cooldown = {
        duration = 0.2,
        id = CooldownId.VOID_KNIGHT_CONSUME_IRON
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_KNIGHT_CONSUME_IRON,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(200, 50, 200),
                [AbilityState.DISABLED] = Color3.fromRGB(200, 200, 200)
            }
        }
    }
}
t1[AbilityId.VOID_KNIGHT_CONSUME_EMERALD] = {
    actionBarName = "Consume Emeralds",
    actionBarDescription = "Consume emeralds to feed the Void Corruption within you and grow stronger.",
    cooldown = {
        duration = 0.2,
        id = CooldownId.VOID_KNIGHT_CONSUME_IRON
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_KNIGHT_CONSUME_EMERALD,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(200, 50, 200),
                [AbilityState.DISABLED] = Color3.fromRGB(200, 200, 200)
            }
        }
    }
}
t1[AbilityId.VOID_KNIGHT_ASCEND] = {
    actionBarName = "Void Ascension",
    actionBarDescription = "Allow the Void to grant you its full power and temporarily ascend to a higher form.",
    cooldown = {
        duration = 60,
        id = CooldownId.VOID_KNIGHT_ASCENDANCY
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_KNIGHT_TIER_5,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(200, 50, 200),
                [AbilityState.DISABLED] = Color3.fromRGB(200, 200, 200)
            }
        }
    }
}
t1[AbilityId.MIMIC_BLOCK] = {
    actionBarName = "Block Morph",
    actionBarDescription = "Morph into selected block.",
    cooldown = {
        duration = 1,
        id = CooldownId.NO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.MIMIC_BLOCK
        }
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.MIMIC_BLOCK_HIDDEN] = {
    actionBarName = "Block Morph",
    actionBarDescription = "Morph into selected block.",
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 120,
        initialProgress = 120,
        stacksBarDividerTransparency = 1,
        gradientRotation = 0,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0.5, 0.5)),
            ColorSequenceKeypoint.new(1, Color3.new(0.18, 0.77, 0.28))
        })
    },
    triggerConfig = {
        abilityType = "KitSecondary"
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.MIMIC_BLOCK_PICKPOCKET] = {
    actionBarName = "Pickpocket",
    cooldown = {
        duration = 0.5,
        id = CooldownId.MIMIC_BLOCK_PICKPOCKET
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.WEREWOLF_HOWL] = {
    actionBarName = "Howl",
    cooldown = {
        id = CooldownId.WEREWOLF_HOWL,
        duration = WerewolfTailBalance.HOWL_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.BH_HIDER_DISGUISE_BLOCK] = {
    actionBarName = "Morph into the selected block!",
    cooldown = {
        duration = 3,
        id = CooldownId.BH_HIDER_DISGUISE_BLOCK
    }
}
t1[AbilityId.BH_HIDER_TAUNT_SOUND] = {
    actionBarName = "Play a sound to taunt nearby hunters!",
    actionBarDescription = "+" .. tostring(getHiderCurrency(HiderScoreType.TauntSound)) .. " Coins",
    cooldown = {
        duration = 10,
        id = CooldownId.BH_HIDER_TAUNT_SOUND
    }
}
t1[AbilityId.BH_HIDER_TAUNT_FIREWORK] = {
    actionBarName = "Send up a firework to taunt nearby hunters!",
    actionBarDescription = "+" .. tostring(getHiderCurrency(HiderScoreType.TauntFirework)) .. " Coins",
    cooldown = {
        duration = 20,
        id = CooldownId.BH_HIDER_TAUNT_FIREWORK
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.BH_HIDER_INVISIBLITY] = {
    actionBarName = "Turn invisible for " .. tostring(BlockHuntConfig.HIDER_INVISIBLITY_DURATION) .. " second" .. (BlockHuntConfig.HIDER_INVISIBLITY_DURATION > 1 and "s" or "") .. ".",
    cooldown = {
        duration = 120,
        id = CooldownId.BH_HIDER_INVISIBLITY
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.WARLOCK_LINK] = {
    actionBarName = "Link target",
    cooldown = {
        duration = 0.5,
        id = CooldownId.WARLOCK
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.CAT_POUNCE] = {
    actionBarName = "Pounce",
    actionBarDescription = "Pounce using " .. tostring(CatBalance.POUNCE_STAMINA_COST) .. " stamina. Wall climbing shares this stamina.",
    cooldown = {
        id = CooldownId.CAT_POUNCE,
        duration = CatBalance.POUNCE_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CAT_POUNCE
        }
    }
}
t1[AbilityId.SORCERER_EXPLOSION_TIER_1] = {
    actionBarName = "Charge Explosive Comet (Lv1)",
    actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).numTotalCrystalsReq) .. " crystals",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).abilityIcon
        }
    }
}
t1[AbilityId.SORCERER_EXPLOSION_TIER_2] = {
    actionBarName = "Charge Explosive Comet (Lv2)",
    actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).numTotalCrystalsReq) .. " crystals",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    }
}
t1[AbilityId.SORCERER_EXPLOSION_TIER_3] = {
    actionBarName = "Charge Explosive Comet (Lv3)",
    actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).numTotalCrystalsReq) .. " crystals",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    }
}
t1[AbilityId.SORCERER_EXPLOSION_TIER_4] = {
    actionBarName = "Charge Explosive Comet (Lv4)",
    actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).numTotalCrystalsReq) .. " crystals",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    }
}
t1[AbilityId.SORCERER_EXPLOSION_TIER_5] = {
    actionBarName = "Charge Explosive Comet (Lv5)",
    actionBarDescription = "Collect alchemy crystals to use this ability",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    }
}
t1[AbilityId.SORCERER_PROJECTILE_FIRE] = {
    actionBarName = "Fire",
    actionBarDescription = "Shoot a magic blast that explodes on impact.",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_FIRE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SORCERER_FIRE_ABILITY
        }
    }
}
t1[AbilityId.SORCERER_PROJECTILE_CANCEL] = {
    actionBarName = "Cancel",
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.ui.abilities.ability_cancel_icon
        }
    }
}
t1[AbilityId.SORCERER_EXPLOSION_HALLOWEEN] = {
    actionBarName = "Charge Explosive Comet",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 10,
        id = CooldownId.SORCERER_EXPLOSION_HALLOWEEN
    }
}
t1[AbilityId.STEAM_ENGINEER_OVERCLOCK] = {
    actionBarName = "Overclock",
    cooldown = {
        id = CooldownId.STEAM_ENGINEER_OVERCLOCK,
        duration = GatherBotBalance.GATHER_BOT_OVERCLOCK_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.STEAM_ENGINEER_OVERCLOCK_ICON
        }
    }
}
t1[AbilityId.SLIME_CYCLE] = {
    actionBarName = "Cycle Slime",
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.SLIME_DIRECT] = {
    actionBarName = "Direct/Recall Slime",
    cooldown = {
        duration = 1,
        id = CooldownId.SLIME_DIRECT
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.BLOCK_STOMP] = {
    actionBarName = "Block Stomp",
    cooldown = {
        id = CooldownId.BLOCK_STOMP,
        duration = BlockKickerKitBalance.STOMP_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.BLOCK_STOMP
        }
    }
}
t1[AbilityId.BLOCK_KICK] = {
    actionBarName = "Block Kick",
    cooldown = {
        id = CooldownId.BLOCK_KICK,
        duration = BlockKickerKitBalance.KICK_BLOCK_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.BLOCK_KICK
        }
    }
}
t1[AbilityId.SNOWBALL_LAUNCHER_CYCLE] = {
    actionBarName = "Switch Launcher Mode"
}
t1[AbilityId.DEFENDER_SCANNER_CYCLE] = {
    actionBarName = "Switch Scanner Mode"
}
t1[AbilityId.TRAIN_WHISTLE] = {
    actionBarName = "Whistle",
    cooldown = {
        duration = 2,
        id = CooldownId.TRAIN_WHISTLE
    }
}
t1[AbilityId.ELK_SUMMON] = {
    actionBarName = "Summon Elk",
    cooldown = {
        duration = 15,
        id = CooldownId.ELK_SUMMON_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.ELK_SUMMON
        }
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.SILENCE
    }
}
t1[AbilityId.ELK_MOUNTED] = {
    actionBarName = "Mounted Elk",
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 3,
        initialProgress = 0.75,
        stacksBarDividerTransparency = 0.2,
        gradientRotation = 0,
        stacksBarDividerColor = ColorUtil.BLACK,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0.46, 0.15)),
            ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.3, 0.16))
        })
    }
}
t1[AbilityId.ELK_ANTLER_UPPERCUT] = {
    actionBarName = "Charge Attack",
    cooldown = {
        id = CooldownId.ELK_ANTLER_UPPERCUT_COOLDOWN,
        duration = ElkConstants.CHARGE_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.ELK_UPPERCUT
        }
    }
}
t1[AbilityId.ELK_DISMISS] = {
    actionBarName = "Dismount Elk",
    cooldown = {
        duration = 5,
        id = CooldownId.ELK_DISMISS_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.ELK_DISMISS
        }
    }
}
t1[AbilityId.DRAGON_SWORD] = {
    actionBarName = "Dragon Sword",
    cooldown = {
        duration = 2,
        id = CooldownId.DRAGON_SWORD
    }
}
t1[AbilityId.DRAGON_SWORD_ULT] = {
    actionBarName = "Dragon Sword Ult",
    cooldown = {
        duration = 15,
        id = CooldownId.DRAGON_SWORD_ULT
    }
}
t1[AbilityId.WORLD_GUARD_RADIAL_WHEEL] = {
    actionBarName = "World Guard",
    clientPredictUseAbility = true
}
t1[AbilityId.ICE_QUEEN] = {
    actionBarName = "Detonate Ice Stacks",
    cooldown = {
        duration = 10,
        id = CooldownId.ICE_QUEEN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.ICE_ABILITY
        }
    }
}
t1[AbilityId.HERO_WAND_HEAL] = {
    actionBarName = "Wand Heal Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.HERO_WAND_HEAL
    }
}
t1[AbilityId.VILLAIN_WAND_HEAL] = {
    actionBarName = "Wand Heal Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.VILLAIN_WAND_HEAL
    }
}
t1[AbilityId.HERO_WAND_BUBBLE] = {
    actionBarName = "Wand Bubble Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.HERO_WAND_BUBBLE
    }
}
t1[AbilityId.VILLAIN_WAND_BUBBLE] = {
    actionBarName = "Wand Bubble Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.VILLAIN_WAND_BUBBLE
    }
}
t1[AbilityId.MORTAR] = {
    actionBarName = "Dragon Mortar",
    cooldown = {
        duration = 0.1,
        id = CooldownId.MORTAR
    }
}
t1[AbilityId.ACTIVATE_FALCON_INDICATOR] = {
    actionBarName = "Summon Falcon",
    cooldown = {
        id = CooldownId.ACTIVATE_FALCON_INDICATOR,
        duration = SEND_BIRD_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SUMMON_FALCON
        }
    }
}
t1[AbilityId.SEND_FALCON] = {
    actionBarName = "Send Falcon",
    cooldown = {
        duration = 0.5,
        id = CooldownId.SEND_FALCON
    }
}
t1[AbilityId.RECALL_FALCON] = {
    actionBarName = "Recall Falcon",
    cooldown = {
        duration = 3,
        id = CooldownId.RECALL_FALCON
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.RECALL_FALCON
        }
    }
}
t1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_1] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 100,
        initialProgress = 100,
        stacksBarDividerTransparency = 1,
        gradientRotation = 0,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(213, 127, 18)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 243, 1))
        })
    }
}
t1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_2] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 110,
        initialProgress = 110,
        stacksBarDividerTransparency = 1,
        gradientRotation = 0,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(213, 127, 18)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 243, 1))
        })
    }
}
t1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_3] = {
    actionBarName = "Mana",
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 120,
        initialProgress = 120,
        stacksBarDividerTransparency = 1,
        gradientRotation = 0,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(213, 127, 18)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 243, 1))
        })
    }
}
t1[AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED] = {
    actionBarName = "Charge Staff",
    cooldown = {
        duration = 1,
        id = CooldownId.MENDING_CANOPY_STAFF_CHARGE_ENABLED
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED] = {
    actionBarName = "Stop Charging Staff",
    cooldown = {
        duration = 1,
        id = CooldownId.MENDING_CANOPY_STAFF_CHARGE_DISABLED
    }
}
t1[AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE] = {
    actionBarName = "Overcharge Staff",
    cooldown = {
        duration = 60,
        id = CooldownId.MENDING_CANOPY_STAFF_OVERCHARGE
    }
}
t1[AbilityId.TINKER_SELF_REPAIR] = {
    actionBarName = "Self-Repair",
    cooldown = {
        duration = 6,
        id = CooldownId.TINKER_SELF_REPAIR
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.tinker.abilities.repair_tool_image
        }
    }
}
t1[AbilityId.TINKER_SELF_DESTRUCTION] = {
    actionBarName = "Self-Destruct",
    cooldown = {
        duration = 25,
        id = CooldownId.TINKER_SELF_DESTRUCTION
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.VOID_TINKER_MECH
        }
    }
}
t1[AbilityId.DRONE_SPEED_BOOST] = {
    actionBarName = "Drone Speed Boost",
    cooldown = {
        id = CooldownId.DRONE_SPEED_BOOST,
        duration = BalanceFile.CyberDrone.SPEED_BOOST_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CYBER_DRONE_RENDER
        }
    }
}
t1[AbilityId.ROCKET_DETONATE] = {
    actionBarName = "Rocket Boost",
    cooldown = {
        id = CooldownId.ROCKET_DETONATE_COOLDOWN,
        duration = if RunService:IsStudio() then 3 else AgniKitUtil.ROCKET_ABILITY_COOLDOWN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.ZAPPED_3,
        StatusEffectType.SILENCE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.AGNI_ROCKET
        }
    }
}
t1[AbilityId.WHIRLING_DEATH] = {
    actionBarName = "Whirling Death",
    cooldown = {
        duration = 10,
        id = CooldownId.WHIRLING_DEATH
    },
    triggerConfig = {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = BedwarsImageId.EMERALD_CHAINSAW
        }
    }
}
t1[AbilityId.DISRUPTOR_EXPLOSION_EMP] = {
    actionBarName = "Disruptor EMP",
    cooldown = {
        duration = 12,
        id = CooldownId.DISRUPTOR_EXPLOSION
    }
}
t1[AbilityId.PROWLER_MARK] = {
    actionBarName = "Prowler's Mark",
    cooldown = {
        duration = 20,
        id = CooldownId.PROWLER_MARK
    }
}
t1[AbilityId.TINKER_SUMMON] = {
    actionBarName = "Summon Talos Mech",
    cooldown = {
        id = CooldownId.TINKER_SUMMON,
        duration = RunService:IsStudio() and 3 or 15
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_TINKER_MECH
        }
    }
}
t1[AbilityId.STYX_RESPAWN] = {
    actionBarName = "Respawn Early",
    cooldown = {
        duration = 1,
        id = CooldownId.STYX_RESPAWN
    }
}
t1[AbilityId.SWAP_HOT_POTATO_MODE] = {
    actionBarName = "Swap Hot Potato Mode",
    cooldown = {
        duration = 1,
        id = CooldownId.SWAP_HOT_POTATO_MODE
    }
}
t1[AbilityId.ELECTRIFY_JELLYFISH] = {
    actionBarName = "Electrify Jellyfish",
    actionBarDescription = "Enemies near Marina's jellyfish are electrified, taking damage. The more jellyfish that are connected, the more damage they will do.",
    cooldown = {
        duration = 9,
        id = CooldownId.ELECTRIFY_JELLYFISH
    }
}
t1[AbilityId.JELLYFISH_MOUNT_SWAP_COLOR] = {
    actionBarName = "Swap Color",
    cooldown = {
        duration = 1,
        id = CooldownId.JELLYFISH_MOUNT_SWAP_COLOR
    }
}
t1[AbilityId.TRINITY_SWAP_FORM] = {
    actionBarName = "Inversion",
    cooldown = {
        duration = 30,
        id = CooldownId.TRINITY_SWAP_FORM
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.TRINITY_SWAP_FORM
        }
    }
}
t1[AbilityId.OPEN_BLACK_MARKET] = {
    actionBarName = "Open Black Market",
    disableAfterUse = true,
    actionBarDescription = "Summons the black market in front of you. You receive " .. tostring((math.round(BlackMarketeerBalance.BLACK_MARKET_PROFIT_PERCENT * 10))) .. "% of the profits",
    cooldown = {
        id = CooldownId.OPEN_BLACK_MARKET,
        duration = if RunService:IsStudio() then 2 else BlackMarketeerBalance.BLACK_MARKET_OPEN_SHOP_COOLDOWN
    },
    enableAbilityOnUse = AbilityId.CLOSE_BLACK_MARKET,
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.OPEN_BLACK_MARKET_ABILITY_ICON
        }
    }
}
t1[AbilityId.CLOSE_BLACK_MARKET] = {
    actionBarName = "Close Black Market",
    disableAfterUse = true,
    cooldown = {
        id = CooldownId.CLOSE_BLACK_MARKET,
        duration = if RunService:IsStudio() then 2 else BlackMarketeerBalance.BLACK_MARKET_CLOSE_SHOP_COOLDOWN
    },
    enableAbilityOnUse = AbilityId.OPEN_BLACK_MARKET,
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CLOSE_BLACK_MARKET_ABILITY_ICON
        }
    }
}
t1[AbilityId.ENABLE_LIFE_FORCE_ATTACK] = {
    actionBarName = "Enable Empowered Attacks",
    actionBarDescription = "Enable to consume life force in exchange for increased damage on melee and ranged attacks.",
    disableAfterUse = true,
    cooldown = {
        id = CooldownId.ENABLE_LIFE_FORCE_ATTACK,
        duration = NazarKitBalance.TOGGLE_LIFE_FORCE_ATTACK_COOLDOWN_SEC
    },
    enableAbilityOnUse = AbilityId.DISABLE_LIFE_FORCE_ATTACK,
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.EMPOWER_ENABLE_ICON
        }
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.DISABLE_LIFE_FORCE_ATTACK] = {
    actionBarName = "Disable Empowered Attacks",
    actionBarDescription = "Disable to stop using life force to increase damage on melee and ranged attacks.",
    disableAfterUse = true,
    cooldown = {
        id = CooldownId.DISABLE_LIFE_FORCE_ATTACK,
        duration = NazarKitBalance.TOGGLE_LIFE_FORCE_ATTACK_COOLDOWN_SEC
    },
    enableAbilityOnUse = AbilityId.ENABLE_LIFE_FORCE_ATTACK,
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.EMPOWER_DISABLE_ICON
        }
    }
}
t1[AbilityId.CONSUME_LIFE_FORCE] = {
    actionBarName = "Consume Life Force",
    actionBarDescription = "Consume life force to heal yourself.",
    cooldown = {
        id = CooldownId.CONSUME_LIFE_FORCE,
        duration = NazarKitBalance.CONSUME_LIFE_FORCE_COOLDOWN_SEC
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CONSUME_ICON
        }
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.REBELLION_AURA_SWAP] = {
    actionBarName = "Swap Aura",
    actionBarDescription = "Swap Aura Effect",
    cooldown = {
        duration = 7,
        id = CooldownId.AURA_SWAP
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.rebellion_leader.abilities.rebellion_aura_swap_icon
        }
    }
}
t1[AbilityId.REBELLION_SHIELD] = {
    actionBarName = "Press the Attack!",
    actionBarDescription = "Charge! Gives your allies a shield and buffs the effectiveness of your aura",
    cooldown = {
        duration = 18,
        id = CooldownId.REBELLION_SHIELD
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.rebellion_leader.abilities.rebellion_shield_icon
        }
    }
}
t1[AbilityId.SUMMONER_ACTIVATE_INDICATOR] = {
    actionBarName = "Summon",
    actionBarDescription = "Charge a spell that strikes enemies in an area.",
    clientPredictUseAbility = true,
    cooldown = {
        duration = 0,
        id = CooldownId.SUMMONER_START_CHARGING
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SUMMONER_SUMMON_START
        }
    }
}
t1[AbilityId.SUMMONER_START_CHARGING] = {
    actionBarName = "Summon",
    cooldown = {
        id = CooldownId.SUMMONER_START_CHARGING,
        duration = SummonerKitBalance.SPELL_COOLDOWN
    }
}
t1[AbilityId.SUMMONER_FINISH_CHARGING] = {
    actionBarName = "Finish Summon",
    cooldown = {
        duration = 1,
        id = CooldownId.SUMMONER_FINISH_CHARGING
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SUMMONER_SUMMON_FINISH
        }
    }
}
t1[AbilityId.OPEN_TOURNAMENT_TEAM_UI_TEST] = {
    actionBarName = "OPEN TEAM UI"
}
t1[AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS] = {
    actionBarName = "Summon Spiders",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 10,
        id = CooldownId.SPIDER_QUEEN_SUMMON_SPIDERS
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.SPIDER_QUEEN_SUMMON_SPIDERS_ICON
        }
    }
}
t1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM] = {
    actionBarName = "Aim Web Bridge",
    blockingStatusEffects = {
        StatusEffectType.SILENCE,
        StatusEffectType.GROUNDED
    },
    cooldown = {
        duration = 8,
        id = CooldownId.SPIDER_QUEEN_WEB_BRIDGE_AIM
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SPIDER_QUEEN_WEB_BRIDGE_ICON
        },
        getExtraData = function() -- getExtraData | line: 1614
        end
    }
}
t1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE] = {
    actionBarName = "Fire Web Bridge",
    blockingStatusEffects = {
        StatusEffectType.SILENCE,
        StatusEffectType.GROUNDED
    },
    cooldown = {
        duration = 1,
        id = CooldownId.SPIDER_QUEEN_WEB_BRIDGE_FIRE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SPIDER_QUEEN_WEB_BRIDGE_ICON
        }
    }
}
t1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL] = {
    actionBarName = "Cancel Web Bridge",
    triggerConfig = {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = images.ui.abilities.ability_cancel_icon
        }
    }
}
t1[AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE] = {
    actionBarName = "Knockback Strike",
    actionBarDescription = "Spend " .. tostring(HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST) .. " life force. Your next hit deals +" .. tostring(HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_DAMAGE_PERCENT) .. "% damage and knocks the enemy far back.",
    cooldown = {
        duration = 1,
        id = CooldownId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.KNOCKBACK_STRIKE
        }
    }
}
t1[AbilityId.HALLOWEEN_VIEW_ABILITIES] = {
    actionBarName = "See current upgrades",
    triggerConfig = {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.EYE_SOLID
        }
    }
}
t1[AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE] = {
    actionBarName = "Defensive Stance",
    actionBarDescription = "Take reduced damage with slower movement speed and gain a shield attack.",
    disableAfterUse = true,
    cooldown = {
        duration = 1,
        id = CooldownId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE
    },
    enableAbilityOnUse = AbilityId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE,
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.KNIGHT_SHIELD_RENDER
        }
    }
}
t1[AbilityId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE] = {
    actionBarName = "Exit Defensive Stance",
    disableAfterUse = true,
    cooldown = {
        duration = 1,
        id = CooldownId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE
    },
    enableAbilityOnUse = AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE,
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.KNIGHT_SHIELD_EXIT_DEFENSIVE_STANCE
        }
    }
}
t1[AbilityId.SUMMON_ATTACK_SPIRIT] = {
    actionBarName = "Summon Attack Spirit",
    actionBarDescription = "Use a summon stone to summon a spirit that specializes in attacking.",
    cooldown = {
        duration = 1,
        id = CooldownId.SPIRIT_SUMMON
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.SUMMON_ATTACK_SPIRIT_ICON,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(207, 59, 186)
            }
        }
    }
}
t1[AbilityId.SUMMON_HEAL_SPIRIT] = {
    actionBarName = "Summon Heal Spirit",
    actionBarDescription = "Use a summon stone to summon a spirit that specializes in healing.",
    cooldown = {
        duration = 0.9,
        id = CooldownId.SPIRIT_SUMMON
    },
    triggerConfig = {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = BedwarsImageId.SUMMON_HEAL_SPIRIT_ICON,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(41, 186, 209)
            }
        }
    }
}
t1[AbilityId.CHANGE_SPIRIT_AFFINITY] = {
    actionBarName = "Change Spirit Affinity",
    actionBarDescription = "Change what type of spirit you send out.",
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.ROTATE,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(56, 56, 56)
            }
        }
    }
}
t1[AbilityId.YETI_GLACIAL_ROAR] = {
    actionBarName = "Glacial Roar",
    actionBarDescription = "Roar to freeze nearby blocks and make them brittle.",
    cooldown = {
        duration = 35,
        id = CooldownId.YETI_ABILITY
    }
}
t1[AbilityId.SPIRIT_GARDENER_WATER] = {
    actionBarName = "Spirit Transfer",
    actionBarDescription = "Transfer Energy to nearby plants.",
    disableAfterUse = true,
    cooldown = {
        id = CooldownId.SPIRIT_GARDENER_WATER,
        duration = if RunService:IsStudio() then 1 else SpiritGardenerKitBalance.WATER_ABILITY_COOLDOWN
    },
    enableAbilityOnUse = AbilityId.SPIRIT_GARDENER_WATER_CANCEL,
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SPIRIT_GARDENER_WATER_ICON
        }
    }
}
t1[AbilityId.SPIRIT_GARDENER_WATER_CANCEL] = {
    actionBarName = "Stop Transfer",
    disableAfterUse = true,
    enableAbilityOnUse = AbilityId.SPIRIT_GARDENER_WATER,
    cooldown = {
        id = CooldownId.SPIRIT_GARDENER_WATER_CANCEL,
        duration = if RunService:IsStudio() then 1 else SpiritGardenerKitBalance.WATER_ABILITY_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SPIRIT_GARDENER_WATER_CANCEL_ICON
        }
    }
}
t1[AbilityId.FROST_HAMMER_MENU] = {
    actionBarName = "Opens Hammer Upgrades"
}
t1[AbilityId.SKATING_JUMP] = {
    actionBarName = "Spin and Dodge",
    actionBarDescription = "Enables at high speeds! Activate to jump and dodge an attack",
    cooldown = {
        id = CooldownId.ICE_SKATING_JUMP,
        duration = GlacialSkaterBalance.DODGE_COOLDOWN_SECONDS
    },
    usableProgress = {
        progressNeededPerUse = 1
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SKATING_JUMP
        }
    }
}
t1[AbilityId.SKATING_FREEZE] = {
    actionBarName = "Freeze",
    actionBarDescription = "Activate to freeze the area and gain momentum more quickly",
    cooldown = {
        id = CooldownId.ICE_SKATING_FREEZE,
        duration = GlacialSkaterBalance.FREEZE_COOLDOWN_SECONDS
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.SKATING_ON_ICE
        }
    }
}
t1[AbilityId.BOUNTY_HUNTER_REROLL] = {
    actionBarName = "Reroll Bounty",
    actionBarDescription = "Reroll your current bounty for a new one.",
    cooldown = {
        duration = 60,
        id = CooldownId.BOUNTY_HUNTER_REROLL
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.MULTIPLE_DICE_SOLID
        }
    }
}
t1[AbilityId.BOUNTY_HUNTER_1] = {
    actionBarName = "Hunting Time I",
    actionBarDescription = "Reveals the current target, deals 10% extra damage to the target but deals 10% less to others",
    cooldown = {
        duration = 30,
        id = CooldownId.BOUNTY_HUNTER_ABILITY
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        }
    }
}
t1[AbilityId.BOUNTY_HUNTER_2] = {
    actionBarName = "Hunting Time II",
    actionBarDescription = "Reveals the current target, deals 30% extra damage to the target but deals 10% less to others",
    cooldown = {
        duration = 30,
        id = CooldownId.BOUNTY_HUNTER_ABILITY
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        }
    }
}
t1[AbilityId.BOUNTY_HUNTER_3] = {
    actionBarName = "Hunting Time III",
    actionBarDescription = "Reveals the current target,increase movement speed, deals 30% extra damage to the target but deals 10% less to others",
    cooldown = {
        duration = 30,
        id = CooldownId.BOUNTY_HUNTER_ABILITY
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        }
    }
}
t1[AbilityId.BOUNTY_HUNTER_4] = {
    actionBarName = "Hunting Time IV",
    actionBarDescription = "Reveals the current target,increase movement speed, deals 30% extra damage to the target. Damage dealt and taken are 10% less to others",
    cooldown = {
        duration = 30,
        id = CooldownId.BOUNTY_HUNTER_ABILITY
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        }
    }
}
t1[AbilityId.VOID_HUNTER_MARK] = {
    actionBarName = "Fenrir",
    actionBarDescription = "Send Fenrir to mark an enemy. Deal increased damage to them, gain speed on their trail, and see them through walls. Cooldown reduced if you miss, instantly reset if you kill your mark.",
    cooldown = {
        id = CooldownId.VOID_HUNTER_MARK,
        duration = VoidHunterKitBalance.MARK_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_HUNTER_PROJECTILE_ABILITY_ICON
        }
    }
}
t1[AbilityId.VOID_HUNTER_DETONATE] = {
    actionBarName = "Hunt's End",
    actionBarDescription = "Detonate your active mark, removing it and dealing damage. You will lose buffs against the target, so use wisely!",
    cooldown = {
        id = CooldownId.VOID_HUNTER_DETONATE,
        duration = VoidHunterKitBalance.DETONATE_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.VOID_HUNTER_DETONATE_ABILITY_ICON
        }
    }
}
t1[AbilityId.VOID_WALKER_WARP] = {
    actionBarName = "Rift Warp",
    actionBarDescription = "Warp ahead and create a portal that you can return to later. Gives you Rift Madness",
    cooldown = {
        id = CooldownId.VOID_WALKER_WARP,
        duration = VoidWalkerKitBalance.WARP_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.VOID_WALKER_WARP_ICON1
        }
    },
    blockingStatusEffects = {
        StatusEffectType.SILENCE,
        StatusEffectType.GROUNDED,
        StatusEffectType.FROZEN
    }
}
t1[AbilityId.VOID_WALKER_REWIND] = {
    actionBarName = "Rift Rewind",
    actionBarDescription = "Warp back to your last portal. Does NOT give Rift Madness",
    cooldown = {
        id = CooldownId.VOID_WALKER_REWIND,
        duration = VoidWalkerKitBalance.REWIND_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.VOID_WALKER_REWIND_ICON
        }
    },
    blockingStatusEffects = {
        StatusEffectType.SILENCE,
        StatusEffectType.GROUNDED,
        StatusEffectType.FROZEN
    }
}
t1[AbilityId.YUZI_DRAGON_FIRE_BREATH_WIN_EFFECT] = {
    actionBarName = "Fire Breath"
}

local MELODY_HEAL = AbilityId.MELODY_HEAL
local t32 = {
    actionBarName = "Heal",
    cooldown = {
        id = CooldownId.MELODY,
        duration = MelodyKitBalance.HEAL_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
local image3 = getItemMeta(ItemType.GUITAR).image

if image3 == nil then
    image3 = ""
end

local t33 = {
    abilityButton = {
        icon = image3
    }
}

t33.abilityType = "ItemPrimary"
t32.triggerConfig = t33
t1[MELODY_HEAL] = t32

local RAVEN_SPAWN = AbilityId.RAVEN_SPAWN
local t35 = {
    actionBarName = "Spawn"
}
local image4 = getItemMeta(ItemType.RAVEN).image

if image4 == nil then
    image4 = ""
end

local t36 = {
    abilityButton = {
        icon = image4
    }
}

t36.abilityType = "ItemPrimary"
t35.triggerConfig = t36
t1[RAVEN_SPAWN] = t35

local RAVEN_DETONATE = AbilityId.RAVEN_DETONATE
local t38 = {
    actionBarName = "Detonate"
}
local image5 = getItemMeta(ItemType.RAVEN).image

if image5 == nil then
    image5 = ""
end

local t39 = {
    abilityButton = {
        icon = image5
    }
}

t39.abilityType = "ItemPrimary"
t38.triggerConfig = t39
t1[RAVEN_DETONATE] = t38
t1[AbilityId.CACTUS_FIRE] = {
    actionBarName = "Wild Growth",
    actionBarDescription = "Siphon life essence from nearby enemies and gain max HP permanently.",
    cooldown = {
        id = CooldownId.CACTUS_FIRE,
        duration = CactusBalance.WILD_GROWTH_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.CACTUS_BALL,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(70, 53, 26)
            }
        }
    }
}
t1[AbilityId.AIRBENDER_TORNADO] = {
    actionBarName = "Sandstorm",
    actionBarDescription = "Create a sandstorm that follows you. Enemies in range are pulled toward the center and take light damage over time. Blocks enemy projectiles.",
    cooldown = {
        id = CooldownId.AIRBENDER_TORNADO,
        duration = AirbenderKitBalance.TORNADO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.AIRBENDER_SANDSTORM_ABILITY_ICON
        }
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.AIRBENDER_MOVING_TORNADO] = {
    actionBarName = "Moving Sandstorm",
    actionBarDescription = "Create a sandstorm that moves forward. Enemies in range are pulled toward the center and take light damage over time. Blocks enemy projectiles.",
    cooldown = {
        id = CooldownId.AIRBENDER_MOVING_TORNADO,
        duration = AirbenderKitBalance.MOVING_TORNADO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.AIRBENDER_MOVING_SANDSTORM_ABILITY_ICON
        }
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.BERSERKER_RAGE] = {
    actionBarName = "Berserker Rage",
    actionBarDescription = "Activate to gain break speed, prevent knockback, and reduce incoming damage.",
    cooldown = {
        id = CooldownId.BERSERKER_RAGE,
        duration = BerserkerKitBalance.RageCooldown
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.BERSERKER_KIT_ABILITY
        }
    },
    blockingStatusEffects = {}
}
t1[AbilityId.PLACE_SCARAB_HIVE] = {
    actionBarName = "Place hive",
    actionBarDescription = "Place down a scarab hive.",
    cooldown = {
        duration = 1,
        id = CooldownId.PLACE_HIVE
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SCARAB_SPAWNER_1
        }
    },
    blockingStatusEffects = {}
}
t1[AbilityId.CANCEL_SCARAB_HIVE] = {
    actionBarName = "Cancel"
}
t1[AbilityId.SUMMON_HIVE] = {
    actionBarName = "Cancel",
    cooldown = {
        id = CooldownId.SUMMON_HIVE,
        duration = RunService:IsStudio() and 10 or 30
    }
}
t1[AbilityId.BUY_NEXT_DEFENSE_LEVEL] = {
    actionBarName = "Open Defender Menu",
    actionBarDescription = "",
    cooldown = {
        duration = 1,
        id = CooldownId.NO_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.DEFENDER_KIT_ICON
        }
    },
    blockingStatusEffects = {}
}
t1[AbilityId.BEAST_FORM] = {
    actionBarName = "Beast Form",
    actionBarDescription = "Activate your beast form at full bloodlust. Build bloodlust by being near damage dealt, gain more from non-player entities",
    cooldown = {
        id = CooldownId.BEAST_ABILITY,
        duration = BeastKit.MinBeastActiveTime
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.WEREWOLF_HOWL_ABILITY
        }
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.HAND_GUN] = {
    actionBarName = "Fire!",
    actionBarDescription = "Deals damage and marks all enemies in front. The impulse will also knock you backward.",
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.gun_blade.diamond_gun_blade_image
        }
    },
    cooldown = {
        id = CooldownId.HAND_GUN,
        duration = GunBladeBalance.GUN_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.FIREWORK_BACKPACK] = {
    actionBarName = "Deploy fireworks!",
    actionBarDescription = "Launch yourself into the air! Also activates automatically upon reaching the void.",
    cooldown = {
        id = CooldownId.BACKPACK,
        duration = FireworkBackpackBalance.COOLDOWN
    },
    usableProgress = {
        progressNeededPerUse = 1,
        stacks = 2,
        initialProgress = 2,
        displayProgressOnButton = true
    },
    blockingStatusEffects = { StatusEffectType.GROUNDED }
}
t1[AbilityId.SKELETON_ABILITY] = {
    actionBarName = "Toxic Escape",
    actionBarDescription = "Start creating poison clouds around you for a period of time that slow enemies and deal poison damage",
    cooldown = {
        id = CooldownId.SKELETON_ABILITY,
        duration = SkeletonKitBalance.AbilityCooldown
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SKELETON_KIT_ABILITY_ICON
        }
    },
    blockingStatusEffects = {}
}
t1[AbilityId.SUPER_MELODY_HEAL] = {
    actionBarName = "Tone of Peace",
    actionBarDescription = "Heals nearby allies",
    cooldown = {
        duration = 6,
        id = CooldownId.SUPER_MELODY_HEAL
    }
}
t1[AbilityId.SUPER_MELODY_ULT] = {
    actionBarName = "Lets Dance!",
    actionBarDescription = "Force nearby enemies to dance",
    cooldown = {
        duration = 20,
        id = CooldownId.SUPER_MELODY_ULT
    }
}
t1[AbilityId.SUPER_MELODY_AURA] = {
    actionBarName = "Harmonic Tone",
    actionBarDescription = "Continously heal nearby allies and damage enemies",
    cooldown = {
        duration = 15,
        id = CooldownId.SUPER_MELODY_AURA
    }
}
t1[AbilityId.METEOR_SUMMON] = {
    actionBarName = "Summon Meteor",
    cooldown = {
        duration = 20,
        id = CooldownId.METEOR_CALLER
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.ALCHEMIST_ADD_FLOWER] = {
    actionBarName = "Add Flower",
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.ALCHEMIST_ADD_MUSHROOMS] = {
    actionBarName = "Add Mushrooms",
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.ALCHEMIST_ADD_THORNS] = {
    actionBarName = "Add Thorns",
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
t1[AbilityId.FROSTY_GUN_SWAP] = {
    actionBarName = "Swap Weapon Mode",
    actionBarDescription = "Swap Weapon Mode"
}
t1[AbilityId.WATER_GUN_SWAP] = {
    actionBarName = "Swap Weapon Mode",
    actionBarDescription = "Swap Weapon Mode"
}
t1[AbilityId.MERCHANT_REROLL] = {
    actionBarName = "Reroll",
    cooldown = {
        duration = 180,
        id = CooldownId.MERCHANT_REROLL
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.MULTIPLE_DICE_SOLID
        }
    }
}
t1[AbilityId.SNOWBAL_RIDER_WIN_EFFECT] = {
    actionBarName = "Drop Exploding Snowball",
    actionBarDescription = "Explodes on impact!",
    cooldown = {
        duration = 3,
        id = CooldownId.SNOWBALL_SHOOT_WINEFFECT
    }
}
t1[AbilityId.SOUL_LINK] = {
    actionBarName = "Soul Link",
    actionBarDescription = "Link enemies to force them to take extra damage with other linked enemies, or link allies to take damage in their place.",
    cooldown = {
        duration = 1,
        id = CooldownId.SOUL_LINK
    },
    blockingStatusEffects = { StatusEffectType.SILENCE },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SOUL_LINK_ICON,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}
t1[AbilityId.SOUL_UNLINK] = {
    actionBarName = "Clear All Links",
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.SOUL_UNLINK_ICON,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}
t1[AbilityId.NECROMANCER_RECALL_SKELETONS] = {
    actionBarName = "Recall Skeletons",
    cooldown = {
        duration = 5,
        id = CooldownId.NECROMANCER_SKELETON_ACTIONS
    },
    triggerConfig = {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.SKELETON_RECALL,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}
t1[AbilityId.NECROMANCER_SKELETONS_ATTACK] = {
    actionBarName = "Set Target",
    cooldown = {
        duration = 1,
        id = CooldownId.NECROMANCER_SKELETON_MARK
    },
    triggerConfig = {
        abilityType = "ItemSecondary",
        abilityButton = {
            icon = BedwarsImageId.SKELETON_MARK,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}
t1[AbilityId.NECROMANCER_SWAP] = {
    actionBarName = "Swap Skeleton Type",
    actionBarDescription = "Swap Skeleton Type",
    cooldown = {
        duration = 0.5,
        id = CooldownId.NECROMANCER_SWAP
    }
}
t1[AbilityId.WARRIOR_STRIKE] = {
    actionBarName = "Warrior's Strike",
    actionBarDescription = "Strike nearby enemies. Damage and effects scale off current grit",
    cooldown = {
        id = CooldownId.WARROIR_STRIKE,
        duration = RunService:IsStudio() and 4 or 8
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.ui.abilities.trigger_config_ability_button_icon_4
        }
    }
}
t1[AbilityId.DRAGON_SLAYER_PUNCH] = {
    actionBarName = "Dragon Punch",
    actionBarDescription = "Punch the closest marked enemy. Damage, knockback, and cooldown scale with stacks.",
    cooldown = {
        id = CooldownId.DRAGON_SLAYER_PUNCH,
        duration = DragonSlayerConstants.PUNCH_SCALING[DragonSlayerConstants.MAX_STACKS].cooldownSec
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.HAND_FIST_ICON
        }
    }
}
t1[AbilityId.RAVEN_PROJECTILE] = {
    actionBarName = "Avian Call",
    actionBarDescription = "Consumes 1 Stack and sends a raven to continuously attack an enemy",
    cooldown = {
        id = CooldownId.RAVEN_BASIC,
        duration = RavenKitBalance.BASIC_RAVEN_COOLDOWN
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = "rbxassetid://80742875250416"
        }
    }
}
t1[AbilityId.RAVEN_TRANSFORM] = {
    actionBarName = "Raven Storm",
    actionBarDescription = "Consumes 4 Stack and unleash a raven Storm, damage up to 3 enemies in the area",
    cooldown = {
        duration = 0.5,
        id = CooldownId.RAVEN_ULT_INDICATOR
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = "rbxassetid://126380321178313"
        }
    }
}
t1[AbilityId.RAVEN_ULT_SEND_REQUEST] = {
    actionBarName = "Exit Demonic Form",
    actionBarDescription = "Exit Demonic Form",
    cooldown = {
        duration = 30,
        id = CooldownId.RAVEN_ULT
    }
}
t1[AbilityId.GARGOYLE_SWAP_TARGET] = {
    actionBarName = "Activate Statue",
    actionBarDescription = "Hop on to the selected statue",
    cooldown = {
        duration = 1,
        id = CooldownId.GARGOYLE_SWAP_TARGET
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.gargoyle.swap_ability,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}
t1[AbilityId.GARGOYLE_RETURN] = {
    actionBarName = "Return",
    actionBarDescription = "Return to your main body",
    cooldown = {
        duration = 1,
        id = CooldownId.GARGOYLE_SWAP_TARGET
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.gargoyle.restore_ability,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(26, 69, 66)
            }
        }
    }
}

return {
    AbilityMeta = t1
}
