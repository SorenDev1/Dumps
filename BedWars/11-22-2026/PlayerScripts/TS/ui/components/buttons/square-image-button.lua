-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Image = nil
    t1.OnClick = nil

    local t2 = {
        ImageTransparency = 1,
        BackgroundColor3 = ColorUtil.BLACK,
        BorderSizePixel = 0,
        [src.Event.Activated] = p1.OnClick
    }

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createElement("ImageButton", t2, {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.5)
                })
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.6, 0.6),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = p1.Image,
            ScaleType = Enum.ScaleType.Fit
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })
end

return {
    SquareImageButton = src2.new(src)(v1)
}
