-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.StatTitle = nil
    t1.StatValue = nil
    t1.BackgroundColor3 = nil
    t1.BackgroundTransparency = nil
    t1.StatImage = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    t2.BackgroundColor3 = p1.BackgroundColor3 or Color3.fromRGB(34, 34, 34)

    local BackgroundTransparency = p1.BackgroundTransparency

    t2.BackgroundTransparency = if BackgroundTransparency == nil then 0.6 else BackgroundTransparency

    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.04, 0),
            PaddingLeft = UDim.new(0.04, 0),
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        })
    }
    local v6 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.075, 0.9),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local StatImage = p1.StatImage

    t4.Image = if StatImage == nil then BedwarsImageId.STAR_SOLID else StatImage
    t3[v6 + 1] = src.createElement("ImageLabel", t4, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t3[v6 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.6625, 0.8),
        Position = UDim2.fromScale(0.075, 0.5),
        AnchorPoint = Vector2.new(0, 0.5),
        Text = "  " .. p1.StatTitle,
        TextColor3 = ColorUtil.darken(ColorUtil.WHITE, 0.75),
        FontFace = Font.fromName("Roboto"),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })
    t3[v6 + 3] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.2625, 0.9),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        Text = p1.StatValue,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    return src.createElement("Frame", t2, t3)
end

return {
    KitContractKitStatsCardRow = src2.new(src)(v1)
}
