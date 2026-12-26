-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, AutoSizedText, ColorUtil, Empty = out.AutoCanvasScrollingFrame, out.AutoSizedText, out.ColorUtil, out.Empty
local Padding, AudioManager = out.Padding, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local QueueGroupType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-type").QueueGroupType
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v2(p1, p2) -- line: 16
    -- upvalues: AutoCanvasScrollingFrame (copy), AutoSizedText (copy), ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), v1 (copy), src (copy), QueueGroupType (copy), CrateMeta (copy), GameSound (copy)
    local _ = p2.useState
    local t1 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.9),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 14)
        })
    }
    local v3 = #t2
    local v4 = v1.entries(p1.crates)

    local function v5(p3) -- line: 38
        -- upvalues: p1 (copy), AutoSizedText (copy), ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), src (copy), CrateMeta (copy), GameSound (copy)
        local v6 = p3[1]
        local v7 = p3[2]
        local v8 = CrateMeta[v6]
        local v9 = v6 == p1.selectedCrate
        local t3 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(154, 89, 89),
            BorderSizePixel = 0,
            ClipsDescendants = true,
            [src.Event.Activated] = function() -- line: 48
                -- upvalues: v6 (copy), p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                p1.setSelectedCrate(v6)
            end,
            [src.Event.MouseEnter] = function() -- line: 51
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_HOVER)
            end
        }
        local t4 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        }
        local v10 = #t4
        local v11 = v9 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.WHITE
        })

        if v11 then
            t4[v10 + 1] = v11
        end

        local _ = #t4

        t4.GradientOverlay = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement("UIGradient", {
                Rotation = -90,
                Color = ColorSequence.new(Color3.fromRGB(249, 194, 43), Color3.fromRGB(249, 194, 43)),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.3),
                    NumberSequenceKeypoint.new(0.45, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
        t4.DarkOverlay = src.createElement("Frame", {
            BackgroundTransparency = 0.8,
            BorderSizePixel = 0,
            ZIndex = 9,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        })
        t4.BackgroundImage = src.createElement("ImageLabel", {
            ImageTransparency = 0.8,
            BackgroundTransparency = 1,
            ZIndex = 8,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = v8.image,
            ScaleType = Enum.ScaleType.Fit
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        })
        t4.Content = src.createElement(Empty, {
            ZIndex = 11,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement(Padding, {
                Padding = UDim.new(0, 10)
            }),
            CrateAmount = src.createElement(Empty, {
                Size = UDim2.new(1, 0, 0, 18)
            }, {
                src.createElement(AutoSizedText, {
                    TextSize = 16,
                    ZIndex = 11,
                    Position = UDim2.fromScale(1, 0),
                    AnchorPoint = Vector2.new(1, 0),
                    Text = "x" .. tostring(#v7),
                    Font = Enum.Font.SourceSansBold
                })
            }),
            CategoryIcon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                ZIndex = 11,
                Image = v8.image,
                Size = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            CategoryText = src.createElement(Empty, {
                ZIndex = 11,
                Size = UDim2.fromScale(1, 0.3),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 0.98)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    Padding = UDim.new(0, -2)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 24,
                    ZIndex = 11,
                    Text = string.upper(v8.displayName),
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Limits = Vector2.new(140, 30)
                })
            })
        })

        return src.createFragment({
            LobbyPlayMenuSquareButton = src.createElement("ImageButton", t3, t4)
        })
    end

    local v14 = table.create(#v4)

    for v15, v16 in v4 do
        v14[v15] = v5(v16, v15 - 1, v4)
    end

    local t9 = {
        AutomaticSize = "X",
        Size = UDim2.fromScale(0, 1),
        LayoutOrder = #v1.values(QueueGroupType)
    }
    local t10 = {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 2,
                Vertical = 2
            }
        }),
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 5,
            FillDirection = "Horizontal",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromOffset(140, 140),
            CellPadding = UDim2.fromOffset(14, 14)
        })
    }
    local v17 = #t10

    for v18, v19 in v14 do
        t10[v17 + v18] = v19
    end

    t2[v3 + 1] = src.createElement(Empty, t9, t10)

    return src.createFragment({
        CrateList = src.createElement(AutoCanvasScrollingFrame, t1, t2)
    })
end

return {
    CratePickerCrateList = src2.new(src)(v2)
}
