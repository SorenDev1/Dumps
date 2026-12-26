-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "fire-enchant-config")
local BURN_DAMAGE_BY_STRENGTH, BURN_DURATION_BY_STRENGTH = v2.BURN_DAMAGE_BY_STRENGTH, v2.BURN_DURATION_BY_STRENGTH
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local CardUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-upgrade-type").CardUpgradeType
local t1 = {
    BASE_DAMAGE = 4,
    BASE_CARD_COUNT = 4,
    BASE_RANGE = 50,
    BASE_COOLDOWN = 12,
    BASE_DAMAGE_INCREASE = 1,
    MAX_TIER = 5,
    PROGRESS_PER_TIER = 100,
    KILL_PROGRESS = 60,
    PROGRESS_MULTIPLIER = 0.4,
    NPC_PROGRESS_MULTIPLIER = 0.03,
    REROLL_STARTING_CHARGES = 1,
    REROLL_ELIMINATIONS_REQUIRED = 3,
    REROLL_SPAWN_GRACE_SECONDS = 15,
    REROLL_REPEAT_VICTIM_COOLDOWN_SECONDS = 20,
    KNOCKBACK = 0.4,
    CARD_COUNT_INCREASE_1 = 1,
    CARD_COUNT_INCREASE_2 = 2,
    DAMAGE_INCREASE_1 = 2,
    DAMAGE_INCREASE_2 = 4,
    CRITICAL_HIT_CHANCE = 0.5,
    CRITICAL_HIT_MIN_DAMAGE_BONUS = 0.25,
    CRITICAL_HIT_MAX_DAMAGE_BONUS = 0.4,
    ENERGY_DRAIN_HEAL_RATIO = 0.25,
    ENERGY_DRAIN_MINISIZED_HEAL_CAP = 4,
    ENERGY_DRAIN_STANDARD_HEAL_CAP = 6,
    ENERGY_DRAIN_OVERSIZED_HEAL_CAP = 8,
    FIRE_STRENGTH = 2,
    SCORCHED_DURATION = BURN_DURATION_BY_STRENGTH[2],
    OVERSIZED_BASE_CARD_COUNT = 1,
    OVERSIZED_MAX_CARD_COUNT = 3,
    OVERSIZED_DAMAGE_MULTIPLIER = 3,
    OVERSIZED_SINGLE_CARD_DAMAGE_MULTIPLIER = 4,
    MINISIZED_EXTRA_CARD_COUNT = 5,
    MINISIZED_DAMAGE_MULTIPLIER = 0.5,
    MINISIZED_GREATER_DRAW_MULTIPLIER = 2,
    EXPLOSION_DAMAGE = 10,
    QUICK_DRAW_I_SPEED_MULTIPLIER = 1.5,
    QUICK_DRAW_I_COOLDOWN = 10,
    QUICK_DRAW_II_SPEED_MULTIPLIER = 2,
    QUICK_DRAW_II_COOLDOWN = 8,
    MOONLIT_STARTING_DAMAGE_MULTIPLIER = 0.9,
    MOONLIT_FINAL_DAMAGE_MULTIPLIER = 1.2,
    MOONLIT_MAX_ARMOR_PENETRATION = 0.2,
    MOONLIT_OVERSIZED_WEIGHT_MULTIPLIER = 0.3,
    ELECTRIFYING_I_DAMAGE_RATIO = 0.25,
    ELECTRIFYING_II_DAMAGE_RATIO = 0.4,
    ELECTRIFYING_DURATION = 5,
    ELECTRIFYING_MAX_TARGETS = 3,
    STICKY_DURATION = 3,
    DECAY_DURATION = 10,
    POISON_DURATION = 3,
    POISON_DAMAGE = 2,
    POISON_TICK_RATE = 1,
    VOLLEY_CARD_COUNT_MULTIPLIER = 4,
    VOLLEY_DAMAGE_MULTIPLIER = 0.35,
    JACK_OF_ALL_TRADES_EFFECT_MULTIPLIER = 0.2,
    JACK_OF_ALL_TRADES_MIN_AVAILABLE_BONUSES = 3
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.COMMON = 100
t2[100] = "COMMON"
self.UNCOMMON = 58
t2[58] = "UNCOMMON"
self.RARE = 30
t2[30] = "RARE"
self.EPIC = 10
t2[10] = "EPIC"

local t5 = {
    [CardUpgradeType.CARD_COUNT_INCREASE_I] = {
        title = "Greater Draw I",
        description = "Increase the amount of cards thrown by " .. tostring(t1.CARD_COUNT_INCREASE_1) .. ". Minisized doubles the additional cards.",
        image = BedwarsImageId.CARD_MORE,
        color = Color3.fromHex("ffaf00"),
        weight = self.COMMON
    },
    [CardUpgradeType.CARD_COUNT_INCREASE_II] = {
        title = "Greater Draw II",
        description = "Throw up to " .. tostring(t1.CARD_COUNT_INCREASE_2) .. " additional cards. Minisized doubles the additional cards. Oversized is capped at " .. tostring(t1.OVERSIZED_MAX_CARD_COUNT) .. " cards before Volley.",
        image = BedwarsImageId.CARD_MORE,
        color = Color3.fromHex("ffaf00"),
        weight = self.RARE,
        prevUpgrade = CardUpgradeType.CARD_COUNT_INCREASE_I
    },
    [CardUpgradeType.DAMAGE_INCREASE_I] = {
        title = "Sharper Cards I",
        description = "Add " .. tostring(t1.DAMAGE_INCREASE_1) .. " base damage per card, before size and Volley modifiers.",
        color = Color3.fromHex("ffaf00"),
        image = BedwarsImageId.CARD_DAMAGE,
        weight = self.COMMON
    },
    [CardUpgradeType.DAMAGE_INCREASE_II] = {
        title = "Sharper Cards II",
        tierRequired = 4,
        description = "Add another " .. tostring(t1.DAMAGE_INCREASE_2) .. " base damage per card, before size and Volley modifiers.",
        color = Color3.fromHex("ffaf00"),
        image = BedwarsImageId.CARD_DAMAGE,
        weight = self.RARE,
        prevUpgrade = CardUpgradeType.DAMAGE_INCREASE_I
    },
    [CardUpgradeType.SPEED_INCREASE] = {
        title = "Quick Draw I",
        description = "Throw cards at " .. tostring(t1.QUICK_DRAW_I_SPEED_MULTIPLIER) .. "x speed with a " .. tostring(t1.QUICK_DRAW_I_COOLDOWN) .. "-second attack cooldown.",
        color = Color3.fromHex("ffaf00"),
        image = BedwarsImageId.CARD_SPEED,
        weight = self.COMMON
    },
    [CardUpgradeType.SPEED_INCREASE_II] = {
        title = "Quick Draw II",
        tierRequired = 4,
        description = "Throw cards at " .. tostring(t1.QUICK_DRAW_II_SPEED_MULTIPLIER) .. "x speed with an " .. tostring(t1.QUICK_DRAW_II_COOLDOWN) .. "-second attack cooldown. Replaces Quick Draw I.",
        color = Color3.fromHex("ffaf00"),
        image = BedwarsImageId.CARD_SPEED,
        weight = self.RARE,
        prevUpgrade = CardUpgradeType.SPEED_INCREASE
    },
    [CardUpgradeType.FIRE] = {
        title = "Scorched",
        tierRequired = 3,
        description = "The final card burns enemies for " .. tostring(BURN_DAMAGE_BY_STRENGTH[t1.FIRE_STRENGTH - 1 + 1]) .. " damage per tick for " .. tostring(t1.SCORCHED_DURATION) .. " seconds.",
        image = BedwarsImageId.CARD_FIRE,
        color = Color3.fromHex("ff9633"),
        weight = self.RARE
    },
    [CardUpgradeType.CRITICAL_HIT] = {
        title = "Critical Strike",
        description = "Cards have a " .. tostring(t1.CRITICAL_HIT_CHANCE * 100) .. "% chance to deal " .. tostring(t1.CRITICAL_HIT_MIN_DAMAGE_BONUS * 100) .. "-" .. tostring(t1.CRITICAL_HIT_MAX_DAMAGE_BONUS * 100) .. "% bonus damage.",
        image = BedwarsImageId.CARD_CRITICAL_HIT,
        color = Color3.fromHex("ff6c00"),
        weight = self.COMMON
    },
    [CardUpgradeType.LIFE_STEAL] = {
        title = "Energy Drain",
        description = "Heal for " .. tostring(t1.ENERGY_DRAIN_HEAL_RATIO * 100) .. "% of direct card damage, up to " .. tostring(t1.ENERGY_DRAIN_MINISIZED_HEAL_CAP) .. "/" .. tostring(t1.ENERGY_DRAIN_STANDARD_HEAL_CAP) .. "/" .. tostring(t1.ENERGY_DRAIN_OVERSIZED_HEAL_CAP) .. " health per volley with Minisized/standard/Oversized cards.",
        image = BedwarsImageId.CARD_LIFE_STEAL,
        color = Color3.fromHex("60bf00"),
        weight = self.UNCOMMON
    },
    [CardUpgradeType.KNOCKBACK] = {
        title = "Aerodynamic",
        description = "Cards do knockback upon hit.",
        image = BedwarsImageId.CARD_KNOCKBACK,
        color = Color3.fromHex("00dcd8"),
        locks = { CardUpgradeType.VOLLEY },
        weight = self.EPIC
    },
    [CardUpgradeType.EXPLOSION] = {
        title = "Explosive",
        tierRequired = 2,
        description = "The final card explodes, dealing " .. tostring(t1.EXPLOSION_DAMAGE) .. " base damage.",
        image = BedwarsImageId.CARD_EXPLOSIVE,
        color = Color3.fromHex("ffaf00"),
        weight = self.UNCOMMON
    },
    [CardUpgradeType.OVERSIZED] = {
        title = "Oversized",
        description = "Throw " .. tostring(t1.OVERSIZED_BASE_CARD_COUNT) .. " card at " .. tostring(t1.OVERSIZED_SINGLE_CARD_DAMAGE_MULTIPLIER) .. "x damage. With Greater Draw, throw up to " .. tostring(t1.OVERSIZED_MAX_CARD_COUNT) .. " cards at " .. tostring(t1.OVERSIZED_DAMAGE_MULTIPLIER) .. "x damage each. Counts and multipliers apply before Volley.",
        image = BedwarsImageId.CARD_BIG,
        color = Color3.fromHex("ffaf00"),
        locks = { CardUpgradeType.MINISIZED },
        weight = self.COMMON
    },
    [CardUpgradeType.MINISIZED] = {
        title = "Minisized",
        description = "Throw " .. tostring(t1.BASE_CARD_COUNT + t1.MINISIZED_EXTRA_CARD_COUNT) .. " cards at " .. tostring(t1.MINISIZED_DAMAGE_MULTIPLIER * 100) .. "% damage each. Greater Draw adds twice as many additional cards.",
        image = BedwarsImageId.CARD_MINI,
        color = Color3.fromHex("ffaf00"),
        locks = {
            CardUpgradeType.OVERSIZED,
            CardUpgradeType.VOLLEY
        },
        weight = self.COMMON
    },
    [CardUpgradeType.MOONLIT] = {
        title = "Moonlit",
        tierRequired = 3,
        description = "Cards ramp from " .. tostring(t1.MOONLIT_STARTING_DAMAGE_MULTIPLIER * 100) .. "% to " .. tostring(t1.MOONLIT_FINAL_DAMAGE_MULTIPLIER * 100) .. "% damage and up to " .. tostring(t1.MOONLIT_MAX_ARMOR_PENETRATION * 100) .. "% armor penetration. Single-card volleys receive the full bonus.",
        image = BedwarsImageId.CARD_MOONLIT,
        color = Color3.fromHex("d9c7ff"),
        weight = self.EPIC
    },
    [CardUpgradeType.ELECTRIFYING_I] = {
        title = "Electrifying I",
        tierRequired = 2,
        description = "The final card chains static damage to up to " .. tostring(t1.ELECTRIFYING_MAX_TARGETS) .. " enemies and reduces their healing and shields by " .. tostring(BalanceFile.ZAPPED_1_HEAL_SHIELD_REDUCTION * 100) .. "% for " .. tostring(t1.ELECTRIFYING_DURATION) .. " seconds.",
        image = BedwarsImageId.CARD_ELECTRIFYING,
        color = Color3.fromHex("6ee7ff"),
        weight = self.UNCOMMON
    },
    [CardUpgradeType.ELECTRIFYING_II] = {
        title = "Electrifying II",
        tierRequired = 4,
        description = "The final card deals stronger chained static damage and reduces healing and shields by " .. tostring(BalanceFile.ZAPPED_2_HEAL_SHIELD_REDUCTION * 100) .. "% for " .. tostring(t1.ELECTRIFYING_DURATION) .. " seconds.",
        image = BedwarsImageId.CARD_ELECTRIFYING,
        color = Color3.fromHex("31c8ff"),
        weight = self.RARE,
        prevUpgrade = CardUpgradeType.ELECTRIFYING_I
    },
    [CardUpgradeType.STICKY] = {
        title = "Sticky Cards",
        tierRequired = 3,
        description = "The final card grounds the enemy for " .. tostring(t1.STICKY_DURATION) .. " seconds, disabling movement abilities.",
        image = BedwarsImageId.CARD_STICKY,
        color = Color3.fromHex("8dc63f"),
        weight = self.RARE
    },
    [CardUpgradeType.DECAY] = {
        title = "Decay",
        tierRequired = 3,
        description = "The final card applies Decay for " .. tostring(t1.DECAY_DURATION) .. " seconds, temporarily reducing maximum health.",
        image = BedwarsImageId.CARD_DECAY,
        color = Color3.fromHex("9b65d9"),
        weight = self.UNCOMMON
    },
    [CardUpgradeType.POISONOUS] = {
        title = "Poisonous",
        tierRequired = 2,
        description = "The final card poisons the enemy for " .. tostring(t1.POISON_DURATION) .. " seconds. Poison cannot eliminate them.",
        image = BedwarsImageId.CARD_POISONOUS,
        color = Color3.fromHex("78d64b"),
        weight = self.UNCOMMON
    },
    [CardUpgradeType.VOLLEY] = {
        title = "Volley",
        tierRequired = 3,
        description = "Throw " .. tostring(t1.VOLLEY_CARD_COUNT_MULTIPLIER) .. " times as many cards, but each card deals " .. tostring((1 - t1.VOLLEY_DAMAGE_MULTIPLIER) * 100) .. "% less damage: " .. tostring((math.round((t1.VOLLEY_CARD_COUNT_MULTIPLIER * t1.VOLLEY_DAMAGE_MULTIPLIER - 1) * 100))) .. "% more total direct damage. Electrifying damage is unchanged.",
        image = BedwarsImageId.CARD_VOLLEY,
        color = Color3.fromHex("5fd0ff"),
        weight = self.EPIC,
        locks = {
            CardUpgradeType.MINISIZED,
            CardUpgradeType.KNOCKBACK
        }
    },
    [CardUpgradeType.JACK_OF_ALL_TRADES] = {
        title = "Jack of All Trades",
        tierRequired = 4,
        description = "Gain " .. tostring(t1.JACK_OF_ALL_TRADES_EFFECT_MULTIPLIER * 100) .. "% versions of unowned damage, crit, healing, knockback, and explosion upgrades. No stacking with owned upgrades. Copied explosions cannot break blocks; Volley blocks copied knockback.",
        image = BedwarsImageId.CARD_JACK_OF_ALL_TRADES,
        color = Color3.fromHex("f4d35e"),
        weight = self.EPIC
    }
}
local t26 = {}

function t26.createNewDeck() -- line: 322
    -- upvalues: t1 (copy)
    return {
        progress = 0,
        throw = {
            damageMultiplier = 1,
            speedMultiplier = 1,
            damage = t1.BASE_DAMAGE,
            cardCount = t1.BASE_CARD_COUNT,
            cooldown = t1.BASE_COOLDOWN
        },
        upgrades = {},
        availableUpgrades = {}
    }
end

local getTierFromProgress

function t26.getDeckTier(p1) -- line: 339
    -- upvalues: getTierFromProgress (ref)
    return getTierFromProgress(p1.progress)
end

function getTierFromProgress(p2) -- line: 344
    -- upvalues: t1 (copy)
    return (math.min(math.floor(p2 / t1.PROGRESS_PER_TIER), t1.MAX_TIER))
end

t26.getTierFromProgress = getTierFromProgress

function t26.getProgressPercent(p3) -- line: 349
    -- upvalues: t1 (copy)
    return p3 % t1.PROGRESS_PER_TIER / t1.PROGRESS_PER_TIER
end

local function getThrowValues(p4) -- line: 354
    local cardCount, speedMultiplier = p4.throw.cardCount, p4.throw.speedMultiplier
    local t27 = {
        delay = 0.45,
        throwDuration = 0.6,
        raiseDuration = 0.1,
        interval = math.min(0.1, 0.1 / (cardCount / 5))
    }

    t27.delay /= speedMultiplier
    t27.interval /= speedMultiplier
    t27.throwDuration /= speedMultiplier
    t27.raiseDuration /= speedMultiplier

    return t27
end

t26.getThrowValues = getThrowValues

function t26.getCooldown(p5) -- line: 371
    -- upvalues: getThrowValues (copy)
    local v43 = getThrowValues(p5)

    return (math.max(v43.delay + v43.interval * (p5.throw.cardCount - 1) + v43.throwDuration + v43.raiseDuration, p5.throw.cooldown))
end

local function recalculateCardCount(p6) -- line: 377
    -- upvalues: CardUpgradeType (copy), t1 (copy)
    local upgrades = p6.upgrades
    local CARD_COUNT_INCREASE_I = CardUpgradeType.CARD_COUNT_INCREASE_I
    local v45 = if table.find(upgrades, CARD_COUNT_INCREASE_I) == nil then 0 else 0 + t1.CARD_COUNT_INCREASE_1
    local upgrades2 = p6.upgrades
    local CARD_COUNT_INCREASE_II = CardUpgradeType.CARD_COUNT_INCREASE_II

    if table.find(upgrades2, CARD_COUNT_INCREASE_II) ~= nil then
        v45 += t1.CARD_COUNT_INCREASE_2
    end

    local upgrades3 = p6.upgrades
    local OVERSIZED = CardUpgradeType.OVERSIZED

    if table.find(upgrades3, OVERSIZED) ~= nil then
        p6.throw.cardCount = math.min(t1.OVERSIZED_MAX_CARD_COUNT, t1.OVERSIZED_BASE_CARD_COUNT + v45)
    else
        local upgrades = p6.upgrades
        local MINISIZED = CardUpgradeType.MINISIZED

        if table.find(upgrades, MINISIZED) ~= nil then
            p6.throw.cardCount = t1.BASE_CARD_COUNT + t1.MINISIZED_EXTRA_CARD_COUNT + v45 * t1.MINISIZED_GREATER_DRAW_MULTIPLIER
        else
            p6.throw.cardCount = t1.BASE_CARD_COUNT + v45
        end
    end

    local upgrades4 = p6.upgrades
    local VOLLEY = CardUpgradeType.VOLLEY

    if table.find(upgrades4, VOLLEY) ~= nil then
        p6.throw.cardCount *= t1.VOLLEY_CARD_COUNT_MULTIPLIER
    end

    return p6.throw.cardCount
end

t26.recalculateCardCount = recalculateCardCount

function t26.recalculateThrowStats(p7) -- line: 410
    -- upvalues: CardUpgradeType (copy), t1 (copy), recalculateCardCount (copy)
    recalculateCardCount(p7)

    local upgrades = p7.upgrades
    local VOLLEY = CardUpgradeType.VOLLEY
    local v47 = table.find(upgrades, VOLLEY) ~= nil
    local v48 = p7.throw.cardCount / (if v47 then t1.VOLLEY_CARD_COUNT_MULTIPLIER else 1)
    local upgrades2 = p7.upgrades
    local OVERSIZED = CardUpgradeType.OVERSIZED
    local v49

    if table.find(upgrades2, OVERSIZED) ~= nil then
        v49 = if v48 == 1 then t1.OVERSIZED_SINGLE_CARD_DAMAGE_MULTIPLIER else t1.OVERSIZED_DAMAGE_MULTIPLIER
    else
        local upgrades = p7.upgrades
        local MINISIZED = CardUpgradeType.MINISIZED

        v49 = if table.find(upgrades, MINISIZED) ~= nil then t1.MINISIZED_DAMAGE_MULTIPLIER else 1
    end

    p7.throw.damageMultiplier = v49

    if v47 then
        p7.throw.damageMultiplier *= t1.VOLLEY_DAMAGE_MULTIPLIER
    end

    local upgrades3 = p7.upgrades
    local SPEED_INCREASE_II = CardUpgradeType.SPEED_INCREASE_II

    if table.find(upgrades3, SPEED_INCREASE_II) ~= nil then
        p7.throw.speedMultiplier = t1.QUICK_DRAW_II_SPEED_MULTIPLIER
        p7.throw.cooldown = t1.QUICK_DRAW_II_COOLDOWN

        return
    end

    local upgrades4 = p7.upgrades
    local SPEED_INCREASE = CardUpgradeType.SPEED_INCREASE

    if table.find(upgrades4, SPEED_INCREASE) ~= nil then
        p7.throw.speedMultiplier = t1.QUICK_DRAW_I_SPEED_MULTIPLIER
        p7.throw.cooldown = t1.QUICK_DRAW_I_COOLDOWN
    else
        p7.throw.speedMultiplier = 1
        p7.throw.cooldown = t1.BASE_COOLDOWN
    end
end

function t26.getUpgradesToChoose(p8, p9, p10, p11) -- line: 449
    -- upvalues: WeightedSelect (copy), v1 (copy), CardUpgradeType (copy), t1 (copy), t5 (copy)
    local v50 = v1.keys(t5)

    local function v51(p12) -- line: 453
        -- upvalues: t5 (copy)
        return not t5[p12].disabled
    end

    local t28 = {}
    local n1 = 0

    for v52, v53 in v50 do
        local _ = v52 - 1

        if not t5[v53].disabled == true then
            n1 += 1
            t28[n1] = v53
        end
    end

    local t29 = {}
    local n2 = 0

    for v54, v55 in t28 do
        local _ = v54 - 1

        if table.find(p8, v55) == nil == true then
            n2 += 1
            t29[n2] = v55
        end
    end

    local t30 = {}
    local n3 = 0

    for v56, v57 in t29 do
        local _ = v56 - 1

        if not (if p11 == nil then p11 else table.find(p11, v57) ~= nil) == true then
            n3 += 1
            t30[n3] = v57
        end
    end

    local t31 = {}

    local function v58(p13) -- line: 508
        -- upvalues: t31 (ref), t5 (copy)
        local v59 = t5[p13]

        if v59.locks then
            local t32 = {}
            local v60 = #t32
            local v61 = #t31

            table.move(t31, 1, v61, v60 + 1, t32)

            local v62 = v60 + v61
            local locks = v59.locks

            table.move(locks, 1, #locks, v62 + 1, t32)
            t31 = t32
        end
    end

    for v63, v64 in p8 do
        v58(v64, v63 - 1, p8)
    end

    local t33 = {}
    local n4 = 0

    for v65, v66 in t30 do
        local _ = v65 - 1
        local t34 = t31

        if table.find(t34, v66) == nil == true then
            n4 += 1
            t33[n4] = v66
        end
    end

    local t35 = {}
    local n5 = 0

    for v67, v68 in t33 do
        local _ = v67 - 1
        local tierRequired = t5[v68].tierRequired

        if tierRequired == nil then
            tierRequired = 0
        end

        if tierRequired <= p9 == true then
            n5 += 1
            t35[n5] = v68
        end
    end

    local t36 = {}
    local n6 = 0

    for v69, v70 in t35 do
        local _ = v69 - 1
        local prevUpgrade = t5[v70].prevUpgrade

        if (not prevUpgrade or table.find(p8, prevUpgrade) ~= nil) == true then
            n6 += 1
            t36[n6] = v70
        end
    end

    local t37 = {
        CardUpgradeType.DAMAGE_INCREASE_I,
        CardUpgradeType.CRITICAL_HIT,
        CardUpgradeType.LIFE_STEAL,
        CardUpgradeType.EXPLOSION,
        CardUpgradeType.KNOCKBACK
    }
    local t38 = {}
    local n7 = 0

    for v71, v72 in t37 do
        local _ = v71 - 1
        local v73 = table.find(p8, v72) == nil

        if v73 then
            local v74 = v72 == CardUpgradeType.KNOCKBACK

            if v74 then
                local VOLLEY = CardUpgradeType.VOLLEY

                v74 = table.find(p8, VOLLEY) ~= nil
            end

            v73 = not v74
        end

        if v73 == true then
            n7 += 1
            t38[n7] = v72
        end
    end

    local v75 = #t38
    local t39 = {}
    local n8 = 0

    for v76, v77 in t36 do
        local _ = v76 - 1

        if (v77 ~= CardUpgradeType.JACK_OF_ALL_TRADES or t1.JACK_OF_ALL_TRADES_MIN_AVAILABLE_BONUSES <= v75) == true then
            n8 += 1
            t39[n8] = v77
        end
    end

    local t40 = {}
    local v78 = WeightedSelect.new(t40)
    local t41 = {}
    local _math = math
    local _math2 = math
    local v79 = if p10 == nil then 3 else p10
    local v80 = _math2.max(v79, 0)
    local v81 = #t39
    local v82 = _math.min(v80, v81)
    local v83 = false
    local n9 = 0

    while true do
        if v83 then
            n9 += 1
        else
            v83 = true
        end

        if n9 < v82 then
            local function v84(p14) -- line: 646
                -- upvalues: p8 (copy), t40 (copy), CardUpgradeType (copy), t1 (copy), t5 (copy)
                local weight = t5[p14].weight
                local v85 = p14 == CardUpgradeType.MOONLIT

                if v85 then
                    local OVERSIZED = CardUpgradeType.OVERSIZED

                    v85 = table.find(p8, OVERSIZED) ~= nil
                end

                if v85 then
                    weight *= t1.MOONLIT_OVERSIZED_WEIGHT_MULTIPLIER
                end

                table.insert(t40, {
                    type = p14,
                    weight = weight
                })
            end

            for v86, v87 in t39 do
                v84(v87, v86 - 1, t39)
            end

            v78:setObjects(t40)
            table.insert(t41, v78:selectRandom().type)

            local t43 = {}
            local n10 = 0

            for v88, v89 in t39 do
                local _ = v88 - 1

                if table.find(t41, v89) == nil == true then
                    n10 += 1
                    t43[n10] = v89
                end
            end

            table.clear(t40)
            t39 = t43
            continue
        end

        break
    end

    return t41
end

return {
    CardConstants = t1,
    CardUpgradeRarity = self,
    CardUpgradeType = CardUpgradeType,
    CardUpgrades = t5,
    CardUtil = t26
}
