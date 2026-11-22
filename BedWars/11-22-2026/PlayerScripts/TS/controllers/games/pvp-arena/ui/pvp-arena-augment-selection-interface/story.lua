-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local AppReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "app-reducer").AppReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local PvPArenaAugmentSelectionInterface = RuntimeLib.import(script, script.Parent, "pvp-arena-augment-selection-interface").PvPArenaAugmentSelectionInterface

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), AppReducer (copy), BedwarsReducer (copy), GameReducer (copy), PvPArenaAugmentType (copy), PvPArenaAugmentSelectionInterface (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer,
        Game = GameReducer,
        App = AppReducer
    }), {
        Bedwars = {}
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(PvPArenaAugmentSelectionInterface, {
            AppId = "PvPArenaAugmentVotingInterface",
            Rerolls = 2,
            SelectionEndTime = os.time() + 1000,
            Augments = {
                PvPArenaAugmentType.INVISIBILITY_JUTSU,
                PvPArenaAugmentType.DECAYING_SHIELD,
                PvPArenaAugmentType.PROJECTILE_DAMAGE
            }
        })
    }), p1)

    return function() -- line: 30
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
