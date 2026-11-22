-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local MobileLayoutCustomizationApp = RuntimeLib.import(script, script.Parent, "mobile-layout-customization-app").MobileLayoutCustomizationApp

return function(p1) -- line: 8
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), MobileLayoutCustomizationApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MobileLayoutCustomizationApp, {
            AppId = "MobileLayoutCustomizationApp"
        })
    }), p1)

    return function() -- line: 19
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
