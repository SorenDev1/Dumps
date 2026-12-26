-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 8
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local MendingCanopyStaffMana = p1.player:GetAttribute("MendingCanopyStaffMana")

    if MendingCanopyStaffMana == nil then
        MendingCanopyStaffMana = 0
    end

    local v2, v3 = useState(MendingCanopyStaffMana)

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v3 (copy), Maid (copy)
        local v4 = Maid.new()

        v4:GiveTask(p1.player:GetAttributeChangedSignal("MendingCanopyStaffMana"):Connect(function() -- line: 28
            -- upvalues: p1 (copy), v3 (copy)
            local MendingCanopyStaffMana = p1.player:GetAttribute("MendingCanopyStaffMana")

            if MendingCanopyStaffMana == nil then
                MendingCanopyStaffMana = 100
            end

            v3(MendingCanopyStaffMana)
        end))

        return function() -- line: 36
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = math.clamp(v2 / p1.maxProgress, 0, 1),
        BarGradient = ColorSequence.new(Color3.fromRGB(213, 127, 18), Color3.fromRGB(255, 243, 1))
    })
end

return {
    NyokaProgressApp = src2.new(src)(v1)
}
