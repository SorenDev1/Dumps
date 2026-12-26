-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), TweenService (copy)
        TweenService:Create(v2:getValue(), TweenInfo.new(0.12), {
            Size = UDim2.fromScale(0.18, 0.1)
        }):Play()
        TweenService:Create(v3:getValue(), TweenInfo.new(p1.chargeTime, Enum.EasingStyle.Linear), {
            Size = UDim2.fromScale(1, 1)
        }):Play()

        if p1.noBar then
            TweenService:Create(v4:getValue(), TweenInfo.new(p1.chargeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                TextTransparency = 1
            }):Play()
        end
    end, {})

    return src.createFragment({
        src.createElement("Frame", {
            [src.Ref] = v2,
            Size = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 0.7),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = p1.noBar and 1 or 0.7,
            BorderSizePixel = 0
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 10.95890410958904,
                DominantAxis = "Height"
            }),
            src.createElement("Frame", {
                [src.Ref] = v3,
                Size = UDim2.fromScale(0, 1),
                BorderSizePixel = 0,
                BackgroundTransparency = p1.noBar and 1 or 0
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(Color3.fromRGB(112, 219, 255), ColorUtil.darken(Color3.fromRGB(112, 219, 255), 0.93))
                })
            })
        }),
        src.createElement("TextLabel", {
            [src.Ref] = v4,
            Text = p1.title,
            Size = UDim2.fromScale(0.13, 0.07),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Font = "LuckiestGuy",
            Position = UDim2.fromScale(0.5, 0.71),
            AnchorPoint = Vector2.new(0.5, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextScaled = true
        })
    })
end

return {
    SnowballLauncherProgressBar = src2.new(src)(v1)
}
