-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BloodAssassinUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-assassin-util").BloodAssassinUtil
local DefenderScannerMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance").DefenderScannerMode
local FrostyGunMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "frosty-gun", "frosty-gun-util").FrostyGunMode
local NecromancerSummonType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "necromancer", "necromancer-kit-util").NecromancerSummonType
local t1 = {
    barbarianRage = 0,
    iceQueenProgress = 0,
    canUseYetiAbilityNext = 1e999,
    lumenProgress = 0,
    emberProgress = 0,
    hannahCombo = 0,
    voidDragonProgress = 0,
    activeContract = nil,
    cardUpgradeChoiceTier = nil,
    cardRerolls = 0,
    cardRerollKillProgress = 0,
    wizardAbility = AbilityId.LIGHTNING_STRIKE,
    defenderScannerMode = DefenderScannerMode.PLACE,
    pigsyResources = {
        coin = 0
    },
    bloodUpgrades = BloodAssassinUtil:getDefaultAssassinUpgradeInfo(),
    availableContracts = {},
    cardAvailableUpgrades = {},
    cardUpgrades = {},
    frostyGunMode = FrostyGunMode.MIST,
    necromancerSummonType = NecromancerSummonType.MELEE
}

return {
    KitReducer = function(p1, p2) -- KitReducer | line: 32
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1
        local type = p2.type

        if type == "KitBarbarianSetRage" then
            local t2 = {}

            for v2, v3 in v1 do
                t2[v2] = v3
            end

            t2.barbarianRage = p2.rage

            return t2
        end

        if type == "KitWizardSetAbility" then
            local t3 = {}

            for v4, v5 in v1 do
                t3[v4] = v5
            end

            t3.wizardAbility = p2.ability

            return t3
        end

        if type == "KitDefenderScannerSetMode" then
            local t4 = {}

            for v6, v7 in v1 do
                t4[v6] = v7
            end

            t4.defenderScannerMode = p2.mode

            return t4
        end

        if type == "KitBountyHunterSetTarget" then
            local t5 = {}

            for v8, v9 in v1 do
                t5[v8] = v9
            end

            t5.bountyHunterTarget = p2.bountyHunterTarget

            return t5
        end

        if type == "KitBountyHunterSetReward" then
            local t6 = {}

            for v10, v11 in v1 do
                t6[v10] = v11
            end

            t6.bountyHunterReward = p2.bountyHunterReward

            return t6
        end

        if type == "KitAngelIncrementProgress" then
            local t7 = {}

            for v12, v13 in v1 do
                t7[v12] = v13
            end

            t7.angelProgress = p2.progress

            return t7
        end

        if type == "KitIceQueenSetProgress" then
            local t8 = {}

            for v14, v15 in v1 do
                t8[v14] = v15
            end

            t8.iceQueenProgress = p2.progress

            return t8
        end

        if type == "KitYetiSetWhenCanUseAbility" then
            local t9 = {}

            for v16, v17 in v1 do
                t9[v16] = v17
            end

            t9.canUseYetiAbilityNext = p2.when

            return t9
        end

        if type == "KitLumenSetProgress" then
            local t10 = {}

            for v18, v19 in v1 do
                t10[v18] = v19
            end

            t10.lumenProgress = p2.progress

            return t10
        end

        if type == "KitEmberIncrementProgress" then
            local t11 = {}

            for v20, v21 in v1 do
                t11[v20] = v21
            end

            local emberProgress = v1.emberProgress

            if emberProgress == nil then
                emberProgress = 0
            end

            t11.emberProgress = emberProgress + p2.progress

            return t11
        end

        if type == "KitPigsyIncrementResource" then
            local t12 = {}

            for v22, v23 in v1 do
                t12[v22] = v23
            end

            t12.pigsyResources = p2.progress

            return t12
        end

        if type == "KitHannahSetCombo" then
            local t13 = {}

            for v24, v25 in v1 do
                t13[v24] = v25
            end

            t13.hannahCombo = p2.combo

            return t13
        end

        if type == "KitVoidDragonIncrementProgress" then
            local voidDragonProgress = v1.voidDragonProgress

            if voidDragonProgress == nil then
                voidDragonProgress = 0
            end

            local v28 = math.max(0, (math.min(1, voidDragonProgress + p2.progress)))
            local t14 = {}

            for v29, v30 in v1 do
                t14[v29] = v30
            end

            t14.voidDragonProgress = v28

            return t14
        end

        if type == "SetBloodUpgrades" then
            local t15 = {}

            for v31, v32 in v1 do
                t15[v31] = v32
            end

            t15.bloodUpgrades = p2.upgrades

            return t15
        end

        if type == "SetAvailableContracts" then
            local t16 = {}

            for v33, v34 in v1 do
                t16[v33] = v34
            end

            t16.availableContracts = p2.contracts

            return t16
        end

        if type == "SetActiveContract" then
            local t17 = {}

            for v35, v36 in v1 do
                t17[v35] = v36
            end

            t17.activeContract = p2.activeContract

            return t17
        end

        if type == "KitCardSetAvailableUpgrades" then
            local t18 = {}

            for v37, v38 in v1 do
                t18[v37] = v38
            end

            t18.cardAvailableUpgrades = p2.availableUpgrades
            t18.cardUpgradeChoiceTier = p2.choiceTier
            t18.cardRerolls = p2.rerolls
            t18.cardRerollKillProgress = p2.rerollKillProgress

            return t18
        end

        if type == "KitCardSetUpgrades" then
            local t19 = {}

            for v39, v40 in v1 do
                t19[v39] = v40
            end

            t19.cardUpgrades = p2.upgrades

            return t19
        end

        if type == "FrostyGunSetMode" then
            local t20 = {}

            for v41, v42 in v1 do
                t20[v41] = v42
            end

            t20.frostyGunMode = p2.frostyGunMode

            return t20
        end

        if type ~= "NecromancerSetMode" then
            return v1
        end

        local t21 = {}

        for v43, v44 in v1 do
            t21[v43] = v44
        end

        t21.necromancerSummonType = p2.necromancerSummonMode

        return t21
    end
}
