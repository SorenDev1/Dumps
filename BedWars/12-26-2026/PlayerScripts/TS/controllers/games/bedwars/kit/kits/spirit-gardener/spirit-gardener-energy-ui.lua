-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local SpiritGardenerEnergyAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").SpiritGardenerEnergyAttr
local SpiritGardenerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-gardener", "spirit-gardener-balance").SpiritGardenerKitBalance
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute

local function v1(_, p2) -- line: 11
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), Players (copy), SpiritGardenerEnergyAttr (copy), SpiritGardenerKitBalance (copy), GetAttribute (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 17
        -- upvalues: v3 (copy), Maid (copy), Players (copy), SpiritGardenerEnergyAttr (copy), GetAttribute (copy)
        local v7 = Maid.new()

        v7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(SpiritGardenerEnergyAttr.Name):Connect(function() -- line: 19
            -- upvalues: v3 (copy), Players (copy), SpiritGardenerEnergyAttr (copy), GetAttribute (copy)
            local v8 = GetAttribute(Players.LocalPlayer, SpiritGardenerEnergyAttr)

            if v8 == nil then
                v8 = 0
            end

            v3(v8)
        end))

        return function() -- line: 27
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 31
        -- upvalues: v2 (copy), v5 (copy), SpiritGardenerKitBalance (copy)
        v5(v2 / SpiritGardenerKitBalance.MAX_ENERGY)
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
            GradientRotation = 180,
            Progress = v4,
            BarRef = v6,
            BarColor = Color3.fromRGB(135, 198, 255)
        })
    })
end

return {
    SpiritGardenerEnergyUi = src2.new(src)(v1)
}
