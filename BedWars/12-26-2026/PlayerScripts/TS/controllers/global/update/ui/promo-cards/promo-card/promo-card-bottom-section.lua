-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), src (copy)
    local _ = p2.useState

    return src.createFragment({
        BottomHalf = src.createElement("Frame", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 8 or 14),
                PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 8 or 14),
                PaddingLeft = p1.PaddingHorizontal,
                PaddingRight = p1.PaddingHorizontal
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                TextScaled = true,
                TextXAlignment = "Left",
                Text = "Description:",
                LayoutOrder = 1,
                Size = UDim2.new(0.9, 0, 0, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 18
                })
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                TextXAlignment = "Left",
                TextTransparency = 0.2,
                LayoutOrder = 2,
                Size = UDim2.new(0.9, 0, 0, 0),
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.WHITE,
                Text = p1.Description
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 18
                })
            })
        })
    })
end

return {
    GameUpdateKitCardBottom = src2.new(src)(v1)
}
