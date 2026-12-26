-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, CircularSpinner, ColorUtil, DeviceUtil = out.Button, out.CircularSpinner, out.ColorUtil, out.DeviceUtil
local Empty = out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 12
    -- upvalues: Button (copy), CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local message = p1.message

    if message == nil then
        message = "Entering Custom Kit Creation"
    end

    useEffect(function() -- line: 22
        -- upvalues: v2 (copy), DeviceUtil (copy), TweenService (copy)
        TweenService:Create(v2:getValue(), TweenInfo.new(0.12), {
            Size = UDim2.new(0.4, 0, DeviceUtil.isSmallScreen() and 0.09 or 0.065, 0)
        }):Play()
    end, {})

    return src.createFragment({
        CustomKitCreationQueueHud = src.createElement("ScreenGui", {
            DisplayOrder = 1000
        }, {
            src.createElement("Frame", {
                [src.Ref] = v2,
                Size = UDim2.fromScale(0.4, 0),
                Position = UDim2.fromScale(0.5, 0.01),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = ColorUtil.hexColor(6580135),
                Transparency = 1,
                BorderSizePixel = 0
            }, {
                src.createElement(Button, {
                    BorderSizePixel = 0,
                    Selectable = false,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = ColorUtil.hexColor(6580135),
                    OnClick = function() -- OnClick | line: 47
                    end
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 7.372093023255814,
                        DominantAxis = "Height"
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 5)
                    }),
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.04, 0),
                        PaddingRight = UDim.new(0.04, 0)
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Center",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.1, 0)
                    }),
                    LeftSection = src.createElement(Empty, {
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(0.7, 1)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            HorizontalAlignment = "Left",
                            VerticalAlignment = "Center",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0.04, 0)
                        }),
                        src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(0.8, 0.8)
                        }, {
                            src.createElement("UIPadding", {
                                PaddingLeft = UDim.new(0.06, 0),
                                PaddingTop = UDim.new(0.08, 0),
                                PaddingBottom = UDim.new(0.08, 0)
                            }),
                            src.createElement("UIListLayout", {
                                FillDirection = "Vertical",
                                VerticalAlignment = "Center"
                            }),
                            src.createElement("TextLabel", {
                                Font = "Roboto",
                                RichText = true,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                TextXAlignment = "Left",
                                Text = message,
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Size = UDim2.fromScale(1, 0.6)
                            })
                        })
                    }),
                    src.createElement(CircularSpinner, {
                        SizeConstraint = "RelativeYY",
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.5, 0.5)
                    })
                })
            })
        })
    })
end

return {
    CustomKitCreationQueueHud = src2.new(src)(v1)
}
