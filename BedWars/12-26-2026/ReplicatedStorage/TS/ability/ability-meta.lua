-- https://lua.expert

local armedTrapRequirement = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, ColorUtil, PressMode = RunService.AbilityState, RunService.ColorUtil, RunService.PressMode

RunService = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService

local BlackMarketeerBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file")
local BalanceFile, DinoTamerBalance = BlackMarketeerBalance.BalanceFile, BlackMarketeerBalance.DinoTamerBalance

BlackMarketeerBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "black-marketeer-balance").BlackMarketeerBalance

local CatBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local FrostyBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local FrostyHammerBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local JadeBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "jade-balance").JadeBalance
local JuggernautUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local OwlBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local VoidKnightBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = VoidKnightBalance.SorcererBalance, VoidKnightBalance.SorcererTier

VoidKnightBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-knight-balance").VoidKnightBalance

local VoidRegentBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-regent-balance").VoidRegentBalance
local WerewolfTailBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "werewolf-tail-balance").WerewolfTailBalance
local BLOCK_SIZE = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local CooldownId = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local AgniKitUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "agni", "agni-util").AgniKitUtil
local BeastKit = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "beast", "beast-util").BeastKit
local BlockKickerKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-balance").BlockKickerKitBalance
local CardConstants = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util").CardConstants
local DragonSlayerConstants = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "dragon-slayer", "dragon-slayer-constants").DragonSlayerConstants
local SEND_BIRD_COOLDOWN = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "falconer", "falcon-constants").SEND_BIRD_COOLDOWN
local GlacialSkaterBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "glacial-skater-balance").GlacialSkaterBalance
local NazarKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "nazar", "nazar-kit-balance").NazarKitBalance
local QueenBeeUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "queen-bee", "queen-bee-util").QueenBeeUtil
local hasSnowDenGround = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "snow-den-util").hasSnowDenGround
local YetiBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local HalloweenBalanceConfig = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local images = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CactusBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cactus-balance").CactusBalance
local GunBladeBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gun-blade-balance").GunBladeBalance
local AirbenderKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "airbender", "airbender-kit-balance").AirbenderKitBalance
local BerserkerKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "berserker", "berserker-kit-balance").BerserkerKitBalance
local MelodyKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "melody", "melody-kit-balance").MelodyKitBalance
local RavenKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "raven", "raven-balance").RavenKitBalance
local SkeletonKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "skeleton", "skeleton-kit-balance").SkeletonKitBalance
local SpiderQueenUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spider-queen", "spider-queen-util").SpiderQueenUtil
local SpiritCatcherBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance").SpiritCatcherBalance
local SpiritGardenerKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local GatherBotBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "steam-engineer", "gather-bot-constants").GatherBotBalance
local SummonerKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local VoidHunterKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants")
local TrapperBalance, TrapperTrapMeta = VoidHunterKitBalance.TrapperBalance, VoidHunterKitBalance.TrapperTrapMeta

VoidHunterKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-hunter", "void-hunter-kit-balance").VoidHunterKitBalance

local VoidWalkerKitBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-walker", "void-walker-kit-balance").VoidWalkerKitBalance
local VulcanUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "vulcan", "vulcan-util").VulcanUtil
local BlockHuntConfig = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-config").BlockHuntConfig
local BedwarsImageId = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-currency-categories")
local getHiderCurrency, HiderScoreType = BedwarsImageId.getHiderCurrency, BedwarsImageId.HiderScoreType

BedwarsImageId = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local getItemMeta = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local FireworkBackpackBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "firework-backpack", "firework-backpack-balance").FireworkBackpackBalance
local OasisBalance = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "oasis", "oasis-constants").OasisBalance
local ElkConstants = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local WinterCrownAbilityOrder, WinterCrownIceWall, WinterCrownTransfer, WINTER_CROWN_THEME_COLOR = ElkConstants.WinterCrownAbilityOrder, ElkConstants.WinterCrownIceWall, ElkConstants.WinterCrownTransfer, ElkConstants.WINTER_CROWN_THEME_COLOR

ElkConstants = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-constants", "elk-constants").ElkConstants

local StatusEffectType = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WormholeUtil = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "wormhole", "wormhole-util").WormholeUtil
local AbilityId = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local v1 = armedTrapRequirement.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-requirements")

armedTrapRequirement = v1.armedTrapRequirement

local requireIngredient, requireItem, summonSpiritRequirements, terraBlockRequirement = v1.requireIngredient, v1.requireItem, v1.summonSpiritRequirements, v1.terraBlockRequirement
local terraGroundRequirement, voidKnightProgressRequirement = v1.terraGroundRequirement, v1.voidKnightProgressRequirement

