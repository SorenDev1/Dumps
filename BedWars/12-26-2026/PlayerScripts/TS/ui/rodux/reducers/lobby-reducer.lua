-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t1 = {
    currentlyViewingProfileData = nil,
    profileData = nil,
    pendingMapRatings = {},
    mapBrowserProfileData = {
        ratings = {},
        joinedMaps = {}
    },
    kitStatsProfiles = {},
    kitContractProfiles = {},
    missionsData = {
        progress = {},
        stages = {}
    },
    clanWarMissionsData = {},
    checkInData = {},
    rewardsToDisplay = {},
    achievements = {},
    robuxStore = {
        dailyStoreItems = {},
        dailyPurchaseHistory = {}
    },
    kitShop = {
        CanvasPositionY = nil,
        FavoritedToggle = nil,
        KitClassFilter = nil,
        OwnedFilter = nil,
        SearchText = nil
    },
    ownedUGC = {}
}

return {
    LobbyReducer = function(p1, p2) -- LobbyReducer | line: 36
        -- upvalues: MapUtil (copy), Workspace (copy), t1 (copy)
        local v1 = p1
        local v2 = p1

        if p1 == nil then
            v2 = t1
            v1 = t1
        end

        if p2.type == "LobbySetOwnedUGC" then
            local t2 = {}

            for v3, v4 in v2 do
                t2[v3] = v4
            end

            t2.ownedUGC = p2.ugc

            return t2
        end

        if p2.type == "LobbyAddOwnedUGC" then
            table.insert(v2.ownedUGC, p2.ugc)

            local t3 = {}

            for v5, v6 in v2 do
                t3[v5] = v6
            end

            return t3
        end

        if p2.type == "RobuxStoreSetDailyItems" then
            local t4 = {}

            for v7, v8 in v2 do
                t4[v7] = v8
            end

            local t5 = {}

            for v9, v10 in v2.robuxStore do
                t5[v9] = v10
            end

            local t6 = {}
            local v11 = #t6
            local items = p2.items

            table.move(items, 1, #items, v11 + 1, t6)
            t5.dailyStoreItems = t6
            t4.robuxStore = t5

            return t4
        end

        if p2.type == "RobuxStoreAddDailyPurchaseHistory" then
            local t7 = {}

            for v12, v13 in v2 do
                t7[v12] = v13
            end

            local t8 = {}

            for v14, v15 in v2.robuxStore do
                t8[v14] = v15
            end

            local t9 = {}
            local v16 = #t9
            local dailyPurchaseHistory = v2.robuxStore.dailyPurchaseHistory
            local v17 = #dailyPurchaseHistory

            table.move(dailyPurchaseHistory, 1, v17, v16 + 1, t9)
            t9[v16 + v17 + 1] = p2.item
            t8.dailyPurchaseHistory = t9
            t7.robuxStore = t8

            return t7
        end

        if p2.type == "RobuxStoreSetDailyPurchaseHistory" then
            local t10 = {}

            for v18, v19 in v2 do
                t10[v18] = v19
            end

            local t11 = {}

            for v20, v21 in v2.robuxStore do
                t11[v20] = v21
            end

            local t12 = {}
            local v22 = #t12
            local dailyPurchaseHistory = p2.dailyPurchaseHistory

            table.move(dailyPurchaseHistory, 1, #dailyPurchaseHistory, v22 + 1, t12)
            t11.dailyPurchaseHistory = t12
            t10.robuxStore = t11

            return t10
        end

        if p2.type == "LobbySetNewPlayerBundleData" then
            local t13 = {}

            for v23, v24 in v2 do
                t13[v23] = v24
            end

            local t14 = {}

            for v25, v26 in v2.robuxStore do
                t14[v25] = v26
            end

            local t15 = {}

            for v27, v28 in p2.newPlayerBundleData do
                t15[v27] = v28
            end

            t14.newPlayerBundleData = t15
            t13.robuxStore = t14

            return t13
        end

        if p2.type == "LobbySetCheckInData" then
            v2.checkInData[p2.system] = p2.data
        elseif p2.type == "LobbyRecordCheckIn" then
            table.insert(MapUtil.getOrCreate(v2.checkInData, p2.system, {
                checkIns = {}
            }).checkIns, {
                time = Workspace:GetServerTimeNow()
            })
        elseif p2.type == "LobbySetMapRating" then
            v2.pendingMapRatings[p2.rating.mapId] = p2.rating.rating
        elseif p2.type == "LobbyClearPendingMapData" then
            table.clear(v2.pendingMapRatings)
        elseif p2.type == "LobbySetMapBrowserProfileData" then
            v2.mapBrowserProfileData = p2.mapBrowserProfileData
        else
            if p2.type == "LobbyUpdateAllKitStatsProfiles" then
                local t17 = {}

                for v29, v30 in v2 do
                    t17[v29] = v30
                end

                t17.kitStatsProfiles = p2.kitStatsProfiles

                return t17
            end

            if p2.type == "LobbySetKitContractProfile" then
                v2.kitContractProfiles[p2.kit] = p2.kitContractProfile
            elseif p2.type == "LobbySetKitStatsProfile" then
                v2.kitStatsProfiles[p2.kit] = p2.kitStatsProfile
            elseif p2.type == "LobbySetMissionsData" then
                v2.missionsData = p2.missionsData
            else
                if p2.type == "LobbySetClanWarMissionsData" then
                    v2.clanWarMissionsData = p2.clanWarMissionsData

                    return v2
                end

                if p2.type == "LobbySetCurrentlyViewingProfileData" then
                    v2.currentlyViewingProfileData = p2.profileData

                    return v2
                end

                if p2.type == "LobbySetProfileData" then
                    v2.profileData = p2.profileData

                    return v2
                end

                if p2.type == "LobbyClaimAchievementRewards" then
                    local profileData = v2.profileData

                    if profileData ~= nil then
                        profileData = profileData.achievements[p2.id]
                    end

                    if not profileData then
                        return v2
                    end

                    profileData.rewardsClaimed = true
                else
                    if p2.type == "LobbyAddRewardsToDisplay" then
                        for v31, v32 in p2.rewards do
                            local _ = v31 - 1

                            table.insert(v1.rewardsToDisplay, v32)
                        end

                        local t18 = {}

                        for v33, v34 in v1 do
                            t18[v33] = v34
                        end

                        local t19 = {}
                        local v35 = #t19
                        local rewardsToDisplay = v1.rewardsToDisplay

                        table.move(rewardsToDisplay, 1, #rewardsToDisplay, v35 + 1, t19)
                        t18.rewardsToDisplay = t19

                        return t18
                    end

                    if p2.type == "LobbyRemoveRewardToDisplay" then
                        local n1 = -1

                        for v36, v37 in v2.rewardsToDisplay do
                            local _ = v36 - 1

                            if v37 == p2.reward == true then
                                n1 = v36 - 1
                                break
                            end
                        end

                        if n1 ~= -1 then
                            table.remove(v2.rewardsToDisplay, n1 + 1)
                        end

                        if p2.rerender then
                            local t20 = {}

                            for v38, v39 in v2 do
                                t20[v38] = v39
                            end

                            local t21 = {}
                            local v40 = #t21
                            local rewardsToDisplay = v2.rewardsToDisplay

                            table.move(rewardsToDisplay, 1, #rewardsToDisplay, v40 + 1, t21)
                            t20.rewardsToDisplay = t21

                            return t20
                        end

                        local t22 = {}

                        for v41, v42 in v2 do
                            t22[v41] = v42
                        end

                        return t22
                    end

                    local v43 = p2.type == "LobbySetAchievements"
                    local v44

                    if v43 then
                        v2.achievements = p2.achievements
                    else
                        v44 = p2.type == "LobbySetKitShopFilters"
                    end

                    if (v43 or v44) and not v43 then
                        v2.kitShop = p2.kitShop
                    end
                end
            end
        end

        return v2
    end
}
