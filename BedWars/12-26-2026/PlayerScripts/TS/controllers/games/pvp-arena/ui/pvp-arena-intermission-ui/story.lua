-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaIntermissionUI = RuntimeLib.import(script, script.Parent, "pvp-arena-intermission-ui").PvPArenaIntermissionUI
local PvPArenaRoundUI = RuntimeLib.import(script, script.Parent, "pvp-arena-round-ui").PvPArenaRoundUI

return function(p1) -- line: 12
    -- upvalues: OfflinePlayerUtil (copy), src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), GameReducer (copy), PvPArenaAugmentType (copy), PvPArenaIntermissionUI (copy), PvPArenaRoundUI (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer,
        Game = GameReducer
    }), {
        Bedwars = {
            pvpArena = {
                userIdAugmentMap = {
                    [OfflinePlayerUtil.Dummy.Bryan3838.userId] = {
                        PvPArenaAugmentType.AERY,
                        PvPArenaAugmentType.GOLIATH,
                        PvPArenaAugmentType.GOLDEN_APPLE,
                        PvPArenaAugmentType.BULK_UP,
                        PvPArenaAugmentType.BAKERS_DELIGHT,
                        PvPArenaAugmentType.MELODY_GUITAR
                    }
                }
            }
        },
        Game = {
            pvpArenaTeamHealth = {
                {
                    health = 100,
                    team = {
                        id = "1",
                        name = "Blue",
                        color = Color3.fromHex("#49b4f2"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 100,
                    team = {
                        id = "2",
                        name = "Orange",
                        color = Color3.fromHex("#f28e29"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 90,
                    team = {
                        id = "3",
                        name = "Pink",
                        color = Color3.fromHex("#ff55ff"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 90,
                    team = {
                        id = "4",
                        name = "Yellow",
                        color = Color3.fromHex("#ffff55"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 80,
                    team = {
                        id = "5",
                        name = "Brown",
                        color = Color3.fromHex("#9a6324"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 80,
                    team = {
                        id = "6",
                        name = "White",
                        color = Color3.fromHex("#f3feff"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 70,
                    team = {
                        id = "7",
                        name = "Cyan",
                        color = Color3.fromHex("#55ffff"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                },
                {
                    health = 70,
                    team = {
                        id = "8",
                        name = "Purple",
                        color = Color3.fromHex("#aa00aa"),
                        members = {
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            },
                            {
                                displayName = "test",
                                name = "bryan3838",
                                userId = 20663325
                            }
                        }
                    }
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement("ScreenGui", {}, {
            src.createElement(PvPArenaRoundUI, {
                AppId = "PvPArenaRoundUI"
            }),
            src.createElement(PvPArenaIntermissionUI, {
                AppId = "PvPArenaIntermissionUI"
            })
        })
    }), p1)

    return function() -- line: 192
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
