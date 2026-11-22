-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local LobbyControlsWrapper = RuntimeLib.import(script, script.Parent, "lobby-controls", "ui", "lobby-controls").LobbyControlsWrapper
local WinningTeamWrapper = RuntimeLib.import(script, script.Parent, "winning-team", "ui", "winning-team").WinningTeamWrapper

return function(p1) -- line: 10
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), RankDivision (copy), LobbyControlsWrapper (copy), WinningTeamWrapper (copy)
    ClientStore:dispatch({
        type = "BedwarsSetMatchExperienceEarned",
        matchExperienceEarned = {
            startingExperience = 0,
            totalExperienceEarned = 3100,
            reasons = {
                {
                    experience = 900,
                    name = "Victory"
                },
                {
                    experience = 200,
                    name = "Game Finish"
                },
                {
                    experience = 2000,
                    name = "Battle Pass XP Bonus"
                }
            }
        }
    })
    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = true,
        spectatingPlayer = OfflinePlayerUtil.Dummy.SnickTrix
    })

    local _ = {
        rpDelta = 110,
        rankVisible = true,
        matchesPlayed = 10,
        demotionShieldActive = true,
        oldDivision = {
            rankPoints = 80,
            division = RankDivision.PLATINUM_3
        },
        newDivision = {
            rankPoints = 10,
            division = RankDivision.PLATINUM_3
        }
    }
    local v1 = CreateRoduxApp("WinningTeam", WinningTeamWrapper, {
        WinningTeamId = 0,
        NewLeaderboardPos = 12673,
        PreviousLeaderboardPos = 63864
    }, {}, {
        Parent = p1
    })
    local v2 = CreateRoduxApp("LobbyControls", LobbyControlsWrapper, {}, {}, {
        Parent = p1
    })

    return function() -- line: 72
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v1)
        src.unmount(v2)
    end
end
