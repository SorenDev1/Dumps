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
    local _math = math
    local CurrentBridgeLength = p1.character:GetAttribute("CurrentBridgeLength")

    if CurrentBridgeLength == nil then
        CurrentBridgeLength = 100
    end

    local v2, v3 = useState((_math.max(1, CurrentBridgeLength)))
    local CurrentBridgeDistanceTraveled = p1.character:GetAttribute("CurrentBridgeDistanceTraveled")

    if CurrentBridgeDistanceTraveled == nil then
        CurrentBridgeDistanceTraveled = 0
    end

    local v4, v5 = useState(CurrentBridgeDistanceTraveled)
    local CurrentSpiritArmorModifier = p1.character:GetAttribute("CurrentSpiritArmorModifier")

    if CurrentSpiritArmorModifier == nil then
        CurrentSpiritArmorModifier = 0
    end

    local v6, v7 = useState(CurrentSpiritArmorModifier)

    useEffect(function() -- line: 29
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), Maid (copy)
        local v8 = Maid.new()

        v8:GiveTask(p1.character:GetAttributeChangedSignal("CurrentBridgeDistanceTraveled"):Connect(function() -- line: 31
            -- upvalues: p1 (copy), v5 (copy)
            local CurrentBridgeDistanceTraveled = p1.character:GetAttribute("CurrentBridgeDistanceTraveled")

            if CurrentBridgeDistanceTraveled == nil then
                CurrentBridgeDistanceTraveled = 0
            end

            v5(CurrentBridgeDistanceTraveled)
        end))
        v8:GiveTask(p1.character:GetAttributeChangedSignal("CurrentBridgeLength"):Connect(function() -- line: 38
            -- upvalues: p1 (copy), v3 (copy)
            local CurrentBridgeLength = p1.character:GetAttribute("CurrentBridgeLength")

            if CurrentBridgeLength == nil then
                CurrentBridgeLength = 100
            end

            v3(CurrentBridgeLength)
        end))
        v8:GiveTask(p1.character:GetAttributeChangedSignal("CurrentSpiritArmorModifier"):Connect(function() -- line: 46
            -- upvalues: p1 (copy), v7 (copy)
            local CurrentSpiritArmorModifier = p1.character:GetAttribute("CurrentSpiritArmorModifier")

            if CurrentSpiritArmorModifier == nil then
                CurrentSpiritArmorModifier = 0
            end

            v7(CurrentSpiritArmorModifier)
        end))

        return function() -- line: 53
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = math.clamp(v4 / v2, 0, 1),
        BarGradient = ColorSequence.new(ColorUtil.hexColor(16773050), ColorUtil.hexColor(16777215)),
        Title = {
            text = "+" .. tostring(v6) .. " Armor",
            color = Theme.mcGold
        }
    })
end

return {
    SpiritBridgeProgressApp = src2.new(src)(v1)
}
