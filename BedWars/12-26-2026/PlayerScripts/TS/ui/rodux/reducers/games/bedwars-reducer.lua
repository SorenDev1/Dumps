-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedTeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-type").BedTeamUpgrade
local TeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-type").TeamUpgrade
local t1 = {
    kills = {},
    bedBreaks = {},
    finalDeaths = {},
    kits = {},
    othersUsingKitSkin = {},
    teamBedStatus = {},
    itemTiersPurchased = {}
}
local v2 = v1.keys(TeamUpgrade)

local function v3(p1) -- line: 19
    return { p1, 0 }
end

local v5 = table.create(#v2)

for v6, v7 in v2 do
    local _ = v6 - 1

    v5[v6] = { v7, 0 }
end

local t2 = {}

for _, v8 in v5 do
    t2[v8[1]] = v8[2]
end

t1.myTeamUpgrades = t2
t1.teamUpgrades = {}
t1.kit = nil
t1.weapon = nil
t1.equippedKitSkins = nil
t1.ownedKits = {}
t1.ownedKitSkins = {}
t1.useKitSkin = true
t1.playerLevel = 0
t1.playerLevelTotalExperience = 0
t1.milestoneRewardsClaimed = {}
t1.freeKitLevel = 0
t1.bedCoins = 0
t1.favoriteKits = {}

local v9 = v1.keys(BedTeamUpgrade)

local function v10(p2) -- line: 48
    return { p2, false }
end

local v12 = table.create(#v9)

for v13, v14 in v9 do
    local _ = v13 - 1

    v12[v13] = { v14, false }
end

local t3 = {}

for _, v15 in v12 do
    t3[v15[1]] = v15[2]
end

t1.myBedTeamUpgrades = t3
t1.bedTeamUpgrades = {}
t1.bedHealth = {}
t1.bedPlatingHealth = {}

return {
    BedwarsReducer = function(p3, p4) -- BedwarsReducer | line: 66
        -- upvalues: MapUtil (copy), v1 (copy), BedPlatingUtil (copy), t1 (copy)
        local v16 = if p3 == nil then t1 else p3

        if p4.type == "BedwarsSetSome" then
            local t4 = {}

            for v18, v19 in v16 do
                t4[v18] = v19
            end

            for v20, v21 in p4.data do
                t4[v20] = v21
            end

            return t4
        end

        if p4.type == "BedwarsSetKills" then
            if p4.userId == nil then
                return v16
            end

            local t5 = {}

            for v23, v24 in v16 do
                t5[v23] = v24
            end

            local t6 = {}

            for v25, v26 in v16.kills do
                t6[v25] = v26
            end

            t6[p4.userId] = p4.kills
            t5.kills = t6

            return t5
        end

        local v27
        local v22
        local v17

        if p4.type == "BedwarsIncrementKills" then
            if p4.userId == nil then
                return v16
            end

            v17 = v16.kills[p4.userId]

            if v17 ~= 0 and v17 == v17 and v17 then
                v22 = v16.kills
                v27 = p4.userId
                v22[v27] += 1

                return v16
            end

            local t7 = {}

            for v28, v29 in v16 do
                t7[v28] = v29
            end

            local t8 = {}

            for v30, v31 in v16.kills do
                t8[v30] = v31
            end

            t8[p4.userId] = 1
            t7.kills = t8

            return t7
        end

        local v32

        if p4.type == "BedwarsSetBedBreaks" then
            v17 = p4.userId

            if v17 ~= 0 and v17 == v17 and v17 then
                v22 = v16.bedBreaks[p4.userId]

                if v22 ~= 0 and v22 == v22 and v22 then
                    v27 = v16.bedBreaks
                    v32 = p4.userId
                    v27[v32] += 1

                    local t9 = {}

                    for v33, v34 in v16 do
                        t9[v33] = v34
                    end

                    return t9
                end

                local t10 = {}

                for v35, v36 in v16 do
                    t10[v35] = v36
                end

                local t11 = {}

                for v37, v38 in v16.bedBreaks do
                    t11[v37] = v38
                end

                t11[p4.userId] = 1
                t10.bedBreaks = t11

                return t10
            end
        end

        if p4.type == "BedwarsSetFinalDeaths" then
            if p4.userId == nil then
                return v16
            end

            local t12 = {}

            for v39, v40 in v16 do
                t12[v39] = v40
            end

            local t13 = {}

            for v41, v42 in v16.finalDeaths do
                t13[v41] = v42
            end

            t13[p4.userId] = p4.dead
            t12.finalDeaths = t13

            return t12
        end

        if p4.type == "BedwarsSetKits" then
            if p4.userId == nil then
                return v16
            end

            local t14 = {}

            for v43, v44 in v16 do
                t14[v43] = v44
            end

            local t15 = {}

            for v45, v46 in v16.kits do
                t15[v45] = v46
            end

            t15[p4.userId] = p4.kit
            t14.kits = t15

            return t14
        end

        if p4.type == "SetBedwarsWeapon" then
            v17 = {}

            for v47, v48 in v16 do
                v17[v47] = v48
            end

            v17.weapon = p4.weapon

            return v17
        end

        if p4.type == "BedwarsSetTeamUpgrades" then
            if p4.teamId == nil then
                return v16
            end

            local t16 = {}

            for v49, v50 in v16 do
                t16[v49] = v50
            end

            local t17 = {}

            for v51, v52 in v16.teamUpgrades do
                t17[v51] = v52
            end

            t17[p4.teamId] = p4.teamUpgrades
            t16.teamUpgrades = t17

            return t16
        end

        if p4.type == "SetMyTeamUpgrades" then
            v17 = {}

            for v53, v54 in v16 do
                v17[v53] = v54
            end

            v17.myTeamUpgrades = p4.myTeamUpgrades

            return v17
        end

        if p4.type == "BedwarsSetBedTeamUpgrades" then
            if p4.teamId == nil then
                return v16
            end

            local t18 = {}

            for v55, v56 in v16 do
                t18[v55] = v56
            end

            local t19 = {}

            for v57, v58 in v16.bedTeamUpgrades do
                t19[v57] = v58
            end

            t19[p4.teamId] = p4.bedTeamUpgrades
            t18.bedTeamUpgrades = t19

            return t18
        end

        if p4.type == "SetMyBedTeamUpgrades" then
            v17 = {}

            for v59, v60 in v16 do
                v17[v59] = v60
            end

            v17.myBedTeamUpgrades = p4.myBedTeamUpgrades

            return v17
        end

        if p4.type == "SetBedHealth" then
            if p4.teamId == nil then
                return v16
            end

            local t20 = {}

            for v61, v62 in v16 do
                t20[v61] = v62
            end

            local t21 = {}

            for v63, v64 in v16.bedHealth or {} do
                t21[v63] = v64
            end

            t21[p4.teamId] = {
                health = p4.bedHealth,
                maxHealth = p4.maxBedHealth
            }
            t20.bedHealth = t21

            return t20
        end

        if p4.type == "SetBedPlatingHealth" then
            if p4.teamId == nil then
                return v16
            end

            local t22 = {}

            for v65, v66 in v16 do
                t22[v65] = v66
            end

            local t23 = {}

            for v67, v68 in v16.bedPlatingHealth or {} do
                t23[v67] = v68
            end

            t23[p4.teamId] = {
                health = p4.platingHealth,
                maxHealth = p4.maxPlatingHealth
            }
            t22.bedPlatingHealth = t23

            return t22
        end

        if p4.type == "BedwarsSetBedStatus" then
            if p4.teamId == nil then
                return v16
            end

            local t24 = {}

            for v69, v70 in v16 do
                t24[v69] = v70
            end

            local t25 = {}

            for v71, v72 in v16.teamBedStatus do
                t25[v71] = v72
            end

            t25[p4.teamId] = p4.bedStatus
            t24.teamBedStatus = t25

            return t24
        end

        if p4.type == "BedwarsSetBedAliveSuddenDeath" then
            print("[BW Reducer]: Before", v16.teamBedStatus)

            local t26 = {}

            for v73, v74 in (v1.keys(v16.teamBedStatus)) do
                local v75 = v73 - 1

                t26[v74] = BedPlatingUtil.BedStatus.BED_BROKEN
                v75 = t26[v74]
            end

            print("[BW Reducer]: After", v16.teamBedStatus)
            v27 = {}

            for v76, v77 in v16 do
                v27[v76] = v77
            end

            v27.teamBedStatus = t26

            return v27
        end

        local v78

        if p4.type == "BedwarsAddItemPurchased" then
            local t27 = {}

            for v79, v80 in v16 do
                t27[v79] = v80
            end

            local t28 = {}

            v27 = #t28
            v32 = v16.itemTiersPurchased
            v78 = #v32
            table.move(v32, 1, v78, v27 + 1, t28)
            t28[v27 + v78 + 1] = p4.itemType
            t27.itemTiersPurchased = t28

            return t27
        end

        if p4.type == "BedwarsBulkAddItemPurchased" then
            local t29 = {}

            for v81, v82 in v16 do
                t29[v81] = v82
            end

            if p4.reset then
                v27 = {}
                v32 = #v27
                v78 = p4.itemTypes
                table.move(v78, 1, #v78, v32 + 1, v27)
            else
                v27 = {}
                v32 = #v27
                v78 = v16.itemTiersPurchased

                local v83 = #v78

                table.move(v78, 1, v83, v32 + 1, v27)
                v32 += v83
                v83 = p4.itemTypes
                table.move(v83, 1, #v83, v32 + 1, v27)
            end

            t29.itemTiersPurchased = v27

            return t29
        end

        if p4.type == "SetBedwarsKit" then
            v17 = {}

            for v84, v85 in v16 do
                v17[v84] = v85
            end

            v17.kit = p4.kit

            return v17
        end

        if p4.type == "AddOwnedKits" then
            local t30 = {}

            for v86, v87 in v16 do
                t30[v86] = v87
            end

            local t31 = {}

            v27 = #t31
            v32 = v16.ownedKits
            v78 = #v32
            table.move(v32, 1, v78, v27 + 1, t31)
            v27 += v78
            v78 = p4.kits
            table.move(v78, 1, #v78, v27 + 1, t31)
            t30.ownedKits = t31

            return t30
        end

        if p4.type == "SetOwnedKitSkins" then
            v17 = {}

            for v88, v89 in v16 do
                v17[v88] = v89
            end

            v17.ownedKitSkins = p4.ownedKitSkins

            return v17
        end

        if p4.type == "SetUseKitSkin" then
            v17 = {}

            for v90, v91 in v16 do
                v17[v90] = v91
            end

            v17.useKitSkin = p4.useKitSkin

            return v17
        end

        if p4.type == "SetEquippedKitSkins" then
            v17 = {}

            for v92, v93 in v16 do
                v17[v92] = v93
            end

            v17.equippedKitSkins = p4.equippedKitSkins

            return v17
        end

        if p4.type == "EquipKitSkin" then
            if p4.kit == nil then
                return v16
            end

            local t32 = {}

            for v94, v95 in v16 do
                t32[v94] = v95
            end

            local t33 = {}

            for v96, v97 in v16.equippedKitSkins or {} do
                t33[v96] = v97
            end

            t33[p4.kit] = p4.kitSkin
            t32.equippedKitSkins = t33

            return t32
        end

        if p4.type == "BedwarsUpdateBossBar" then
            local t34 = {}

            for v98, v99 in v16 do
                t34[v98] = v99
            end

            v22 = {
                health = p4.health
            }
            v27 = p4.maxHealth

            if v27 ~= nil then
                v22.maxHealth = v27
                t34.bossBar = v22

                return t34
            end

            v27 = v16.bossBar

            if v27 ~= nil then
                v27 = v27.maxHealth
            end

            v22.maxHealth = v27
            t34.bossBar = v22

            return t34
        end

        if p4.type == "BedwarsSetPvPArenaAugmentSelection" then
            local t35 = {}

            for v100, v101 in v16 do
                t35[v100] = v101
            end

            if not t35.pvpArena then
                t35.pvpArena = {}
            end

            if t35.pvpArena.userIdAugmentMap then
                v22 = MapUtil.getOrCreate(t35.pvpArena.userIdAugmentMap, p4.userId, {})
                v27 = p4.augment
                table.insert(v22, v27)

                return t35
            end

            t35.pvpArena.userIdAugmentMap = {}
            v22 = MapUtil.getOrCreate(t35.pvpArena.userIdAugmentMap, p4.userId, {})
            v27 = p4.augment
            table.insert(v22, v27)

            return t35
        end

        if p4.type == "AddFavoriteKit" then
            local t36 = {}

            for v102, v103 in v16 do
                t36[v102] = v103
            end

            v22 = v16.favoriteKits
            v22[p4.kit] = true
            t36.favoriteKits = v22

            return t36
        end

        if p4.type == "RemoveFavoriteKit" then
            v16.favoriteKits[p4.kit] = nil
            v22 = {}

            for v104, v105 in v16 do
                v22[v104] = v105
            end

            v22.favoriteKits = v16.favoriteKits

            return v22
        end

        if p4.type == "BedwarsSetPregameVoteState" then
            local t37 = {}

            for v106, v107 in v16 do
                t37[v106] = v107
            end

            if t37.pregameVote then
                t37.pregameVote.voteState = p4.voteState

                return t37
            end

            t37.pregameVote = {}
            t37.pregameVote.voteState = p4.voteState

            return t37
        end

        if p4.type == "SetPregameVoteWon" then
            local t38 = {}

            for v108, v109 in v16 do
                t38[v108] = v109
            end

            if t38.pregameVote then
                t38.pregameVote.winningVotingOption = p4.winningVotingOption
                t38.pregameVote.winningVoterIndex = p4.winningVoterIndex

                return t38
            end

            t38.pregameVote = {}
            t38.pregameVote.winningVotingOption = p4.winningVotingOption
            t38.pregameVote.winningVoterIndex = p4.winningVoterIndex

            return t38
        end

        if p4.type ~= "BedwarsSetPregameVoteEndTime" then
            return v16
        end

        local t39 = {}

        for v110, v111 in v16 do
            t39[v110] = v111
        end

        if t39.pregameVote then
            t39.pregameVote.pregameVoteEndTime = p4.voteEndTime

            return t39
        end

        t39.pregameVote = {}
        t39.pregameVote.pregameVoteEndTime = p4.voteEndTime

        return t39
    end
}
