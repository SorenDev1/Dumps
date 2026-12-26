-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ArmorTrimReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "armor-trim-reducer").ArmorTrimReducer
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KitDetailsApp = RuntimeLib.import(script, script.Parent, "kit-details-app").KitDetailsApp

return function(p1) -- line: 15
    -- upvalues: v1 (copy), src (copy), StoreProvider (copy), src2 (copy), ArmorTrimReducer (copy), ConsumableReducer (copy), BedwarsReducer (copy), LobbyReducer (copy), ArmorTrimType (copy), BedwarsKitSkin (copy), BedwarsKit (copy), KitDetailsApp (copy)
    local function v2() -- line: 16
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v3 = v1.values(BedwarsKit)

        local function v4(p2) -- line: 18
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
        Lobby = LobbyReducer,
        Bedwars = BedwarsReducer,
        ArmorTrim = ArmorTrimReducer,
        Consumable = ConsumableReducer
    }), {
        Lobby = {
            kitStatsProfiles = {
                [BedwarsKit.BARBARIAN] = {
                    wins = 500,
                    kills = 400
                },
                [BedwarsKit.SPIRIT_ASSASSIN] = {
                    wins = 1000,
                    kills = 1000,
                    dashes = 132,
                    ["dash kills"] = 12
                },
                [BedwarsKit.JELLYFISH] = {
                    wins = 1000,
                    kills = 1000
                }
            },
            kitContractProfiles = {
                [BedwarsKit.SPIRIT_ASSASSIN] = {
                    purchasedUnlock = false,
                    claimedRewards = {}
                },
                [BedwarsKit.SUMMONER] = {
                    purchasedUnlock = false,
                    claimedRewards = {}
                }
            }
        },
        ArmorTrim = {
            allKitProgress = {
                [BedwarsKit.JELLYFISH] = {
                    {
                        xpEarned = 45000,
                        trim = ArmorTrimType.TRIM_5
                    }
                },
                [BedwarsKit.AERY] = {
                    {
                        xpEarned = 1000,
                        trim = ArmorTrimType.TRIM_1
                    }
                }
            },
            effectUnlocks = {},
            allKitXpPotential = {
                [BedwarsKit.JELLYFISH] = 2E+05
            },
            selectedArmorTrimConfigs = {
                [BedwarsKit.JELLYFISH] = {
                    type = ArmorTrimType.TRIM_5,
                    color = {
                        r = 100,
                        g = 100,
                        b = 255
                    }
                }
            }
        },
        Bedwars = {
            playerLevel = 20,
            freeKitLevel = 20,
            favoriteKits = {
                [BedwarsKit.CYBER] = true,
                [BedwarsKit.NAZAR] = true,
                [BedwarsKit.FROSTY_HAMMER] = true
            },
            kits = {},
            ownedKits = { BedwarsKit.GUN_BLADE },
            kit = BedwarsKit.GUN_BLADE,
            equippedKitSkins = v2(),
            ownedKitSkins = { BedwarsKitSkin.JELLYFISH_DESSERT }
        },
        Consumable = {
            record = {}
        }
    })
    local v10 = src.mount(src.createElement(StoreProvider, {
        store = v9
    }, {
        src.createElement(KitDetailsApp, {
            AppId = "KitDetailsApp",
            SelectedKit = BedwarsKit.LYLA
        })
    }), p1)

    return function() -- line: 117
        -- upvalues: v10 (copy), src (copy)
        src.unmount(v10)
    end
end
