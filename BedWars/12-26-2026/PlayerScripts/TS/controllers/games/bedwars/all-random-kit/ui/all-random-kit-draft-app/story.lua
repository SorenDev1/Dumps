-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, OfflinePlayerUtil = out.ColorUtil, out.OfflinePlayerUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ARKDraftReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "all-random-kit-draft-reducer").ARKDraftReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local AllRandomKitDraftApp = RuntimeLib.import(script, script.Parent, "all-random-kit-draft-app").AllRandomKitDraftApp

return function(p1) -- line: 18
    -- upvalues: ColorUtil (copy), OfflinePlayerUtil (copy), v1 (copy), src (copy), StoreProvider (copy), src2 (copy), Workspace (copy), ARKDraftReducer (copy), BedwarsReducer (copy), GameReducer (copy), TeamColorHex (copy), BedwarsKitSkin (copy), BedwarsKit (copy), AllRandomKitDraftApp (copy)
    local t1 = {
        {
            id = "1",
            name = "Orange",
            members = {
                [OfflinePlayerUtil.Dummy.Chase.userId] = OfflinePlayerUtil.Dummy.Chase,
                [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
                [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal,
                [OfflinePlayerUtil.Dummy.Asen.userId] = OfflinePlayerUtil.Dummy.Asen
            },
            color = ColorUtil.hexColor(TeamColorHex.orange)
        },
        {
            id = "2",
            name = "Pink",
            members = {
                [OfflinePlayerUtil.Dummy.LongNameMan.userId] = OfflinePlayerUtil.Dummy.LongNameMan,
                [OfflinePlayerUtil.Dummy.DVwastaken.userId] = OfflinePlayerUtil.Dummy.DVwastaken
            },
            color = ColorUtil.hexColor(TeamColorHex.pink)
        }
    }

    local function v2() -- line: 39
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v3 = v1.values(BedwarsKit)

        local function v4(p2) -- line: 41
            -- upvalues: BedwarsKitSkin (copy)
            return {
                p2,
                BedwarsKitSkin.DEFAULT
            }
        end

        local v6 = table.create(#v3)

        for v7, v8 in v3 do
            local _ = v7 - 1

            v6[v7] = {
                v8,
                BedwarsKitSkin.DEFAULT
            }
        end

        return (v1.fromEntries(v6))
    end

    local v9 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer,
        ARKDraft = ARKDraftReducer
    }), {
        Bedwars = {
            playerLevel = 20,
            freeKitLevel = 20,
            favoriteKits = {
                [BedwarsKit.CYBER] = true,
                [BedwarsKit.NAZAR] = true,
                [BedwarsKit.FROSTY_HAMMER] = true
            },
            ownedKits = { BedwarsKit.FROSTY_HAMMER },
            equippedKitSkins = v2()
        },
        Game = {
            myTeam = t1[1],
            teams = t1,
            startTime = Workspace:GetServerTimeNow() + 15
        },
        ARKDraft = {
            kitSelection = {
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = BedwarsKit.FROSTY_HAMMER
            },
            kitPool = {
                {
                    kit = BedwarsKit.AERY,
                    othersCooldownExpireTime = Workspace:GetServerTimeNow(),
                    prevSelectionUserCooldownExpireTime = Workspace:GetServerTimeNow(),
                    prevSelectionUser = OfflinePlayerUtil.Dummy.Bryan3838.userId
                }
            },
            playerRerolls = {
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = 2
            }
        }
    })
    local v10 = src.mount(src.createElement(StoreProvider, {
        store = v9
    }, {
        src.createElement(AllRandomKitDraftApp, {
            AppId = "AllRandomKitDraftApp"
        })
    }), p1)

    return function() -- line: 97
        -- upvalues: v10 (copy), src (copy)
        return src.unmount(v10)
    end
end
