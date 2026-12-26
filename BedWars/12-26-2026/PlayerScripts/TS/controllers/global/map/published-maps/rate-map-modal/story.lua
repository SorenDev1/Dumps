-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local RateMapModal = RuntimeLib.import(script, script.Parent, "rate-map-modal").RateMapModal
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), RateMapModal (copy), images (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local t1 = {
        mapEntityId = "",
        mapId = "",
        joinCode = "D9S3BG95LPZ0",
        creatorUserId = 1234,
        mapTitle = "5v5 Castlegrounds",
        mapDescription = "In the Blox Fruits hide-and-seek map, players explore a lush tropical paradise, blending in as pirates.",
        thumbnailImage = images.ui.maps.map_thumbnail_placeholder
    }
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(RateMapModal, {
            AppId = "RateMapModal",
            mapData = t1
        })
    }), p1)

    return function() -- line: 30
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
