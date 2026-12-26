-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CondimentGunConfigs = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "condiment-gun", "condiment-gun-config").CondimentGunConfigs
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), CondimentGunConfigs (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.item:GetAttribute("Ammo"))
    local v4, v5 = useState(CondimentGunConfigs.condiments[p1.item:GetAttribute("Mode")].color)

    useEffect(function() -- line: 14
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), Maid (copy), CondimentGunConfigs (copy)
        local v6 = Maid.new()

        v6:GiveTask(p1.item:GetAttributeChangedSignal("Ammo"):Connect(function() -- line: 16
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.item:GetAttribute("Ammo"))
        end))
        v6:GiveTask(p1.item:GetAttributeChangedSignal("Mode"):Connect(function() -- line: 19
            -- upvalues: p1 (copy), v5 (copy), CondimentGunConfigs (copy)
            v5(CondimentGunConfigs.condiments[p1.item:GetAttribute("Mode")].color)
        end))

        return function() -- line: 23
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end)

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = v2 / CondimentGunConfigs.ammo.max,
        BarGradient = ColorSequence.new(v4.dark, v4.light)
    })
end

return {
    CondimentAmmoComponent = src2.new(src)(v1)
}
