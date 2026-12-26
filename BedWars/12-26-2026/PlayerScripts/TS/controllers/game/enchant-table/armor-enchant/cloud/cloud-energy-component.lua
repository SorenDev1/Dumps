-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CloudEnchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "cloud", "cloud-enchant-util").CloudEnchantUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), ProgressBar (copy), Maid (copy), src (copy), CloudEnchantUtil (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy), Maid (copy)
        local v4 = Maid.new()

        v4:GiveTask(p1.character:GetAttributeChangedSignal("CloudEnergy"):Connect(function() -- line: 17
            -- upvalues: p1 (copy), v3 (copy)
            local CloudEnergy = p1.character:GetAttribute("CloudEnergy")

            if CloudEnergy == nil then
                CloudEnergy = 0
            end

            v3(CloudEnergy)
        end))

        return function() -- line: 24
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = v2 / CloudEnchantUtil.CLOUD_MAX_ENERGY,
        BarGradient = ColorSequence.new(ColorUtil.hexColor(16773050), ColorUtil.hexColor(16777215))
    })
end

return {
    CloudEnergyComponent = src2.new(src)(v1)
}
