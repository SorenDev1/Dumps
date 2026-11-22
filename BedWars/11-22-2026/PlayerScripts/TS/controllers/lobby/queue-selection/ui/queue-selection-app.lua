-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DarkBackground = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DarkBackground
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local QueueSelectionAppCore = RuntimeLib.import(script, script.Parent, "queue-selection-app-core").QueueSelectionAppCore
local QueueSelectionAppBase = src.PureComponent:extend("QueueSelectionAppBase")

function QueueSelectionAppBase.init(_) -- line: 10
end

function QueueSelectionAppBase.render(p2) -- line: 12
    -- upvalues: DarkBackground (copy), src (copy), QueueSelectionAppCore (copy)
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p2.props.AppId
        })
    }
    local v1 = #t2
    local t3 = {}

    for v2, v3 in p2.props do
        t3[v2] = v3
    end

    t2[v1 + 1] = src.createElement(QueueSelectionAppCore, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    QueueSelectionApp = src2.connect(function(p3, p4) -- line: 32
        local t4 = {
            store = p3
        }

        for v4, v5 in p4 do
            t4[v4] = v5
        end

        return t4
    end)(QueueSelectionAppBase)
}
