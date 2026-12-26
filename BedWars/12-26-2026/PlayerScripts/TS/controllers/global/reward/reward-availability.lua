-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local AchievementsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-meta").AchievementsMeta
local AfkShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-item-meta").AfkShopItemMeta
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local getRandomizedAuctionDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-definitions").getRandomizedAuctionDefinition
local AuctionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").AuctionType
local BattlePassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").BattlePassMeta
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local CheckInSystemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system-meta").CheckInSystemMeta
local ClanShopItemsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop-item-meta").ClanShopItemsMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local EventShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item-meta").EventShopItemMeta
local Easter2026MilestoneRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-milestone-reward-meta").Easter2026MilestoneRewardMeta
local Summer2025Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "summer-2025", "summer-2025-constants").Summer2025Constants
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local LUCKY_CRATE_ITEMS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-contents", "lucky-crate-items").LUCKY_CRATE_ITEMS
local DailyStoreItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "robux-daily-store-items").DailyStoreItemMeta
local TournamentRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-rewards").TournamentRewards

local function getRewardIdentity(p1) -- line: 28
    local v2

    if p1.kit ~= nil then
        v2 = "kit:" .. p1.kit
    elseif p1.killEffect ~= nil then
        v2 = "kill-effect:" .. p1.killEffect
    elseif p1.winEffect ~= nil then
        v2 = "win-effect:" .. p1.winEffect
    elseif p1.emote ~= nil then
        v2 = "emote:" .. p1.emote
    elseif p1.title ~= nil then
        v2 = "title:" .. p1.title
    elseif p1.lobbyGadget ~= nil then
        v2 = "lobby-gadget:" .. p1.lobbyGadget
    elseif p1.kitSkin ~= nil then
        v2 = "kit-skin:" .. p1.kitSkin
    elseif p1.crate ~= nil then
        v2 = "crate:" .. p1.crate
    elseif p1.clanShopContribution ~= nil then
        v2 = "clan-shop-contribution:" .. tostring(p1.clanShopContribution)
    elseif p1.bedBreakEffect ~= nil then
        v2 = "bed-break-effect:" .. p1.bedBreakEffect
    elseif p1.bedCoins ~= nil then
        v2 = "bed-coins:" .. tostring(p1.bedCoins)
    elseif p1.battlepassXP ~= nil then
        v2 = "battle-pass-xp:" .. p1.battlepassXP.battlepass .. ":" .. tostring(p1.battlepassXP.amount)
    elseif p1.globalTeamCurrency ~= nil then
        v2 = "global-team-currency:" .. p1.globalTeamCurrency.eventKey .. ":" .. tostring(p1.globalTeamCurrency.amount)
    elseif p1.eventCurrency ~= nil then
        v2 = "event-currency:" .. p1.eventCurrency.currency .. ":" .. tostring(p1.eventCurrency.amount)
    elseif p1.consumable ~= nil then
        local consumableType, amount = p1.consumable.consumableType, p1.consumable.amount

        if amount == nil then
            amount = 1
        end

        v2 = "consumable:" .. consumableType .. ":" .. tostring(amount)
    else
        v2 = if p1.bedSkin ~= nil then "bed-skin:" .. p1.bedSkin
            elseif p1.itemSkin ~= nil then "item-skin:" .. p1.itemSkin
            elseif p1.achievement ~= nil then "achievement:" .. p1.achievement
            elseif p1.robloxBadge ~= nil then "roblox-badge:" .. tostring(p1.robloxBadge)
            elseif p1.armorTrimEffectUnlock ~= nil then "armor-trim-effect:" .. (p1.armorTrimEffectUnlock.kit or "all-kits") .. ":" .. (p1.armorTrimEffectUnlock.trim or "all-trims") .. ":" .. p1.armorTrimEffectUnlock.effect
            elseif p1.clanHqSkybox ~= nil then "clan-hq-skybox:" .. p1.clanHqSkybox
            elseif p1.clanHqBackgroundMusic ~= nil then "clan-hq-background-music:" .. p1.clanHqBackgroundMusic
            elseif p1.clanBorder ~= nil then "clan-border:" .. tostring(p1.clanBorder)
            elseif p1.clanPodiumBanner ~= nil then "clan-podium-banner:" .. tostring(p1.clanPodiumBanner)
            elseif p1.clanTagChatColor ~= nil then "clan-tag-chat-color:" .. tostring(p1.clanTagChatColor)
            elseif p1.freeKitLevel ~= nil then "free-kit-level:" .. tostring(p1.freeKitLevel)
            else nil
    end

    if v2 ~= nil and p1.duration ~= nil then
        v2 ..= ":duration:" .. tostring(p1.duration)
    end

    return v2
