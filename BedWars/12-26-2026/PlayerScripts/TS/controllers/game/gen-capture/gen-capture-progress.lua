-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(_, p2) -- line: 10
    -- upvalues: ColorUtil (copy), ProgressBar (copy), Maid (copy), src (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = useState(0)

    useEffect(function() -- line: 15
        -- upvalues: Maid (copy)
        local v3 = Maid.new()

        return function() -- line: 17
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = v2 / 100,
        BarGradient = ColorSequence.new(ColorUtil.hexColor(12255224), ColorUtil.hexColor(16777215))
    })
end

return {
    GenCaptureComponent = src2.new(src)(v1)
}
