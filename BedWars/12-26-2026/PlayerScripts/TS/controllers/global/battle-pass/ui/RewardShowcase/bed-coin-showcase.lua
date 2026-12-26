-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy)
    local _ = p2.useEffect
    local t1 = {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Image = BedwarsImageId.BED_COIN_ICON,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = p1.Size or UDim2.fromScale(1, 1),
        ImageTransparency = p1.Transparency,
        LayoutOrder = p1.LayoutOrder,
        ZIndex = p1.ZIndex
    }
    local t2 = {}
    local v2 = #t2
    local showText = p1.showText

    showText = showText and src.createFragment({
        BedCoinAmount = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0.7,
            Text = tostring(p1.amount),
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(1, 1),
            Size = UDim2.fromScale(1, 0.25),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE,
            TextTransparency = p1.Transparency,
            ZIndex = p1.ZIndex
        })
    })

    if showText then
        t2[v2 + 1] = showText
    end

    return src.createFragment({
        RewardShowcase = src.createElement("ImageLabel", t1, t2)
    })
end

return {
    BedCoinShowcase = src2.new(src)(v1)
}
