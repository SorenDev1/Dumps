-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PlacementHud = RuntimeLib.import(script, script.Parent, "placement-hud").PlacementHud

return function(p1) -- line: 10
    -- upvalues: OfflinePlayerUtil (copy), src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), QueueType (copy), PlacementHud (copy)
    local t1 = {
        {
            id = "1",
            name = "Red",
            members = {
                [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy
            },
            color = Color3.fromRGB(255, 71, 71)
        },
        {
            id = "2",
            name = "Blue",
            members = {
                [OfflinePlayerUtil.Dummy.Asen.userId] = OfflinePlayerUtil.Dummy.Asen
            },
            color = Color3.fromRGB(66, 46, 255)
        },
        {
            id = "3",
            name = "Green",
            members = {
                [OfflinePlayerUtil.Dummy.spleenhook.userId] = OfflinePlayerUtil.Dummy.spleenhook
            },
            color = Color3.fromRGB(115, 255, 71)
        },
        {
            id = "4",
            name = "Orange",
            members = {
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838
            },
            color = Color3.fromRGB(255, 166, 71)
        }
    }
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {
        Game = {
            teamScores = {
                {
                    teamId = "1",
                    score = 16
                },
                {
                    teamId = "2",
                    score = 24
                },
                {
                    teamId = "3",
                    score = 4
                },
                {
                    teamId = "4",
                    score = 7
                }
            },
            teams = t1,
            myTeam = t1[1]
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(PlacementHud, {
            AppId = "PlacementHud",
            queueType = QueueType.ONE_IN_THE_CHAMBER
        })
    }), p1)

    return function() -- line: 69
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