end

local function addRewardSource(p2, p3, p4, p5) -- line: 93
    -- upvalues: BedwarsKitSkinMeta (copy), getRewardIdentity (copy), addRewardSource (copy)
    local v3 = p5 == nil or p5
    local v4 = getRewardIdentity(p3)

    if v4 ~= nil then
        local v5 = p2[v4] or {}

        table.insert(v5, p4)
        p2[v4] = v5
    end

    if v3 and p3.kitSkin ~= nil then
        local itemSkins = BedwarsKitSkinMeta[p3.kitSkin].itemSkins

        if itemSkins ~= nil then
            for v6, v7 in itemSkins do
                local _ = v6 - 1

                addRewardSource(p2, {
                    itemSkin = v7,
                    duration = p3.duration
                }, p4, false)
            end
        end
    end
end

local function getBattlePassName(p6) -- line: 119
    -- upvalues: BattlePassMeta (copy)
    local v8 = BattlePassMeta[p6]
    local name = v8.name

    if name == nil then
        if v8.seasonNumber ~= nil then
            return "Season " .. tostring(v8.seasonNumber) .. " Battle Pass"
        end

        name = p6 .. " Battle Pass"
    end

    return name
end

local function getBattlePassStatus(p7, p8) -- line: 127
    -- upvalues: BattlePassMeta (copy)
    local v9 = BattlePassMeta[p7]

    if p8 < v9.startDate then
        return "unknown"
    end

    if v9.rewardsDisabled == true or v9.endDate < p8 then
        return "unobtainable"
    end

    return "obtainable"
end

local function getEventMissionStatus(p9, p10) -- line: 137
    -- upvalues: EventMeta (copy)
    local v10 = EventMeta[p9]

    if not (p10 < v10.startDate) then
        if v10.endDate < p10 then
            return "unobtainable"
        end

        if v10.active then
            return "obtainable"
        end
    end

    return "unknown"
end

local function getEventShopStatus(p11, p12, p13) -- line: 147
    -- upvalues: EventMeta (copy)
    local v11 = EventMeta[p11]

    if p12 ~= true and not (p13 < v11.startDate) then
        if v11.active then
            return "obtainable"
        end

        if v11.endDate < p13 then
            return "unobtainable"
        end
    end

    return "unknown"
end

local function getBundleStatus(p14, p15) -- line: 157
    local limitedTimeEndTime = p14.limitedTimeEndTime

    if limitedTimeEndTime ~= nil and limitedTimeEndTime > 0 and p15 < limitedTimeEndTime and p14.disabled then
        return "unknown"
    end

    if limitedTimeEndTime ~= nil and limitedTimeEndTime <= p15 or p14.disabled then
        return "unobtainable"
    end

    return "obtainable"
end

local function addBattlePassSources(p16) -- line: 167
    -- upvalues: v1 (copy), BattlePassMeta (copy), BattlePassRewards (copy), addRewardSource (copy)
    local v12 = v1.entries(BattlePassRewards)

    local function v13(p17) -- line: 169
        -- upvalues: p16 (copy), BattlePassMeta (copy), addRewardSource (copy)
        local v14 = p17[1]
        local v15 = p17[2]
        local v16 = BattlePassMeta[v14]
        local name = v16.name

        if name == nil then
            name = if v16.seasonNumber ~= nil then "Season " .. tostring(v16.seasonNumber) .. " Battle Pass" else v14 .. " Battle Pass"
        end

        local v17 = BattlePassMeta[v14]
        local t1 = {
            description = "Previously available in the " .. name .. ".",
            endTime = v17.endDate,
            getStatus = function(p18) -- getStatus | line: 177
                -- upvalues: v14 (copy), BattlePassMeta (copy)
                local v18 = BattlePassMeta[v14]

                if p18 < v18.startDate then
                    return "unknown"
                end

                if v18.rewardsDisabled == true or v18.endDate < p18 then
                    return "unobtainable"
                end

                return "obtainable"
            end
        }

        for v19, v20 in v15 do
            local _ = v19 - 1

            addRewardSource(p16, v20, t1)
        end
    end

    for v21, v22 in v12 do
        v13(v22, v21 - 1, v12)
    end
