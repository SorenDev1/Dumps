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

local v4 = table.create(#v2)

for v5, v6 in v2 do
    local _ = v5 - 1

    v4[v5] = { v6, 0 }
end

local t2 = {}

for _, v7 in v4 do
    t2[v7[1]] = v7[2]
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

local v8 = v1.keys(BedTeamUpgrade)

local function v9(p2) -- line: 48
    return { p2, false }
end

local v10 = table.create(#v8)

for v11, v12 in v8 do
    local _ = v11 - 1

    v10[v11] = { v12, false }
end

local t3 = {}

for _, v13 in v10 do
    t3[v13[1]] = v13[2]
end

t1.myBedTeamUpgrades = t3
t1.bedTeamUpgrades = {}
t1.bedHealth = {}
t1.bedPlatingHealth = {}

return {
    BedwarsReducer = function(p3, p4) -- BedwarsReducer | line: 66
        -- upvalues: MapUtil (copy), v1 (copy), BedPlatingUtil (copy), t1 (copy)
        local v14 = if p3 == nil then t1 else p3

        if p4.type == "BedwarsSetSome" then
            local t4 = {}

            for v16, v17 in v14 do
                t4[v16] = v17
            end

            for v18, v19 in p4.data do
                t4[v18] = v19
            end

            return t4
        end

        if p4.type == "BedwarsSetKills" then
            if p4.userId == nil then
                return v14
            end

            local t5 = {}

            for v21, v22 in v14 do
                t5[v21] = v22
            end

            local t6 = {}

            for v23, v24 in v14.kills do
                t6[v23] = v24
            end

            t6[p4.userId] = p4.kills
            t5.kills = t6

            return t5
        end

        local v25
        local v20
        local v15

        if p4.type == "BedwarsIncrementKills" then
            if p4.userId == nil then
                return v14
            end

            v15 = v14.kills[p4.userId]

            if v15 ~= 0 and v15 == v15 and v15 then
                v20 = v14.kills
                v25 = p4.userId
                v20[v25] += 1

                return v14
            end

            local t7 = {}

            for v26, v27 in v14 do
                t7[v26] = v27
            end

            local t8 = {}

            for v28, v29 in v14.kills do
                t8[v28] = v29
            end

            t8[p4.userId] = 1
            t7.kills = t8

            return t7
        end

        local v30

        if p4.type == "BedwarsSetBedBreaks" then
            v15 = p4.userId

            if v15 ~= 0 and v15 == v15 and v15 then
                v20 = v14.bedBreaks[p4.userId]

                if v20 ~= 0 and v20 == v20 and v20 then
                    v25 = v14.bedBreaks
                    v30 = p4.userId
                    v25[v30] += 1

                    local t9 = {}

                    for v31, v32 in v14 do
                        t9[v31] = v32
                    end

                    return t9
                end

                local t10 = {}

                for v33, v34 in v14 do
                    t10[v33] = v34
                end

                local t11 = {}

                for v35, v36 in v14.bedBreaks do
                    t11[v35] = v36
                end

                t11[p4.userId] = 1
                t10.bedBreaks = t11

                return t10
            end
        end

        if p4.type == "BedwarsSetFinalDeaths" then
            if p4.userId == nil then
                return v14
            end

            local t12 = {}

            for v37, v38 in v14 do
                t12[v37] = v38
            end

            local t13 = {}

            for v39, v40 in v14.finalDeaths do
                t13[v39] = v40
            end

            t13[p4.userId] = p4.dead
            t12.finalDeaths = t13

            return t12
        end

        if p4.type == "BedwarsSetKits" then
            if p4.userId == nil then
                return v14
            end

            local t14 = {}

            for v41, v42 in v14 do
                t14[v41] = v42
            end

            local t15 = {}

            for v43, v44 in v14.kits do
                t15[v43] = v44
            end

            t15[p4.userId] = p4.kit
            t14.kits = t15

            return t14
        end

        if p4.type == "SetBedwarsWeapon" then
            v15 = {}

            for v45, v46 in v14 do
                v15[v45] = v46
            end

            v15.weapon = p4.weapon

            return v15
        end

        if p4.type == "BedwarsSetTeamUpgrades" then
            if p4.teamId == nil then
                return v14
            end

            local t16 = {}

            for v47, v48 in v14 do
                t16[v47] = v48
            end

            local t17 = {}

            for v49, v50 in v14.teamUpgrades do
                t17[v49] = v50
            end

            t17[p4.teamId] = p4.teamUpgrades
            t16.teamUpgrades = t17

            return t16
        end

        if p4.type == "SetMyTeamUpgrades" then
            v15 = {}

            for v51, v52 in v14 do
                v15[v51] = v52
            end

            v15.myTeamUpgrades = p4.myTeamUpgrades

            return v15
        end

        if p4.type == "BedwarsSetBedTeamUpgrades" then
            if p4.teamId == nil then
                return v14
            end

            local t18 = {}

            for v53, v54 in v14 do
                t18[v53] = v54
            end

            local t19 = {}

            for v55, v56 in v14.bedTeamUpgrades do
                t19[v55] = v56
            end

            t19[p4.teamId] = p4.bedTeamUpgrades
            t18.bedTeamUpgrades = t19

            return t18
        end

        if p4.type == "SetMyBedTeamUpgrades" then
            v15 = {}

            for v57, v58 in v14 do
                v15[v57] = v58
            end

            v15.myBedTeamUpgrades = p4.myBedTeamUpgrades

            return v15
        end

        if p4.type == "SetBedHealth" then
            if p4.teamId == nil then
                return v14
            end

            local t20 = {}

            for v59, v60 in v14 do
                t20[v59] = v60
            end

            local t21 = {}

            for v61, v62 in v14.bedHealth or {} do
                t21[v61] = v62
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
                return v14
            end

            local t22 = {}

            for v63, v64 in v14 do
                t22[v63] = v64
            end

            local t23 = {}

            for v65, v66 in v14.bedPlatingHealth or {} do
                t23[v65] = v66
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
                return v14
            end

            local t24 = {}

            for v67, v68 in v14 do
                t24[v67] = v68
            end

            local t25 = {}

            for v69, v70 in v14.teamBedStatus do
                t25[v69] = v70
            end

            t25[p4.teamId] = p4.bedStatus
            t24.teamBedStatus = t25

            return t24
        end

        if p4.type == "BedwarsSetBedAliveSuddenDeath" then
            print("[BW Reducer]: Before", v14.teamBedStatus)

            local t26 = {}

            for v71, v72 in (v1.keys(v14.teamBedStatus)) do
                local v73 = v71 - 1

                t26[v72] = BedPlatingUtil.BedStatus.BED_BROKEN
                v73 = t26[v72]
            end

            print("[BW Reducer]: After", v14.teamBedStatus)
            v25 = {}

            for v74, v75 in v14 do
                v25[v74] = v75
            end

            v25.teamBedStatus = t26

            return v25
        end

        local v76

        if p4.type == "BedwarsAddItemPurchased" then
            local t27 = {}

            for v77, v78 in v14 do
                t27[v77] = v78
            end

            local t28 = {}

            v25 = #t28
            v30 = v14.itemTiersPurchased
            v76 = #v30
            table.move(v30, 1, v76, v25 + 1, t28)
            t28[v25 + v76 + 1] = p4.itemType
            t27.itemTiersPurchased = t28

            return t27
        end

        if p4.type == "BedwarsBulkAddItemPurchased" then
            local t29 = {}

            for v79, v80 in v14 do
                t29[v79] = v80
            end

            if p4.reset then
                v25 = {}
                v30 = #v25
                v76 = p4.itemTypes
                table.move(v76, 1, #v76, v30 + 1, v25)
            else
                v25 = {}
                v30 = #v25
                v76 = v14.itemTiersPurchased

                local v81 = #v76

                table.move(v76, 1, v81, v30 + 1, v25)
                v30 += v81
                v81 = p4.itemTypes
                table.move(v81, 1, #v81, v30 + 1, v25)
            end

            t29.itemTiersPurchased = v25

            return t29
        end

        if p4.type == "SetBedwarsKit" then
            v15 = {}

            for v82, v83 in v14 do
                v15[v82] = v83
            end

            v15.kit = p4.kit

            return v15
        end

        if p4.type == "AddOwnedKits" then
            local t30 = {}

            for v84, v85 in v14 do
                t30[v84] = v85
            end

            local t31 = {}

            v25 = #t31
            v30 = v14.ownedKits
            v76 = #v30
            table.move(v30, 1, v76, v25 + 1, t31)
            v25 += v76
            v76 = p4.kits
            table.move(v76, 1, #v76, v25 + 1, t31)
            t30.ownedKits = t31

            return t30
        end

        if p4.type == "SetOwnedKitSkins" then
            v15 = {}

            for v86, v87 in v14 do
                v15[v86] = v87
            end

            v15.ownedKitSkins = p4.ownedKitSkins

            return v15
        end

        if p4.type == "SetUseKitSkin" then
            v15 = {}

            for v88, v89 in v14 do
                v15[v88] = v89
            end

            v15.useKitSkin = p4.useKitSkin

            return v15
        end

        if p4.type == "SetEquippedKitSkins" then
            v15 = {}

            for v90, v91 in v14 do
                v15[v90] = v91
            end

            v15.equippedKitSkins = p4.equippedKitSkins

            return v15
        end

        if p4.type == "EquipKitSkin" then
            if p4.kit == nil then
                return v14
            end

            local t32 = {}

            for v92, v93 in v14 do
                t32[v92] = v93
            end

            local t33 = {}

            for v94, v95 in v14.equippedKitSkins do
                t33[v94] = v95
            end

            t33[p4.kit] = p4.kitSkin
            t32.equippedKitSkins = t33

            return t32
        end

        if p4.type == "BedwarsUpdateBossBar" then
            local t34 = {}

            for v96, v97 in v14 do
                t34[v96] = v97
            end

            v20 = {
                health = p4.health
            }
            v25 = p4.maxHealth

            if v25 ~= nil then
                v20.maxHealth = v25
                t34.bossBar = v20

                return t34
            end

            v25 = v14.bossBar

            if v25 ~= nil then
                v25 = v25.maxHealth
            end

            v20.maxHealth = v25
            t34.bossBar = v20

            return t34
        end

        if p4.type == "BedwarsSetPvPArenaAugmentSelection" then
            local t35 = {}

            for v98, v99 in v14 do
                t35[v98] = v99
            end

            if not t35.pvpArena then
                t35.pvpArena = {}
            end

            if t35.pvpArena.userIdAugmentMap then
                v20 = MapUtil.getOrCreate(t35.pvpArena.userIdAugmentMap, p4.userId, {})
                v25 = p4.augment
                table.insert(v20, v25)

                return t35
            end

            t35.pvpArena.userIdAugmentMap = {}
            v20 = MapUtil.getOrCreate(t35.pvpArena.userIdAugmentMap, p4.userId, {})
            v25 = p4.augment
            table.insert(v20, v25)

            return t35
        end

        if p4.type == "AddFavoriteKit" then
            local t36 = {}

            for v100, v101 in v14 do
                t36[v100] = v101
            end

            v20 = v14.favoriteKits
            v20[p4.kit] = true
            t36.favoriteKits = v20

            return t36
        end

        if p4.type == "RemoveFavoriteKit" then
            v14.favoriteKits[p4.kit] = nil
            v20 = {}

            for v102, v103 in v14 do
                v20[v102] = v103
            end

            v20.favoriteKits = v14.favoriteKits

            return v20
        end

        if p4.type == "BedwarsSetPregameVoteState" then
            local t37 = {}

            for v104, v105 in v14 do
                t37[v104] = v105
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

            for v106, v107 in v14 do
                t38[v106] = v107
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
            return v14
        end

        local t39 = {}

        for v108, v109 in v14 do
            t39[v108] = v109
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
