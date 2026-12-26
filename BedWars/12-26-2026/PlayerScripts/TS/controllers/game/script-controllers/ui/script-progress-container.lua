-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptProgressBar = RuntimeLib.import(script, script.Parent, "script-progress-bar").ScriptProgressBar
local ScriptProgressContainer = src.Component:extend("ScriptProgressContainer")

function ScriptProgressContainer.init(_) -- line: 8
end

function ScriptProgressContainer.render(p2) -- line: 10
    -- upvalues: src (copy), ScriptProgressBar (copy)
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local progressBars = p2.props.progressBars

    local function v1(p3, p4) -- line: 17
        -- upvalues: src (copy), ScriptProgressBar (copy)
        return src.createElement(ScriptProgressBar, {
            data = p3,
            alignment = (p4 + 1) % 2 == 0 and "R" or "L",
            row = math.ceil((p4 + 1) / 2)
        })
    end

    local v4 = table.create(#progressBars)

    for v5, v6 in progressBars do
        local v7 = v5 - 1

        v4[v5] = src.createElement(ScriptProgressBar, {
            data = v6,
            alignment = (v7 + 1) % 2 == 0 and "R" or "L",
            row = math.ceil((v7 + 1) / 2)
        })
    end

    local t5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.5, 0.1),
        Position = UDim2.fromScale(0.25, 0.009)
    }
    local t6 = {}
    local v9 = #t6

    for v10, v11 in v4 do
        t6[v9 + v10] = v11
    end

    t2.ScriptProgressBarContainer = src.createElement("Frame", t5, t6)

    return src.createFragment({
        ScriptProgressBarGUI = src.createElement("ScreenGui", t1, t2)
    })
end

function ScriptProgressContainer.didMount(_) -- line: 46
end

return {
    ScriptProgressContainer = ScriptProgressContainer
}
