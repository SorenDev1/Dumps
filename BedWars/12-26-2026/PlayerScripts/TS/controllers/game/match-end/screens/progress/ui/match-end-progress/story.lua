-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local LobbyControlsWrapper = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby-controls", "ui", "lobby-controls").LobbyControlsWrapper
local MatchEndProgressWrapper = RuntimeLib.import(script, script.Parent, "match-end-progress").MatchEndProgressWrapper

return function(p1) -- line: 12
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), ArmorTrimType (copy), BedwarsKit (copy), RankDivision (copy), LobbyControlsWrapper (copy), MatchEndProgressWrapper (copy)
    local t1 = {
        startingExperience = 5000,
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

    ClientStore:dispatch({
        type = "GameSetSpectator",
        spectating = true,
        spectatingPlayer = OfflinePlayerUtil.Dummy.SnickTrix
    })
    ClientStore:dispatch({
        type = "SetMatchEndSummaryVisible",
        visible = true
    })

    local t2 = {
        rpDelta = -10,
        rankVisible = true,
        matchesPlayed = 10,
        demotionShieldActive = true,
        oldDivision = {
            rankPoints = 10,
            division = RankDivision.PLATINUM_3
        },
        newDivision = {
            rankPoints = 20,
            division = RankDivision.PLATINUM_2
        }
    }
    local t3 = {
        xpEarned = 400,
        kit = BedwarsKit.BARBARIAN,
        equipped = ArmorTrimType.TRIM_4
    }
    local t4 = {
        plays = 10,
        wins = 0,
        kills = 1,
        dashes = 100
    }
    local v1 = CreateRoduxApp("MatchEndProgressApp", MatchEndProgressWrapper, {
        WinningTeamId = 0,
        ClanContributionEarned = 100,
        DisableAnimation = true,
        RankChangeData = t2,
        PlayerMatchExperienceEarned = t1,
        BattlePassMatchExperienceEarned = t1,
        BedCoinsEarned = {
            matchAmountEarned = 100,
            dailyAmountEarned = 100,
            eligible = true,
            reachedTotalCap = false
        },
        ArmorTrimXpEarned = t3,
        KitStatsDelta = t4,
        EquippedKit = BedwarsKit.BARBARIAN
    }, {}, {
        Parent = p1
    })
    local v2 = CreateRoduxApp("LobbyControls", LobbyControlsWrapper, {}, {}, {
        Parent = p1
    })

    return function() -- line: 90
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v1)
        src.unmount(v2)
    end
end
