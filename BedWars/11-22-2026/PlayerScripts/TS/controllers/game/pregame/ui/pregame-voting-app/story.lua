-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local PregameVotingApp = RuntimeLib.import(script, script.Parent, "pregame-voting-app").PregameVotingApp

return function(p1) -- line: 8
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), PregameVotingApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer
    }), {
        Bedwars = {
            pregameVote = {
                voteState = {
                    {
                        pregameVotingOption = {
                            mapName = "to4_Halloween-Map-2025"
                        },
                        voterUserIds = { 4491239179, 4491239179, 4491239179 }
                    },
                    {
                        pregameVotingOption = {
                            mapName = "to4_Volatile"
                        },
                        voterUserIds = {}
                    },
                    {
                        pregameVotingOption = {
                            mapName = "to4_Skull-Island"
                        },
                        voterUserIds = { 4491239179, 4491239179 }
                    },
                    {
                        pregameVotingOption = {
                            mapName = "to4_Sanctum"
                        },
                        voterUserIds = { 4491239179 }
                    }
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(PregameVotingApp, {
            AppId = "PregameVotingApp",
            VoteStartTime = os.time(),
            VoteEndTime = os.time() + 5
        })
    }), p1)

    task.delay(5, function() -- line: 47
        -- upvalues: v1 (copy)
        v1:dispatch({
            type = "SetPregameVoteWon",
            winningVoterIndex = 0,
            winningVotingOption = {
                mapName = "to4_Sanctum"
            }
        })
    end)

    return function() -- line: 56
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