end

local function addBundleSources(p19) -- line: 192
    -- upvalues: v1 (copy), BundleMeta (copy), addRewardSource (copy)
    local v23 = v1.values(BundleMeta)

    local function v24(p20) -- line: 194
        -- upvalues: p19 (copy), addRewardSource (copy)
        local t2 = {
            description = "Previously available in the " .. p20.name .. ".",
            endTime = p20.limitedTimeEndTime,
            getStatus = function(p21) -- getStatus | line: 198
                -- upvalues: p20 (copy)
                local limitedTimeEndTime = p20.limitedTimeEndTime

                if limitedTimeEndTime ~= nil and limitedTimeEndTime > 0 and p21 < limitedTimeEndTime and p20.disabled then
                    return "unknown"
                end

                if limitedTimeEndTime ~= nil and limitedTimeEndTime <= p21 or p20.disabled then
                    return "unobtainable"
                end

                return "obtainable"
            end
        }

        for v25, v26 in p20.rewards do
            local _ = v25 - 1

            addRewardSource(p19, v26, t2)
        end
    end

    for v27, v28 in v23 do
        v24(v28, v27 - 1, v23)
    end
end

local function addEventSources(p22) -- line: 214
    -- upvalues: v1 (copy), EventMeta (copy), EventType (copy), EventShopItemMeta (copy), Easter2026MilestoneRewardMeta (copy), Summer2025Constants (copy), addRewardSource (copy)
    local v29 = v1.entries(EventMeta)

    local function v30(p23) -- line: 216
        -- upvalues: p22 (copy), EventMeta (copy), EventShopItemMeta (copy), addRewardSource (copy)
        local v31 = p23[1]
        local v32 = p23[2]
        local v33 = "Previously available during " .. v32.name .. "."
        local shops = v32.shops

        local function v34(p24) -- line: 221
            -- upvalues: v31 (copy), v32 (copy), v33 (copy), p22 (copy), EventMeta (copy), EventShopItemMeta (copy), addRewardSource (copy)
            local items = p24.items

            local function v35(p25) -- line: 223
                -- upvalues: v31 (copy), v32 (copy), v33 (copy), p22 (copy), EventMeta (copy), EventShopItemMeta (copy), addRewardSource (copy)
                local v36 = EventShopItemMeta[p25]
                local t3 = {
                    description = v33,
                    endTime = v32.endDate,
                    getStatus = function(p26) -- getStatus | line: 228
                        -- upvalues: v36 (copy), v31 (copy), EventMeta (copy)
                        local comingSoon = v36.comingSoon
                        local v37 = EventMeta[v31]

                        if comingSoon ~= true and not (p26 < v37.startDate) then
                            if v37.active then
                                return "obtainable"
                            end

                            if v37.endDate < p26 then
                                return "unobtainable"
                            end
                        end

                        return "unknown"
                    end
                }

                for v38, v39 in v36.items do
                    local _ = v38 - 1

                    addRewardSource(p22, v39, t3)
                end
            end

            for v40, v41 in items do
                v35(v41, v40 - 1, items)
            end
        end

        for v42, v43 in shops do
            v34(v43, v42 - 1, shops)
        end

        local t4 = {
            description = v33,
            endTime = v32.endDate,
            getStatus = function(p27) -- getStatus | line: 250
                -- upvalues: v31 (copy), EventMeta (copy)
                local v44 = EventMeta[v31]

                if not (p27 < v44.startDate) then
                    if v44.endDate < p27 then
                        return "unobtainable"
                    end

                    if v44.active then
                        return "obtainable"
                    end
                end

                return "unknown"
            end
        }
        local missionGenerators = v32.missionGenerators

        local function v45(p28) -- line: 255
            -- upvalues: t4 (copy), p22 (copy), addRewardSource (copy)
            local pool = p28.pool

            local function v46(p29) -- line: 257
                -- upvalues: t4 (copy), p22 (copy), addRewardSource (copy)
                local reward = p29.reward

                if reward ~= nil then
                    local rewards = reward.rewards

                    if rewards ~= nil then
                        for v47, v48 in rewards do
                            local _ = v47 - 1

                            addRewardSource(p22, v48, t4)
                        end
                    end
                end
            end

            for v49, v50 in pool do
                v46(v50, v49 - 1, pool)
            end
        end

        for v51, v52 in missionGenerators do
            v45(v52, v51 - 1, missionGenerators)
        end
    end

    for v53, v54 in v29 do
        v30(v54, v53 - 1, v29)
    end

    local t5 = {
        description = "Previously available during " .. EventMeta[EventType.EGG_HUNT_2026].name .. ".",
        endTime = EventMeta[EventType.EGG_HUNT_2026].endDate,
        getStatus = function(p30) -- getStatus | line: 285
            -- upvalues: EventMeta (copy), EventType (copy)
            local v55 = EventMeta[EventType.EGG_HUNT_2026]

            if not (p30 < v55.startDate) then
                if v55.endDate < p30 then
                    return "unobtainable"
                end

                if v55.active then
                    return "obtainable"
                end
            end

            return "unknown"
        end
    }

    for v56, v57 in (v1.values(Easter2026MilestoneRewardMeta)) do
        local _ = v56 - 1

        addRewardSource(p22, v57.reward, t5)
    end

    local v58 = EventMeta[EventType.SUMMER_2025]
    local v59 = v1.values(Summer2025Constants.treasureRiddles)

    local function v60(p31) -- line: 298
        -- upvalues: p22 (copy), v58 (copy), addRewardSource (copy)
        local t6 = {
            description = "Previously available during " .. v58.name .. ".",
            endTime = p31.endDate,
            getStatus = function(p32) -- getStatus | line: 302
                -- upvalues: p31 (copy), v58 (copy)
                if not (p32 < p31.startDate) then
                    if p31.endDate < p32 then
                        return "unobtainable"
                    end

                    if v58.active then
                        return "obtainable"
                    end
                end

                return "unknown"
            end
        }
        local rewards = p31.rewards

        if rewards ~= nil then
            for v61, v62 in rewards do
                local _ = v61 - 1

                addRewardSource(p22, v62, t6)
            end
        end
    end

    for v63, v64 in v59 do
        v60(v64, v63 - 1, v59)
    end
