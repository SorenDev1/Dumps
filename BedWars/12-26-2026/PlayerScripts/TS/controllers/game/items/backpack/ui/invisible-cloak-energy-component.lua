-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ProgressBar = out.ColorUtil, out.ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), ProgressBar (copy), Maid (copy), src (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(0)
    local Energy = p1.backpack:GetAttribute("Energy")

    if Energy == nil then
        Energy = 100
    end

    local v3 = ColorSequence.new(ColorUtil.hexColor(12255224), ColorUtil.hexColor(16777215))

    if Energy < 20 then
        v3 = ColorSequence.new(ColorUtil.hexColor(12257822), ColorUtil.hexColor(12257822))
    end

    useEffect(function() -- line: 23
        -- upvalues: p1 (copy), v2 (copy), Maid (copy)
        local v4 = Maid.new()

        v4:GiveTask(p1.backpack:GetAttributeChangedSignal("Energy"):Connect(function() -- line: 25
            -- upvalues: p1 (copy), v2 (copy)
            local Energy = p1.backpack:GetAttribute("Energy")

            if Energy == nil then
                Energy = 0
            end

            v2(Energy)
        end))

        return function() -- line: 33
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = Energy / 100,
        BarGradient = v3
    })
end

return {
    InvisibleCloakEnergyComponent = src2.new(src)(v1)
}
