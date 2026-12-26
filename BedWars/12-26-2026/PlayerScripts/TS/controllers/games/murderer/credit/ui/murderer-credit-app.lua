-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(_, p2) -- line: 10
    -- upvalues: ColorUtil (copy), KnitClient (copy), Maid (copy), src (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(12)
    local v4 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), v4 (copy), Maid (copy)
        local v5 = v4:getValue()

        if not v5 then
            return nil
        end

        local v6 = Maid.new()

        v6:GiveTask(v5:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 21
            -- upvalues: v5 (copy), v3 (copy)
            v3(12 * (v5.AbsoluteSize.X / 357))
        end))
        v3(12 * (v5.AbsoluteSize.X / 357))

        return function() -- line: 27
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    return src.createFragment({
        MurdererCredit = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 9
        }, {
            CreditContainer = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.4, 0.125),
                Position = UDim2.fromScale(0.5, 0.72),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = ColorUtil.hexColor(11512224)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("ImageLabel", {
                    LayoutOrder = 1,
                    BorderSizePixel = 0,
                    Image = images.game_modes.murderer.murderer_credit_portrait_background,
                    Size = UDim2.fromScale(0.19, 1)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("ImageButton", {
                        Position = UDim2.fromScale(0.5, 0.71),
                        AnchorPoint = Vector2.new(0.5, 0),
                        BackgroundTransparency = 0.33,
                        Size = UDim2.fromScale(0.65, 0.21),
                        BorderSizePixel = 0,
                        BackgroundColor3 = ColorUtil.hexColor(5329233),
                        [src.Event.MouseButton1Click] = function() -- line: 64
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.MurdererCreditController:teleportToMurderMystery2()
                        end
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = ColorUtil.WHITE
                        }),
                        src.createElement("TextLabel", {
                            Text = "<b>PLAY</b>",
                            BackgroundTransparency = 1,
                            RichText = true,
                            TextScaled = true,
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.fromScale(0.8, 0.5),
                            TextColor3 = ColorUtil.WHITE,
                            Font = Enum.Font.Roboto
                        })
                    })
                }),
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    BackgroundColor3 = ColorUtil.WHITE,
                    Size = UDim2.fromScale(0.8, 1)
                }, {
                    src.createElement("UIGradient", {
                        Color = ColorSequence.new(ColorUtil.hexColor(9242728), ColorUtil.hexColor(16738041)),
                        Transparency = NumberSequence.new(0.35, 1)
                    }),
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Color = ColorUtil.WHITE
                    }, {
                        src.createElement("UIGradient", {
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, ColorUtil.hexColor(2415599)),
                                ColorSequenceKeypoint.new(0.6, ColorUtil.hexColor(16711818)),
                                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(16711818))
                            }),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 1),
                                NumberSequenceKeypoint.new(0.01, 0),
                                NumberSequenceKeypoint.new(0.6, 0),
                                NumberSequenceKeypoint.new(1, 1)
                            })
                        })
                    }),
                    src.createElement("TextLabel", {
                        [src.Ref] = v4,
                        Size = UDim2.fromScale(0.78, 0.8),
                        AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundTransparency = 1,
                        Position = UDim2.fromScale(0.025, 0.5),
                        TextColor3 = ColorUtil.WHITE,
                        Text = "This limited mode was inspired by <b>Murder Mystery 2</b>!",
                        RichText = true,
                        TextSize = v2,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextWrapped = true
                    })
                }),
                src.createElement("Frame", {}, { src.createElement("UIGradient") })
            })
        })
    })
end

local v7 = src2.new(src)(v1)

return {
    MurdererCreditApp = src3.connect(function(_, p4) -- line: 126
        local t1 = {}

        for v8, v9 in p4 do
            t1[v8] = v9
        end

        return t1
    end)(v7)
}
