-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local ClansReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "clan-reducer").ClansReducer
local ConsumableReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "consumable-reducer").ConsumableReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local DraftReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "draft-reducer").DraftReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local CombinedKitDraftApp = RuntimeLib.import(script, script.Parent, "combined-kit-draft-app").CombinedKitDraftApp

return function(p1) -- line: 15
    -- upvalues: v1 (copy), src (copy), StoreProvider (copy), src2 (copy), ClansReducer (copy), ConsumableReducer (copy), BedwarsReducer (copy), DraftReducer (copy), GameReducer (copy), BedwarsKitSkin (copy), BedwarsKit (copy), CombinedKitDraftApp (copy)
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
        Game = GameReducer,
        Bedwars = BedwarsReducer,
        Clans = ClansReducer,
        Consumable = ConsumableReducer,
        Draft = DraftReducer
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
        Clans = {}
    })
    local v10 = src.mount(src.createElement(StoreProvider, {
        store = v9
    }, {
        src.createElement(CombinedKitDraftApp, {
            AppId = "CombinedKitDraftApp"
        })
    }), p1)

    return function() -- line: 58
        -- upvalues: v10 (copy), src (copy)
        return src.unmount(v10)
    end
end
