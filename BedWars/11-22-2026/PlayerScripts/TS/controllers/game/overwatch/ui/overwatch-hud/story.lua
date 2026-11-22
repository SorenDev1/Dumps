-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ReportTicketResult = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "report", "report").ReportTicketResult
local OverwatchHud = RuntimeLib.import(script, script.Parent, "overwatch-hud").OverwatchHud

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), GameReducer (copy), QueueType (copy), ReportTicketResult (copy), OverwatchHud (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer
    }), {
        Game = {
            queueType = QueueType.BEDWARS_20v20
        },
        Bedwars = {
            kills = {
                32
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(OverwatchHud, {
            AppId = "OverwatchHud",
            ReportTicket = {
                _id = "1",
                reports = 1,
                priorityReports = 1,
                reported = 1,
                resolution = ReportTicketResult.PENDING,
                lastReported = os.time(),
                firstReported = os.time() - 10
            }
        })
    }), p1)

    return function() -- line: 41
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
