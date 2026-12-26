-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Workspace = services.HttpService, services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CustomKitConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-constants").CustomKitConstants
local CustomKitTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-types").CustomKitTypes
local t1 = {
    SUPPORTED_PROJECTILE_MODEL = {
        ItemType.ARROW,
        ItemType.IRON_ARROW,
        ItemType.FIREWORK_ARROW,
        ItemType.VOLLEY_ARROW,
        ItemType.ROCKET_LAUNCHER_MISSILE,
        ItemType.IMPULSE_GRENADE,
        ItemType.STUN_GRENADE,
        ItemType.HOT_POTATO,
        ItemType.BANANA_PEEL,
        ItemType.SPEAR,
        ItemType.SNOWBALL,
        ItemType.BLACKHOLE_BOMB,
        ItemType.THROWING_KNIFE,
        ItemType.CARROT_ROCKET,
        ItemType.BOBA_PEARL,
        ItemType.DETONATED_BOMB,
        ItemType.DIZZY_TOAD,
        ItemType.TENNIS_BALL,
        ItemType.SAND_SPEAR,
        ItemType.GHOST_ORB,
        ItemType.NINJA_CHAKRAM_1,
        ItemType.NINJA_CHAKRAM_2,
        ItemType.NINJA_CHAKRAM_3,
        ItemType.NINJA_CHAKRAM_4,
        ItemType.BANANARANG,
        ItemType.DISCO_GRENADE
    }
}
local getTotalKitStatCost, getTotalAbilityCost

function t1.getTotalKitCost(p1) -- line: 18
    -- upvalues: getTotalKitStatCost (ref), getTotalAbilityCost (ref)
    local v1 = 0 + getTotalKitStatCost(p1)

    for v2, v3 in p1.abilities do
        local _ = v2 - 1

        v1 += getTotalAbilityCost(v3)
    end

    return v1
end

function getTotalKitStatCost(p2) -- line: 33
    -- upvalues: CustomKitConstants (copy)
    local n1 = 0
    local stats = p2.stats

    local function v4(p3, p4) -- line: 37
        -- upvalues: n1 (ref), CustomKitConstants (copy)
        local v5 = CustomKitConstants.StatCostsAndValues[p4]

        if not v5 then
            return
        end

        local v6

        for v7, v8 in v5 do
            local _ = v7 - 1

            if v8.level == p3 == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        if v6 then
            local v9 = n1

            n1 = v9 + v6.cost
        end
    end

    for v10, v11 in stats do
        v4(v11, v10, stats)
    end

    return n1
end

t1.getTotalKitStatCost = getTotalKitStatCost

function t1.getRemainingKitPoints(p5) -- line: 66
    -- upvalues: CustomKitConstants (copy), t1 (copy)
    return CustomKitConstants.MaxKitPoints - t1.getTotalKitCost(p5)
end

function t1.isMaxStatLevel(p6, p7) -- line: 70
    -- upvalues: t1 (copy)
    return t1.getStatCost(p6, p7 + 1) == nil
end

function t1.isMinStatLevel(p8, p9) -- line: 75
    -- upvalues: t1 (copy)
    return t1.getStatCost(p8, p9 - 1) == nil
end

function t1.canDecreaseStat(_, p11, p12) -- line: 80
    -- upvalues: t1 (copy)
    return t1.getStatCost(p11, p12 - 1) ~= nil
end

function t1.canIncreaseStat(p13, p14, p15) -- line: 89
    -- upvalues: t1 (copy)
    local v12 = t1.getStatCost(p14, p15 + 1)

    if v12 == nil then
        return false
    end

    local v13 = t1.getRemainingKitPoints(p13)
    local v14 = t1.getStatCost(p14, p15)

    if v14 == nil then
        v14 = 0
    end

    return not (v13 + v14 < v12)
end

