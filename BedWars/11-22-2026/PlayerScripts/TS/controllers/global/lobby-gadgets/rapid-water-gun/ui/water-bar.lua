-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local WATER_ATTRIBUTE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "water-guns", "water-gun-util").WATER_ATTRIBUTE

local function v1(_, p2) -- line: 10
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), WaterType (copy), WATER_ATTRIBUTE (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()
    local WaterType2 = Players.LocalPlayer:GetAttribute("WaterType")

    if WaterType2 == nil then
        WaterType2 = WaterType.DEFAULT
    end

    local v7, v8 = useState(WaterType2)

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy), v5 (copy), v8 (copy), Maid (copy), Players (copy), WaterType (copy), WATER_ATTRIBUTE (copy)
        local v9 = Maid.new()
        local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

        if Attribute == nil then
            Attribute = 0
        end

        v3(Attribute)
        v9:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(WATER_ATTRIBUTE):Connect(function() -- line: 29
            -- upvalues: v3 (copy), v8 (copy), Players (copy), WaterType (copy), WATER_ATTRIBUTE (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

            if Attribute == nil then
                Attribute = 0
            end

            v3(Attribute)

            local WaterType2 = Players.LocalPlayer:GetAttribute("WaterType")

            if WaterType2 == nil then
                WaterType2 = WaterType.DEFAULT
            end

            v8(WaterType2)
        end))
        v9:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("WATER_CAPACITY"):Connect(function() -- line: 43
            -- upvalues: v3 (copy), v5 (copy), Players (copy), WATER_ATTRIBUTE (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

            if Attribute == nil then
                Attribute = 0
            end

            local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

            if WATER_CAPACITY == nil then
                WATER_CAPACITY = 100
            end

            v5(Attribute / WATER_CAPACITY)
            v3(Attribute)
        end))

        return function() -- line: 57
            -- upvalues: v9 (copy)
            return v9:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 61
        -- upvalues: v2 (copy), v5 (copy), Players (copy)
        local WATER_CAPACITY = Players.LocalPlayer:GetAttribute("WATER_CAPACITY")

        if WATER_CAPACITY == nil then
            WATER_CAPACITY = 100
        end

        v5(v2 / WATER_CAPACITY)
    end, { v2 })

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            AcceptZero = true,
            Progress = v4,
            BarRef = v6,
            BarColor = Color3.fromRGB(28, 99, 181),
            Title = {
                text = if v7 == WaterType.FROSTY then "Ice Water" elseif v7 == WaterType.SLIME then "Slime Liquid" else "Water",
                color = Color3.fromRGB(163, 212, 219)
            },
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    WaterBar = src2.new(src)(v1)
}
