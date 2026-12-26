-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BattlePassReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "battle-pass-reducer").BattlePassReducer
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local LobbyReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "lobby-reducer").LobbyReducer
local LockerReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "locker-reducer").LockerReducer
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableStatus = v2.Consumable, v2.ConsumableStatus
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local DailyStoreItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "robux-daily-store-items").DailyStoreItem
local UgcType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-type").UgcType
local StoreMenuApp = RuntimeLib.import(script, script.Parent, "store-menu-app").StoreMenuApp

return function(p1) -- line: 21
    -- upvalues: v1 (copy), src (copy), StoreProvider (copy), src2 (copy), BattlePassReducer (copy), ConsumableReducer (copy), BedwarsReducer (copy), LobbyReducer (copy), LockerReducer (copy), Consumable (copy), ConsumableStatus (copy), BedwarsKitSkin (copy), BedwarsKit (copy), KillEffectType (copy), DailyStoreItem (copy), UgcType (copy), StoreMenuApp (copy)
    local function v3() -- line: 22
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v4 = v1.values(BedwarsKit)

        local function v5(p2) -- line: 24
            -- upvalues: BedwarsKitSkin (copy)
            return {
                p2,
                BedwarsKitSkin.DEFAULT
            }
        end

        local v7 = table.create(#v4)

        for v8, v9 in v4 do
            local _ = v8 - 1

            v7[v8] = {
                v9,
                BedwarsKitSkin.DEFAULT
            }
        end

        return (v1.fromEntries(v7))
    end

    local v10 = src2.Store.new(src2.combineReducers({
        BattlePass = BattlePassReducer,
        Bedwars = BedwarsReducer,
        Consumable = ConsumableReducer,
        Lobby = LobbyReducer,
        Locker = LockerReducer
    }), {
        Bedwars = {
            playerLevel = 20,
            freeKitLevel = 20,
            equippedKitSkins = v3(),
            kit = BedwarsKit.AERY,
            kits = { BedwarsKit.FROSTY_HAMMER },
            favoriteKits = {
                [BedwarsKit.CYBER] = true,
                [BedwarsKit.NAZAR] = true,
                [BedwarsKit.FROSTY_HAMMER] = true
            },
            ownedKits = { BedwarsKit.FROSTY_HAMMER },
            ownedKitSkins = {
                BedwarsKitSkin.TRINITY_FALLEN,
                BedwarsKitSkin.GUN_BLADE_SUMMER
            }
        },
        Consumable = {
            record = {
                ["1"] = {
                    id = "1",
                    matchUsesLeft = 3,
                    status = ConsumableStatus.ACTIVE,
                    consumable = Consumable.BATTLE_PASS_2X
                },
                ["2"] = {
                    id = "2",
                    status = ConsumableStatus.ACTIVE,
                    consumable = Consumable.BATTLE_PASS_3X,
                    endTime = os.clock() + 86400
                }
            }
        },
        Lobby = {
            robuxStore = {
                newPlayerBundleData = {
                    purchased = false,
                    expiresAt = os.time() + 86400
                },
                dailyPurchaseHistory = { DailyStoreItem.BEDCOIN_100 },
                dailyStoreItems = {
                    DailyStoreItem.BEDCOIN_100,
                    DailyStoreItem.LUCKY_CRATE,
                    DailyStoreItem.ANIMEMOTE_BEACHBALL,
                    DailyStoreItem.BEDBREAK_CONNFETTI,
                    DailyStoreItem.EMOTE_ALCHEMIST_YAP,
                    DailyStoreItem.EMOTE_ZARRAH_LOVE,
                    DailyStoreItem.EMOTE_ARCHER_GLARE
                }
            },
            ownedUGC = { UgcType.AERY_KIT_SHOULDER_BUDDY }
        },
        Locker = {
            killEffects = v1.values(KillEffectType)
        }
    })
    local v11 = src.mount(src.createElement(StoreProvider, {
        store = v10
    }, {
        src.createElement(StoreMenuApp, {
            AppId = "StoreMenuApp"
        })
    }), p1)

    return function() -- line: 96
        -- upvalues: v11 (copy), src (copy)
        return src.unmount(v11)
    end
end
