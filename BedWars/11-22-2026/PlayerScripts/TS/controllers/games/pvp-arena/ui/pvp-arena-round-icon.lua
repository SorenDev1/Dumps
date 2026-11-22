-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = p1.Position,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = p1.iconImage,
        ImageColor3 = if p1.ImageColor3 then p1.ImageColor3 else ColorUtil.WHITE
    }
    local ImageTransparency = p1.ImageTransparency

    t1.ImageTransparency = if ImageTransparency ~= 0 and ImageTransparency == ImageTransparency and ImageTransparency then p1.ImageTransparency else 0
    t1.ZIndex = p1.ZIndex

    return src.createElement("ImageLabel", t1)
end

return {
    PvPArenaRoundIcon = src2.new(src)(v1)
}
