-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, OfflinePlayerUtil = out.ColorUtil, out.OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local HonorGUI = RuntimeLib.import(script, script.Parent, "honor-gui").HonorGUI

return function(p1) -- line: 13
    -- upvalues: ColorUtil (copy), OfflinePlayerUtil (copy), src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), GameReducer (copy), TeamColorHex (copy), HonorGUI (copy)
    local t1 = {
        {
            id = "1",
            name = "Blue",
            members = {
                [OfflinePlayerUtil.Dummy.Asen.userId] = OfflinePlayerUtil.Dummy.Asen,
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
                [OfflinePlayerUtil.Dummy.Candelz.userId] = OfflinePlayerUtil.Dummy.Candelz,
                [OfflinePlayerUtil.Dummy.Chase.userId] = OfflinePlayerUtil.Dummy.Chase
            },
            color = ColorUtil.hexColor(TeamColorHex.lightBlue)
        },
        {
            id = "2",
            name = "Orange",
            members = {
                [OfflinePlayerUtil.Dummy.DVwastaken.userId] = OfflinePlayerUtil.Dummy.DVwastaken,
                [OfflinePlayerUtil.Dummy.JKJ.userId] = OfflinePlayerUtil.Dummy.JKJ,
                [OfflinePlayerUtil.Dummy.LongNameMan.userId] = OfflinePlayerUtil.Dummy.LongNameMan,
                [OfflinePlayerUtil.Dummy.Midciel.userId] = OfflinePlayerUtil.Dummy.Midciel
            },
            color = ColorUtil.hexColor(TeamColorHex.orange)
        },
        {
            id = "3",
            name = "Pink",
            members = {
                [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal,
                [OfflinePlayerUtil.Dummy.SnickTrix.userId] = OfflinePlayerUtil.Dummy.SnickTrix,
                [OfflinePlayerUtil.Dummy.SteamPulse.userId] = OfflinePlayerUtil.Dummy.SteamPulse,
                [OfflinePlayerUtil.Dummy.Vorlias.userId] = OfflinePlayerUtil.Dummy.Vorlias
            },
            color = ColorUtil.hexColor(TeamColorHex.pink)
        },
        {
            id = "4",
            name = "Yellow",
            members = {
                [OfflinePlayerUtil.Dummy.grilme99.userId] = OfflinePlayerUtil.Dummy.grilme99,
                [OfflinePlayerUtil.Dummy.leoduquartier.userId] = OfflinePlayerUtil.Dummy.leoduquartier,
                [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
                [OfflinePlayerUtil.Dummy.spleenhook.userId] = OfflinePlayerUtil.Dummy.spleenhook
            },
            color = ColorUtil.hexColor(TeamColorHex.yellow)
        }
    }
    local t2 = {
        {
            teamId = "1",
            playerInfo = OfflinePlayerUtil.Dummy.Asen
        },
        {
            teamId = "1",
            playerInfo = OfflinePlayerUtil.Dummy.Bryan3838
        },
        {
            teamId = "1",
            playerInfo = OfflinePlayerUtil.Dummy.Candelz
        },
        {
            teamId = "1",
            playerInfo = OfflinePlayerUtil.Dummy.Chase
        },
        {
            teamId = "2",
            playerInfo = OfflinePlayerUtil.Dummy.DVwastaken
        },
        {
            teamId = "2",
            playerInfo = OfflinePlayerUtil.Dummy.JKJ
        },
        {
            teamId = "2",
            playerInfo = OfflinePlayerUtil.Dummy.LongNameMan
        },
        {
            teamId = "2",
            playerInfo = OfflinePlayerUtil.Dummy.Midciel
        },
        {
            teamId = "3",
            playerInfo = OfflinePlayerUtil.Dummy.Rascal
        },
        {
            teamId = "3",
            playerInfo = OfflinePlayerUtil.Dummy.SnickTrix
        },
        {
            teamId = "3",
            playerInfo = OfflinePlayerUtil.Dummy.SteamPulse
        },
        {
            teamId = "3",
            playerInfo = OfflinePlayerUtil.Dummy.Vorlias
        },
        {
            teamId = "4",
            playerInfo = OfflinePlayerUtil.Dummy.grilme99
        },
        {
            teamId = "4",
            playerInfo = OfflinePlayerUtil.Dummy.leoduquartier
        },
        {
            teamId = "4",
            playerInfo = OfflinePlayerUtil.Dummy.oiogy
        },
        {
            teamId = "4",
            playerInfo = OfflinePlayerUtil.Dummy.spleenhook
        }
    }
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer
    }), {
        Game = {
            teams = t1,
            myTeam = t1[1],
            honoredPlayers = {}
        },
        Bedwars = {
            finalDeaths = {
                [t2[1].playerInfo.userId] = true,
                [t2[2].playerInfo.userId] = true
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(HonorGUI, {
            AppId = "HonorGUI",
            PadBottom = true,
            PlayerDatas = t2
        })
    }), p1)

    return function() -- line: 129
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
