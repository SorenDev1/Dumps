-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local SettingsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "settings-reducer").SettingsReducer
local makeStarterSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-util").makeStarterSettings
local SettingsApp = RuntimeLib.import(script, script.Parent, "settings-app").SettingsApp

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), SettingsReducer (copy), makeStarterSettings (copy), SettingsApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Settings = SettingsReducer
    }), {
        Settings = makeStarterSettings()
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(SettingsApp, {
            AppId = "SettingsApp"
        })
    }), p1)

    return function() -- line: 22
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