function t1.isMaxAbilityPropertyLevel(p16, p17) -- line: 108
    -- upvalues: t1 (copy)
    local v15 = t1.getAbilityPropertyLevel(p16, p17)

    if v15 == nil then
        v15 = 0
    end

    return t1.getAbilityPropertyCost(p16, p17, v15 + 1) == nil
end

function t1.isMinAbilityPropertyLevel(p18, p19) -- line: 118
    -- upvalues: t1 (copy)
    local v16 = t1.getAbilityPropertyLevel(p18, p19)

    if v16 == nil then
        v16 = 0
    end

    return t1.getAbilityPropertyCost(p18, p19, v16 - 1) == nil
end

function t1.canIncreaseAbilityProperty(p20, p21, p22) -- line: 128
    -- upvalues: t1 (copy)
    local v17 = t1.getAbilityPropertyLevel(p21, p22)

    if v17 == nil then
        v17 = 0
    end

    local v18 = t1.getAbilityPropertyCost(p21, p22, v17)
    local v19 = t1.getAbilityPropertyCost(p21, p22, v17 + 1)

    if v19 == nil then
        return false
    end

    local v20 = t1.getRemainingKitPoints(p20)

    if v18 == nil then
        v18 = 0
    end

    return not (v20 + v18 < v19)
end

function t1.canDecreaseAbilityProperty(_, p24, p25) -- line: 151
    -- upvalues: t1 (copy)
    local v21 = t1.getAbilityPropertyLevel(p24, p25)

    if v21 == nil then
        v21 = 0
    end

    return t1.getAbilityPropertyCost(p24, p25, v21 - 1) ~= nil
end

function t1.isKitValid(p26) -- line: 161
    -- upvalues: CustomKitConstants (copy), t1 (copy)
    local v22 = t1.getTotalKitCost(p26) <= CustomKitConstants.MaxKitPoints
    local abilities = p26.abilities

    local function v23(p27) -- line: 164
        -- upvalues: t1 (copy)
        return t1.isAbilityValid(p27)
    end

    local v24 = true

    for v25, v26 in abilities do
        local _ = v25 - 1

        if not t1.isAbilityValid(v26) then
            v24 = false
            break
        end
    end

    return v22 and v24
end

local getAbilityPropertyCost

function getTotalAbilityCost(p28) -- line: 181
    -- upvalues: CustomKitTypes (copy), getAbilityPropertyCost (ref)
    local v27 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.COOLDOWN)

    if v27 == nil then
        v27 = 0
    end

    local v28 = 0 + v27
    local v29 = if p28.targetTeam == CustomKitTypes.TargetTeam.ALLY then CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY else CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY
    local v30 = getAbilityPropertyCost(p28, v29)

    if v30 == nil then
        v30 = 0
    end

    local v31 = v28 + v30
    local v32 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.TARGET_TYPE)

    if v32 == nil then
        v32 = 0
    end

    local v33 = v31 + v32
    local v34 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.TARGET_TEAM)

    if v34 == nil then
        v34 = 0
    end

    local v35 = v33 + v34
    local v36

    if p28.targetType == CustomKitTypes.TargetType.PROJECTILE then
        local v37 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.PROJECTILE_SPEED)

        if v37 == nil then
            v37 = 0
        end

        local v38 = v35 + v37
        local v39 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS)

        if v39 == nil then
            v39 = 0
        end

        v36 = v38 + v39
    elseif p28.targetType == CustomKitTypes.TargetType.AOE then
        local v40 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.AOE_RADIUS)

        if v40 == nil then
            v40 = 0
        end

        v36 = v35 + v40
    elseif p28.targetType == CustomKitTypes.TargetType.AURA then
        local v41 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.AURA_RADIUS)

        if v41 == nil then
            v41 = 0
        end

        local v42 = v35 + v41
        local v43 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.AURA_DURATION)

        if v43 == nil then
            v43 = 0
        end

        v36 = v42 + v43
    elseif p28.targetType == CustomKitTypes.TargetType.MELEE then
        local v44 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.AURA_RADIUS)

        if v44 == nil then
            v44 = 0
        end

        v36 = v35 + v44
    else
        v36 = v35
    end

    if not p28.statusEffect then
        return v36
    end

    local v45 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT)

    if v45 == nil then
        v45 = 0
    end

    local v46 = v36 + v45
    local v47 = getAbilityPropertyCost(p28, CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION)

    if v47 == nil then
        v47 = 0
    end

    return v46 + v47
