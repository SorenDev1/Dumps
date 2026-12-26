-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local RegionValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").RegionValues
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local TournamentReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "tournament-reducer").TournamentReducer
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TournamentDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-types").TournamentDivision
local TournamentApp = RuntimeLib.import(script, script.Parent, "tournament-app").TournamentApp

return function(p1) -- line: 13
    -- upvalues: OfflinePlayerUtil (copy), RegionValues (copy), src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), TournamentReducer (copy), EmoteType (copy), TournamentDivision (copy), TournamentApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Tournament = TournamentReducer
    }), {
        Tournament = {
            myTeamId = "1",
            myTeamName = "Faze Clan",
            myTeamIcon = EmoteType.ACADEMY_AERY_GL,
            myTeamLeader = OfflinePlayerUtil.Dummy.oiogy.userId,
            myTeamRegion = RegionValues.NA,
            myTeamMembers = {
                OfflinePlayerUtil.Dummy.Asen.userId,
                OfflinePlayerUtil.Dummy.Chase.userId,
                OfflinePlayerUtil.Dummy.Bryan3838.userId
            },
            outboundTournamentInvites = {
                OfflinePlayerUtil.Dummy.spleenhook.userId,
                OfflinePlayerUtil.Dummy.SnickTrix.userId,
                OfflinePlayerUtil.Dummy.DVwastaken.userId
            },
            incomingTournamentInvites = {
                {
                    teamId = "2",
                    teamName = "Jeep Joggers",
                    teamTag = "JJ",
                    weekId = "22",
                    teamIcon = EmoteType.AXOLOTL_SLEEPING,
                    division = TournamentDivision.Division_I,
                    invitingPlayer = OfflinePlayerUtil.Dummy.Midciel.userId
                }
            },
            myTeamDivision = TournamentDivision.Division_I
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(TournamentApp, {
            AppId = "TournamentApp"
        })
    }), p1)

    return function() -- line: 45
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
