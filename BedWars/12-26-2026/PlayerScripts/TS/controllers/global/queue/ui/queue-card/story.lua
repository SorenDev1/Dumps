-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local QueueApp = RuntimeLib.import(script, script.Parent, "queue-app").QueueApp

return function(p1) -- line: 10
    -- upvalues: RuntimeLib (copy), QueueState (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), QueueType (copy), OfflinePlayerUtil (copy), QueueApp (copy)
    local v1 = CreateRoduxApp("QueueStatus", QueueApp, {}, {}, {
        Parent = p1
    })
    local v2 = os.time()

    ClientStore:dispatch({
        type = "PartyUpdateAll",
        party = {
            leader = OfflinePlayerUtil.Dummy.SnickTrix,
            members = { OfflinePlayerUtil.Dummy.spleenhook },
            queueData = {
                ticketId = "",
                lastPollTime = 0,
                pollAttempts = 0,
                queueType = QueueType.BEDWARS_TO4,
                joinTime = v2
            },
            queueState = QueueState.IN_QUEUE,
            outgoingInviteUserIds = {}
        }
    })
    RuntimeLib.Promise.delay(3):andThen(function() -- line: 32
        -- upvalues: v2 (copy), QueueState (copy), ClientStore (copy), QueueType (copy), OfflinePlayerUtil (copy)
        ClientStore:dispatch({
            type = "PartyUpdateAll",
            party = {
                leader = OfflinePlayerUtil.Dummy.SnickTrix,
                members = { OfflinePlayerUtil.Dummy.spleenhook },
                queueData = {
                    ticketId = "",
                    lastPollTime = 0,
                    pollAttempts = 0,
                    queueType = QueueType.BEDWARS_TO4,
                    joinTime = v2
                },
                queueState = QueueState.MATCH_FOUND,
                outgoingInviteUserIds = {}
            }
        })
    end)

    return function() -- line: 51
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
