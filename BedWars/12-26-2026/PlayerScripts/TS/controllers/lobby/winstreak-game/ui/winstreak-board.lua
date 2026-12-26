-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local _ = p2.useState

    return src.createFragment({
        WinstreakBoard = src.createFragment({
            WinstreakBoard = src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = "🔥 " .. tostring(p1.streak),
                Size = UDim2.fromScale(0.7, 0.7),
                Position = UDim2.fromScale(0.5, 0.1),
                AnchorPoint = Vector2.new(0.5, 0),
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Arial
            })
        })
    })
end

return {
    WinstreakBoard = src2.new(src)(v1)
}
