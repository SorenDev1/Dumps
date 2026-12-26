-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local v2 = p2.useState
    local v3

    if p1.fishType == "shark" then
        v3 = "Shark"
    else
        local _ = string.split(p1.fishType, "_")
        local v4 = #_

        v3 = _[v4]
        _[v4] = nil
    end

    return src.createFragment({
        GameOverScreen = src.createElement("TextLabel", {
            AutomaticSize = "X",
            BackgroundTransparency = 0.6,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0, 0.1),
            BackgroundColor3 = ColorUtil.BLACK,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            Text = if p1.win then "You caught a <b>" .. tostring(v3) .. " fish</b>!" else "The <b>" .. tostring(v3) .. " fish</b> got away"
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.05, 0),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            }),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    })
end

return {
    FisherMinigameGameOver = src2.new(src)(v1)
}
