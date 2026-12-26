-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 11
    end, {})

    return src.createElement("ScreenGui", {
        ResetOnSpawn = false
    }, {
        src.createElement(Empty, {
            Position = UDim2.fromScale(0.5, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.5, 0.35),
            [src.Ref] = v2
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.3,
                ZIndex = 3,
                Size = UDim2.fromScale(0.75, 0.18),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.85),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.005, 0),
                    PaddingRight = UDim.new(0.005, 0)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    Size = UDim2.fromScale(1, 0.8),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Font = Enum.Font.FredokaOne,
                    Text = p1.HelperText,
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            })
        })
    })
end

return {
    HelperPlayerText = src2.new(src)(v1)
}