end

t1.getTotalAbilityCost = getTotalAbilityCost

function t1.getAbilityPropertyCostsAndValuesArray(p29, p30) -- line: 267
    -- upvalues: CustomKitConstants (copy)
    local v48 = CustomKitConstants.AbilityPropertyCostsAndValuesTargetTypeOverrides[p29.targetType]

    if v48 ~= nil then
        v48 = v48[p30]
    end

    if v48 == nil then
        v48 = CustomKitConstants.DefaultAbilityPropertyCostsAndValues[p30]
    end

    return v48
end

local getAbilityPropertyLevel

local function getAbilityPropertyCostAndValue(p31, p32, p33) -- line: 287
    -- upvalues: CustomKitConstants (copy), CustomKitTypes (copy), getAbilityPropertyLevel (ref)
    local v49 = p33
    local v50 = CustomKitConstants.AbilityPropertyCostsAndValuesTargetTypeOverrides[p31.targetType]

    if v50 ~= nil then
        v50 = v50[p32]
    end

    if v50 == nil then
        v50 = CustomKitConstants.DefaultAbilityPropertyCostsAndValues[p32]
    end

    if v50 == nil then
        return nil
    end

    if p33 == nil then
        v49 = getAbilityPropertyLevel(p31, p32)
    end

    local v51

    for v52, v53 in v50 do
        local _ = v52 - 1

        if v53.level == v49 == true then
            v51 = v53
            break
        end

        v51 = nil
    end

    if not v51 then
        return nil
    end

    if p32 == CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION then
        local statusEffect = p31.statusEffect

        if statusEffect then
            local v54 = CustomKitConstants.StatusEffectDurationOverrides[statusEffect]

            if v54 ~= nil then
                local v55

                for v56, v57 in v54 do
                    local _ = v56 - 1

                    if v57.level == p31.propertyLevels[p32] == true then
                        v55 = v57
                        break
                    end

                    v55 = nil
                end

                v54 = if v55 ~= nil then v55.value else v55
            end

            if v54 ~= nil then
                v51.value = v54
            end
        end
    end

    return v51
end

t1.getAbilityPropertyCostAndValue = getAbilityPropertyCostAndValue

function getAbilityPropertyLevel(p34, p35) -- line: 346
    -- upvalues: CustomKitConstants (copy)
    local v58 = p34.propertyLevels[p35]

    if v58 ~= nil then
        return v58
    end

    local v59 = CustomKitConstants.AbilityPropertyCostsAndValuesTargetTypeOverrides[p34.targetType]

    if v59 ~= nil then
        v59 = v59[p35]
    end

    if v59 == nil then
        v59 = CustomKitConstants.DefaultAbilityPropertyCostsAndValues[p35]
    end

    if v59 == nil then
        return nil
    end

    local level = v59[1].level

    p34.propertyLevels[p35] = level

    return level
end

t1.getAbilityPropertyLevel = getAbilityPropertyLevel

function getAbilityPropertyCost(p36, p37, p38) -- line: 368
    -- upvalues: CustomKitConstants (copy), CustomKitTypes (copy), getAbilityPropertyLevel (ref), getAbilityPropertyCostAndValue (copy)
    if p37 == CustomKitTypes.AbilityPropertyKey.TARGET_TYPE then
        return CustomKitConstants.TargetTypeCosts[p36.targetType]
    end

    local v60 = if p38 == nil then getAbilityPropertyLevel(p36, p37) else p38

    if v60 == nil then
        return nil
    end

    local v61 = getAbilityPropertyCostAndValue(p36, p37, v60)

    return if v61 ~= nil then v61.cost else nil
