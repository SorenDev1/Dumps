-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local AutoCompleteDropdown = RuntimeLib.import(script, script.Parent, "auto-complete-dropdown").AutoCompleteDropdown

return function(p1) -- line: 10
    -- upvalues: v1 (copy), src (copy), StoreProvider (copy), src2 (copy), getItemMeta (copy), ItemType (copy), AutoCompleteDropdown (copy)
    local v2 = src2.Store.new(src2.combineReducers({}), {})
    local v3 = src.mount(src.createElement(StoreProvider, {
        store = v2
    }, {
        src.createElement(AutoCompleteDropdown, {
            AppId = "AutoCompleteDropdown",
            Items = v1.values(ItemType),
            DescribeItem = function(p2) -- DescribeItem | line: 18
                -- upvalues: getItemMeta (copy)
                local v4 = getItemMeta(p2)

                return {
                    actionDescription = "select",
                    displayName = v4.displayName,
                    aliases = { v4.displayName },
                    image = v4.image
                }
            end,
            OnSelect = function(p3) -- OnSelect | line: 27
                print(p3)
            end
        })
    }), p1)

    return function() -- line: 32
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
