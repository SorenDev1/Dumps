-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta")
local ArmorEnchantMeta, EnchantMeta = v1.ArmorEnchantMeta, v1.EnchantMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type")
local ArmorEnchantType, WeaponEnchantType = v2.ArmorEnchantType, v2.WeaponEnchantType
local NinjaKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ninja", "ninja-kit-balance").NinjaKitBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MarkupUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "markup", "markup-util").MarkupUtil
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local PvPArenaAugmentCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-category").PvPArenaAugmentCategory
local PvPArenaAugmentClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-class").PvPArenaAugmentClass
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType

local function f(p1) -- line: 19
    return p1
end

local function getTable(p2) -- line: 22
    return p2
end

local t1 = {
    [PvPArenaAugmentType.INVISIBILITY_JUTSU] = {
        displayName = "Invisibility Jutsu",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 28
            -- upvalues: NinjaKitBalance (copy)
            return {
                duration = NinjaKitBalance.INVISIBILITY_DURATION
            }
        end,
        description = function(p3) -- description | line: 33
            return "When struck by a melee attack, become invisible for the next [g]" .. tostring(p3.duration) .. "[/g] seconds."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = StatusEffectMeta[StatusEffectType.NINJA_INVISIBLE].image
    },
    [PvPArenaAugmentType.FLEET_FOOTED] = {
        displayName = "Fleet Footed",
        rarityWeight = 1,
        config = function() -- config | line: 44
            return {
                speedMultiplier = 1.2
            }
        end,
        description = function(p4) -- description | line: 49
            return "Increase speed by [g]+" .. tostring((math.abs((math.round((1 - p4.speedMultiplier) * 100))))) .. "%[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.STAT,
        image = StatusEffectMeta[StatusEffectType.SPEED_BOOST].image
    },
    [PvPArenaAugmentType.BULK_UP] = {
        displayName = "Bulk Up",
        rarityWeight = 1,
        config = function() -- config | line: 59
            return {
                maxHealthIncrease = 10
            }
        end,
        description = function(p5) -- description | line: 64
            return "Increase max health by [g]+" .. tostring(p5.maxHealthIncrease) .. "[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.STAT,
        image = BedwarsImageId.INFECTED_HEALTH
    },
    [PvPArenaAugmentType.TRIUMPH] = {
        displayName = "Triumph",
        rarityWeight = 1,
        config = function() -- config | line: 74
        end,
        description = function(_) -- description | line: 75
            return "Winning a match regen 5 team health."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.INFECTED_HEALTH
    },
    [PvPArenaAugmentType.BULLY] = {
        displayName = "Bully",
        rarityWeight = 1,
        config = function() -- config | line: 85
        end,
        description = function(_) -- description | line: 86
            return "Gain a stack of bully whenever you Kill a player. When you lose, lose stacks and gain reward based on the stacks"
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.HAND_FIST_ICON
    },
    [PvPArenaAugmentType.INVEST] = {
        displayName = "Invest",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 96
            return {
                interestPercentage = 5
            }
        end,
        description = function(p8) -- description | line: 101
            return "Gain [g]+" .. tostring(p8.interestPercentage) .. "%[/g] interest each round based on your unspent gold."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.PLUNDER_ELEMENT
    },
    [PvPArenaAugmentType.PROJECTILE_DAMAGE] = {
        displayName = "Projectile Damage",
        rarityWeight = 1,
        config = function() -- config | line: 112
            return {
                damagePercentIncrease = 20
            }
        end,
        description = function(p9) -- description | line: 117
            return "Increase damage of projectiles by [g]+" .. tostring(p9.damagePercentIncrease) .. "%[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.STAT,
        image = BedwarsImageId.BOW_ARROW_ICON_SOLID
    },
    [PvPArenaAugmentType.SWORD_DAMAGE] = {
        displayName = "Sword Damage",
        rarityWeight = 1,
        config = function() -- config | line: 127
            return {
                damagePercentIncrease = 10
            }
        end,
        description = function(p10) -- description | line: 132
            return "Increase damage of swords by [g]+" .. tostring(p10.damagePercentIncrease) .. "%[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.STAT,
        image = BedwarsImageId.SWORD_ICON
    },
    [PvPArenaAugmentType.HEALTH_REGEN] = {
        displayName = "Health Regen",
        rarityWeight = 1,
        config = function() -- config | line: 142
            return {
                healthGainedPerSecond = 1
            }
        end,
        description = function(p11) -- description | line: 147
            return "Regenerate [g]+" .. tostring(p11.healthGainedPerSecond) .. "[/g] health per second."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.INFECTED_HEALTH
    },
    [PvPArenaAugmentType.WEAPON_MASTER] = {
        displayName = "Weapon Master",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 157
        end,
        description = function(_) -- description | line: 158
            return "Gain a random temporary special weapon everyround."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = BedwarsImageId.SWORD_ICON
    },
    [PvPArenaAugmentType.DECAYING_SHIELD] = {
        displayName = "Decaying Shield",
        rarityWeight = 1,
        config = function() -- config | line: 169
            return {
                initialShieldAmount = 25
            }
        end,
        description = function(p13) -- description | line: 174
            return "At the start of each round, receive a [g]+" .. tostring(p13.initialShieldAmount) .. "[/g] shield that decays over time."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.SHIELD_GEN_ELEMENT
    },
    [PvPArenaAugmentType.BAKERS_DELIGHT] = {
        displayName = "Baker's Delight",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 184
            return {
                appleAmount = 2,
                pieAmount = 1
            }
        end,
        description = function(p14) -- description | line: 190
            return "At the start of each round, receive " .. tostring(p14.appleAmount) .. " apples and " .. tostring(p14.pieAmount) .. " speed pie."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.APPLE).image
    },
    [PvPArenaAugmentType.RESOURCEFUL] = {
        displayName = "Resourceful",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 201
            return {
                percentGainedResources = 20
            }
        end,
        description = function(p15) -- description | line: 206
            return "Receive an additional [g]+" .. tostring(p15.percentGainedResources) .. "%[/g] resources upon collection."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.GIFTS_SOLID
    },
    [PvPArenaAugmentType.SHOPPING_SPREE] = {
        displayName = "Shopping Spree",
        rarityWeight = 1,
        config = function() -- config | line: 217
            return {
                shopDiscountPercentPerStack = 5,
                minimumPriceMultiplier = 0.2
            }
        end,
        description = function(p16) -- description | line: 223
            return "Get [g]" .. tostring(p16.shopDiscountPercentPerStack) .. "%[/g] shop discount on every item."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.PLUNDER_ELEMENT
    },
    [PvPArenaAugmentType.TARGETED_STRIKE] = {
        displayName = "Targeted Strike",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 233
            return {
                markedPercentDamageIncrease = 20
            }
        end,
        description = function(p17) -- description | line: 238
            return "Projectiles will mark a single enemy. Marked enemies take [g]+" .. tostring(p17.markedPercentDamageIncrease) .. "%[/g] more damage."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.TURRET_CROSSHAIR
    },
    [PvPArenaAugmentType.TERRA_KICK] = {
        displayName = "Block-wondo",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 249
            return {}
        end,
        description = function(_) -- description | line: 252
            return "Get Terra's [g]block kick ability[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.BLOCK_KICK
    },
    [PvPArenaAugmentType.ELEKTRA_DASH] = {
        displayName = "Electric Dashes",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 263
            return {}
        end,
        description = function(_) -- description | line: 266
            return "Get an [g]Elektra Dash[/g] ability."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.ELECTRIC_DASH_ICON
    },
    [PvPArenaAugmentType.VOID_REGENT_AXE] = {
        displayName = "Axe of Doom",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 277
            return {}
        end,
        description = function(_) -- description | line: 280
            return "Receive a [g]Void Axe[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.VOID_AXE).image
    },
    [PvPArenaAugmentType.DWARF] = {
        displayName = "Dwarf",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 291
            return {
                walkSpeedMultiplier = 1.4,
                maxHealthMultiplier = 0.7,
                sizeMultiplier = 0.7
            }
        end,
        description = function(p21) -- description | line: 298
            return "Become [g]+" .. tostring((math.abs((math.round((1 - p21.sizeMultiplier) * 100))))) .. "%[/g] smaller, move [g]+" .. tostring((math.abs((math.round((1 - p21.walkSpeedMultiplier) * 100))))) .. "%[/g] faster, but lose [r]-" .. tostring((math.abs((math.round((1 - p21.maxHealthMultiplier) * 100))))) .. "%[/r] health."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.STAT
    },
    [PvPArenaAugmentType.GOLIATH] = {
        displayName = "Goliath",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 308
            return {
                walkSpeedMultiplier = 0.8,
                maxHealthMultiplier = 1.5,
                sizeMultiplier = 1.3
            }
        end,
        description = function(p22) -- description | line: 315
            return "Become [g]+" .. tostring((math.abs((math.round((1 - p22.sizeMultiplier) * 100))))) .. "%[/g] larger, gaining [g]+" .. tostring((math.abs((math.round((1 - p22.maxHealthMultiplier) * 100))))) .. "%[/g] health, but move [r]-" .. tostring((math.abs((math.round((1 - p22.walkSpeedMultiplier) * 100))))) .. "%[/r] slower."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.STAT
    },
    [PvPArenaAugmentType.MELODY_GUITAR] = {
        displayName = "Rhythm of the Heart",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 325
            return {}
        end,
        description = function(_) -- description | line: 328
            return "Receive a [g]Melody Guitar[/g]. Play a tune that heals a nearby ally."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.GUITAR).image,
        soloModify = {
            disabled = true
        }
    },
    [PvPArenaAugmentType.FOREST_ENCHANT] = {
        displayName = "Forest Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 342
            return {}
        end,
        description = function(_) -- description | line: 345
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Forest[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.FOREST].description
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.FOREST].image
    },
    [PvPArenaAugmentType.STATIC_ENCHANT] = {
        displayName = "Static Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 356
            return {}
        end,
        description = function(_) -- description | line: 359
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Static[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.STATIC].description
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.STATIC].image
    },
    [PvPArenaAugmentType.CLOUD_ENCHANT] = {
        displayName = "Cloud Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 370
            return {}
        end,
        description = function(_) -- description | line: 373
            -- upvalues: ArmorEnchantMeta (copy), ArmorEnchantType (copy)
            return "Gain [n]Cloud[/n] Enchant. " .. ArmorEnchantMeta[ArmorEnchantType.CLOUD].description
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = ArmorEnchantMeta[ArmorEnchantType.CLOUD].image
    },
    [PvPArenaAugmentType.LIFESTEAL_ENCHANT] = {
        displayName = "Lifesteal Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 384
            return {}
        end,
        description = function(_) -- description | line: 387
            return "Gain [n]Lifesteal[/n] Enchant. Your attacks heal you for a percentage of the damage you deal."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = BedwarsImageId.LIFE_STEAL_ELEMENT
    },
    [PvPArenaAugmentType.FIRE_ENCHANT] = {
        displayName = "Fire Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 398
            return {}
        end,
        description = function(_) -- description | line: 401
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Fire[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.FIRE].description
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.FIRE].image
    },
    [PvPArenaAugmentType.BERSERKER_ENCHANT] = {
        displayName = "Berserker Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 412
            return {}
        end,
        description = function(_) -- description | line: 415
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Berserker[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.BERSERKER].description
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.BERSERKER].image
    },
    [PvPArenaAugmentType.CRITICAL_STRIKE_ENCHANT] = {
        displayName = "Critical Strike Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 426
            return {}
        end,
        description = function(_) -- description | line: 429
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Critical Strike[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.CRITICAL_STRIKE].description
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.CRITICAL_STRIKE].image
    },
    [PvPArenaAugmentType.EXECUTE_ENCHANT] = {
        displayName = "Execute Enchant",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 440
            return {}
        end,
        description = function(_) -- description | line: 443
            -- upvalues: EnchantMeta (copy), WeaponEnchantType (copy)
            return "Gain [n]Execute[/n] Enchant. " .. EnchantMeta[WeaponEnchantType.EXECUTE].description
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ENCHANT,
        image = EnchantMeta[WeaponEnchantType.EXECUTE].image
    },
    [PvPArenaAugmentType.TESLA] = {
        displayName = "Electric",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 454
            return {}
        end,
        description = function(_) -- description | line: 457
            return "Unlock tesla traps in the shop."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.TESLA_TRAP).image
    },
    [PvPArenaAugmentType.FLOWER_BOW] = {
        displayName = "Flower Power",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 468
            return {}
        end,
        description = function(_) -- description | line: 471
            return "Gain a [g]flower bow[/g] and unlocks flower projectiles weapons in shop."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ITEM
    },
    [PvPArenaAugmentType.TRIPLE_SHOT] = {
        displayName = "Triple Threat",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 481
            return {}
        end,
        description = function(_) -- description | line: 484
            return "Gain the ability to load and shoot three projectiles from bows."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.BOW_ARROW_ICON_SOLID
    },
    [PvPArenaAugmentType.SHIELDER] = {
        displayName = "Back at Ya!",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 495
            return {}
        end,
        description = function(_) -- description | line: 498
            return "Gain an [g]Infernal Shield[/g] that will reflect incoming projectiles."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.INFERNAL_SHIELD).image
    },
    [PvPArenaAugmentType.FLY] = {
        displayName = "Sky's the Limit",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 509
            return {}
        end,
        description = function(_) -- description | line: 512
            return "Gain a [g]flying backpack[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.FLYING_BACKPACK).image
    },
    [PvPArenaAugmentType.SPIKEY_SPIKES] = {
        displayName = "Spiky Spike",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 523
            return {}
        end,
        description = function(_) -- description | line: 526
            return "Gain a [g]spike shell backpack[/g] that reflects damage on melee attacks."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.SPIKE_SHELL_BACKPACK).image
    },
    [PvPArenaAugmentType.GOLDEN_APPLE] = {
        displayName = "Golden Bite",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 537
            return {}
        end,
        description = function(_) -- description | line: 540
            return "Gain a [g]golden apple[/g] when you respawn. Consuming it grants large amount of health and a regen buff."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.GOLDEN_APPLE).image
    },
    [PvPArenaAugmentType.AXOLOTL] = {
        displayName = "Axolotl Defense",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 551
            return {}
        end,
        description = function(_) -- description | line: 554
            return "Gain [g]axolotls[/g] grants shield, health regen and damage."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.PASSIVE
    },
    [PvPArenaAugmentType.AERY] = {
        displayName = "Trainer",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 564
            return {}
        end,
        description = function(_) -- description | line: 567
            return "Killing an enemy will permanently increase your damage."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = BedwarsImageId.BUTTERFLY_RENDER
    },
    [PvPArenaAugmentType.MINER] = {
        displayName = "Digging Deeper",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 578
            return {}
        end,
        description = function(_) -- description | line: 581
            return "Killing an enemy will turn them into a statue, breaking it will grant gold."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE
    },
    [PvPArenaAugmentType.SEAHORSE] = {
        displayName = "Best buddy",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 591
            return {}
        end,
        description = function(_) -- description | line: 594
            return "Gain a [g]seahorse[/g] that progressively grows stronger with kills and over the rounds. Your buddy will attack enemies and heal your team."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.PASSIVE
    },
    [PvPArenaAugmentType.SHARED_HEALING] = {
        displayName = "Healing Bond",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 604
            return {
                healingMultiplier = 0.5
            }
        end,
        description = function(p43) -- description | line: 609
            return "Whenever you heal, your nearby teammate also receive [g]+" .. tostring((math.round(p43.healingMultiplier * 100))) .. "%[/g] of the healing."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        soloModify = {
            disabled = true
        },
        image = BedwarsImageId.HEART
    },
    [PvPArenaAugmentType.BARBARIAN] = {
        displayName = "Barbaric Rage",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 622
            return {}
        end,
        description = function(_) -- description | line: 625
            return "Stack rage by damaging players, the more rage the better your sword. You keep your current sword."
        end,
        augmentCategory = PvPArenaAugmentCategory.GOLD,
        augmentClass = PvPArenaAugmentClass.PASSIVE,
        image = getItemMeta(ItemType.RAGEBLADE).image
    },
    [PvPArenaAugmentType.COBALT] = {
        displayName = "Recharge",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 636
            return {}
        end,
        description = function(_) -- description | line: 639
            return "Drop batteries that will grant you a [g]shield[/g] and [g]health regen[/g]."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.PASSIVE
    },
    [PvPArenaAugmentType.MARROW] = {
        displayName = "Catch Me If You Can!",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 649
            return {}
        end,
        description = function(_) -- description | line: 652
            return "Leave a trail of [g]poison cloud[/g] that will slow enemies and deal damage over time."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.SKELETON_KIT_ABILITY_ICON
    },
    [PvPArenaAugmentType.FORTUNA] = {
        displayName = "Heart of the Cards",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 663
            return {}
        end,
        description = function(_) -- description | line: 666
            return "Gain and upgrade [g]card throwing ability[/g] from damaging players."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.CARD_THROW
    },
    [PvPArenaAugmentType.EVELYNN] = {
        displayName = "Sharp Spirits",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 677
            return {}
        end,
        description = function(_) -- description | line: 680
            return "Drop a [g]spirit dagger[/g] when damaging an enemy. Picking it up will instantly teleport and gain an attack buff for a short duration."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = getItemMeta(ItemType.SPIRIT_DAGGER).image
    },
    [PvPArenaAugmentType.TRIXIE] = {
        displayName = "Riftwalking",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 691
            return {}
        end,
        description = function(_) -- description | line: 694
            return "Gain [g]riftwalk ability[/g] and warp ahead and create a portal that you can return to later. Gives you Rift Madness."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.VOID_WALKER_REWIND_ICON
    },
    [PvPArenaAugmentType.MARTIN] = {
        displayName = "Cactus Splines",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 705
            return {}
        end,
        description = function(_) -- description | line: 708
            return "Gain a [g]cactus ability[/g] that siphons life essence from nearby enemies and converts it to max HP permanently."
        end,
        augmentCategory = PvPArenaAugmentCategory.PRISMATIC,
        augmentClass = PvPArenaAugmentClass.ABILITY,
        image = BedwarsImageId.CACTUS_BALL
    },
    [PvPArenaAugmentType.LASSO] = {
        displayName = "Wrangler",
        rarityWeight = 1,
        unique = true,
        config = function() -- config | line: 719
            return {}
        end,
        description = function(_) -- description | line: 722
            return "Gain [g]lasso[/g] that can be used to bring enemies to you."
        end,
        augmentCategory = PvPArenaAugmentCategory.SILVER,
        augmentClass = PvPArenaAugmentClass.ITEM,
        image = getItemMeta(ItemType.LASSO).image
    }
}

return {
    getPvPArenaAugmentMeta = function(p52) -- getPvPArenaAugmentMeta | line: 732
        -- upvalues: t1 (copy)
        return t1[p52]
    end,
    getPvPArenaAugmentConfig = function(p53) -- getPvPArenaAugmentConfig | line: 735
        -- upvalues: t1 (copy)
        return t1[p53].config()
    end,
    getPvPArenaAugmentDescription = function(p54, p55) -- getPvPArenaAugmentDescription | line: 743
        -- upvalues: MarkupUtil (copy), t1 (copy)
        local v31 = t1[p54]
        local v32 = t1[p54].config()

        if p55 then
            if type(v31.description) == "function" then
                return MarkupUtil:removeMarkup(v31.description(v32))
            end

            return MarkupUtil:removeMarkup(v31.description)
        end

        if type(v31.description) == "function" then
            return MarkupUtil:transformMarkup(v31.description(v32))
        end

        return MarkupUtil:transformMarkup(v31.description)
    end,
    PVP_ARENA_AUGMENT_META = t1
}