end

t1.getAbilityPropertyCost = getAbilityPropertyCost

local function getAbilityPropertyValue(p39, p40) -- line: 388
    -- upvalues: CustomKitConstants (copy), CustomKitTypes (copy), getAbilityPropertyCostAndValue (copy)
    if p40 == CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION then
        local statusEffect = p39.statusEffect

        if statusEffect then
            local v62 = CustomKitConstants.StatusEffectDurationOverrides[statusEffect]

            if v62 ~= nil then
                local v63

                for v64, v65 in v62 do
                    local _ = v64 - 1

                    if v65.level == p39.propertyLevels[p40] == true then
                        v63 = v65
                        break
                    end

                    v63 = nil
                end

                v62 = if v63 ~= nil then v63.value else v63
            end

            if v62 ~= nil then
                return v62
            end
        end
    end

    local v66 = getAbilityPropertyCostAndValue(p39, p40)

    return if v66 ~= nil then v66.value else nil
end

t1.getAbilityPropertyValue = getAbilityPropertyValue

function t1.getPotencyType(p41) -- line: 428
    -- upvalues: CustomKitTypes (copy)
    if p41.targetTeam == CustomKitTypes.TargetTeam.ALLY then
        return CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY
    end

    if p41.targetTeam == CustomKitTypes.TargetTeam.ENEMY then
    end

    return CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY
end

function t1.setAbilityPropertyLevel(p42, p43, p44) -- line: 437
    p42.propertyLevels[p43] = p44
end

function t1.createAbilityMetaFromCustomAbility(p45) -- line: 444
    -- upvalues: KnitClient (copy), Workspace (copy), BedwarsImageId (copy), CustomKitTypes (copy), t1 (copy)
    local t2 = {
        actionBarName = p45.name
    }
    local t3 = {
        id = p45.id
    }
    local v67 = t1.getAbilityPropertyValue(p45, CustomKitTypes.AbilityPropertyKey.COOLDOWN)

    t3.duration = if v67 == nil then 5 else v67
    t2.cooldown = t3
    t2.actionBarDescription = p45.description
    t2.triggerConfig = {
        abilityButton = {
            icon = BedwarsImageId.STAR_SOLID
        },
        abilityType = p45.triggerType,
        getExtraData = function() -- getExtraData | line: 465
            -- upvalues: p45 (copy), KnitClient (copy), Workspace (copy), CustomKitTypes (copy)
            if p45.targetType ~= CustomKitTypes.TargetType.PROJECTILE then
                return nil
            end

            local LookVector = Workspace.CurrentCamera.CFrame.LookVector

            if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
                LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
            end

            return {
                direction = LookVector
            }
        end
    }
    t2.isCustom = true

    return t2
end

function t1.isAbilityValid(p46) -- line: 482
    -- upvalues: CustomKitTypes (copy)
    if p46.color == nil then
        p46.color = {
            r = 201,
            g = 74,
            b = 74
        }
    end

    local statusEffect = p46.statusEffect

    if statusEffect then
        if p46.targetTeam == CustomKitTypes.TargetTeam.ALLY then
            local AllyStatusEffects = CustomKitTypes.AllyStatusEffects

            if (table.find(AllyStatusEffects, statusEffect) or 0) - 1 == -1 then
            end
        else
            local EnemyStatusEffects = CustomKitTypes.EnemyStatusEffects

            if (table.find(EnemyStatusEffects, statusEffect) or 0) - 1 == -1 then
            end
        end
    end

    return true
end

