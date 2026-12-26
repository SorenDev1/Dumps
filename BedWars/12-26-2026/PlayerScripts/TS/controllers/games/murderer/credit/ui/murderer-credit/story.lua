-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local MurdererCreditApp = RuntimeLib.import(script, script.Parent, "murderer-credit-app").MurdererCreditApp

return function(p1) -- line: 7
    -- upvalues: src (copy), StoreProvider (copy), src2 (copy), MurdererCreditApp (copy)
    local v1 = src2.Store.new(src2.combineReducers({}), {})
    local v2 = src.mount(src.createElement(StoreProvider, {
        store = v1
    }, {
        src.createElement(MurdererCreditApp, {
            AppId = "MurdererCredit"
        })
    }), p1)

    return function() -- line: 16
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
