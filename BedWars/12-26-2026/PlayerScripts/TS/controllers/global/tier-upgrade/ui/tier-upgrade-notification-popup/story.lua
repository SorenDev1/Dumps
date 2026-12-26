-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local TierUpgradeNotificationPopup = RuntimeLib.import(script, script.Parent, "tier-upgrade-notification-popup").TierUpgradeNotificationPopup

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), GameReducer (copy), ItemType (copy), TierUpgradeNotificationPopup (copy)
    local v1 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(TierUpgradeNotificationPopup, {
            AppId = "TierUpgradeNotificationPopup",
            tierLevel = 3,
            closeMenu = function() -- closeMenu | line: 17
                return print("Closed")
            end,
            itemType = ItemType.BAGUETTE
        })
    }), p1)

    return function() -- line: 25
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
