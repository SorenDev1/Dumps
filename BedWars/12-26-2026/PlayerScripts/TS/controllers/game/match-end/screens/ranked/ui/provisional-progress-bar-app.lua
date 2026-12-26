-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ProvisionalProgressBarCore = RuntimeLib.import(script, script.Parent, "provisional-progress-bar-core").ProvisionalProgressBarCore
local ProvisionalProgressBarAppBase = src.PureComponent:extend("ProvisionalProgressBarAppBase")

function ProvisionalProgressBarAppBase.init(_) -- line: 9
end

function ProvisionalProgressBarAppBase.render(p2) -- line: 11
    -- upvalues: src (copy), ProvisionalProgressBarCore (copy)
    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 101
    }
    local t2 = {}
    local v1 = #t2
    local t3 = {}

    for v2, v3 in p2.props do
        t3[v2] = v3
    end

    t2[v1 + 1] = src.createElement(ProvisionalProgressBarCore, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    ProvisionalProgressBarApp = src2.connect(function(p3, p4) -- line: 26
        local t4 = {
            store = p3
        }

        for v4, v5 in p4 do
            t4[v4] = v5
        end

        return t4
    end)(ProvisionalProgressBarAppBase)
}