local function getNewKit() -- line: 516
    -- upvalues: HttpService (copy), CustomKitTypes (copy)
    return {
        name = "New Kit",
        id = HttpService:GenerateGUID(),
        stats = {
            [CustomKitTypes.Stat.HEALTH] = 1,
            [CustomKitTypes.Stat.MELEE_DAMAGE] = 1,
            [CustomKitTypes.Stat.RANGED_DAMAGE] = 1,
            [CustomKitTypes.Stat.DEFENSE] = 1
        },
        abilities = {}
    }
end

t1.getNewKit = getNewKit

function t1.getAbilityInSlot(p47, p48) -- line: 530
    return if not (p48 < 0) and not (#p47.abilities <= p48) then p47.abilities[p48 + 1] else nil
end

function t1.getStatName(p49) -- line: 537
    -- upvalues: CustomKitTypes (copy)
    if p49 == CustomKitTypes.Stat.HEALTH then
        return "Health"
    end

    if p49 == CustomKitTypes.Stat.MELEE_DAMAGE then
        return "Melee Damage"
    end

    if p49 == CustomKitTypes.Stat.RANGED_DAMAGE then
        return "Ranged Damage"
    end

    if p49 == CustomKitTypes.Stat.DEFENSE then
        return "Defense"
    end

    if p49 == CustomKitTypes.Stat.SPEED then
        return "Speed"
    end

    if p49 == CustomKitTypes.Stat.KNOCKBACK_RESISTANCE then
        return "Knockback Resistance"
    end

    return "Unknown Stat"
end

local getStatValue

function t1.getStatEffectDescription(p50, p51) -- line: 562
    -- upvalues: CustomKitConstants (copy), CustomKitTypes (copy), getStatValue (ref)
    local v69 = getStatValue(p50, p51)

    if p50 == CustomKitTypes.Stat.HEALTH then
        local DefaultMaxHealth = CustomKitConstants.DefaultMaxHealth

        if v69 == nil then
            v69 = 0
        end

        return tostring(DefaultMaxHealth + v69) .. " Max Health"
    end

    if p50 == CustomKitTypes.Stat.MELEE_DAMAGE then
        local _string = string

        if v69 == nil then
            v69 = 0
        end

        return _string.format("%.2f", v69) .. "x Multiplier"
    end

    if p50 == CustomKitTypes.Stat.RANGED_DAMAGE then
        local _string = string

        if v69 == nil then
            v69 = 0
        end

        return _string.format("%.2f", v69) .. "x Multiplier"
    end

    if p50 == CustomKitTypes.Stat.DEFENSE then
        local _string = string

        if v69 == nil then
            v69 = 0
        end

        return _string.format("%.2f", 1 + v69) .. "x Multiplier"
    end

    if p50 == CustomKitTypes.Stat.SPEED then
        local _string = string

        if v69 == nil then
            v69 = 0
        end

        return _string.format("%.2f", v69) .. "x Multiplier"
    end

    if p50 ~= CustomKitTypes.Stat.KNOCKBACK_RESISTANCE then
        return (tostring(v69))
    end

    local _string = string

    if v69 == nil then
        v69 = 0
    end

    return _string.format("%.2f", v69) .. "x Multiplier"
end

function t1.getKitStatValue(p52, p53) -- line: 617
    -- upvalues: getStatValue (ref)
    local v71 = p52.stats[p53]

    if v71 == nil then
        return nil
    end

    return getStatValue(p53, v71)
end

function getStatValue(p54, p55) -- line: 627
    -- upvalues: CustomKitConstants (copy)
    local v72 = CustomKitConstants.StatCostsAndValues[p54]

    if v72 ~= nil then
        local v73

        for v74, v75 in v72 do
            local _ = v74 - 1

            if v75.level == p55 == true then
                v73 = v75
                break
            end

            v73 = nil
        end

        v72 = v73
    end

    return if v72 then v72.value else nil
end

t1.getStatValue = getStatValue

function t1.getStatCost(p56, p57) -- line: 650
    -- upvalues: CustomKitConstants (copy)
    local v76 = CustomKitConstants.StatCostsAndValues[p56]

    if v76 ~= nil then
        local v77

        for v78, v79 in v76 do
            local _ = v78 - 1

            if v79.level == p57 == true then
                v77 = v79
                break
            end

            v77 = nil
        end

        v76 = v77
    end

    return if v76 then v76.cost else nil
end

local function getNewAbility() -- line: 673
    -- upvalues: HttpService (copy), CustomKitTypes (copy)
    return {
        name = "New Ability",
        description = "",
        triggerType = "KitPrimary",
        id = HttpService:GenerateGUID(),
        targetType = CustomKitTypes.TargetType.SELF,
        targetTeam = CustomKitTypes.TargetTeam.ALLY,
        color = {
            r = 201,
            g = 74,
            b = 74
        },
        propertyLevels = {
            [CustomKitTypes.AbilityPropertyKey.COOLDOWN] = 1
        }
    }
end

t1.getNewAbility = getNewAbility

function t1.getProjectileOverrides(_) -- line: 692
    return nil
end

function t1.getNameForAbilityProperty(p59) -- line: 696
    -- upvalues: CustomKitTypes (copy)
    if p59 == CustomKitTypes.AbilityPropertyKey.COOLDOWN then
        return "Cooldown"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY then
        return "Damage Potency"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY then
        return "Heal Potency"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.PROJECTILE_SPEED then
        return "Projectile Speed"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS then
        return "Projectile Hit Radius"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.AOE_RADIUS then
        return "AOE Radius"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.AURA_RADIUS then
        return "Aura Radius"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.AURA_DURATION then
        return "Aura Duration"
    end

    if p59 == CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION then
        return "Status Effect Duration"
    end

    return "Unknown Property"
end

function t1.getAbilityPropertyEffectDescription(p60, p61) -- line: 729
    -- upvalues: CustomKitTypes (copy), getAbilityPropertyValue (copy)
    local v80 = getAbilityPropertyValue(p60, p61)

    if p61 == CustomKitTypes.AbilityPropertyKey.COOLDOWN then
        return tostring(v80) .. "s"
    end

    if p61 == CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY then
        return tostring(v80) .. " damage"
    end

    if p61 == CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY then
        return "Heal " .. tostring(v80) .. " HP"
    end

    if p61 == CustomKitTypes.AbilityPropertyKey.PROJECTILE_SPEED then
        return tostring(v80) .. " studs per second"
    end

    if p61 == CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS or p61 == CustomKitTypes.AbilityPropertyKey.AOE_RADIUS or p61 == CustomKitTypes.AbilityPropertyKey.AURA_RADIUS then
        return tostring(v80) .. " studs"
    end

    if p61 == CustomKitTypes.AbilityPropertyKey.AURA_DURATION or p61 == CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION then
        return tostring(v80) .. "s"
    end

    return (tostring(v80))
end

function t1.getAbilityPropertyDropdownItems(p62, p63) -- line: 763
    -- upvalues: CustomKitConstants (copy), CustomKitTypes (copy)
    if p63 == CustomKitTypes.AbilityPropertyKey.TARGET_TYPE then
        local t5 = {
            text = "Self (" .. tostring(CustomKitConstants.TargetTypeCosts[CustomKitTypes.TargetType.SELF]) .. " points)"
        }

        t5.value = CustomKitTypes.TargetType.SELF

        local t6 = {
            text = "Projectile (" .. tostring(CustomKitConstants.TargetTypeCosts[CustomKitTypes.TargetType.PROJECTILE]) .. " points)"
        }

        t6.value = CustomKitTypes.TargetType.PROJECTILE

        local t7 = {
            text = "Burst AOE (" .. tostring(CustomKitConstants.TargetTypeCosts[CustomKitTypes.TargetType.AOE]) .. " points)"
        }

        t7.value = CustomKitTypes.TargetType.AOE

        local t8 = {
            text = "Aura (" .. tostring(CustomKitConstants.TargetTypeCosts[CustomKitTypes.TargetType.AURA]) .. " points)"
        }

        t8.value = CustomKitTypes.TargetType.AURA

        return { t5, t6, t7, t8 }
    end

    if p63 == CustomKitTypes.AbilityPropertyKey.TARGET_TEAM then
        return {
            {
                text = "Enemy",
                value = CustomKitTypes.TargetTeam.ENEMY
            },
            {
                text = "Ally",
                value = CustomKitTypes.TargetTeam.ALLY
            }
        }
    end

    if p63 == CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT then
        if p62.targetTeam == CustomKitTypes.TargetTeam.ALLY then
            local AllyStatusEffects = CustomKitTypes.AllyStatusEffects

            local function v85(p64) -- line: 802
                -- upvalues: CustomKitConstants (copy)
                local v86 = CustomKitConstants.StatusEffectNames[p64]

                if v86 == nil then
                    v86 = p64 .. " (" .. tostring(CustomKitConstants.StatusEffectCost) .. " points)"
                end

                local t9 = {
                    text = v86
                }

                t9.value = p64

                return t9
            end

            local v88 = table.create(#AllyStatusEffects)

            for v89, v90 in AllyStatusEffects do
                local _ = v89 - 1
                local v91 = CustomKitConstants.StatusEffectNames[v90]

                if v91 == nil then
                    v91 = v90 .. " (" .. tostring(CustomKitConstants.StatusEffectCost) .. " points)"
                end

                local t10 = {
                    text = v91
                }

                t10.value = v90
                v88[v89] = t10
            end

            return v88
        end

        if p62.targetTeam == CustomKitTypes.TargetTeam.ENEMY then
            local EnemyStatusEffects = CustomKitTypes.EnemyStatusEffects

            local function v92(p65) -- line: 824
                -- upvalues: CustomKitConstants (copy)
                local v93 = CustomKitConstants.StatusEffectNames[p65]

                if v93 == nil then
                    v93 = p65 .. " (" .. tostring(CustomKitConstants.StatusEffectCost) .. " points)"
                end

                local t11 = {
                    text = v93
                }

                t11.value = p65

                return t11
            end

            local v95 = table.create(#EnemyStatusEffects)

            for v96, v97 in EnemyStatusEffects do
                local _ = v96 - 1
                local v98 = CustomKitConstants.StatusEffectNames[v97]

                if v98 == nil then
                    v98 = v97 .. " (" .. tostring(CustomKitConstants.StatusEffectCost) .. " points)"
                end

                local t12 = {
                    text = v98
                }

                t12.value = v97
                v95[v96] = t12
            end

            return v95
        end
    end

    return {}
end

function t1.getStatusEffectFromCustomStatusEffectType(p66) -- line: 849
    -- upvalues: CustomKitConstants (copy)
    return CustomKitConstants.CustomStatusEffectToActualStatusEffectMap[p66]
end

function t1.getAbilityColor(p67) -- line: 855
    return Color3.fromRGB(p67.color.r, p67.color.g, p67.color.b)
end

function t1.getDebugKit() -- line: 859
    -- upvalues: CustomKitTypes (copy), getNewKit (copy), getNewAbility (copy)
    local v99 = getNewKit()
    local v100 = getNewAbility()

    table.insert(v99.abilities, v100)
    v100.statusEffect = CustomKitTypes.StatusEffectType.SHIELD

    local COOLDOWN = CustomKitTypes.AbilityPropertyKey.COOLDOWN

    v100.propertyLevels[COOLDOWN] = 5
    v99.stats[CustomKitTypes.Stat.HEALTH] = 5

    return v99
end

return {
    CustomKitUtil = t1
}
