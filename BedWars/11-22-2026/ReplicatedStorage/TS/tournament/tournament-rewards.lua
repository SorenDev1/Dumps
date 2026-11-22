-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local TournamentDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-types").TournamentDivision
local _, _, _ = TournamentDivision.Division_I, TournamentDivision.Division_II, TournamentDivision.Division_III
local t2 = {
    [TournamentDivision.Division_I] = {
        {
            {
                paid = false,
                bedCoins = 300
            }
        },
        {
            {
                paid = false,
                bedCoins = 800
            }
        },
        {
            {
                paid = false,
                bedCoins = 1500
            },
            {
                paid = false,
                emote = EmoteType.TOURNAMENT_WINNER
            },
            {
                paid = false,
                title = TitleType.TOURNAMENT_CHAMPION
            }
        }
    },
    [TournamentDivision.Division_II] = {
        {
            {
                paid = false,
                bedCoins = 250
            }
        },
        {
            {
                paid = false,
                bedCoins = 700
            }
        },
        {
            {
                paid = false,
                bedCoins = 1250
            },
            {
                paid = false,
                emote = EmoteType.TOURNAMENT_WINNER
            },
            {
                paid = false,
                title = TitleType.TOURNAMENT_CHAMPION
            }
        }
    },
    [TournamentDivision.Division_III] = {
        {
            {
                paid = false,
                bedCoins = 200
            }
        },
        {
            {
                paid = false,
                bedCoins = 550
            }
        },
        {
            {
                paid = false,
                bedCoins = 1000
            },
            {
                paid = false,
                emote = EmoteType.TOURNAMENT_WINNER
            },
            {
                paid = false,
                title = TitleType.TOURNAMENT_CHAMPION
            }
        }
    }
}
local t1 = {
    REWARDS_BY_WINS = t2
}

function t1.getRewardsByDivisionWins(p1, p2) -- line: 75
    -- upvalues: t2 (copy)
    local v1 = t2[p1]

    if v1 ~= nil then
        v1 = v1[p2]
    end

    if v1 == nil then
        v1 = {}
    end

    return v1
end

return {
    TournamentRewards = t1
}
