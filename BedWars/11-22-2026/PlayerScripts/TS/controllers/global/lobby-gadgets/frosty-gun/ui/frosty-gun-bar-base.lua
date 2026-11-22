-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FrostyGunCore = RuntimeLib.import(script, script.Parent, "frosty-gun-core").FrostyGunCore

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), FrostyGunCore (copy)
    local _ = p2.useState
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v2 = #t2
    local t3 = {}

    for v3, v4 in p1 do
        t3[v3] = v4
    end

    t2[v2 + 1] = src.createElement(FrostyGunCore, t3)

    return src.createFragment({
        FrostyGunGUI = src.createElement("ScreenGui", t1, t2)
    })
end

local v5 = src2.new(src)(v1)

return {
    FrostyGunUiBase = src3.connect(function(p3, p4) -- line: 24
        local t4 = {}

        for v6, v7 in p4 do
            t4[v6] = v7
        end

        t4.activeMode = p3.Kit.frostyGunMode

        return t4
    end)(v5)
}
