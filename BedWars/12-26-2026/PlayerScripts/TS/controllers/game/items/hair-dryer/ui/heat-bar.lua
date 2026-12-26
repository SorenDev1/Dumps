-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players

local function v1(_, p2) -- line: 8
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 14
        -- upvalues: v3 (copy), Maid (copy), Players (copy)
        local v7 = Maid.new()
        local HairDryerHeat = Players.LocalPlayer:GetAttribute("HairDryerHeat")

        if HairDryerHeat == nil then
            HairDryerHeat = 0
        end

        v3(HairDryerHeat)
        v7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("HairDryerHeat"):Connect(function() -- line: 22
            -- upvalues: v3 (copy), Players (copy)
            local HairDryerHeat = Players.LocalPlayer:GetAttribute("HairDryerHeat")

            if HairDryerHeat == nil then
                HairDryerHeat = 0
            end

            v3(HairDryerHeat)
        end))

        return function() -- line: 30
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 34
        -- upvalues: v2 (copy), v5 (copy)
        v5(v2 / 100)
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
            BarColor = Color3.fromRGB(181, 77, 28),
            Title = {
                text = "Heat",
                color = Color3.fromRGB(163, 212, 219)
            },
            Size = UDim2.fromScale(1, 1),
            BarGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 122, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
            })
        })
    })
end

return {
    HeatBar = src2.new(src)(v1)
}
