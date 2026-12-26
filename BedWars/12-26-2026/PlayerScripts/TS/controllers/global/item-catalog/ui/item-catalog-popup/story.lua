-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemCatalogPopup = RuntimeLib.import(script, script.Parent, "item-catalog-popup").ItemCatalogPopup

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), ItemType (copy), ItemCatalogPopup (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(ItemCatalogPopup, {
            AppId = "ItemCatalogPopup",
            collectionProgress = 1,
            closeMenu = function() -- closeMenu | line: 17
                return print("Closed")
            end,
            itemType = ItemType.MYTHIC_DAGGER
        })
    }), p1)

    return function() -- line: 25
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
