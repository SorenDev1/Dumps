-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EctoplasmAmount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").EctoplasmAmount
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute

local function v1(p1, p2) -- line: 10
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), EctoplasmAmount (copy), GetAttribute (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), Maid (copy), Players (copy), EctoplasmAmount (copy), GetAttribute (copy)
        local v7 = Maid.new()

        v7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(EctoplasmAmount.Name):Connect(function() -- line: 18
            -- upvalues: v3 (copy), Players (copy), EctoplasmAmount (copy), GetAttribute (copy)
            local v8 = GetAttribute(Players.LocalPlayer, EctoplasmAmount)

            if v8 == nil then
                v8 = 0
            end

            v3(v8)
        end))
        v7:GiveTask(p1.ectoplasmLocalUpdate:Connect(function(p3) -- line: 26
            -- upvalues: v3 (copy), Players (copy), EctoplasmAmount (copy), GetAttribute (copy)
            local _math = math
            local v9 = GetAttribute(Players.LocalPlayer, EctoplasmAmount)

            if v9 == nil then
                v9 = 0
            end

            local v10 = v9 - p3

            v3((_math.clamp(v10, 0, 100)))
        end))

        return function() -- line: 34
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 38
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
            BarColor = Color3.fromHex("31E981")
        })
    })
end

return {
    EctoplasmUi = src2.new(src)(v1)
}
