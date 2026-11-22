-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

return {
    EmberProgressBar = function(p1) -- EmberProgressBar | line: 8
        -- upvalues: ColorUtil (copy), ProgressBar (copy), src (copy), Theme (copy)
        local emberProgress = p1.store.Kit.emberProgress

        if emberProgress == nil then
            emberProgress = 0.01
        end

        local v2 = math.min(1, (math.max(0.01, emberProgress)))

        return src.createElement(ProgressBar, {
            Size = Theme.actionBarProgressBarSize,
            Progress = v2,
            BarGradient = ColorSequence.new(ColorUtil.hexColor(14363435), ColorUtil.hexColor(14573407))
        })
    end
}
