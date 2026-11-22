-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local KeysReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "keys-reducer").KeysReducer
local KeyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-type").KeyType
local LobbyPlayMenuApp = RuntimeLib.import(script, script.Parent, "lobby-play-menu-app").LobbyPlayMenuApp

return function(p1) -- line: 10
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), KeysReducer (copy), KeyType (copy), LobbyPlayMenuApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Keys = KeysReducer
    }), {
        Keys = {
            keysData = {
                [KeyType.HALLOWEEN_LTM] = {
                    amount = 3,
                    keyRegenStartTime = os.time() + 10000
                }
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(LobbyPlayMenuApp, {
            AppId = "LobbyQueueMenu"
        })
    }), p1)

    return function() -- line: 31
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
