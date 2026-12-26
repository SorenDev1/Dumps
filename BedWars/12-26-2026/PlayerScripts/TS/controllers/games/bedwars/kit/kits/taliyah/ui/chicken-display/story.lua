-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local HotbarApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "global", "hotbar", "ui", "hotbar-app").HotbarApp
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ChickenUi = RuntimeLib.import(script, script.Parent, "chicken-ui").ChickenUi

return function(p1) -- line: 8
    -- upvalues: src (copy), HotbarApp (copy), CreateRoduxApp (copy), ItemType (copy), ChickenUi (copy)
    local v1 = CreateRoduxApp("hotbar", HotbarApp, {}, {}, {
        Parent = p1
    })
    local v2 = src.mount(src.createElement(ChickenUi, {
        chickenPrice = 5,
        currency = ItemType.EMERALD
    }), p1)

    return function() -- line: 16
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v1)
        src.unmount(v2)
    end
end
