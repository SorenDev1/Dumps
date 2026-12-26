-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local GlacialSkaterBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "glacial-skater-balance").GlacialSkaterBalance
local v1 = signal.new()

local function v2(_, p2) -- line: 10
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), GlacialSkaterBalance (copy), v1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(0)
    local v5 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v4 (copy), Maid (copy), GlacialSkaterBalance (copy), v1 (copy)
        local v6 = Maid.new()

        v6:GiveTask(v1:Connect(function(p3) -- line: 17
            -- upvalues: v4 (copy), GlacialSkaterBalance (copy)
            v4(p3 / GlacialSkaterBalance.MAX_MOMENTUM)
        end))

        return function() -- line: 20
            -- upvalues: v6 (copy)
            return v6:DoCleaning()
        end
    end, {})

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
            Pills = 4,
            Progress = v3,
            BarRef = v5,
            BarColor = Color3.fromRGB(152, 193, 217)
        })
    })
end

return {
    momentumChanged = v1,
    MomentumBarUi = src2.new(src)(v2)
}
