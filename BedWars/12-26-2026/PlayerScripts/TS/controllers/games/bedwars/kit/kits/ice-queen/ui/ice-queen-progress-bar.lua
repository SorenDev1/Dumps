-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local IceQueenProgressBar = src.Component:extend("IceQueenProgressBar")

function IceQueenProgressBar.init(_) -- line: 9
end

function IceQueenProgressBar.render(p2) -- line: 11
    -- upvalues: ProgressBar (copy), src (copy), Theme (copy)
    local t1 = {
        Size = Theme.actionBarProgressBarSize
    }
    local iceQueenProgress = p2.props.store.Kit.iceQueenProgress

    t1.Progress = if iceQueenProgress == nil then 0.01 else iceQueenProgress
    t1.BarGradient = ColorSequence.new(Color3.fromRGB(140, 212, 255), Color3.fromRGB(15, 79, 255))
    t1.AcceptZero = true

    return src.createElement(ProgressBar, t1)
end

function IceQueenProgressBar.shouldUpdate(p3, p4) -- line: 24
    return p4.store.Kit.iceQueenProgress ~= p3.props.store.Kit.iceQueenProgress
end

return {
    IceQueenProgressBar = IceQueenProgressBar
}