end

local function addCheckInSources(p33) -- line: 326
    -- upvalues: v1 (copy), CheckInSystemMeta (copy), EventMeta (copy), addRewardSource (copy)
    local v65 = v1.entries(CheckInSystemMeta)

    local function v66(p34) -- line: 328
        -- upvalues: p33 (copy), EventMeta (copy), addRewardSource (copy)
        local v67 = p34[1]
        local v68 = p34[2]
        local v69 = if v68.event == nil then nil else EventMeta[v68.event]
        local timePeriod = v68.timePeriod

        if timePeriod ~= nil then
            timePeriod = timePeriod.startTime
        end

        local v70 = if timePeriod ~= nil then timePeriod elseif v69 == nil then v69 else v69.startDate
        local timePeriod2 = v68.timePeriod

        if timePeriod2 ~= nil then
            timePeriod2 = timePeriod2.endTime
        end

        local v71 = if timePeriod2 ~= nil then timePeriod2 elseif v69 == nil then v69 else v69.endDate
        local t7 = {
            description = if v69 then "Previously available during " .. v69.name .. "." else "Previously available from the " .. v67 .. " check-in calendar.",
            endTime = v71,
            getStatus = function(p35) -- getStatus | line: 362
                -- upvalues: v68 (copy), v70 (copy), v71 (copy), v69 (copy)
                if v70 ~= nil and p35 < v70 then
                    return "unknown"
                end

                if v71 ~= nil and v71 < p35 or v68.disabled == true then
                    return "unobtainable"
                end

                if v69 == nil or v69.active then
                    return "obtainable"
                end

                return "unknown"
            end
        }

        for v72, v73 in v68.rewards do
            local _ = v72 - 1

            addRewardSource(p33, v73, t7)
        end
    end

    for v74, v75 in v65 do
        v66(v75, v74 - 1, v65)
    end
end

