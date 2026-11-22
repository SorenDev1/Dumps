-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CustomMatchesApp = RuntimeLib.import(script, script.Parent, "custom-matches-app").CustomMatchesApp

return function(p1) -- line: 9
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), QueueType (copy), CustomMatchesApp (copy)
    ClientStore:dispatch({
        type = "CustomMatchSetMapSaves",
        mapSaves = {
            {
                name = "Aqua 2v2",
                description = "nothing",
                code = "1234ABCD5678",
                published = false,
                copylock = true,
                creator = OfflinePlayerUtil.Dummy.oiogy.userId,
                queueType = QueueType.BEDWARS_TO4,
                dateCreated = os.time(),
                lastUpdated = os.time()
            },
            {
                name = "Maze Map",
                description = "nothing",
                code = "56781234ABCD",
                published = false,
                copylock = true,
                creator = OfflinePlayerUtil.Dummy.oiogy.userId,
                queueType = QueueType.BEDWARS_20v20,
                dateCreated = os.time(),
                lastUpdated = os.time()
            }
        }
    })

    local v1 = CreateRoduxApp("CustomMatchesApp", CustomMatchesApp, {
        OnJoinMatch = print,
        OnCreateMatch = function(p2, p3) -- OnCreateMatch | line: 36
            print(p2, p3)
            task.wait(2)
        end,
        OnClose = function() -- OnClose | line: 40
            return print("Close")
        end
    }, {}, {
        Parent = p1
    })

    return function() -- line: 46
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
