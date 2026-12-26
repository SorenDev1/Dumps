-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, NumberSpinner, SlideIn = out.ColorUtil, out.Empty, out.NumberSpinner, out.SlideIn
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local NUM_PROVISIONAL_MATCHES = RankUtil.NUM_PROVISIONAL_MATCHES

local function v1(p1, p2) -- line: 15
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), Empty (copy), NumberSpinner (copy), SlideIn (copy), AudioManager (copy), src (copy), TweenService (copy), GameSound (copy), NUM_PROVISIONAL_MATCHES (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.RankedMatchesPlayed - 1)
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy), RuntimeLib (copy), NumberSpinner (copy), AudioManager (copy), TweenService (copy), GameSound (copy), NUM_PROVISIONAL_MATCHES (copy)
        local v6 = v4:getValue()
        local v7 = v5:getValue()
        local v8 = NumberSpinner.fromGuiObject(v6)

        v8.Duration = 0
        v8.Decimals = 0
        v8.Prefix = ""
        v8.Value = v2

        local function v9() -- line: 31
            -- upvalues: v7 (copy), v8 (copy), v2 (copy), v3 (copy), AudioManager (copy), TweenService (copy), GameSound (copy), NUM_PROVISIONAL_MATCHES (copy)
            local v10 = v2 + 1

            v3(v10)
            v8.Duration = 0.5
            v8.Value = v10
            TweenService:Create(v7, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(math.min(v10 / NUM_PROVISIONAL_MATCHES, 1), 1)
            }):Play()
            AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_EXP_GAIN)
        end

        RuntimeLib.Promise.defer(function() -- line: 44
            -- upvalues: v9 (copy)
            task.wait(1)
            v9()
        end)
    end, {})

    return src.createElement(SlideIn, {}, {
        src.createElement(Empty, {
            BackgroundTransparency = 1,
            AnchorPoint = p1.AnchorPoint or Vector2.new(0.5, 0.5),
            Position = p1.Position or UDim2.fromScale(0.5, 0.4),
            Size = UDim2.fromScale(0.6, 0.6)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Bottom",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.new(0.4, 0, 0.15, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.05, 0)
                }),
                ProgressNumber = src.createElement("TextLabel", {
                    Size = UDim2.new(0, 0, 1, 0),
                    AutomaticSize = "X",
                    Text = "<b>" .. tostring(v2) .. "</b>",
                    TextColor3 = ColorUtil.hexColor(16773227),
                    Font = "Roboto",
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    [src.Ref] = v4
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                }),
                src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    Text = "<b>PLACEMENT MATCHES PLAYED</b>",
                    Font = "Roboto",
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(0, 0, 1, 0),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                })
            }),
            ProgressContainer = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0.22, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Right",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 8)
                }),
                src.createElement(Empty, {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0.3, 0)
                }, {
                    src.createElement("TextLabel", {
                        Font = "Roboto",
                        TextXAlignment = "Left",
                        TextScaled = true,
                        RichText = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.5, 0, 1, 0),
                        Text = "<b>" .. tostring(0) .. "</b>",
                        TextColor3 = ColorUtil.WHITE
                    }),
                    src.createElement("TextLabel", {
                        Font = "Roboto",
                        TextXAlignment = "Right",
                        TextScaled = true,
                        RichText = true,
                        TextTransparency = 0.4,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.5, 0, 1, 0),
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.fromScale(1, 0),
                        Text = "<b>" .. tostring(NUM_PROVISIONAL_MATCHES) .. "</b>",
                        TextColor3 = ColorUtil.WHITE
                    })
                }),
                ProgressBarBackground = src.createElement("Frame", {
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0.4, 0),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    ProgressBar = src.createElement("Frame", {
                        Size = UDim2.new((p1.RankedMatchesPlayed - 1) / NUM_PROVISIONAL_MATCHES, 0, 1, 0),
                        BackgroundColor3 = ColorUtil.WHITE,
                        BorderSizePixel = 0,
                        [src.Ref] = v5
                    })
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0.15, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 8)
                }),
                MetricDescription = src.createElement("TextLabel", {
                    Font = "Roboto",
                    TextTransparency = 0.35,
                    TextScaled = true,
                    RichText = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0.4, 0),
                    Text = "<b>Complete " .. tostring(NUM_PROVISIONAL_MATCHES) .. " placement matches to unlock your rank</b>",
                    TextColor3 = ColorUtil.WHITE
                })
            })
        })
    })
end

return {
    ProvisionalProgressBarCore = src2.new(src)(v1)
}