local function addContractSources(p36) -- line: 390
    -- upvalues: v1 (copy), BedwarsKitMeta (copy), KitContractRewards (copy), addRewardSource (copy)
    local v76 = v1.entries(KitContractRewards)

    local function v77(p37) -- line: 392
        -- upvalues: p36 (copy), BedwarsKitMeta (copy), addRewardSource (copy)
        local v78 = p37[1]
        local v79 = p37[2]

        if v79 == nil then
            return nil
        end

        local t8 = {
            description = "Previously available through the " .. BedwarsKitMeta[v78].name .. " Kit Contract.",
            getStatus = function() -- getStatus | line: 400
                -- upvalues: v79 (copy)
                if v79.disabled == true then
                    return "unobtainable"
                end

                return "obtainable"
            end
        }

        for v80, v81 in v79.rewards do
            local _ = v80 - 1

            addRewardSource(p36, v81, t8)
        end
    end

    for v82, v83 in v76 do
        v77(v83, v82 - 1, v76)
    end
end

local function addAchievementAndMilestoneSources(p38) -- line: 416
    -- upvalues: v1 (copy), AchievementsMeta (copy), MilestoneRewards (copy), addRewardSource (copy)
    local v84 = v1.entries(AchievementsMeta)

    local function v85(p39) -- line: 418
        -- upvalues: p38 (copy), addRewardSource (copy)
        local v86 = p39[1]
        local v87 = p39[2]
        local t9 = {
            description = "Previously available from the " .. v87.title .. " achievement.",
            getStatus = function() -- getStatus | line: 423
                -- upvalues: v87 (copy)
                if v87.disabled == true then
                    return "unobtainable"
                end

                return "obtainable"
            end
        }

        addRewardSource(p38, {
            achievement = v86
        }, t9)

        local rewards = v87.rewards

        if rewards ~= nil then
            for v88, v89 in rewards do
                local _ = v88 - 1

                addRewardSource(p38, v89, t9)
            end
        end
    end

    for v90, v91 in v84 do
        v85(v91, v90 - 1, v84)
    end

    local t10 = {
        description = "Previously available from Player Level Milestones.",
        getStatus = function() -- getStatus | line: 445
            return "obtainable"
        end
    }

    for v92, v93 in MilestoneRewards do
        local _ = v92 - 1

        addRewardSource(p38, v93.reward, t10)
    end
end

local function addShopSources(p40) -- line: 456
    -- upvalues: v1 (copy), AfkShopItemMeta (copy), AfkShopUtils (copy), ClanShopItemsMeta (copy), DailyStoreItemMeta (copy), addRewardSource (copy)
    local t11 = {
        description = "Previously available from the Daily Store.",
        getStatus = function() -- getStatus | line: 459
            return "obtainable"
        end
    }

    for v94, v95 in (v1.values(DailyStoreItemMeta)) do
        local _ = v94 - 1

        addRewardSource(p40, v95.reward, t11)
    end

    local items = AfkShopUtils.shop.items

    local function v96(p41) -- line: 471
        -- upvalues: p40 (copy), AfkShopItemMeta (copy), addRewardSource (copy)
        local v97 = AfkShopItemMeta[p41]
        local t12 = {
            description = "Previously available from the AFK Shop.",
            getStatus = function() -- getStatus | line: 475
                -- upvalues: v97 (copy)
                if v97.comingSoon == true then
                    return "unknown"
                end

                return "obtainable"
            end
        }

        for v98, v99 in v97.items do
            local _ = v98 - 1

            addRewardSource(p40, v99, t12)
        end
    end

    for v100, v101 in items do
        v96(v101, v100 - 1, items)
    end

    local t13 = {
        description = "Previously available from the Clan Shop.",
        getStatus = function() -- getStatus | line: 492
            return "obtainable"
        end
    }
    local v102 = v1.values(ClanShopItemsMeta)

    local function v103(p42) -- line: 497
        -- upvalues: p40 (copy), t13 (copy), addRewardSource (copy)
        for v104, v105 in p42.items do
            local _ = v104 - 1

            addRewardSource(p40, v105, t13)
        end
    end

    for v106, v107 in v102 do
        v103(v107, v106 - 1, v102)
    end
end

