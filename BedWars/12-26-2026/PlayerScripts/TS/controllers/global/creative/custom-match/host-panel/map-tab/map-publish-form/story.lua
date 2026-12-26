-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MapBrowserTags = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-tags").MapBrowserTags
local MapPublishForm = RuntimeLib.import(script, script.Parent, "map-publish-form").MapPublishForm

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), QueueType (copy), BedwarsImageId (copy), MapBrowserTags (copy), MapPublishForm (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MapPublishForm, {
            AppId = "MapSettingsModal",
            MapSaveDisplayInfo = {
                code = "1234ACBD5678",
                name = "hello",
                description = "The best map in the world!",
                creator = 214,
                published = true,
                copylock = true,
                image = BedwarsImageId.DODO_BIRD_RENDER,
                tags = { MapBrowserTags.BEDWARS },
                queueType = QueueType.BEDWARS_20v20,
                dateCreated = os.time(),
                lastUpdated = os.time()
            }
        })
    }), p1)

    return function() -- line: 35
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
