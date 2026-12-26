-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0.5,
        LayoutOrder = 1,
        TextSize = 28,
        TextWrap = true,
        Size = UDim2.fromScale(1, 0.15),
        Text = "• " .. p1.text,
        AutomaticSize = Enum.AutomaticSize.Y,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.SourceSans,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextStrokeColor3 = Color3.fromRGB(122, 122, 122)
    })
end

return {
    LassoWarsTutorialBulletText = src2.new(src)(v1)
}
