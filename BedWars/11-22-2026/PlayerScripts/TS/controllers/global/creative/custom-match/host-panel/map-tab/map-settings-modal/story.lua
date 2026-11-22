-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MapSettingsModal = RuntimeLib.import(script, script.Parent, "map-settings-modal").MapSettingsModal

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), QueueType (copy), MapSettingsModal (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MapSettingsModal, {
            AppId = "MapSettingsModal",
            MapSaveDisplayInfo = {
                code = "1234ACBD5678",
                name = "hello",
                creator = 214,
                copylock = true,
                published = false,
                queueType = QueueType.BEDWARS_20v20,
                dateCreated = os.time(),
                lastUpdated = os.time()
            }
        })
    }), p1)

    return function() -- line: 30
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
