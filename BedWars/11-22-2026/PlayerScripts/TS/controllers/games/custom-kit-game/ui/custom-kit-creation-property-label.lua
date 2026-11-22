-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 7
    -- upvalues: DeviceUtil (copy), Maid (copy), src (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = Maid.new()

    useEffect(function() -- line: 11
        -- upvalues: v2 (copy)
        return function() -- line: 12
            -- upvalues: v2 (copy)
            v2:DoCleaning()
        end
    end, {})

    return src.createFragment({
        CustomKitCreation_AbilityCustomization_Label = src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextTransparency = 0,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 45),
            Text = p1.Text,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 18 or 24,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = p1.LayoutOrder
        })
    })
end

return {
    CustomKitCreation_PropertyLabel = src2.new(src)(v1)
}
