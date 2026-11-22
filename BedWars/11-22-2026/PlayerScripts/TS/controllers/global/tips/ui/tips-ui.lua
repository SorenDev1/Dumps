-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), TweenService (copy), BedwarsImageId (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), DeviceUtil (copy), TweenService (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()
        local Lifetime = p1.Lifetime

        if Lifetime == nil then
            Lifetime = 10
        end

        local v6 = math.max(Lifetime, 0.6)

        local function v7() -- line: 30
            -- upvalues: v4 (copy), v5 (copy), v6 (copy), TweenService (copy)
            TweenService:Create(v4, TweenInfo.new(0.1), {
                Position = UDim2.new(1, -10, 0.1, 10)
            }):Play()
            task.delay(v6 - 0.5, function() -- line: 34
                -- upvalues: v4 (copy), TweenService (copy)
                TweenService:Create(v4, TweenInfo.new(0.5), {
                    Position = UDim2.new(2, -10, 0.1, 10)
                }):Play()
            end)
            TweenService:Create(v5, TweenInfo.new(v6 - 0.5, Enum.EasingStyle.Linear), {
                Size = UDim2.new(0, 0, 0, 2)
            }):Play()
        end

        if DeviceUtil.isHoarceKat() then
            task.delay(1, function() -- line: 44
                -- upvalues: v7 (copy)
                return v7()
            end)
        else
            v7()
        end
    end)

    return src.createFragment({
        Tips = src.createElement("ScreenGui", {
            DisplayOrder = 49,
            ResetOnSpawn = false,
            IgnoreGuiInset = true
        }, {
            TipsContainer = src.createElement("ImageButton", {
                [src.Ref] = v2,
                Size = UDim2.new(0.3, 0, 0.2, 0),
                Position = UDim2.new(2, -10, 0.1, 10),
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = ColorUtil.hexColor(295),
                BackgroundTransparency = 0.2,
                BorderSizePixel = 0,
                [src.Event.Activated] = function() -- line: 65
                    -- upvalues: DeviceUtil (copy), KnitClient (copy)
                    if DeviceUtil.isHoarceKat() then
                        return nil
                    end

                    KnitClient.Controllers.TipsController:dismissTip()
                end
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.02, 0),
                    PaddingBottom = UDim.new(0.02, 0),
                    PaddingLeft = UDim.new(0.04, 0),
                    PaddingRight = UDim.new(0.04, 0)
                }),
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(380, 90)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 4.222222222222222
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 10)
                }),
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Color = ColorUtil.hexColor(42957)
                }),
                src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, -2)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0.02, 0)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        Image = BedwarsImageId.EXCLAMATION_CIRCLE,
                        Size = UDim2.fromScale(0.1, 1),
                        ScaleType = Enum.ScaleType.Fit,
                        ImageColor3 = ColorUtil.hexColor(63231)
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        TextWrapped = true,
                        Text = p1.Text,
                        Size = UDim2.fromScale(0.88, 1),
                        TextColor3 = ColorUtil.WHITE,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 20
                        })
                    })
                }),
                TipDisplayTimer = src.createElement("Frame", {
                    [src.Ref] = v3,
                    Size = UDim2.new(1, 0, 0, 2),
                    Position = UDim2.fromScale(0, 1),
                    AnchorPoint = Vector2.new(0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(0, 199, 227)
                })
            })
        })
    })
end

return {
    TipsUi = src2.new(src)(v1)
}
