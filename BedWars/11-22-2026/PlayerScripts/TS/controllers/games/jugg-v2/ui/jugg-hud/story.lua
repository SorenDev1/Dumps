-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local JuggHud = RuntimeLib.import(script, script.Parent, "jugg-hud").JuggHud

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), BedwarsReducer (copy), GameReducer (copy), JuggHud (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Bedwars = BedwarsReducer
    }), {
        Bedwars = {
            kills = {
                3, 6, 0, 8
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(JuggHud, {
            AppId = "JuggHud"
        })
    }), p1)

    return function() -- line: 30
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
