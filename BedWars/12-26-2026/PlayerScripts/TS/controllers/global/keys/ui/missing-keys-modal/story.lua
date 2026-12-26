-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local KeysReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "keys-reducer").KeysReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local KeyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-type").KeyType
local MissingKeysModal = RuntimeLib.import(script, script.Parent, "missing-keys-modal").MissingKeysModal

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), KeysReducer (copy), QueueType (copy), KeyType (copy), MissingKeysModal (copy)
    local t1 = {}

    t1[KeyType.HALLOWEEN_LTM] = {
        amount = 4,
        keyRegenStartTime = os.time() - 30
    }

    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Keys = KeysReducer
    }), {
        Keys = {
            keysData = t1
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MissingKeysModal, {
            AppId = "",
            MissingKeys = {
                {
                    amount = 1,
                    keyType = KeyType.HALLOWEEN_LTM
                }
            },
            QueueType = QueueType.HALLOWEEN_EVENT
        })
    }), p1)

    return function() -- line: 39
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
