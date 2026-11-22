-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AfkProfileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-profile-utils").AfkProfileUtil
local AfkShopApp = RuntimeLib.import(script, script.Parent, "afk-shop-app").AfkShopApp

return function(p1) -- line: 8
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), AfkProfileUtil (copy), AfkShopApp (copy)
    local v1 = CreateRoduxApp("AfkShopApp", AfkShopApp, {}, {}, {
        Parent = p1
    })
    local t1 = {
        type = "SetAfkDataAll"
    }
    local t2 = {}

    for v2, v3 in AfkProfileUtil.makeStarterAfkData() do
        t2[v2] = v3
    end

    t1.afkData = t2
    ClientStore:dispatch(t1)

    return function() -- line: 23
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
