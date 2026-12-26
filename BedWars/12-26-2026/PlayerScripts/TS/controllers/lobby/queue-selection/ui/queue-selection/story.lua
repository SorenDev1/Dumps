-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueGroupType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-type").QueueGroupType
local QueueSelectionApp = RuntimeLib.import(script, script.Parent, "queue-selection-app").QueueSelectionApp

return function(p1) -- line: 9
    -- upvalues: src (copy), StoreProvider (copy), ClientStore (copy), BedwarsAppIds (copy), QueueGroupType (copy), QueueSelectionApp (copy)
    local v1 = src.mount(src.createElement(StoreProvider, {
        store = ClientStore
    }, {
        src.createElement(QueueSelectionApp, {
            AppId = BedwarsAppIds.QUEUE_SELECTION,
            QueueSelectionType = QueueGroupType.BEDWARS_LUCKY_BLOCK
        })
    }), p1)

    return function() -- line: 18
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
