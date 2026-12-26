-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local CursedCoffinBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cursed-coffin-balance").CursedCoffinBalance
local FrankensteinCurseBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frankenstein-curse-balance").FrankensteinCurseBalance
local FrostyBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-balance").FrostyBalance
local InfernalShieldBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "infernal-shield-balance").InfernalShieldBalance
local SpiderQueenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "spider-queen-balance").SpiderQueenBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta")
local ArmorEnchantMeta, EnchantMeta, ToolEnchantMeta = v1.ArmorEnchantMeta, v1.EnchantMeta, v1.ToolEnchantMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type")
local ArmorEnchantType, ToolEnchantType, WeaponEnchantType = v2.ArmorEnchantType, v2.ToolEnchantType, v2.WeaponEnchantType
local HEAL_SLIME_INTERVAL_SECONDS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "slime-tamer", "slime-util").HEAL_SLIME_INTERVAL_SECONDS
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_VARIANT_BLESSING_DAMAGE_PERCENT_INCREASE, SPIRIT_GOLEM_BLESSING_MAX_HEAL_PERCENT, SPIRIT_GOLEM_BLESSING_TICK_RATE, TITAN_BLESSING_DAMAGE_PERCENT_INCREASE = v3.GOLEM_VARIANT_BLESSING_DAMAGE_PERCENT_INCREASE, v3.SPIRIT_GOLEM_BLESSING_MAX_HEAL_PERCENT, v3.SPIRIT_GOLEM_BLESSING_TICK_RATE, v3.TITAN_BLESSING_DAMAGE_PERCENT_INCREASE
local TITAN_BLESSING_RECALL_REDUCTION, VOID_GOLEM_TRUE_DAMAGE_PERCENT = v3.TITAN_BLESSING_RECALL_REDUCTION, v3.VOID_GOLEM_TRUE_DAMAGE_PERCENT
local VisualizerCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "visualizer", "visualizer-type").VisualizerCategory
local StatusEffectCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-category").StatusEffectCategory
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType

