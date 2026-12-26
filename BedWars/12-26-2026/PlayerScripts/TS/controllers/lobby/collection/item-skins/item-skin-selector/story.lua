-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local LockerReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "locker-reducer").LockerReducer
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemSkinSelector = RuntimeLib.import(script, script.Parent, "item-skin-selector").ItemSkinSelector

return function(p1) -- line: 11
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), LockerReducer (copy), ItemSkinType (copy), ItemType (copy), ItemSkinSelector (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer,
        Locker = LockerReducer
    }), {
        Locker = {
            itemSkins = {
                ItemSkinType.WOOD_BOW_LUNAR_DRAGON,
                ItemSkinType.LIFE_BOW_MUMMY
            },
            selectedItemSkins = {
                [ItemType.WOOD_BOW] = ItemSkinType.WOOD_BOW_LUNAR_DRAGON
            }
        }
    })
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(ItemSkinSelector, {
            AppId = "ItemSkinSelector",
            BaseItemSkinType = ItemType.WOOD_BOW
        })
    }), p1)

    return function() -- line: 31
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