local function addDirectPurchaseSources(p43) -- line: 510
    -- upvalues: v1 (copy), BedwarsKitSkinMeta (copy), BedwarsKitMeta (copy), addRewardSource (copy)
    local v108 = v1.entries(BedwarsKitMeta)

    local function v109(p44) -- line: 512
        -- upvalues: p43 (copy), addRewardSource (copy)
        local v110 = p44[1]
        local v111 = p44[2]

        if v111.freeKit ~= true and (v111.hiddenInShop == true or v111.gamepassId == nil and v111.devProductId == nil and v111.bedCoinProduct == nil) then
            return nil
        end

        addRewardSource(p43, {
            kit = v110
        }, {
            description = "This kit is no longer directly obtainable.",
            getStatus = function(p45) -- getStatus | line: 523
                -- upvalues: v111 (copy)
                if v111.releaseTime == nil or not (p45 < v111.releaseTime) then
                    return "obtainable"
                end

                return "unknown"
            end
        })
    end

    for v112, v113 in v108 do
        v109(v113, v112 - 1, v108)
    end

    local v114 = v1.entries(BedwarsKitSkinMeta)

    local function v115(p46) -- line: 532
        -- upvalues: p43 (copy), addRewardSource (copy)
        local v116 = p46[1]
        local v117 = p46[2]

        if v117.product == nil or v117.hideInShop == true then
            return nil
        end

        addRewardSource(p43, {
            kitSkin = v116
        }, {
            description = "This kit skin is no longer directly obtainable.",
            getStatus = function(p47) -- getStatus | line: 542
                -- upvalues: v117 (copy)
                if v117.releaseTime == nil or not (p47 < v117.releaseTime) then
                    return "obtainable"
                end

                return "unknown"
            end
        })
    end

    for v118, v119 in v114 do
        v115(v119, v118 - 1, v114)
    end
end

local function addGlobalTeamSources(p48) -- line: 551
    -- upvalues: v1 (copy), EventMeta (copy), GlobalTeamEvents (copy), addRewardSource (copy)
    local v120 = v1.values(GlobalTeamEvents)

    local function v121(p49) -- line: 553
        -- upvalues: p48 (copy), EventMeta (copy), addRewardSource (copy)
        local v122 = EventMeta[p49.bedwarsEventType]
        local t18 = {
            description = "Previously available during " .. p49.displayName .. ".",
            endTime = v122.endDate,
            getStatus = function(p50) -- getStatus | line: 558
                -- upvalues: p49 (copy), EventMeta (copy)
                local v123 = EventMeta[p49.bedwarsEventType]

                if not (p50 < v123.startDate) then
                    if v123.endDate < p50 then
                        return "unobtainable"
                    end

                    if v123.active then
                        return "obtainable"
                    end
                end

                return "unknown"
            end
        }
        local sharedTeamRewards = p49.sharedTeamRewards

        if sharedTeamRewards ~= nil then
            for v124, v125 in sharedTeamRewards do
                local _ = v124 - 1

                addRewardSource(p48, v125.reward, t18)
            end
        end

        local globalTeams = p49.globalTeams

        local function v126(p51) -- line: 572
            -- upvalues: t18 (copy), p48 (copy), addRewardSource (copy)
            local rewards = p51.rewards

            if rewards ~= nil then
                for v127, v128 in rewards do
                    local _ = v127 - 1

                    addRewardSource(p48, v128.reward, t18)
                end
            end
        end

        for v129, v130 in globalTeams do
            v126(v130, v129 - 1, globalTeams)
        end

        local timedGoals = p49.timedGoals

        if timedGoals ~= nil then
            local function v131(p52) -- line: 588
                -- upvalues: p49 (copy), v122 (copy), p48 (copy), addRewardSource (copy)
                local function v132(p53) -- line: 590
                    -- upvalues: p49 (copy), v122 (copy), p48 (copy), addRewardSource (copy)
                    local t19 = {
                        description = "Previously available during " .. p49.displayName .. ".",
                        endTime = p53.endTime,
                        getStatus = function(p54) -- getStatus | line: 594
                            -- upvalues: p53 (copy), v122 (copy)
                            if not (p54 < p53.startTime) then
                                if p53.endTime < p54 then
                                    return "unobtainable"
                                end

                                if v122.active then
                                    return "obtainable"
                                end
                            end

                            return "unknown"
                        end
                    }

                    for v133, v134 in p53.rewards do
                        local _ = v133 - 1

                        addRewardSource(p48, v134.reward, t19)
                    end
                end

                for v135, v136 in p52 do
                    v132(v136, v135 - 1, p52)
                end
            end

            for v137, v138 in timedGoals do
                v131(v138, v137, timedGoals)
            end
        end
    end

    for v139, v140 in v120 do
        v121(v140, v139 - 1, v120)
    end
end

