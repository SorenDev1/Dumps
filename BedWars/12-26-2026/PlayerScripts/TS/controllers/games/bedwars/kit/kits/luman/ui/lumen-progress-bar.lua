-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

return {
    LumenProgressBar = function(p1) -- LumenProgressBar | line: 8
        -- upvalues: ColorUtil (copy), ProgressBar (copy), src (copy), Theme (copy)
        local lumenProgress = p1.store.Kit.lumenProgress

        if lumenProgress == nil then
            lumenProgress = 0
        end

        local v2 = math.min(1, (math.max(0.01, lumenProgress)))

        return src.createElement(ProgressBar, {
            Size = Theme.actionBarProgressBarSize,
            Progress = v2,
            BarGradient = ColorSequence.new(ColorUtil.hexColor(14363435), ColorUtil.hexColor(14573407))
        })
    end
}