v1 = {}
v1[AbilityId.SPIRIT_CATCHER_RECALL] = {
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
}
v1[AbilityId.TRAPPER_SWITCH] = {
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
}
v1[AbilityId.TRAPPER_THROW] = {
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
}
v1[AbilityId.TRAPPER_DETONATE] = {
    actionBarName = "Detonate Traps",
    actionBarDescription = "Detonate all your armed explosive traps.",
    requirements = { armedTrapRequirement },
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
}
v1[AbilityId.TRAPPER_ITEM_DETONATE] = {
    actionBarName = "Detonate Traps",
    actionBarDescription = "Detonate all your armed explosive traps.",
    requirements = { armedTrapRequirement },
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
}
v1[AbilityId.RECALL] = {
    actionBarName = "Go to base",
    cooldown = {
        id = CooldownId.WORMHOLE,
        duration = WormholeUtil.WORMHOLE_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.SUPER_JUMP] = {
    actionBarName = "Super Jump",
    cooldown = {
        duration = 3,
        id = CooldownId.SUPER_JUMP
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.TRUMPET_PLAY] = {
    actionBarName = "Trumpet Play",
    cooldown = {
        duration = 1,
        id = CooldownId.TRUMPET
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.PARTY_POPPER] = {
    actionBarName = "Party Popper",
    cooldown = {
        duration = 1,
        id = CooldownId.PARTY_POPPER
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.GLITCH_TRUMPET_PLAY] = {
    actionBarName = "Trumpet Play",
    cooldown = {
        duration = 1,
        id = CooldownId.GLITCH_TRUMPET
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.OASIS_HEAL_PROJECTILE] = {
    actionBarName = "Oasis Heal Projectile",
    cooldown = {
        id = CooldownId.OASIS_PROJECTILE,
        duration = OasisBalance.ProjectileCooldown
    },
    blockingStatusEffects = {}
}
v1[AbilityId.OASIS_BUFF_PROJECTILE] = {
    actionBarName = "Oasis Buff Projectile",
    cooldown = {
        id = CooldownId.OASIS_PROJECTILE,
        duration = OasisBalance.ProjectileCooldown
    },
    blockingStatusEffects = {}
}
v1[AbilityId.OASIS_SWAP_STAFF] = {
    actionBarName = "Oasis Swap Staff",
    cooldown = {
        duration = 1,
        id = CooldownId.NYOKA_SWAP
    }
}
v1[AbilityId.OASIS_HEAL_VEIL] = {
    actionBarName = "Oasis Heal Veil",
    cooldown = {
        duration = 20,
        id = CooldownId.OASIS_HEAL_VEIL
    },
    blockingStatusEffects = {}
}
v1[AbilityId.SELF_DAMAGE] = {
    actionBarName = "Self Damage",
    usableProgress = {
        progressNeededPerUse = 3
    }
}
v1[AbilityId.MIDNIGHT] = {
    actionBarName = "Midnight",
    usableProgress = {
        progressNeededPerUse = 120,
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.hexColor(13558527)),
            ColorSequenceKeypoint.new(1, ColorUtil.hexColor(12904703))
        })
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.DASH] = {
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
}
v1[AbilityId.VOID_AXE_JUMP] = {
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
}
v1[AbilityId.JADE_HAMMER_JUMP] = {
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
WormholeUtil = AbilityId.DINO_CHARGE
OasisBalance = {
    actionBarName = "Charge Attack"
}

local SPIRIT_CATCHER_RECALL = {
    id = CooldownId.DINO_ATTACK
}

if RunService:IsStudio() then
    SPIRIT_CATCHER_RECALL.duration = 5
else
    SPIRIT_CATCHER_RECALL.duration = DinoTamerBalance.DINO_CHARGE_COOLDOWN
end

OasisBalance.cooldown = SPIRIT_CATCHER_RECALL
TrapperTrapMeta = {}
SpiritCatcherBalance = getItemMeta(ItemType.DINO_DEPLOY).image

if SpiritCatcherBalance == nil then
    SpiritCatcherBalance = ""
end

TrapperTrapMeta.abilityButton = {
    icon = SpiritCatcherBalance
}
TrapperTrapMeta.abilityType = "KitPrimary"
OasisBalance.triggerConfig = TrapperTrapMeta
OasisBalance.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
v1[WormholeUtil] = OasisBalance
v1[AbilityId.VOID_TURRET_FIRE] = {
    actionBarName = "Void Laser",
    cooldown = {
        duration = 2.4,
        id = CooldownId.VOID_LASER
    }
}
v1[AbilityId.VULCAN_ARTILLERY_MARK] = {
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
WormholeUtil = AbilityId.VULCAN_TABLET_TURRET_CONTROL
OasisBalance = {
    actionBarName = "Turret Link",
    cooldown = {
        duration = 1,
        id = CooldownId.VULCAN_TABLET_TURRET_CONTROL
    }
}
VulcanUtil = {}

local TrapperBalance2 = getItemMeta(ItemType.TABLET).image

if TrapperBalance2 == nil then
    TrapperBalance2 = ""
end

VulcanUtil.abilityButton = {
    icon = TrapperBalance2
}
VulcanUtil.abilityType = "ItemSecondary"
OasisBalance.triggerConfig = VulcanUtil
OasisBalance.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
v1[WormholeUtil] = OasisBalance
v1[AbilityId.ROCKET_BELT] = {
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
v1[AbilityId.HEALING_BACKPACK] = {
    actionBarName = "First Aid",
    cooldown = {
        duration = 20,
        id = CooldownId.HEALING_BELT
    }
}
v1[AbilityId.PUMPKIN_BACKPACK] = {
    actionBarName = "Trigger",
    cooldown = {
        duration = 20,
        id = CooldownId.HEALING_BELT
    }
}
v1[AbilityId.DETONATE_BOMB] = {
    actionBarName = "Detonate",
    cooldown = {
        duration = 1,
        id = CooldownId.DETONATE_BOMB
    }
}
v1[AbilityId.PIRATE_TELESCOPE] = {
    actionBarName = "Telescope",
    cooldown = {
        duration = 20,
        id = CooldownId.PIRATE_TELESCOPE
    }
}
v1[AbilityId.END_DRAGON] = {
    actionBarName = "Exit Dragon Form",
    cooldown = {
        duration = 5,
        id = CooldownId.DRAGON_BREATH
    }
}
v1[AbilityId.PALADIN_ABILITY] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 1,
        id = CooldownId.PALADIN_ABILITY
    }
}
v1[AbilityId.TREASURE_BACKPACK] = {
    actionBarName = "Open Shop",
    cooldown = {
        duration = 0,
        id = CooldownId.BACKPACK
    }
}
v1[AbilityId.THRUSTER_BACKPACK] = {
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
v1[AbilityId.SPIRIT_ASSASSIN_TELEPORT] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 10,
        id = CooldownId.SPIRIT_ASSASSIN_TELEPORT
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
v1[AbilityId.TELEPEARL] = {
    actionBarName = "Teleport",
    cooldown = {
        duration = 10,
        id = CooldownId.TELEPEARL
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
v1[AbilityId.JUGGERNAUT_ULTIMATE] = {
    actionBarName = "Ult",
    cooldown = {
        id = CooldownId.JUGGERNAUT_ULT,
        duration = JuggernautUtil.ULT_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
v1[AbilityId.JUGGERNAUT_SPIN] = {
    actionBarName = "SPIN",
    cooldown = {
        id = CooldownId.JUGGERNAUT_SPIN,
        duration = JuggernautUtil.SPIN_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
v1[AbilityId.JUGGERNAUT_DASH] = {
    actionBarName = "DASH",
    cooldown = {
        id = CooldownId.JUGGERNAUT_DASH,
        duration = JuggernautUtil.DASH_COOLDOWN,
        config = {
            playSounds = true
        }
    }
}
v1[AbilityId.FROST_SHIELD] = {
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
v1[AbilityId.WINTER_CROWN_DROP] = {
    actionBarName = "Drop Crown",
    actionBarDescription = "Hold to drop the crown at your feet. Over the void, it goes back to the center. Blocked for 5 seconds after an enemy hits you, and you can't reclaim it for 45 seconds.",
    cooldown = {
        reconcilePrediction = false,
        id = CooldownId.WINTER_CROWN_DROP,
        duration = WinterCrownTransfer.DROP_BLOCKED_AFTER_HIT
    },
    triggerConfig = {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.CROWN_SOLID,
            stateColors = {
                [AbilityState.READY] = WINTER_CROWN_THEME_COLOR
            },
            layoutOrder = WinterCrownAbilityOrder.DROP_CROWN
        },
        inputStateToActivateAbilityOverride = Enum.UserInputState.None
    }
}
v1[AbilityId.WINTER_CROWN_ICE_WALL] = {
    actionBarName = "Ice Wall",
    actionBarDescription = "Raise a wall of ice in front of you. Players in its way are lifted on top. Each block breaks in one hit, and it melts after 30 seconds.",
    cooldown = {
        reconcilePrediction = false,
        id = CooldownId.WINTER_CROWN_ICE_WALL,
        duration = WinterCrownIceWall.COOLDOWN,
        config = {
            playSounds = true
        }
    },
    triggerConfig = {
        abilityType = "ItemSecondary",
        abilityButton = {
            icon = images.blocks.ice.icon,
            stateColors = {
                [AbilityState.READY] = Color3.fromRGB(66, 232, 255)
            },
            layoutOrder = WinterCrownAbilityOrder.ICE_WALL
        }
    }
}
v1[AbilityId.FROST_HAMMER_SLAM] = {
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
v1[AbilityId.NOXIOUS_SLEDGEHAMMER_SLAM] = {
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
v1[AbilityId.USE_CONFETTI_CANNON] = {
    actionBarName = "Confetti Cannon",
    cooldown = {
        duration = 20,
        id = CooldownId.USE_CONFETTI_CANNON
    }
}
v1[AbilityId.HATTER_TELEPORT] = {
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
v1[AbilityId.HATTER_PEEK] = {
    actionBarName = "Peek",
    cooldown = {
        duration = 1,
        id = CooldownId.HATTER_PEEK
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
v1[AbilityId.HATTER_TARGET_ALERT] = {
    actionBarName = "Alert Hatter",
    cooldown = {
        duration = 5,
        id = CooldownId.HATTER_TARGET_ALERT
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
v1[AbilityId.HOVERBOARD_LONG_JUMP] = {
    actionBarName = "A Trick!",
    cooldown = {
        duration = 3,
        id = CooldownId.HOVERBOARD_LONG_JUMP
    }
}
v1[AbilityId.SUMMON_OWL] = {
    actionBarName = "Summon Owl",
    cooldown = {
        duration = 3,
        id = CooldownId.SUMMON_OWL
    }
}
v1[AbilityId.DEACTIVE_OWL] = {
    actionBarName = "Deactive Owl",
    cooldown = {
        duration = 3,
        id = CooldownId.SUMMON_OWL
    }
}
v1[AbilityId.OWL_LIFT] = {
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
v1[AbilityId.OWL_HEAL] = {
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
v1[AbilityId.BLOOD_ASSASSIN_MENU] = {
    actionBarName = "Contracts",
    clientPredictUseAbility = true
}
v1[AbilityId.RAINBOW_AXE] = {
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
v1[AbilityId.MURDERER_DAGGER_KILL] = {
    actionBarName = "Kill",
    cooldown = {
        duration = 0.5,
        reconcilePrediction = false,
        id = CooldownId.MURDERER_KILL
    }
}
v1[AbilityId.QUEEN_BEE_GLIDE] = {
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
v1[AbilityId.ACTIVE_SHIELDER_INDICATOR] = {
    actionBarName = "Leap",
    cooldown = {
        duration = 1,
        id = CooldownId.ACTIVE_SHIELDER_INDICATOR
    }
}
v1[AbilityId.DEACTIVE_SHIELDER_INDICATOR] = {
    actionBarName = "Leap",
    cooldown = {
        duration = 1,
        id = CooldownId.ACTIVE_SHIELDER_INDICATOR
    }
}
v1[AbilityId.SHIELDER_ULT] = {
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
v1[AbilityId.WIZARD_MANA] = {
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
v1[AbilityId.WIZARD_MANA_2] = {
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
v1[AbilityId.WIZARD_MANA_3] = {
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
v1[AbilityId.LIGHTNING_STRIKE] = {
    actionBarName = "Lightning Strike",
    cooldown = {
        duration = 0.8,
        id = CooldownId.LIGHTNING_STRIKE
    }
}
v1[AbilityId.CLOUD_LIGHTNING_STRIKE] = {
    actionBarName = "Lightning Strike",
    cooldown = {
        duration = 2,
        id = CooldownId.CLOUD_LIGHTNING_STRIKE
    }
}
v1[AbilityId.SHOCKWAVE] = {
    actionBarName = "Shockwave",
    cooldown = {
        duration = 15,
        id = CooldownId.SHOCKWAVE
    }
}
v1[AbilityId.LIGHTNING_STORM] = {
    actionBarName = "Lightning Storm",
    cooldown = {
        duration = 30,
        id = CooldownId.LIGHTNING_STORM
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.ELECTRIC_DASH

local t1 = {
    actionBarName = "Electric Dash",
    clientPredictUseAbility = true
}

t1.actionBarDescription = "Dash through enemies to deal electric damage. Hold up to two dash charges, which recharge every " .. tostring(BalanceFile.ELEKTRA.ELECTRIC_DASH_SECONDS_PER_CHARGE) .. " seconds. Killing an enemy with your dash restores all charges."
t1.usableProgress = {
    displayProgressOnButton = true,
    progressNeededPerUse = 1,
    stacks = 2,
    initialProgress = 0
}
t1.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.ELECTRIC_DASH_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.CARD_THROW] = {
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
v1[AbilityId.CARD_UPGRADES] = {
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
v1[AbilityId.IMPULSE_GUN] = {
    actionBarName = "Impulse Gun",
    cooldown = {
        duration = 3,
        id = CooldownId.IMPULSE_GUN
    }
}
v1[AbilityId.HOT_AIR_BALLOON_TNT] = {
    actionBarName = "Drop TNT",
    requirements = { requireItem(ItemType.TNT, 1, "Need TNT") },
    cooldown = {
        duration = 3,
        id = CooldownId.HOT_AIR_BALLOON_TNT
    }
}
v1[AbilityId.DAGGER_DASH] = {
    actionBarName = "Dash",
    cooldown = {
        duration = 1,
        id = CooldownId.DAGGER_DASH
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
v1[AbilityId.SCYTHE_DASH_AND_SPIN] = {
    actionBarName = "Reap",
    cooldown = {
        duration = 1,
        id = CooldownId.SCYTHE_DASH_AND_SPIN
    },
    blockingStatusEffects = {
        StatusEffectType.GROUNDED,
        StatusEffectType.FROSTED,
        StatusEffectType.SILENCE
    }
}
v1[AbilityId.SPIRIT_BRIDGE] = {
    actionBarName = "Spirit Bridge",
    cooldown = {
        duration = 60,
        id = CooldownId.SPIRIT_BRIDGE
    }
}
v1[AbilityId.WORLD_EDIT_RADIAL_WHEEL] = {
    actionBarName = "World Edit",
    clientPredictUseAbility = true
}
v1[AbilityId.CONDIMENT_GUN_CYCLE] = {
    actionBarName = "Switch Condiment"
}
v1[AbilityId.BLOCK_PICKER] = {
    actionBarName = "Get current highlighted block.",
    cooldown = {
        duration = 0.25,
        id = CooldownId.BLOCK_PICKER
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.VOID_KNIGHT_CONSUME_IRON
t1 = {
    actionBarName = "Consume Iron",
    actionBarDescription = "Consume iron to feed the Void Corruption within you and grow stronger."
}
t1.requirements = {
    voidKnightProgressRequirement,
    requireItem(ItemType.IRON, VoidKnightBalance.IronPerConsume, "Need " .. tostring(VoidKnightBalance.IronPerConsume) .. " iron")
}
t1.cooldown = {
    duration = 0.2,
    id = CooldownId.VOID_KNIGHT_CONSUME_IRON
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.VOID_KNIGHT_CONSUME_IRON,
        stateColors = {
            [AbilityState.READY] = Color3.fromRGB(200, 50, 200),
            [AbilityState.DISABLED] = Color3.fromRGB(200, 200, 200)
        }
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.VOID_KNIGHT_CONSUME_EMERALD
t1 = {
    actionBarName = "Consume Emeralds",
    actionBarDescription = "Consume emeralds to feed the Void Corruption within you and grow stronger."
}
t1.requirements = {
    voidKnightProgressRequirement,
    requireItem(ItemType.EMERALD, VoidKnightBalance.EmeraldPerConsume, "Need " .. tostring(VoidKnightBalance.EmeraldPerConsume) .. " emerald")
}
t1.cooldown = {
    duration = 0.2,
    id = CooldownId.VOID_KNIGHT_CONSUME_IRON
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.VOID_KNIGHT_CONSUME_EMERALD,
        stateColors = {
            [AbilityState.READY] = Color3.fromRGB(200, 50, 200),
            [AbilityState.DISABLED] = Color3.fromRGB(200, 200, 200)
        }
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.VOID_KNIGHT_ASCEND] = {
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
v1[AbilityId.MIMIC_BLOCK] = {
    actionBarName = "Block Morph",
    actionBarDescription = "Morph into selected block.",
    cooldown = {
        duration = 1,
        id = CooldownId.MIMIC_BLOCK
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
v1[AbilityId.MIMIC_BLOCK_HIDDEN] = {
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
v1[AbilityId.MIMIC_BLOCK_PICKPOCKET] = {
    actionBarName = "Pickpocket",
    cooldown = {
        duration = 0.5,
        id = CooldownId.MIMIC_BLOCK_PICKPOCKET
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.WEREWOLF_HOWL] = {
    actionBarName = "Howl",
    cooldown = {
        id = CooldownId.WEREWOLF_HOWL,
        duration = WerewolfTailBalance.HOWL_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.BH_HIDER_DISGUISE_BLOCK] = {
    actionBarName = "Morph into the selected block!",
    cooldown = {
        duration = 3,
        id = CooldownId.BH_HIDER_DISGUISE_BLOCK
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.BH_HIDER_TAUNT_SOUND
t1 = {
    actionBarName = "Play a sound to taunt nearby hunters!"
}
t1.actionBarDescription = "+" .. tostring(getHiderCurrency(HiderScoreType.TauntSound)) .. " Coins"
t1.cooldown = {
    duration = 10,
    id = CooldownId.BH_HIDER_TAUNT_SOUND
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.BH_HIDER_TAUNT_FIREWORK
t1 = {
    actionBarName = "Send up a firework to taunt nearby hunters!"
}
t1.actionBarDescription = "+" .. tostring(getHiderCurrency(HiderScoreType.TauntFirework)) .. " Coins"
t1.cooldown = {
    duration = 20,
    id = CooldownId.BH_HIDER_TAUNT_FIREWORK
}
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.BH_HIDER_INVISIBLITY
t1 = {}
t1.actionBarName = "Turn invisible for " .. tostring(BlockHuntConfig.HIDER_INVISIBLITY_DURATION) .. " second" .. (BlockHuntConfig.HIDER_INVISIBLITY_DURATION > 1 and "s" or "") .. "."
t1.cooldown = {
    duration = 120,
    id = CooldownId.BH_HIDER_INVISIBLITY
}
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.WARLOCK_LINK] = {
    actionBarName = "Link target",
    cooldown = {
        duration = 0.5,
        id = CooldownId.WARLOCK
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
SPIRIT_CATCHER_RECALL = AbilityId.CAT_POUNCE
t1 = {
    actionBarName = "Pounce"
}
t1.actionBarDescription = "Pounce using " .. tostring(CatBalance.POUNCE_STAMINA_COST) .. " stamina. Wall climbing shares this stamina."
t1.cooldown = {
    id = CooldownId.CAT_POUNCE,
    duration = CatBalance.POUNCE_COOLDOWN
}
t1.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.SILENCE
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.CAT_POUNCE
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SORCERER_EXPLOSION_TIER_1
t1 = {
    actionBarName = "Charge Explosive Comet (Lv1)"
}
t1.actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).numTotalCrystalsReq) .. " crystals"
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
t1.cooldown = {
    duration = 1,
    id = CooldownId.SORCERER_EXPLOSION
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).abilityIcon
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SORCERER_EXPLOSION_TIER_2
t1 = {
    actionBarName = "Charge Explosive Comet (Lv2)"
}
t1.actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).numTotalCrystalsReq) .. " crystals"
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
t1.cooldown = {
    duration = 1,
    id = CooldownId.SORCERER_EXPLOSION
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SORCERER_EXPLOSION_TIER_3
t1 = {
    actionBarName = "Charge Explosive Comet (Lv3)"
}
t1.actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).numTotalCrystalsReq) .. " crystals"
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
t1.cooldown = {
    duration = 1,
    id = CooldownId.SORCERER_EXPLOSION
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SORCERER_EXPLOSION_TIER_4
t1 = {
    actionBarName = "Charge Explosive Comet (Lv4)"
}
t1.actionBarDescription = "Collect alchemy crystals to use this ability. Upgrade to the next level at " .. tostring(SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).numTotalCrystalsReq - SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).numTotalCrystalsReq) .. " crystals"
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
t1.cooldown = {
    duration = 1,
    id = CooldownId.SORCERER_EXPLOSION
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.SORCERER_EXPLOSION_TIER_5] = {
    actionBarName = "Charge Explosive Comet (Lv5)",
    actionBarDescription = "Collect alchemy crystals to use this ability",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 1,
        id = CooldownId.SORCERER_EXPLOSION
    }
}
v1[AbilityId.SORCERER_PROJECTILE_FIRE] = {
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
v1[AbilityId.SORCERER_PROJECTILE_CANCEL] = {
    actionBarName = "Cancel",
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.ui.abilities.ability_cancel_icon
        }
    }
}
v1[AbilityId.SORCERER_EXPLOSION_HALLOWEEN] = {
    actionBarName = "Charge Explosive Comet",
    blockingStatusEffects = { StatusEffectType.SILENCE },
    cooldown = {
        duration = 10,
        id = CooldownId.SORCERER_EXPLOSION_HALLOWEEN
    }
}
v1[AbilityId.STEAM_ENGINEER_OVERCLOCK] = {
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
v1[AbilityId.SLIME_CYCLE] = {
    actionBarName = "Cycle Slime",
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.SLIME_DIRECT] = {
    actionBarName = "Direct/Recall Slime",
    cooldown = {
        duration = 1,
        id = CooldownId.SLIME_DIRECT
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.BLOCK_STOMP] = {
    actionBarName = "Block Stomp",
    requirements = { terraGroundRequirement },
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
v1[AbilityId.BLOCK_KICK] = {
    actionBarName = "Block Kick",
    requirements = { terraBlockRequirement, terraGroundRequirement },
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
v1[AbilityId.SNOWBALL_LAUNCHER_CYCLE] = {
    actionBarName = "Switch Launcher Mode"
}
v1[AbilityId.DEFENDER_SCANNER_CYCLE] = {
    actionBarName = "Switch Scanner Mode"
}
v1[AbilityId.TRAIN_WHISTLE] = {
    actionBarName = "Whistle",
    cooldown = {
        duration = 2,
        id = CooldownId.TRAIN_WHISTLE
    }
}
v1[AbilityId.ELK_SUMMON] = {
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
v1[AbilityId.ELK_MOUNTED] = {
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
v1[AbilityId.ELK_ANTLER_UPPERCUT] = {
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
v1[AbilityId.ELK_DISMISS] = {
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
v1[AbilityId.DRAGON_SWORD] = {
    actionBarName = "Dragon Sword",
    cooldown = {
        duration = 2,
        id = CooldownId.DRAGON_SWORD
    }
}
v1[AbilityId.DRAGON_SWORD_ULT] = {
    actionBarName = "Dragon Sword Ult",
    cooldown = {
        duration = 15,
        id = CooldownId.DRAGON_SWORD_ULT
    }
}
v1[AbilityId.WORLD_GUARD_RADIAL_WHEEL] = {
    actionBarName = "World Guard",
    clientPredictUseAbility = true
}
v1[AbilityId.ICE_QUEEN] = {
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
v1[AbilityId.HERO_WAND_HEAL] = {
    actionBarName = "Wand Heal Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.HERO_WAND_HEAL
    }
}
v1[AbilityId.VILLAIN_WAND_HEAL] = {
    actionBarName = "Wand Heal Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.VILLAIN_WAND_HEAL
    }
}
v1[AbilityId.HERO_WAND_BUBBLE] = {
    actionBarName = "Wand Bubble Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.HERO_WAND_BUBBLE
    }
}
v1[AbilityId.VILLAIN_WAND_BUBBLE] = {
    actionBarName = "Wand Bubble Cast",
    cooldown = {
        duration = 5,
        id = CooldownId.VILLAIN_WAND_BUBBLE
    }
}
v1[AbilityId.MORTAR] = {
    actionBarName = "Dragon Mortar",
    cooldown = {
        duration = 0.1,
        id = CooldownId.MORTAR
    }
}
v1[AbilityId.ACTIVATE_FALCON_INDICATOR] = {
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
v1[AbilityId.SEND_FALCON] = {
    actionBarName = "Send Falcon",
    cooldown = {
        duration = 0.5,
        id = CooldownId.SEND_FALCON
    }
}
v1[AbilityId.RECALL_FALCON] = {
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
v1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_1] = {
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
v1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_2] = {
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
v1[AbilityId.MENDING_CANOPY_STAFF_MANA_TIER_3] = {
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
v1[AbilityId.MENDING_CANOPY_STAFF_CHARGE_ENABLED] = {
    actionBarName = "Charge Staff",
    cooldown = {
        duration = 1,
        id = CooldownId.MENDING_CANOPY_STAFF_CHARGE_ENABLED
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.MENDING_CANOPY_STAFF_CHARGE_DISABLED] = {
    actionBarName = "Stop Charging Staff",
    cooldown = {
        duration = 1,
        id = CooldownId.MENDING_CANOPY_STAFF_CHARGE_DISABLED
    }
}
v1[AbilityId.MENDING_CANOPY_STAFF_OVERCHARGE] = {
    actionBarName = "Overcharge Staff",
    cooldown = {
        duration = 60,
        id = CooldownId.MENDING_CANOPY_STAFF_OVERCHARGE
    }
}
v1[AbilityId.TINKER_SELF_REPAIR] = {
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
v1[AbilityId.TINKER_SELF_DESTRUCTION] = {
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
v1[AbilityId.DRONE_SPEED_BOOST] = {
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
SPIRIT_CATCHER_RECALL = AbilityId.ROCKET_DETONATE
t1 = {
    actionBarName = "Rocket Boost"
}

local t3 = {
    id = CooldownId.ROCKET_DETONATE_COOLDOWN
}

if RunService:IsStudio() then
    t3.duration = 3
else
    t3.duration = AgniKitUtil.ROCKET_ABILITY_COOLDOWN
end

t1.cooldown = t3
t1.blockingStatusEffects = {
    StatusEffectType.GROUNDED,
    StatusEffectType.FROSTED,
    StatusEffectType.ZAPPED_3,
    StatusEffectType.SILENCE
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.AGNI_ROCKET
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.WHIRLING_DEATH] = {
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
v1[AbilityId.DISRUPTOR_EXPLOSION_EMP] = {
    actionBarName = "Disruptor EMP",
    cooldown = {
        duration = 12,
        id = CooldownId.DISRUPTOR_EXPLOSION
    }
}
v1[AbilityId.PROWLER_MARK] = {
    actionBarName = "Prowler's Mark",
    cooldown = {
        duration = 20,
        id = CooldownId.PROWLER_MARK
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.TINKER_SUMMON
t1 = {
    actionBarName = "Summon Talos Mech"
}
t3 = {
    id = CooldownId.TINKER_SUMMON
}
t3.duration = RunService:IsStudio() and 3 or 15
t1.cooldown = t3
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.VOID_TINKER_MECH
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.STYX_RESPAWN] = {
    actionBarName = "Respawn Early",
    cooldown = {
        duration = 1,
        id = CooldownId.STYX_RESPAWN
    }
}
v1[AbilityId.SWAP_HOT_POTATO_MODE] = {
    actionBarName = "Swap Hot Potato Mode",
    cooldown = {
        duration = 1,
        id = CooldownId.SWAP_HOT_POTATO_MODE
    }
}
v1[AbilityId.ELECTRIFY_JELLYFISH] = {
    actionBarName = "Electrify Jellyfish",
    actionBarDescription = "Enemies near Marina's jellyfish are electrified, taking damage. The more jellyfish that are connected, the more damage they will do.",
    cooldown = {
        duration = 9,
        id = CooldownId.ELECTRIFY_JELLYFISH
    }
}
v1[AbilityId.JELLYFISH_MOUNT_SWAP_COLOR] = {
    actionBarName = "Swap Color",
    cooldown = {
        duration = 1,
        id = CooldownId.JELLYFISH_MOUNT_SWAP_COLOR
    }
}
v1[AbilityId.TRINITY_SWAP_FORM] = {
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
SPIRIT_CATCHER_RECALL = AbilityId.OPEN_BLACK_MARKET
t1 = {
    actionBarName = "Open Black Market",
    disableAfterUse = true
}
t1.actionBarDescription = "Summons the black market in front of you. You receive " .. tostring((math.round(BlackMarketeerBalance.BLACK_MARKET_PROFIT_PERCENT * 10))) .. "% of the profits"
t3 = {
    id = CooldownId.OPEN_BLACK_MARKET
}

if RunService:IsStudio() then
    t3.duration = 2
else
    t3.duration = BlackMarketeerBalance.BLACK_MARKET_OPEN_SHOP_COOLDOWN
end

t1.cooldown = t3
t1.enableAbilityOnUse = AbilityId.CLOSE_BLACK_MARKET
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.OPEN_BLACK_MARKET_ABILITY_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.CLOSE_BLACK_MARKET
t1 = {
    actionBarName = "Close Black Market",
    disableAfterUse = true
}
t3 = {
    id = CooldownId.CLOSE_BLACK_MARKET
}

if RunService:IsStudio() then
    t3.duration = 2
else
    t3.duration = BlackMarketeerBalance.BLACK_MARKET_CLOSE_SHOP_COOLDOWN
end

t1.cooldown = t3
t1.enableAbilityOnUse = AbilityId.OPEN_BLACK_MARKET
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.CLOSE_BLACK_MARKET_ABILITY_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.ENABLE_LIFE_FORCE_ATTACK] = {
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
v1[AbilityId.DISABLE_LIFE_FORCE_ATTACK] = {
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
v1[AbilityId.CONSUME_LIFE_FORCE] = {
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
v1[AbilityId.REBELLION_AURA_SWAP] = {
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
v1[AbilityId.REBELLION_SHIELD] = {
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
v1[AbilityId.SUMMONER_ACTIVATE_INDICATOR] = {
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
v1[AbilityId.SUMMONER_START_CHARGING] = {
    actionBarName = "Summon",
    cooldown = {
        id = CooldownId.SUMMONER_START_CHARGING,
        duration = SummonerKitBalance.SPELL_COOLDOWN
    }
}
v1[AbilityId.SUMMONER_FINISH_CHARGING] = {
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
v1[AbilityId.OPEN_TOURNAMENT_TEAM_UI_TEST] = {
    actionBarName = "OPEN TEAM UI"
}
SPIRIT_CATCHER_RECALL = AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS
t1 = {
    actionBarName = "Summon Spiders"
}
t1.requirements = {
    {
        text = "Place a web nearby",
        isMet = function(p1) -- isMet | line: 1659
            -- upvalues: SpiderQueenUtil (copy)
            return SpiderQueenUtil:hasNearbyWeb(p1)
        end,
        color = SpiderQueenUtil.AlliedWebColor
    }
}
t1.blockingStatusEffects = { StatusEffectType.SILENCE }
t1.cooldown = {
    duration = 10,
    id = CooldownId.SPIDER_QUEEN_SUMMON_SPIDERS
}
t1.triggerConfig = {
    abilityType = "KitSecondary",
    abilityButton = {
        icon = BedwarsImageId.SPIDER_QUEEN_SUMMON_SPIDERS_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM] = {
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
        getExtraData = function() -- getExtraData | line: 1689
        end
    }
}
v1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE] = {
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
v1[AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL] = {
    actionBarName = "Cancel Web Bridge",
    triggerConfig = {
        abilityType = "KitTertiary",
        abilityButton = {
            icon = images.ui.abilities.ability_cancel_icon
        }
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE
t1 = {
    actionBarName = "Knockback Strike"
}
t1.actionBarDescription = "Spend " .. tostring(HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_LIFE_FORCE_COST) .. " life force. Your next hit deals +" .. tostring(HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_DAMAGE_PERCENT) .. "% damage and knocks the enemy far back."
t1.cooldown = {
    duration = 1,
    id = CooldownId.HALLOWEEN_NAZAR_KNOCKBACK_STRIKE
}
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.KNOCKBACK_STRIKE
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.HALLOWEEN_VIEW_ABILITIES] = {
    actionBarName = "See current upgrades",
    triggerConfig = {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.EYE_SOLID
        }
    }
}
v1[AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE] = {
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
v1[AbilityId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE] = {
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
v1[AbilityId.SUMMON_ATTACK_SPIRIT] = {
    actionBarName = "Summon Attack Spirit",
    actionBarDescription = "Use a summon stone to summon a spirit that specializes in attacking.",
    requirements = summonSpiritRequirements,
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
v1[AbilityId.SUMMON_HEAL_SPIRIT] = {
    actionBarName = "Summon Heal Spirit",
    actionBarDescription = "Use a summon stone to summon a spirit that specializes in healing.",
    requirements = summonSpiritRequirements,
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
v1[AbilityId.CHANGE_SPIRIT_AFFINITY] = {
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
SPIRIT_CATCHER_RECALL = AbilityId.YETI_GLACIAL_ROAR
t1 = {
    actionBarName = "Glacial Roar",
    cooldown = {
        duration = 35,
        id = CooldownId.YETI_ABILITY
    }
}
t1.actionBarDescription = "Freeze nearby blocks and become Enraged for " .. tostring(YetiBalance.ENRAGE_DURATION) .. "s. Move faster and mine faster except against beds. Mine " .. tostring(YetiBalance.PRIMAL_STRENGTH_STACKS) .. " frozen blocks while Enraged to boost your next melee hit's knockback. Roar inside your Snow Den to shatter it."
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.YETI_SNOW_DEN
t1 = {
    actionBarName = "Snow Den",
    requirements = {
        {
            text = "Stand on a block",
            isMet = hasSnowDenGround,
            color = Color3.fromRGB(154, 235, 255)
        }
    }
}
t1.actionBarDescription = "While standing on a solid block, surround yourself with a protective Snow Den for " .. tostring(YetiBalance.DEN_DURATION) .. " seconds. Use Glacial Roar inside to shatter it."
t1.cooldown = {
    id = CooldownId.YETI_SNOW_DEN,
    duration = YetiBalance.DEN_COOLDOWN
}
t1.triggerConfig = {
    abilityType = "KitSecondary",
    abilityButton = {
        icon = images.blocks.snow.icon
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.YETI_DISMISS_DEN] = {
    actionBarName = "Dismiss Den",
    actionBarDescription = "Remove your Snow Den without shattering it.",
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = BedwarsImageId.CANCEL
        }
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.FROSTY_SNOW_BOULDER
t1 = {
    actionBarName = "Snow Boulder"
}
t1.requirements = { requireItem(ItemType.FROSTED_SNOWBALL, FrostyBalance.BOULDER_SNOWBALL_COST, "Need " .. tostring(FrostyBalance.BOULDER_SNOWBALL_COST) .. " snowballs") }
t1.cooldown = {
    id = CooldownId.FROSTY_SNOW_BOULDER,
    duration = FrostyBalance.BOULDER_COOLDOWN
}
t1.actionBarDescription = "Pack " .. tostring(FrostyBalance.BOULDER_SNOWBALL_COST) .. " Frosted Snowballs into a boulder that rolls forward and explodes, hitting nearby enemies."
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.ROLLING_SNOW_BOULDER_ABILITY_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SPIRIT_GARDENER_WATER
t1 = {
    actionBarName = "Spirit Transfer",
    actionBarDescription = "Transfer Energy to nearby plants.",
    disableAfterUse = true
}
t3 = {
    id = CooldownId.SPIRIT_GARDENER_WATER
}

if RunService:IsStudio() then
    t3.duration = 1
else
    t3.duration = SpiritGardenerKitBalance.WATER_ABILITY_COOLDOWN
end

t1.cooldown = t3
t1.enableAbilityOnUse = AbilityId.SPIRIT_GARDENER_WATER_CANCEL
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.SPIRIT_GARDENER_WATER_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
SPIRIT_CATCHER_RECALL = AbilityId.SPIRIT_GARDENER_WATER_CANCEL
t1 = {
    actionBarName = "Stop Transfer",
    disableAfterUse = true,
    enableAbilityOnUse = AbilityId.SPIRIT_GARDENER_WATER
}
t3 = {
    id = CooldownId.SPIRIT_GARDENER_WATER_CANCEL
}

if RunService:IsStudio() then
    t3.duration = 1
else
    t3.duration = SpiritGardenerKitBalance.WATER_ABILITY_COOLDOWN
end

t1.cooldown = t3
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = BedwarsImageId.SPIRIT_GARDENER_WATER_CANCEL_ICON
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.FROST_HAMMER_MENU] = {
    actionBarName = "Opens Hammer Upgrades"
}
v1[AbilityId.SKATING_JUMP] = {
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
v1[AbilityId.SKATING_FREEZE] = {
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
v1[AbilityId.BOUNTY_HUNTER_REROLL] = {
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
v1[AbilityId.BOUNTY_HUNTER_1] = {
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
v1[AbilityId.BOUNTY_HUNTER_2] = {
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
v1[AbilityId.BOUNTY_HUNTER_3] = {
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
v1[AbilityId.BOUNTY_HUNTER_4] = {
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
v1[AbilityId.VOID_HUNTER_MARK] = {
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
v1[AbilityId.VOID_HUNTER_DETONATE] = {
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
v1[AbilityId.VOID_WALKER_WARP] = {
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
v1[AbilityId.VOID_WALKER_REWIND] = {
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
v1[AbilityId.YUZI_DRAGON_FIRE_BREATH_WIN_EFFECT] = {
    actionBarName = "Fire Breath"
}
voidKnightProgressRequirement = AbilityId.MELODY_HEAL
terraGroundRequirement = {
    actionBarName = "Heal",
    clientPredictUseAbility = true,
    cooldown = {
        id = CooldownId.MELODY,
        duration = MelodyKitBalance.HEAL_COOLDOWN
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
terraBlockRequirement = {}
requireItem = getItemMeta(ItemType.GUITAR).image

if requireItem == nil then
    requireItem = ""
end

terraBlockRequirement.abilityButton = {
    icon = requireItem
}
terraBlockRequirement.abilityType = "ItemPrimary"
terraGroundRequirement.triggerConfig = terraBlockRequirement
v1[voidKnightProgressRequirement] = terraGroundRequirement
voidKnightProgressRequirement = AbilityId.RAVEN_SPAWN
terraGroundRequirement = {
    actionBarName = "Spawn"
}
terraBlockRequirement = {}
requireItem = getItemMeta(ItemType.RAVEN).image

if requireItem == nil then
    requireItem = ""
end

terraBlockRequirement.abilityButton = {
    icon = requireItem
}
terraBlockRequirement.abilityType = "ItemPrimary"
terraGroundRequirement.triggerConfig = terraBlockRequirement
v1[voidKnightProgressRequirement] = terraGroundRequirement
voidKnightProgressRequirement = AbilityId.RAVEN_DETONATE
terraGroundRequirement = {
    actionBarName = "Detonate"
}
terraBlockRequirement = {}
requireItem = getItemMeta(ItemType.RAVEN).image

if requireItem == nil then
    requireItem = ""
end

terraBlockRequirement.abilityButton = {
    icon = requireItem
}
terraBlockRequirement.abilityType = "ItemPrimary"
terraGroundRequirement.triggerConfig = terraBlockRequirement
v1[voidKnightProgressRequirement] = terraGroundRequirement
v1[AbilityId.CACTUS_FIRE] = {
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
v1[AbilityId.AIRBENDER_TORNADO] = {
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
v1[AbilityId.AIRBENDER_MOVING_TORNADO] = {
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
v1[AbilityId.BERSERKER_RAGE] = {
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
v1[AbilityId.PLACE_SCARAB_HIVE] = {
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
v1[AbilityId.CANCEL_SCARAB_HIVE] = {
    actionBarName = "Cancel"
}
SPIRIT_CATCHER_RECALL = AbilityId.SUMMON_HIVE
t1 = {
    actionBarName = "Cancel"
}
t3 = {
    id = CooldownId.SUMMON_HIVE
}
t3.duration = RunService:IsStudio() and 10 or 30
t1.cooldown = t3
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.BUY_NEXT_DEFENSE_LEVEL] = {
    actionBarName = "Open Defender Menu",
    actionBarDescription = "",
    cooldown = {
        duration = 1,
        id = CooldownId.BUY_NEXT_DEFENSE_LEVEL
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.DEFENDER_KIT_ICON
        }
    },
    blockingStatusEffects = {}
}
v1[AbilityId.BEAST_FORM] = {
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
v1[AbilityId.HAND_GUN] = {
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
v1[AbilityId.FIREWORK_BACKPACK] = {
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
v1[AbilityId.SKELETON_ABILITY] = {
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
v1[AbilityId.SUPER_MELODY_HEAL] = {
    actionBarName = "Tone of Peace",
    actionBarDescription = "Heals nearby allies",
    cooldown = {
        duration = 6,
        reconcilePrediction = false,
        id = CooldownId.SUPER_MELODY_HEAL
    }
}
v1[AbilityId.SUPER_MELODY_ULT] = {
    actionBarName = "Lets Dance!",
    actionBarDescription = "Force nearby enemies to dance",
    cooldown = {
        duration = 20,
        reconcilePrediction = false,
        id = CooldownId.SUPER_MELODY_ULT
    }
}
v1[AbilityId.SUPER_MELODY_AURA] = {
    actionBarName = "Harmonic Tone",
    actionBarDescription = "Continously heal nearby allies and damage enemies",
    cooldown = {
        duration = 15,
        reconcilePrediction = false,
        id = CooldownId.SUPER_MELODY_AURA
    }
}
v1[AbilityId.METEOR_SUMMON] = {
    actionBarName = "Summon Meteor",
    cooldown = {
        duration = 20,
        id = CooldownId.METEOR_CALLER
    },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.ALCHEMIST_ADD_FLOWER] = {
    actionBarName = "Add Flower",
    requirements = { requireIngredient(ItemType.WILD_FLOWER, "Need a flower") },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.ALCHEMIST_ADD_MUSHROOMS] = {
    actionBarName = "Add Mushrooms",
    requirements = { requireIngredient(ItemType.MUSHROOMS, "Need mushrooms") },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.ALCHEMIST_ADD_THORNS] = {
    actionBarName = "Add Thorns",
    requirements = { requireIngredient(ItemType.THORNS, "Need thorns") },
    blockingStatusEffects = { StatusEffectType.SILENCE }
}
v1[AbilityId.FROSTY_GUN_SWAP] = {
    actionBarName = "Swap Weapon Mode",
    actionBarDescription = "Swap Weapon Mode"
}
v1[AbilityId.WATER_GUN_SWAP] = {
    actionBarName = "Swap Weapon Mode",
    actionBarDescription = "Swap Weapon Mode"
}
v1[AbilityId.MERCHANT_REROLL] = {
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
v1[AbilityId.SNOWBAL_RIDER_WIN_EFFECT] = {
    actionBarName = "Drop Exploding Snowball",
    actionBarDescription = "Explodes on impact!",
    cooldown = {
        duration = 3,
        id = CooldownId.SNOWBALL_SHOOT_WINEFFECT
    }
}
v1[AbilityId.SOUL_LINK] = {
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
v1[AbilityId.SOUL_UNLINK] = {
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
v1[AbilityId.NECROMANCER_RECALL_SKELETONS] = {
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
v1[AbilityId.NECROMANCER_SKELETONS_ATTACK] = {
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
v1[AbilityId.NECROMANCER_SWAP] = {
    actionBarName = "Swap Skeleton Type",
    actionBarDescription = "Swap Skeleton Type",
    cooldown = {
        duration = 0.5,
        id = CooldownId.NECROMANCER_SWAP
    }
}
SPIRIT_CATCHER_RECALL = AbilityId.WARRIOR_STRIKE
t1 = {
    actionBarName = "Warrior's Strike",
    actionBarDescription = "Strike nearby enemies. Damage and effects scale off current grit"
}
t3 = {
    id = CooldownId.WARROIR_STRIKE
}
t3.duration = RunService:IsStudio() and 4 or 8
t1.cooldown = t3
t1.triggerConfig = {
    abilityType = "KitPrimary",
    abilityButton = {
        icon = images.ui.abilities.trigger_config_ability_button_icon_4
    }
}
v1[SPIRIT_CATCHER_RECALL] = t1
v1[AbilityId.DRAGON_SLAYER_PUNCH] = {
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
v1[AbilityId.RAVEN_PROJECTILE] = {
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
v1[AbilityId.RAVEN_TRANSFORM] = {
    actionBarName = "Raven Storm",
    actionBarDescription = "Consumes 4 Stack and unleash a raven Storm, damage up to 3 enemies in the area",
    cooldown = {
        duration = 0.5,
        reconcilePrediction = false,
        id = CooldownId.RAVEN_ULT_INDICATOR
    },
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = "rbxassetid://126380321178313"
        }
    }
}
v1[AbilityId.RAVEN_ULT_SEND_REQUEST] = {
    actionBarName = "Exit Demonic Form",
    actionBarDescription = "Exit Demonic Form",
    cooldown = {
        duration = 30,
        id = CooldownId.RAVEN_ULT
    }
}
v1[AbilityId.SANTA_TELEPORT] = {
    actionBarName = "Teleport",
    actionBarDescription = "Teleport to a claimed chimney",
    cooldown = {
        duration = 10,
        id = CooldownId.SANTA_TELEPORT
    },
    triggerConfig = {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = images.kits.santa.abilities.chimney_teleport
        }
    }
}
v1[AbilityId.SANTA_CHIMNEY_CYCLE] = {
    actionBarName = "Cycle Chimney",
    actionBarDescription = "Cycle selected chimney",
    triggerConfig = {
        abilityType = "KitSecondary",
        abilityButton = {
            icon = images.kits.santa.abilities.chimney_cycle
        }
    }
}
v1[AbilityId.GARGOYLE_SWAP_TARGET] = {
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
v1[AbilityId.GARGOYLE_RETURN] = {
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
    AbilityMeta = v1
}
