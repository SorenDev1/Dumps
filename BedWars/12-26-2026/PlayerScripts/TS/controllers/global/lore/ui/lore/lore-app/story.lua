-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local LoreApp = RuntimeLib.import(script, script.Parent, "lore-app").LoreApp

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), BedwarsKit (copy), LoreApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(LoreApp, {
            AppId = "LoreApp",
            SelectedKit = BedwarsKit.BARBARIAN
        })
    }), p1)

    return function() -- line: 21
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
