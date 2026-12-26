-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local CatStaminaAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").CatStaminaAttr
local CatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute

local function v1(_, p2) -- line: 11
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), CatStaminaAttr (copy), CatBalance (copy), GetAttribute (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = GetAttribute(Players.LocalPlayer, CatStaminaAttr)

    if v2 == nil then
        v2 = 0
    end

    local v3, v4 = useState(v2)
    local v5, v6 = useState(0.01)
    local v7 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v4 (copy), Maid (copy), Players (copy), CatStaminaAttr (copy), GetAttribute (copy)
        local v8 = Maid.new()

        v8:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(CatStaminaAttr.Name):Connect(function() -- line: 23
            -- upvalues: v4 (copy), Players (copy), CatStaminaAttr (copy), GetAttribute (copy)
            local v9 = GetAttribute(Players.LocalPlayer, CatStaminaAttr)

            if v9 == nil then
                v9 = 0
            end

            v4(v9)
        end))

        return function() -- line: 31
            -- upvalues: v8 (copy)
            return v8:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 35
        -- upvalues: v3 (copy), v6 (copy), CatBalance (copy)
        v6(v3 / CatBalance.STAMINA_MAX)
    end, { v3 })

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
            Progress = v5,
            BarRef = v7,
            BarColor = Color3.fromHex(CatBalance.POUNCE_STAMINA_COST <= v3 and "f3af19" or "e85a4f"),
            Title = {
                text = "STAMINA",
                color = Color3.fromRGB(235, 235, 235)
            },
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    CatStaminaBar = src2.new(src)(v1)
}
