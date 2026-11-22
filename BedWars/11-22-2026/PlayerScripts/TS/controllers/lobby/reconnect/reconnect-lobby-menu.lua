-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, DeviceUtil, Empty, SlideIn = out.Button, out.DeviceUtil, out.Empty, out.SlideIn
local TimedProgressBar = out.TimedProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = UDim2.fromScale(0.55, 0.75)
local v2 = UDim2.fromScale(0.5, 0.46)
local v3 = Vector2.new(0.5, 0.5)

local function v4(p1, p2) -- line: 19
    -- upvalues: RuntimeLib (copy), Button (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), TimedProgressBar (copy), KnitClient (copy), src (copy), TweenService (copy), getQueueMeta (copy), Theme (copy), images (copy), v1 (copy), v2 (copy), v3 (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v5 = src.createRef()
    local v6 = src.createRef()
    local v7 = src.createRef()

    useEffect(function() -- line: 32
        -- upvalues: p1 (copy), RuntimeLib (copy), KnitClient (copy)
        local v8 = RuntimeLib.Promise.defer(function() -- line: 33
            -- upvalues: p1 (copy), KnitClient (copy)
            while true do
                local v9 = task.wait(0.5)

                if v9 == 0 or v9 ~= v9 or not v9 then
                    break
                end

                if os.time() >= p1.ResponseEndTime then
                    KnitClient.Controllers.ReconnectLobbyController:cancelReconnectToMatch()
                end
            end
        end)

        return function() -- line: 45
            -- upvalues: v8 (copy)
            v8:cancel()
        end
    end, { p1.ResponseEndTime })
    useEffect(function() -- line: 49
        -- upvalues: v5 (copy), TweenService (copy)
        local v10 = v5:getValue()

        if not v10 then
            return nil
        end

        local v11 = TweenService:Create(v10, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, 0.51)
        })
        local v12 = TweenService:Create(v10, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, 0.49)
        })

        v11:Play()
        v11.Completed:Connect(function() -- line: 62
            -- upvalues: v12 (copy)
            v12:Play()
        end)
        v12.Completed:Connect(function() -- line: 65
            -- upvalues: v11 (copy)
            v11:Play()
        end)

        return function() -- line: 68
            -- upvalues: v11 (copy), v12 (copy)
            v11:Destroy()
            v12:Destroy()
        end
    end, {})

    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(SlideIn, {}, {
            src.createElement("Frame", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Size = v1,
                Position = v2,
                AnchorPoint = v3,
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 0.9),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.015, 0),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center
                    }),
                    ImageWrapper = src.createElement("Frame", {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0.38, 0.42)
                    }, {
                        MascotImage = src.createElement("ImageLabel", {
                            [src.Ref] = v5,
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.fromScale(1, 1),
                            Image = images.ui.common.reconnect_tutorial_icon,
                            BackgroundTransparency = 1,
                            ScaleType = Enum.ScaleType.Fit
                        })
                    }),
                    Textbox = src.createElement("Frame", {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.8, 0.25),
                        BackgroundColor3 = Theme.backgroundPrimary
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.1, 0)
                        }),
                        TextWrapper = src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(0.92, 0.92),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = "Vertical",
                                SortOrder = "LayoutOrder",
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Center
                            }),
                            src.createElement("TextLabel", {
                                Text = "Existing match found!",
                                RichText = true,
                                LineHeight = 1.05,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                LayoutOrder = 0,
                                Size = UDim2.fromScale(1, 0.4),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.Arial,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                TextYAlignment = Enum.TextYAlignment.Center
                            }),
                            src.createElement("TextLabel", {
                                RichText = true,
                                LineHeight = 1.05,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Size = UDim2.fromScale(0.9, 0.5),
                                Text = "Attempting to reconnect you to your recent " .. getQueueMeta(p1.QueueType).title .. " match.",
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.Arial,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                TextYAlignment = Enum.TextYAlignment.Center
                            })
                        })
                    }),
                    src.createElement(TimedProgressBar, {
                        LayoutOrder = 3,
                        HideOnComplete = true,
                        Size = UDim2.fromScale(0.6, 0.04),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        EndTime = p1.ResponseEndTime,
                        ProgressBarConfig = {
                            Flip = true,
                            GradientRotation = 180,
                            BarGradient = ColorSequence.new(Color3.fromHex("33B6FF"), Color3.fromHex("C8EBFF"))
                        }
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 4,
                        ZIndex = 2,
                        Size = UDim2.fromScale(0.6, 0.1)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0.015, 0),
                            HorizontalAlignment = Enum.HorizontalAlignment.Center
                        }),
                        CancelReconnect = src.createElement(Button, {
                            [src.Ref] = v6,
                            CornerRadius = UDim.new(0.2, 0),
                            Size = UDim2.fromScale(0.5, 0.9),
                            TextLabel = {
                                ZIndex = 4,
                                Font = Enum.Font.ArialBold,
                                Size = UDim2.fromScale(0.9, 0.65),
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5)
                            },
                            Text = "Abandon",
                            BackgroundColor3 = Theme.backgroundError,
                            OnClick = function() -- OnClick | line: 203
                                -- upvalues: KnitClient (copy)
                                KnitClient.Controllers.ReconnectLobbyController:cancelReconnectToMatch()
                            end,
                            ZIndex = 3,
                            LayoutOrder = 1
                        }),
                        ConfirmReconnect = src.createElement(Button, {
                            [src.Ref] = v7,
                            CornerRadius = UDim.new(0.2, 0),
                            Size = UDim2.fromScale(0.5, 0.9),
                            TextLabel = {
                                ZIndex = 4,
                                Font = Enum.Font.ArialBold,
                                Size = UDim2.fromScale(0.9, 0.65),
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5)
                            },
                            Text = "Confirm",
                            BackgroundColor3 = Theme.mcGreen,
                            OnClick = function() -- OnClick | line: 222
                                -- upvalues: KnitClient (copy)
                                KnitClient.Controllers.ReconnectLobbyController:confirmReconnectToMatch()
                            end,
                            ZIndex = 3,
                            LayoutOrder = 2
                        })
                    })
                })
            })
        })
    })
end

return {
    ReconnectingMenu = src2.new(src)(v4)
}