return {
    StatusEffectMeta = {
        [StatusEffectType.ENCHANT_FIRE] = {
            displayName = "Fire Enchant",
            image = BedwarsImageId.FIRE_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.FIRE].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.Fire
        },
        [StatusEffectType.ENCHANT_STATIC] = {
            displayName = "Static Enchant",
            image = BedwarsImageId.STATIC_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.STATIC].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.Static
        },
        [StatusEffectType.ENCHANT_EXECUTE] = {
            displayName = "Execute Enchant",
            image = BedwarsImageId.EXECUTE_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.EXECUTE].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ENCHANT_CRITICAL_STRIKE] = {
            displayName = "Critical Strike Enchant",
            image = BedwarsImageId.CRITICAL_STRIKE_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.CRITICAL_STRIKE].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ENCHANT_BERSERKER] = {
            displayName = "Berserker Enchant",
            image = BedwarsImageId.BERSERKER_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.BERSERKER].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.Berserker
        },
        [StatusEffectType.ENCHANT_FOREST] = {
            displayName = "Forest Enchant",
            image = BedwarsImageId.FOREST_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.FOREST].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ENCHANT_SOUL_REAVER] = {
            displayName = "Soul Reaver Enchant",
            image = BedwarsImageId.SOUL_REAVER_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.SOUL_REAVER].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.SoulReaver
        },
        [StatusEffectType.ENCHANT_CLOUD] = {
            displayName = "Cloud Enchant",
            image = BedwarsImageId.CLOUD_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.CLOUD].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ENCHANT_CLEAVE] = {
            displayName = "Cleave Enchant",
            image = BedwarsImageId.CLEAVE_ENCHANT,
            description = EnchantMeta[WeaponEnchantType.CLEAVE].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.Cleave
        },
        [StatusEffectType.ARMOR_ENCHANT_ABSORPTION] = {
            displayName = "Absorption Armor Enchant",
            image = BedwarsImageId.ABSORPTION_ARMOR_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.ABSORPTION].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ARMOR_ENCHANT_BLOCKING] = {
            displayName = "Blocking Armor Enchant",
            image = BedwarsImageId.BLOCKING_ARMOR_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.BLOCKING].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ARMOR_ENCHANT_FROST] = {
            displayName = "Frost Armor Enchant",
            image = BedwarsImageId.FROST_ARMOR_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.FROST].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ARMOR_ENCHANT_SWIFT] = {
            displayName = "Swift Armor Enchant",
            image = BedwarsImageId.SWIFT_ARMOR_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.SWIFT].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ARMOR_ENCHANT_ENDURANCE] = {
            displayName = "Stoneguard Armor Enchant",
            showZeroStacks = true,
            image = BedwarsImageId.ENDURANCE_ARMOR_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.ENDURANCE].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.ARMOR_ENCHANT_SAFEGUARD] = {
            displayName = "Sound Barrier Armor Enchant",
            image = BedwarsImageId.SOUND_BARRIER_ENCHANT,
            description = ArmorEnchantMeta[ArmorEnchantType.SAFEGUARD].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.TOOL_ENCHANT_HEAVY_HITTER] = {
            displayName = "Heavy Hitter Tool Enchant",
            image = BedwarsImageId.HEAVY_HITTER_TOOL_ENCHANT,
            description = ToolEnchantMeta[ToolEnchantType.HEAVY_HITTER].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.TOOL_ENCHANT_EXPLOSIVE] = {
            displayName = "Explosive Tool Enchant",
            image = BedwarsImageId.EXPLOSIVE_TOOL_ENCHANT,
            description = ToolEnchantMeta[ToolEnchantType.EXPLOSIVE].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.TOOL_ENCHANT_CRITICAL_STRIKE] = {
            displayName = "Shatter Strike Tool Enchant",
            image = BedwarsImageId.SHATTER_STRIKE_TOOL_ENCHANT,
            description = ToolEnchantMeta[ToolEnchantType.CRITICAL_STRIKE].description,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.TOOL_ENCHANT_EFFICIENCY] = {
            displayName = "Efficiency Tool Enchant",
            image = BedwarsImageId.EFFICIENCY_TOOL_ENCHANT,
            description = ToolEnchantMeta[ToolEnchantType.EFFICIENCY].description,
            category = StatusEffectCategory.ENCHANT,
            visualizer = VisualizerCategory.ToolEnchantEfficiency
        },
        [StatusEffectType.SPEED_PIE] = {
            displayName = "Speed Pie",
            item = ItemType.PIE
        },
        [StatusEffectType.LIFE_STEAL_1] = {
            displayName = "Life Steal",
            image = BedwarsImageId.LIFE_STEAL_ELEMENT,
            visualizer = VisualizerCategory.LifeSteal
        },
        [StatusEffectType.SHIELD_ACTIVE] = {
            displayName = "Shield Active",
            image = images.items.chestplate.shield_active_image
        },
        [StatusEffectType.SHIELD_DOWN] = {
            displayName = "Shield On Cooldown",
            image = BedwarsImageId.PLUNDER_ELEMENT
        },
        [StatusEffectType.INVISIBILITY] = {
            displayName = "Invisibility",
            image = images.match_mechanics.status_effects.invisibility_image
        },
        [StatusEffectType.JUMP] = {
            displayName = "Jump Boost",
            item = ItemType.JUMP_POTION
        },
        [StatusEffectType.GIANT] = {
            displayName = "Giant",
            item = ItemType.GIANT_POTION
        },
        [StatusEffectType.SHRINK] = {
            displayName = "Shrink",
            item = ItemType.SHRINK_POTION
        },
        [StatusEffectType.SPEED] = {
            displayName = "Speed Boost",
            item = ItemType.SPEED_POTION
        },
        [StatusEffectType.NO_KNOCKBACK] = {
            displayName = "No Knockback",
            image = BedwarsImageId.ANTI_KB_ELEMENT
        },
        [StatusEffectType.BURN] = {
            displayName = "Burn",
            noDisplay = true,
            category = StatusEffectCategory.FIRE
        },
        [StatusEffectType.HEAL_OVER_TIME] = {
            displayName = "Regen",
            noDisplay = false,
            image = BedwarsImageId.RAPID_REGEN_ELEMENT
        },
        [StatusEffectType.GROUNDED] = {
            displayName = "Grounded",
            image = BedwarsImageId.GLUE_DEBUFF
        },
        [StatusEffectType.OILED] = {
            displayName = "Oiled",
            image = images.kits.oil_man.oil_consumable_image
        },
        [StatusEffectType.SILENCE] = {
            displayName = "Silenced",
            noDisplay = true
        },
        [StatusEffectType.SMOKE_INVISIBILITY] = {
            displayName = "Smoke Invisibility",
            item = ItemType.SMOKE_BOMB
        },
        [StatusEffectType.FORCEFIELD] = {
            displayName = "Forcefield",
            item = ItemType.FORCEFIELD_POTION
        },
        [StatusEffectType.GROUNDED_ENCHANT] = {
            displayName = "Sticky",
            image = BedwarsImageId.GLUE_ELEMENT,
            category = StatusEffectCategory.ENCHANT
        },
        [StatusEffectType.POISON] = {
            displayName = "Poison",
            image = images.weapons.splash_potions.poison_image
        },
        [StatusEffectType.TRAPPER_VENOM] = {
            displayName = "Venom",
            description = "Taking 5 poison damage per second. Venom cannot reduce health below 1 HP.",
            image = images.weapons.splash_potions.poison_image
        },
        [StatusEffectType.TRAPPER_MARK] = {
            displayName = "Marked",
            description = "The next hit deals 60% more damage and 50% more horizontal knockback. Lasts 5 seconds.",
            showOnTagList = true,
            image = BedwarsImageId.TRAPPER_MARKED
        },
        [StatusEffectType.INFECTED_POISON] = {
            displayName = "Infected Poison",
            noDisplay = true
        },
        [StatusEffectType.BIG_HEAD] = {
            displayName = "Shrink",
            item = ItemType.BIG_HEAD_POTION
        },
        [StatusEffectType.DECAY] = {
            displayName = "Decay",
            noDisplay = true
        },
        [StatusEffectType.VOID_ASCEND] = {
            displayName = "Ascended Void Knight",
            description = "Deal increased damage and gain increased health",
            image = BedwarsImageId.VOID_KNIGHT_TIER_5
        },
        [StatusEffectType.DIZZY] = {
            displayName = "Dizzy",
            description = "You are dizzy!",
            image = images.weapons.dizzy_image
        },
        [StatusEffectType.SNOW_CONE] = {
            displayName = "Snow Cone",
            description = "They're tasty!",
            image = images.items.snow_cone_image
        },
        [StatusEffectType.ENHANCED_PROJECTILE] = {
            displayName = "Enhanced Projectile",
            description = "Fire a volley of arrows",
            image = BedwarsImageId.EYE_ICON_1
        },
        [StatusEffectType.MAGE_FIRE_ELEMENT] = {
            displayName = "Mage Fire Element",
            keepOnDeath = true,
            noDisplay = true,
            image = BedwarsImageId.FIRE_ENCHANT
        },
        [StatusEffectType.MAGE_ICE_ELEMENT] = {
            displayName = "Mage Ice Element",
            keepOnDeath = true,
            noDisplay = true,
            image = BedwarsImageId.MAGE_ICE_ICON
        },
        [StatusEffectType.MAGE_NATURE_ELEMENT] = {
            displayName = "Mage Nature Element",
            keepOnDeath = true,
            noDisplay = true,
            image = BedwarsImageId.LIFE_STEAL_ELEMENT
        },
        [StatusEffectType.MAGE_BURN] = {
            displayName = "Mage Burn",
            category = StatusEffectCategory.FIRE,
            image = BedwarsImageId.FIRE_ENCHANT
        },
        [StatusEffectType.ANTI_TEAMING_BUFF] = {
            displayName = "Defender's Boost",
            description = "Deal +5% more damage and gain 10 shield per enemy at your team's base.",
            image = BedwarsImageId.FIGHTER_KIT_ICON
        },
        [StatusEffectType.WORMHOLE_RELIC] = {
            displayName = "Wormhole",
            description = "Recall to your home base.",
            item = ItemType.WORMHOLE
        },
        [StatusEffectType.ENHANCED_DEFENSE] = {
            displayName = "Damage reduction",
            noDisplay = true
        },
        [StatusEffectType.IMPRISONED_SOULS] = {
            displayName = "Imprisoned Souls",
            description = "Get Break Speed and Shield Gen for each imprisoned soul.",
            image = BedwarsImageId.STATUS_EFFECT_IMPRISONED_SOULS
        },
        [StatusEffectType.FROSTY_SHIELD] = {
            displayName = "Frost Shield",
            description = "Ice Shield.",
            image = BedwarsImageId.FROST_SHIELD
        },
        [StatusEffectType.TITANS_BLESSING] = {
            displayName = "Titan's Blessing",
            image = BedwarsImageId.TITANS_BLESSING,
            description = "Deal +" .. tostring(TITAN_BLESSING_DAMAGE_PERCENT_INCREASE) .. "% damage & reduce recall time by " .. tostring(TITAN_BLESSING_RECALL_REDUCTION) .. "%"
        },
        [StatusEffectType.SPIRIT_TITANS_BLESSING] = {
            displayName = "Spirit Titan's Blessing",
            image = BedwarsImageId.SPIRIT_TITANS_BLESSING,
            description = "Deal +" .. tostring(GOLEM_VARIANT_BLESSING_DAMAGE_PERCENT_INCREASE) .. "% damage, heal " .. tostring(SPIRIT_GOLEM_BLESSING_MAX_HEAL_PERCENT) .. "% of max health every " .. tostring(SPIRIT_GOLEM_BLESSING_TICK_RATE) .. " seconds, and reduce recall time by " .. tostring(TITAN_BLESSING_RECALL_REDUCTION) .. "%"
        },
        [StatusEffectType.VOID_TITANS_BLESSING] = {
            displayName = "Void Titan's Blessing",
            image = BedwarsImageId.VOID_TITANS_BLESSING,
            description = "Deal +" .. tostring(GOLEM_VARIANT_BLESSING_DAMAGE_PERCENT_INCREASE) .. "% damage, deal +" .. tostring(VOID_GOLEM_TRUE_DAMAGE_PERCENT) .. "% true damage, and reduce recall time by " .. tostring(TITAN_BLESSING_RECALL_REDUCTION) .. "%"
        },
        [StatusEffectType.KILL_STREAK] = {
            displayName = "Kill Streak Count",
            description = "Each stack increase damage",
            image = BedwarsImageId.KILL_STREAK_ICON
        },
        [StatusEffectType.GOLDEN_APPLE] = {
            displayName = "Golden Apple",
            description = "Massive regeneration & damage reduction",
            image = images.kits.baker.golden_apple_image
        },
        [StatusEffectType.BLEED] = {
            displayName = "Decay",
            description = "Health will decay over time",
            image = images.match_mechanics.status_effects.bleed_image
        },
        [StatusEffectType.PENGUIN_WOUND] = {
            displayName = "Penguin Wound",
            description = "Healing received is reduced by 40%.",
            image = images.match_mechanics.status_effects.bleed_image
        },
        [StatusEffectType.ZAPPED_1] = {
            displayName = "Zapped 1",
            description = "Healing and shielding reduced by 40%",
            image = images.match_mechanics.status_effects.zapped_1_image
        },
        [StatusEffectType.ZAPPED_2] = {
            displayName = "Zapped 2",
            description = "Healing and shielding reduced by 60%",
            image = images.match_mechanics.status_effects.zapped_1_image
        },
        [StatusEffectType.ZAPPED_3] = {
            displayName = "Zapped 3",
            description = "Healing and shielding reduced by 85%",
            image = images.match_mechanics.status_effects.zapped_1_image
        },
        [StatusEffectType.TRAVELING_MERCHANT_DAMAGE] = {
            displayName = "Traveling Merchant's Stength",
            keepOnDeath = true,
            description = "Deal +" .. tostring((math.round((BalanceFile.TRAVELING_MERCHANT_DAMAGE_MULTIPLER - 1) * 100))) .. "% damage",
            image = images.match_mechanics.status_effects.traveling_merchant_damage_image
        },
        [StatusEffectType.TRAVELING_MERCHANT_HEAL] = {
            displayName = "Traveling Merchant's Vitality",
            keepOnDeath = true,
            description = "Heal +" .. tostring(BalanceFile.TRAVELING_MERCHANT_HEAL_AMOUNT) .. " HP per second",
            image = images.match_mechanics.status_effects.traveling_merchant_heal_image
        },
        [StatusEffectType.TASTY] = {
            displayName = "Tasty",
            description = "Devourers gain increased speed towards you",
            image = images.match_mechanics.status_effects.tasty_image
        },
        [StatusEffectType.DEVOURER_SPEED] = {
            displayName = "Devourer",
            description = "Gain increased speed towards players marked with `Tasty` effect",
            image = images.match_mechanics.status_effects.devourer_speed_image
        },
        [StatusEffectType.GREASED] = {
            displayName = "Greasy",
            description = "Slip and slide, finding traction is tough",
            image = images.match_mechanics.status_effects.greased_image
        },
        [StatusEffectType.STICKY_BOOTS] = {
            displayName = "Sticky boots",
            description = "Sprinting and jumping disabled",
            image = images.match_mechanics.status_effects.grave_trap_image_2
        },
        [StatusEffectType.GOLDEN_EGG] = {
            displayName = "Golden Egg",
            description = "Deal +1% damage per stack",
            image = images.match_mechanics.golden_goose.goose_boss
        },
        [StatusEffectType.WEREWOLF_FEAR] = {
            displayName = "Frightened",
            description = "Automatically run away from the werewolf",
            image = images.match_mechanics.status_effects.werewolf_fear_image
        },
        [StatusEffectType.WEREWOLF] = {
            displayName = "Werewolf",
            description = "You have enhanced speed and jump, and can howl to scare your enemies",
            image = images.match_mechanics.status_effects.werewolf_feral_image
        },
        [StatusEffectType.WEREWOLF_FERAL] = {
            displayName = "Feral",
            description = "You take more damage",
            image = images.match_mechanics.status_effects.werewolf_feral_image
        },
        [StatusEffectType.VAMPIRISM] = {
            displayName = "Vampirism",
            description = "Increased max HP and lifesteal, but you must feed every " .. tostring(CursedCoffinBalance.HUNGRY_ACTIVATION_TIME) .. " seconds",
            image = images.match_mechanics.status_effects.vampirism_image
        },
        [StatusEffectType.HUNGRY] = {
            displayName = "Hungry",
            description = "Health decreases over time, attack players to feed.",
            image = images.match_mechanics.status_effects.hungry_image
        },
        [StatusEffectType.FEEBLE] = {
            displayName = "Feeble",
            description = "Max HP reduced",
            image = images.match_mechanics.status_effects.bleed_image
        },
        [StatusEffectType.DARK_POWER] = {
            displayName = "Dark Power",
            description = "Damage increased",
            image = images.match_mechanics.status_effects.dark_power_image
        },
        [StatusEffectType.FRANKENSTEIN_MONSTER] = {
            displayName = "Frankenstein's Monster",
            description = "Immune to static damage, and lightning will strike around you every " .. tostring(FrankensteinCurseBalance.LIGHTNING_DISCHARGE_INTERVAL_SEC) .. " seconds",
            image = images.events.halloween.frankenstein_monster_image
        },
        [StatusEffectType.CURSE_OF_THE_ALTAR] = {
            displayName = "Curse of the Altar",
            description = "Permanently take damage over time",
            image = images.match_mechanics.status_effects.curse_of_the_altar_image
        },
        [StatusEffectType.SLIME_BUFF_HEALING] = {
            displayName = "Blessed Slime Buff",
            description = "Restores missing health every " .. tostring(HEAL_SLIME_INTERVAL_SECONDS) .. " seconds.",
            image = images.kits.slime_tamer.healing_image
        },
        [StatusEffectType.SLIME_BUFF_VOID] = {
            displayName = "Void Slime Buff",
            description = "Boosts damage on hit enemies.",
            image = images.kits.slime_tamer.void_placeholder_icon
        },
        [StatusEffectType.SLIME_BUFF_STICKY] = {
            displayName = "Sticky Slime Buff",
            description = "Attracts nearby rare resources, with a chance to duplicate them.",
            image = images.kits.slime_tamer.slime_buff_sticky_image
        },
        [StatusEffectType.SLIME_BUFF_FROSTY] = {
            displayName = "Frosty Slime Buff",
            description = "Slows the movement speed of hit enemies.",
            image = images.kits.slime_tamer.frosty_slime_image
        },
        [StatusEffectType.EMPOWERED_KICKS] = {
            displayName = "Empowered Kicks",
            description = "Permanently increase damage of Block Kick hits",
            image = images.match_mechanics.status_effects.empowered_kicks_image
        },
        [StatusEffectType.TOASTY] = {
            displayName = "Toasty",
            description = "Immune to effects from the snow",
            image = images.match_mechanics.status_effects.toasty_image
        },
        [StatusEffectType.BASE_REGEN] = {
            displayName = "Base Regen",
            description = "Regenerate health while near your generator",
            image = BedwarsImageId.RAPID_REGEN_ELEMENT
        },
        [StatusEffectType.SOLAR_FLARE] = {
            displayName = "Solar Flare",
            description = "Explosive damage triggered at 3 stacks",
            image = images.match_mechanics.status_effects.solar_flare_image
        },
        [StatusEffectType.LUNAR_VENOM] = {
            displayName = "Lunar Venom",
            description = "Deals damage over time. Additional damage and infection triggered at 3 stacks",
            image = images.events.lunar.lunar_venom_image
        },
        [StatusEffectType.NINJA_SUBSTITUTION_ON_COOLDOWN] = {
            displayName = "Jutsu Recovering",
            description = "Can't use invisibility jutsu while recovering",
            image = images.kits.ninja.ninja_substitution_on_cooldown_image
        },
        [StatusEffectType.NINJA_INVISIBLE] = {
            displayName = "Invisibility Jutsu",
            description = "You are invisible",
            image = images.kits.ninja.ninja_invisible_image
        },
        [StatusEffectType.FROSTED] = {
            displayName = "Frosted",
            description = "You are slowed. If frosted too much, you will be frozen.",
            image = images.match_mechanics.status_effects.frost_status_icon
        },
        [StatusEffectType.COLD] = {
            displayName = "Frosted",
            description = "You are Frosted. If frosted too much, you will be frozen.",
            image = images.match_mechanics.status_effects.frost_status_icon
        },
        [StatusEffectType.COLD_RESIST] = {
            displayName = "Cold Resistance",
            description = "Recently Frozen. Gain resistance from Cold.",
            image = images.items.potions.cold_resist_image
        },
        [StatusEffectType.FROZEN] = {
            displayName = "Frozen",
            image = images.match_mechanics.status_effects.frozen_image
        },
        [StatusEffectType.SHIELDER_I] = {
            displayName = "Shielder Protection",
            description = "Your defense is increased by " .. tostring(InfernalShieldBalance.SHIELDER_PASSIVE_DAMAGE_REDUCTION) .. "%",
            image = images.kits.shielder.abilities.shield_ability_icon
        },
        [StatusEffectType.SHIELDER_II] = {
            displayName = "Shielder Protection II",
            description = "Your defense is increased by " .. tostring(InfernalShieldBalance.SHIELDER_SHIELD_RAISED_DAMAGE_REDUCTION) .. "%",
            image = images.kits.shielder.shielder_ii_image
        },
        [StatusEffectType.SHIELDER_ULT] = {
            displayName = "Shielder Protection III",
            description = "Your defense is increased by " .. tostring(InfernalShieldBalance.SHIELDER_ULT_DAMAGE_REDUCTION) .. "%",
            image = images.kits.shielder.shielder_ult_image
        },
        [StatusEffectType.FROST_BITE] = {
            displayName = "Frostbitten",
            description = "Your armor is decreased by 20%",
            image = images.match_mechanics.status_effects.frost_status_icon
        },
        [StatusEffectType.WINTER_CROWN_FREEZING] = {
            displayName = "Freezing",
            description = "Standing near the Winter King slows you by 10% and freezes you. At 3 stacks you turn Brittle.",
            showOnTagList = true,
            image = images.match_mechanics.status_effects.frost_status_icon
        },
        [StatusEffectType.WINTER_CROWN_BRITTLE] = {
            displayName = "Brittle",
            description = "The next melee hit shatters you for bonus damage. Once the ice breaks or melts, you can't freeze again for 3 seconds.",
            showOnTagList = true,
            image = images.match_mechanics.status_effects.frost_status_icon
        },
        [StatusEffectType.WINTER_CROWN_FROSTBITE] = {
            displayName = "Frostbite",
            description = "Wearing the crown drains health (up to 2 a second, never below 50%) and stops regeneration; shatters by your team heal you. As it builds, your armor gets stronger and you get slower (up to 10% each), and each stage cuts melee damage taken by 5%. Drop it to thaw over 22.5 seconds; until then regeneration is slowed (up to 75%).",
            image = BedwarsImageId.SNOWFLAKE_ICON
        },
        [StatusEffectType.WINTER_CROWN_RESOLVE] = {
            displayName = "Royal Resolve",
            description = "Below 35% health your melee hits deal 15% more damage. The first time each reign, you also get a 30 shield for 8 seconds.",
            image = BedwarsImageId.SWORD_FLAT_ICON
        },
        [StatusEffectType.SHARPENED] = {
            displayName = "Sharpened",
            description = "Increased armor penetration",
            image = images.match_mechanics.status_effects.sharpened_image
        },
        [StatusEffectType.STACKING_DECAY] = {
            displayName = "Stacking Decay",
            description = "Health will decay with more stacks",
            image = images.match_mechanics.status_effects.bleed_image
        },
        [StatusEffectType.FALCONS_EYE] = {
            displayName = "Falcon's Eye",
            description = "Ranged attacks against you are guaranteed to critically strike",
            image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon
        },
        [StatusEffectType.OWL_TARGET] = {
            displayName = "Spirit Owl",
            description = "Whisper's owl is attached to you",
            image = BedwarsImageId.OWL_IMAGE
        },
        [StatusEffectType.MENDING_CANOPY_GLIDE] = {
            displayName = "Glide",
            description = "Reduced fall speed and no fall damage",
            image = images.kits.nyoka.abilities.mending_canopy_glide_image
        },
        [StatusEffectType.POWDERED] = {
            displayName = "Powdered",
            description = "Firing yourself from a cannon will inflict damage",
            image = images.match_mechanics.status_effects.powdered_image
        },
        [StatusEffectType.SPEED_BOOST] = {
            displayName = "Speed Boost",
            noDisplay = false,
            image = images.match_mechanics.status_effects.cloak_speed_boost_image
        },
        [StatusEffectType.COMBO_MASTER] = {
            displayName = "Ares' Favor",
            description = "Deal increasing damage on combos",
            noDisplay = true,
            visualizer = VisualizerCategory.ComboMaster
        },
        [StatusEffectType.SURVIVAL_COMBO_BOOST] = {
            displayName = "ON FIRE!",
            description = "Deal increased damage!",
            noDisplay = true,
            image = BedwarsImageId.FIRE_ENCHANT,
            visualizer = VisualizerCategory.Fire
        },
        [StatusEffectType.ATTACK_AURA_1] = {
            displayName = "ATTACK I",
            description = "Increased attack damage",
            noDisplay = true
        },
        [StatusEffectType.ATTACK_AURA_2] = {
            displayName = "ATTACK II",
            description = "Increased attack damage",
            noDisplay = true
        },
        [StatusEffectType.TRIUMPH] = {
            displayName = "Triumph",
            description = "Each stack reduce damage taken",
            image = images.kits.rebellion_leader.abilities.rebellion_shield_icon
        },
        [StatusEffectType.DAMAGE_STAT_UPGRADE] = {
            displayName = "Damage Stat Upgrade",
            noDisplay = true,
            keepOnDeath = true,
            visualizer = VisualizerCategory.DamageStatUpgrade
        },
        [StatusEffectType.SERPENTS_TOUCH_POTION] = {
            displayName = getItemMeta(ItemType.SERPENTS_TOUCH_POTION).displayName,
            item = ItemType.SERPENTS_TOUCH_POTION,
            description = getItemMeta(ItemType.SERPENTS_TOUCH_POTION).description
        },
        [StatusEffectType.FURY_POTION] = {
            displayName = getItemMeta(ItemType.FURY_POTION).displayName,
            item = ItemType.FURY_POTION,
            description = getItemMeta(ItemType.FURY_POTION).description
        },
        [StatusEffectType.SPIDER_WEB_SLOW] = {
            displayName = "Enwebbed",
            image = BedwarsImageId.SPIDER_WEB,
            description = "You are slowed by " .. tostring(SpiderQueenBalance.SPIDER_WEB_SLOW_PER_STACK * 100) .. "% per Enwebbed stack."
        },
        [StatusEffectType.FROSTY_FROSTED] = {
            displayName = "Frosty Frosted",
            image = images.match_mechanics.status_effects.frost_status_icon,
            description = "You are slowed by " .. tostring((math.round(FrostyBalance.SLOW_PER_STACK * 100))) .. "% per Frosted stack."
        },
        [StatusEffectType.FROSTY_CHILL] = {
            displayName = "Chilled",
            image = images.match_mechanics.status_effects.frozen_image,
            description = "Your armor is " .. tostring((math.round(FrostyBalance.ARMOR_LOSS_PER_STACK * 100))) .. "% weaker per Chilled stack."
        },
        [StatusEffectType.SILAS_HALLOWEEN_HEX] = {
            displayName = "Hexed",
            showOnTagList = true,
            description = "For each stack take " .. tostring(HalloweenBalanceConfig.SILAS_HEX_DEBUFF_PERCENT_PER_STACK) .. "% more damage",
            image = BedwarsImageId.SILAS_HALLOWEEN_HEX
        },
        [StatusEffectType.SILAS_HALLOWEEN_DAMAGE_BUFF] = {
            displayName = "Victorious",
            description = "For each stack deal " .. tostring(HalloweenBalanceConfig.SILAS_DAMAGE_PERCENT_PER_STACK) .. "% more damage",
            image = BedwarsImageId.SILAS_HALLOWEEN_BUFF
        },
        [StatusEffectType.NAZAR_HALLOWEEN_KNOCKBACK_STRIKE] = {
            displayName = "Knockback Strike",
            description = "Your next strike will deal an additional " .. tostring(HalloweenBalanceConfig.NAZAR_KNOCKBACK_STRIKE_DAMAGE_PERCENT) .. "% damage and has increased knockback",
            image = BedwarsImageId.KNOCKBACK_STRIKE
        },
        [StatusEffectType.NAZAR_HALLOWEEN_EMPOWERED_STACKS] = {
            displayName = "Empowered",
            showOnTagList = true,
            description = "For each stack deal " .. tostring(HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT) .. "% more damage",
            image = BedwarsImageId.EMPOWERED_STACK
        },
        [StatusEffectType.VOID_HUNTER_MARKED] = {
            displayName = "Marked",
            description = "Marked by a Void Hunter. They can see you through walls and gain speed when chasing you",
            image = BedwarsImageId.VOID_HUNTER_MARKED_STATUS_EFFECT_ICON
        },
        [StatusEffectType.VOID_HUNTER_BOOSTED] = {
            displayName = "Pursuing",
            description = "Chasing a marked player. Gain speed",
            image = BedwarsImageId.VOID_HUNTER_CHASING_STATUS_EFFECT_ICON
        },
        [StatusEffectType.SPIRIT_GARDENER_TEARBLOOM_BUFF] = {
            displayName = "Tearbloom Empowered",
            description = "Each stack heals " .. tostring(SpiritGardenerKitBalance.TEARBLOOM_BUFF_HEAL_PER_STACK) .. " health per second. Stacks Max at " .. tostring(SpiritGardenerKitBalance.MAX_BUFF_STACKS),
            image = BedwarsImageId.TEARBLOOM_FLOWER
        },
        [StatusEffectType.SPIRIT_GARDENER_SOULVINE_BUFF] = {
            displayName = "Soulvine Empowered",
            description = "Each stack increases damage by " .. tostring(SpiritGardenerKitBalance.SOULVINE_BUFF_DAMAGE_PERCENT_PER_STACK) .. "%. Stacks Max at " .. tostring(SpiritGardenerKitBalance.MAX_BUFF_STACKS),
            image = BedwarsImageId.SOULVINE_FLOWER
        },
        [StatusEffectType.HIGH_SPEED_SKATING] = {
            displayName = "High Speed Skating",
            description = "Maintain high speed to trigger dodges",
            image = BedwarsImageId.SKATING_MAX_SPEED
        },
        [StatusEffectType.ON_ICE] = {
            displayName = "On Ice",
            description = "Momentum increases at a faster rate",
            image = BedwarsImageId.SKATING_ON_ICE
        },
        [StatusEffectType.VOID_WALKER_DAMAGE_BUFF] = {
            displayName = "Rift Madness",
            description = "Melee attacks reduce Rift Warp ability cooldown",
            image = BedwarsImageId.VOID_WALKER_WARP_ICON2
        },
        [StatusEffectType.SNAKE_AGILITY] = {
            displayName = "Snake's Agility",
            description = "Briefly turn invisible and get a speed boost when your health drop below 30%",
            keepOnDeath = true,
            image = BedwarsImageId.SNAKE_ICON
        },
        [StatusEffectType.SNAKE_AGILITY_INVISIBLE] = {
            displayName = "Snake's Agility",
            description = "Invisible",
            keepOnDeath = true,
            image = BedwarsImageId.SNAKE_ICON
        },
        [StatusEffectType.SNAKE_CLINGY] = {
            displayName = "Snake God's Blessing",
            description = "Half of your resources are kept on death",
            image = BedwarsImageId.CLINGY_ELEMENT
        },
        [StatusEffectType.SNAKE_ENCHANT_DISCOUNT] = {
            displayName = "Snake God's Blessing",
            description = "All enchant purchases are discounted",
            keepOnDeath = true,
            image = BedwarsImageId.FORTUNE_ENCHANT
        },
        [StatusEffectType.SNAKE_POISON_SWORD] = {
            displayName = "Snake God's Blessing",
            description = "Melee attacks apply poison",
            keepOnDeath = true,
            image = BedwarsImageId.POISON_SWORD
        },
        [StatusEffectType.SNAKE_POISON_ARROW] = {
            displayName = "Snake God's Blessing",
            description = "Arrow attacks apply poison",
            keepOnDeath = true,
            image = BedwarsImageId.POISON_ARROW
        },
        [StatusEffectType.SNAKE_SHOP_REBATE] = {
            displayName = "Snake God's Blessing",
            description = "Get a rebate on shop purchases",
            keepOnDeath = true,
            image = BedwarsImageId.LUNAR_COIN_ICON
        },
        [StatusEffectType.SNAKE_RECYCLE] = {
            displayName = "Snake God's Blessing",
            description = "When using a consumable, there's a chance it won't be consumed",
            keepOnDeath = true,
            image = BedwarsImageId.SNAKE_RECYCLE
        },
        [StatusEffectType.VENGEFUL_VENOM] = {
            displayName = "Snake God's Blessing",
            description = "Chance to apply poison to anyone attacking you. Creates a poison cloud on death.",
            keepOnDeath = true,
            image = BedwarsImageId.VENGEFUL_VENOM
        },
        [StatusEffectType.ENCHANT_STATIC_SELF_STACK] = {
            displayName = "Static Charge",
            description = "Triggering at least one static enchant effect with a melee attack increases these stacks. When reaching 5 stacks a lightning bolt will damage enemies around you.",
            image = BedwarsImageId.STATIC_ENCHANT
        },
        [StatusEffectType.OASIS_WATER_VEIL] = {
            displayName = "Oasis Water Veil",
            description = "Regenerate health rapidly.",
            image = BedwarsImageId.OASIS_WATER_VEIL
        },
        [StatusEffectType.OASIS_BUFF_CHARGE] = {
            displayName = "Oasis Damage Buff",
            description = "Gain +1% damage buff per oasis charge.",
            image = BedwarsImageId.OASIS_DAMAGE_BUFF
        },
        [StatusEffectType.CLOAK_SPEED_BOOST] = {
            displayName = "Speed Boost",
            image = images.match_mechanics.status_effects.cloak_speed_boost_image
        },
        [StatusEffectType.BERSERKER_RAGE] = {
            displayName = "Berserker Rage",
            description = "Gain break speed, reduce incoming damage, and prevent knockback.",
            image = BedwarsImageId.BERSERKER_KIT_ABILITY
        },
        [StatusEffectType.YETI_ENRAGE] = {
            displayName = "Yeti Enrage",
            description = "Move " .. tostring((math.round((YetiBalance.ENRAGE_MOVE_SPEED_MULTIPLIER - 1) * 100))) .. "% faster and mine blocks other than beds " .. tostring((math.round((YetiBalance.ENRAGE_MINING_SPEED_MULTIPLIER - 1) * 100))) .. "% faster.",
            image = BedwarsImageId.YETI_GLACIAL_ROAR
        },
        [StatusEffectType.YETI_NEARSIGHT] = {
            displayName = "Nearsighted",
            description = "Yeti's Glacial Roar clouds your vision and blurs distant objects.",
            image = BedwarsImageId.EYE_SLASH_SOLID
        },
        [StatusEffectType.YETI_PRIMAL_STRENGTH] = {
            displayName = "Primal Strength",
            description = "Mine frozen blocks while Enraged. At " .. tostring(YetiBalance.PRIMAL_STRENGTH_STACKS) .. " stacks, your next melee hit deals " .. tostring((math.round((YetiBalance.PRIMAL_STRENGTH_KNOCKBACK_HORIZONTAL - 1) * 100))) .. "% more horizontal knockback.",
            image = BedwarsImageId.SNOWFLAKE_ICON
        },
        [StatusEffectType.BHAA_BUFF] = {
            displayName = "Bhaa's Blessing",
            keepOnDeath = true,
            description = "Can Revive through Sacrophagus after bed is broken",
            image = images.match_mechanics.status_effects.bhaa_buff_image
        },
        [StatusEffectType.WEAK_ARMOR] = {
            displayName = "Weak Armor",
            noDisplay = true
        },
        [StatusEffectType.SOAKED] = {
            displayName = "Soaked",
            description = "Reduced armor effectiveness.",
            image = BedwarsImageId.SOAKED
        },
        [StatusEffectType.SUNLIGHT] = {
            displayName = "Sunlight",
            description = "You dry and recover faster in direct sunlight.",
            image = BedwarsImageId.RAPID_REGEN_ELEMENT
        },
        [StatusEffectType.ISABEL_SHIELD_BROKEN] = {
            displayName = "Shield Broken",
            description = "Your shield is broken! Steady yourself while it regains its strength.",
            image = BedwarsImageId.BROKEN_WOOD_SHIELD_RENDER
        },
        [StatusEffectType.GRAVE_TRAP] = {
            displayName = "Grave Trap",
            description = "Continually take damage, your speed is reduced, and you can't jump",
            image = images.match_mechanics.status_effects.grave_trap_image_2
        },
        [StatusEffectType.SKELETON_POISON] = {
            displayName = "Marrow's Poison",
            description = "You have reduced movement speed and take damage over time",
            image = BedwarsImageId.SKELETON_KIT_ABILITY_ICON
        },
        [StatusEffectType.OIL_SPILLED] = {
            displayName = "Stepped on oil",
            description = "Grounded while standing in oil",
            image = images.kits.oil_man.oil_consumable_image
        },
        [StatusEffectType.ARACHNE_SPIDER_STACKS] = {
            displayName = "Spider Level",
            description = "Your spiders do more damage at higher levels. Kill players with your spiders to level up!",
            keepOnDeath = true,
            image = BedwarsImageId.SPIDER_QUEEN_SUMMON_SPIDERS_ICON
        },
        [StatusEffectType.ARACHNE_SPIDER_LIFETIME] = {
            displayName = "Spider Lifetime",
            description = "The remaining seconds that your spiders will be alive for",
            image = BedwarsImageId.SPIDER_QUEEN_SUMMON_SPIDERS_ICON
        },
        [StatusEffectType.GENERIC_SPEED_BOOST] = {
            displayName = "Speed Boost",
            item = ItemType.SPEED_BOOST,
            image = images.items.generic_speed_boost_image
        },
        [StatusEffectType.MUSHROOM_ATTACK_BOOST] = {
            displayName = "Mushroom Boost",
            description = "Increased attack power...but also makes you dizzy",
            image = images.weapons.sword.sword
        },
        [StatusEffectType.SOUL_LINK] = {
            displayName = "Soul Link",
            description = "Your damage is linked with others, and vice versa. Break the link by getting far enough away.",
            image = BedwarsImageId.SOUL_LINK_STATUS_ICON
        },
        [StatusEffectType.SOUL_GUARD] = {
            displayName = "Soul Guard",
            description = "Reduces incoming damage by redirecting a portion of it to the caster ally",
            image = BedwarsImageId.SOUL_GUARD_STATUS_ICON
        },
        [StatusEffectType.WARRIOR_FINAL_STAND] = {
            displayName = "Final Stand",
            description = "Will not fall until grit is depleated",
            image = images.kits.warrior.kit_warrior_render
        },
        [StatusEffectType.CAKE_SWORD] = {
            displayName = "Increase Sword Damage",
            description = "+5% sword damage",
            image = BedwarsImageId.SWORD_FLAT_ICON
        },
        [StatusEffectType.CAKE_BREAKSPEED] = {
            displayName = "Increased Break Speed",
            description = "+20% break speed",
            image = images.items.tools.cake_breakspeed_image
        },
        [StatusEffectType.CAKE_REGEN] = {
            displayName = "Regen",
            description = "Regen 1 hp per second",
            image = BedwarsImageId.RAPID_REGEN_ELEMENT
        },
        [StatusEffectType.CAKE_PROJECTILE] = {
            displayName = "Increased cake projectile",
            description = "+10% projectile damage",
            image = BedwarsImageId.BOW_ARROW_ICON_SOLID
        },
        [StatusEffectType.CAKE_SHIELD] = {
            displayName = "Shield",
            description = "gain 10 shield whenever left battle",
            image = BedwarsImageId.SHIELD
        },
        [StatusEffectType.BOUNTY_HUNTER] = {
            displayName = "Hunting Time",
            description = "Bounty Hunter is on the Hunt!",
            image = BedwarsImageId.SWORD_ICON
        }
    }
}
