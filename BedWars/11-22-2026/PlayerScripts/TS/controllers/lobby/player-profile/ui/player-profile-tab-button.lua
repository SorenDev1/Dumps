-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, DeviceUtil = out.Button, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 9
    -- upvalues: Button (copy), DeviceUtil (copy), src (copy), Theme (copy)
    local _ = p2.useState

    return src.createElement(Button, {
        Size = p1.Size or UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.16 or 0.13, 1),
        LayoutOrder = p1.LayoutOrder,
        Text = "<b>" .. p1.Text .. "</b>",
        OnClick = p1.OnClick,
        CornerRadius = UDim.new(0, 0),
        BackgroundColor3 = if p1.Tab == p1.ActiveTab then Theme.backgroundTertiaryCard else Theme.backgroundTertiary
    })
end

return {
    PlayerProfileTabButton = src2.new(src)(v1)
}
