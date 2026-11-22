-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta

local function v1(p1) -- line: 9
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), BedwarsKitMeta (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Kit = nil
    t1.imageLabelRef = nil

    if not p1.Kit then
        return src.createFragment()
    end

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createElement(Empty, t2, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5)
        }),
        KitImage = src.createElement("ImageLabel", {
            Image = BedwarsKitMeta[p1.Kit].renderImage,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Fit,
            BackgroundTransparency = 1,
            BackgroundColor3 = ColorUtil.BLACK,
            ImageTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeXY,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, -1),
            [src.Ref] = p1.imageLabelRef
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        })
    })
end

return {
    MatchDraftBanIcon = src2.new(src)(v1)
}
