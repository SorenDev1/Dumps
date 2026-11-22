-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy)
    local _ = p2.useState

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = p1.Size,
        BackgroundColor3 = ColorUtil.hexColor(3092550)
    }, {
        GoBackIcon = src.createElement("ImageButton", {
            Size = UDim2.fromScale(0.75, 0.75),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 15, 0.5, 0),
            Image = BedwarsImageId.ARROW_LEFT,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            ScaleType = Enum.ScaleType.Fit,
            ImageTransparency = 0.2,
            BackgroundTransparency = 1,
            [src.Event.Activated] = p1.OnBack
        })
    })
end

return {
    LoreReaderToolbar = src2.new(src)(v1)
}