local function addAuctionSources(p55) -- line: 625
    -- upvalues: v1 (copy), getRandomizedAuctionDefinition (copy), AuctionType (copy), addRewardSource (copy)
    local v141 = v1.values(AuctionType)

    local function v142(p56) -- line: 627
        -- upvalues: p55 (copy), getRandomizedAuctionDefinition (copy), addRewardSource (copy)
        local v143 = getRandomizedAuctionDefinition(p56)
        local t20 = {
            description = "Previously available from Clan Auctions.",
            getStatus = function(p57) -- getStatus | line: 631
                -- upvalues: v143 (copy)
                if p57 < v143.startEpochTime then
                    return "unknown"
                end

                return "obtainable"
            end
        }

        for v144, v145 in v143.auctionItems do
            local _ = v144 - 1

            addRewardSource(p55, v145.reward, t20)
        end
    end

    for v146, v147 in v141 do
        v142(v147, v146 - 1, v141)
    end
end

local function addAmbiguousTournamentSources(p58) -- line: 647
    -- upvalues: TournamentRewards (copy), addRewardSource (copy)
    local t21 = {
        description = "Previously available from Tournaments.",
        getStatus = function() -- getStatus | line: 650
            return "unknown"
        end
    }
    local REWARDS_BY_WINS = TournamentRewards.REWARDS_BY_WINS

    local function v148(p59) -- line: 655
        -- upvalues: p58 (copy), t21 (copy), addRewardSource (copy)
        local function v149(p60) -- line: 657
            -- upvalues: p58 (copy), t21 (copy), addRewardSource (copy)
            for v150, v151 in p60 do
                local _ = v150 - 1

                addRewardSource(p58, v151, t21)
            end
        end

        for v152, v153 in p59 do
            v149(v153, v152, p59)
        end
    end

    for v154, v155 in REWARDS_BY_WINS do
        v148(v155, v154, REWARDS_BY_WINS)
    end
end

local v156 = (function() -- buildRewardSourceIndex | line: 674
    -- upvalues: addBattlePassSources (copy), addBundleSources (copy), addEventSources (copy), addCheckInSources (copy), addContractSources (copy), addAchievementAndMilestoneSources (copy), addShopSources (copy), addDirectPurchaseSources (copy), addGlobalTeamSources (copy), addAuctionSources (copy), addAmbiguousTournamentSources (copy)
    local t22 = {}

    addBattlePassSources(t22)
    addBundleSources(t22)
    addEventSources(t22)
    addCheckInSources(t22)
    addContractSources(t22)
    addAchievementAndMilestoneSources(t22)
    addShopSources(t22)
    addDirectPurchaseSources(t22)
    addGlobalTeamSources(t22)
    addAuctionSources(t22)
    addAmbiguousTournamentSources(t22)

    return t22
end)()

return {
    resolveRewardAvailability = function(p61, p62) -- resolveRewardAvailability | line: 690
        -- upvalues: LUCKY_CRATE_ITEMS (copy), getRewardIdentity (copy), v156 (copy)
        local v157 = if p62 == nil then os.time() else p62
        local v158 = p61.duration == nil and p61.itemSkin ~= nil

        if v158 then
            v158 = false

            for v159, v160 in LUCKY_CRATE_ITEMS do
                local _ = v159 - 1

                if v160.itemType == p61.itemSkin then
                    v158 = true
                    break
                end

                v158 = false
            end
        end

        if v158 then
            return {
                status = "obtainable"
            }
        end

        local v161 = getRewardIdentity(p61)

        if v161 == nil then
            return {
                status = "unknown"
            }
        end

        local v162 = v156[v161]

        if v162 == nil or #v162 == 0 then
            return {
                status = "unknown"
            }
        end

        local v163 = false
        local v164

        for _, v165 in v162 do
            local v166 = v165.getStatus(v157)

            if v166 == "obtainable" then
                return {
                    status = "obtainable"
                }
            end

            if v166 == "unknown" then
                v163 = true
            else
                local v167 = if v165.endTime == nil then (-1e999) elseif v165.endTime <= v157 then v165.endTime else (-1e999)
                local v168 = if (if v164 == nil then v164 else v164.endTime) ~= nil and v164.endTime <= v157 then v164.endTime else (-1e999)

                if v164 == nil or v168 < v167 then
                    v164 = v165
                end
            end
        end

        if v163 or v164 == nil then
            return {
                status = "unknown"
            }
        end

        local t23 = {
            status = "unobtainable"
        }
        local description = v164.description

        t23.description = if description == nil then "This reward is no longer obtainable." else description

        return t23
    end
}
