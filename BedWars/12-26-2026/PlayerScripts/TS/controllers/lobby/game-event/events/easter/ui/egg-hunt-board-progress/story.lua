-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local EventReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "event-reducer").EventReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local EventShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item").EventShopItem
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local EggHunt2026MilestoneMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-milestone-meta").EggHunt2026MilestoneMeta
local Easter2026MilestoneRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-milestone-reward-meta").Easter2026MilestoneRewardMeta
local EggHuntBoardCore = RuntimeLib.import(script, script.Parent, "egg-hunt-board-core").EggHuntBoardCore

return function(p1) -- line: 16
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), EventReducer (copy), GameReducer (copy), EventMeta (copy), EventType (copy), EventMissionsUtil (copy), EventShopItem (copy), EventUtil (copy), EggHunt2026MilestoneMeta (copy), Easter2026MilestoneRewardMeta (copy), EggHuntBoardCore (copy)
    local EASTER_2023 = EventType.EASTER_2023
    local v1 = EventMeta[EASTER_2023]
    local t1 = {}

    for v2, v3 in v1.missionGenerators do
        local _ = v2 - 1
        local v4 = EventMissionsUtil.convertMissionsToDataStore(EASTER_2023, v3.pool, v3.id)

        t1[v3.id] = v4
    end

    local v5 = src2.combineReducers({
        Game = GameReducer,
        Event = EventReducer
    })
    local t2 = {}
    local t3 = {}
    local t4 = {}

    for v6, v7 in EventUtil.makeStarterEventData() do
        t4[v6] = v7
    end

    t4.events = {
        [EASTER_2023] = {
            itemsPurchased = {
                {
                    item = EventShopItem.HALLOWEEN_EMOTE,
                    time = os.time()
                }
            },
            missionsClaimed = {},
            claimedEggs = {}
        }
    }
    t3.profileData = t4
    t3.activeMissions = {
        [EASTER_2023] = t1
    }
    t2.Event = t3

    local v8 = src2.Store.new(v5, t2)
    local t5 = {
        store = v8
    }
    local t6 = {}
    local v9 = #t6
    local t7 = {
        milestoneMeta = EggHunt2026MilestoneMeta,
        milestoneRewardsMeta = Easter2026MilestoneRewardMeta
    }
    local v10 = v8:getState().Event.profileData.events[EASTER_2023]

    if v10 ~= nil then
        v10 = v10.claimedEggs

        if v10 ~= nil then
            v10 = #v10
        end
    end

    t7.numEggsCollected = if v10 == nil then 0 else v10
    t6[v9 + 1] = src.createElement(EggHuntBoardCore, t7)

    local v11 = src.mount(src.createElement(StoreProvider, t5, t6), p1)

    return function() -- line: 82
        -- upvalues: v11 (copy), src (copy)
        return src.unmount(v11)
    end
end
