-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local JackBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "jack", "jack-util").JackBalance

local function v1(_, p2) -- line: 7
    -- upvalues: src (copy), TweenService (copy), JackBalance (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 12
        -- upvalues: v2 (copy), v3 (copy), TweenService (copy), JackBalance (copy)
        TweenService:Create(v2:getValue(), TweenInfo.new(0.12), {
            Size = UDim2.fromScale(0.18, 0.1)
        }):Play()
        TweenService:Create(v3:getValue(), TweenInfo.new(JackBalance.MAX_CHARGE_TIME, Enum.EasingStyle.Linear), {
            Size = UDim2.fromScale(1, 1)
        }):Play()
    end, {})

    return src.createFragment({
        src.createElement("Frame", {
            [src.Ref] = v2,
            Size = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 0.7),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 10.95890410958904,
                DominantAxis = "Height"
            }),
            src.createElement("Frame", {
                [src.Ref] = v3,
                Size = UDim2.fromScale(0, 1),
                BorderSizePixel = 0
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new(Color3.fromRGB(166, 166, 166), Color3.fromRGB(0, 0, 0))
                })
            })
        })
    })
end

return {
    OilChargeProgressBar = src2.new(src)(v1)
}
