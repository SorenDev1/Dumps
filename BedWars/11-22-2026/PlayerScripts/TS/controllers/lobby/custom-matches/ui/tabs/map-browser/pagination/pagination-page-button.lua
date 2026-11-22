-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Padding = out.ColorUtil, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Padding (copy), src (copy)
    local _ = p2.useState

    return src.createFragment({
        Page = src.createElement("TextButton", {
            Text = tostring(p1.Page),
            Size = UDim2.new(0.125, 0, 1, 0),
            TextColor3 = ColorUtil.WHITE,
            TextScaled = true,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
            BackgroundColor3 = if p1.CurrentPage == p1.Page then Color3.fromRGB(94, 98, 186) else Color3.fromRGB(21, 21, 38),
            BorderSizePixel = 0,
            [src.Event.Activated] = function() -- line: 19
                -- upvalues: p1 (copy)
                p1.SetPage(p1.Page)
            end,
            LayoutOrder = p1.Page + 1
        }, {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 6,
                    Vertical = 6
                }
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.2, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.75
            })
        })
    })
end

return {
    PaginationPageButton = src2.new(src)(v1)
}
