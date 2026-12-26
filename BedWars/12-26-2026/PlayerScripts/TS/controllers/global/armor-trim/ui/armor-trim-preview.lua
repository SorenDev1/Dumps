-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Empty, Padding, StringUtil = out.AutoSizedText, out.Empty, out.Padding, out.StringUtil
local TooltipContainer = out.TooltipContainer
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ArmorTrimPackTypeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimPackTypeMeta
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local ArmorTrimPackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimPackType
local armorTrimUnlockDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-unlock-definition").armorTrimUnlockDefinition
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ArmorTrimPlayerViewport = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport").ArmorTrimPlayerViewport

local function v2(p1, p2) -- line: 23
    -- upvalues: AutoSizedText (copy), Empty (copy), Padding (copy), StringUtil (copy), TooltipContainer (copy), ColorUtil (copy), v1 (copy), src (copy), TweenService (copy), ArmorTrimPackTypeMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimPackType (copy), armorTrimUnlockDefinition (copy), ArmorTrimUtil (copy), BedwarsKit (copy), BedwarsImageId (copy), Theme (copy), ArmorTrimPlayerViewport (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5 = src.createRef()
    local v6 = v1.values(ArmorTrimPackType)
    local v8 = table.create(#v6)

    for v9, v10 in v6 do
        local _ = v9 - 1

        v8[v9] = {
            pack = v10,
            packDisplayName = ArmorTrimPackTypeMeta[v10].displayName,
            rate = ArmorTrimUtil.getArmorTrimRate(p1.ArmorTrimType, p1.ArmorTrimProgressData, v10)
        }
    end

    local v11 = armorTrimUnlockDefinition[p1.ArmorTrimType]
    local limited

    if v11 ~= nil then
        limited = v11.limited

        if limited ~= nil then
            limited = limited.endTime
        end
    else
        limited = v11
    end

    local v12 = limited ~= nil
    local v13 = not not (v12 and p1.ArmorTrimType) and v11.limited.endTime < os.time()
    local v14, v15, v16

    if v12 then
        local endTime = v11.limited.endTime
        local v17 = endTime - os.time()

        v15 = v17 <= 86400
        v16 = v17 <= 604800
        v14 = endTime
    else
        v14 = 0
        v15 = false
        v16 = false
    end

    useEffect(function() -- line: 62
        -- upvalues: v3 (copy), v5 (copy), TweenService (copy)
        local v18 = v5:getValue()

        if not v18 then
            return nil
        end

        TweenService:Create(v18, TweenInfo.new(1), {
            Rotation = v3 and 10 or 0
        }):Play()
    end, { v3 })

    local t2 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.Size
    }
    local t3 = {}
    local v20 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        ArmorTrimPreviewName = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            TextScaled = true,
            Size = UDim2.fromScale(1, 0.1),
            Text = p1.Name,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v21 = #t5
    local t6 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.9)
    }
    local t7 = {}
    local v22 = #t7
    local v23 = if v13 then src.createElement(Empty, {
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromScale(0.5, 0.1)
    }, {
        src.createElement(Padding, {
            Padding = {
                Top = 5,
                Right = 5
            }
        }),
        src.createElement("Frame", {
            ZIndex = 4,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(110, 110, 110)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                Text = "Unobtainable",
                TextScaled = true,
                BackgroundTransparency = 1,
                ZIndex = 4,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                TextColor3 = ColorUtil.WHITE,
                Size = UDim2.fromScale(0.9, 0.9)
            })
        })
    }) else v12 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.2)
    }, {
        src.createElement(Padding, {
            Padding = {
                Top = 5,
                Left = 5
            }
        }),
        src.createElement("TextLabel", {
            TextTransparency = 0.05,
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 4,
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.fromScale(0.5, 0.5),
            Text = StringUtil.fromNow(v14, {
                hideIfZero = true,
                seconds = v15,
                minutes = v15,
                hours = v15,
                days = v16,
                long = not v15
            }) .. "left",
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Right
        }),
        src.createElement(Empty, {
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.fromScale(0.35, 0.5)
        }, {
            src.createElement(Padding, {
                Padding = {
                    Top = 5,
                    Right = 5
                }
            }),
            src.createElement("Frame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(255, 100, 100),
                ZIndex = 4,
                [src.Ref] = v5
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = ColorUtil.WHITE
                }),
                src.createElement("TextLabel", {
                    Text = "LIMITED",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    TextColor3 = ColorUtil.WHITE,
                    Size = UDim2.fromScale(0.9, 0.9)
                })
            })
        })
    })

    if v23 then
        t7[v22 + 1] = v23
    end

    local v24 = #t7

    t7[v24 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        [src.Event.MouseEnter] = function() -- line: 217
            -- upvalues: v4 (copy)
            v4(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 220
            -- upvalues: v4 (copy)
            v4(false)
        end
    }, {
        src.createElement(ArmorTrimPlayerViewport, {
            ButtonMode = "NONE",
            SelectedKit = BedwarsKit.NONE,
            ArmorTrimType = p1.ArmorTrimType,
            ArmorTrimEffectRank = ArmorTrimEffectRank.T7,
            ViewportProps = {
                BackgroundTransparency = 0.5,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Theme.backgroundPrimary
            },
            StartingSelection = {
                armorSet = "IRON",
                armorTrimColor = ColorUtil.WHITE
            }
        })
    })

    local v26 = p1.State == "LOCKED" and src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0)),
            Transparency = NumberSequence.new(1, 0)
        })
    })

    if v26 then
        t7[v24 + 2] = v26
    end

    t5[v21 + 1] = src.createElement("Frame", t6, t7)
    t3[v20 + 1] = src.createElement("Frame", t4, t5)

    local v27 = p1.State == "LOCKED"

    if v27 then
        local function v28(p3) -- line: 258
            -- upvalues: ColorUtil (copy), src (copy)
            if p3.rate > 0 then
                return src.createFragment({
                    ArmorTrimProbability = src.createElement("Frame", {
                        BackgroundTransparency = 0.8,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0.7, 0.3),
                        AnchorPoint = Vector2.new(0, 1),
                        BackgroundColor3 = ColorUtil.WHITE,
                        LayoutOrder = p3.pack
                    }, {
                        src.createElement("TextLabel", {
                            BackgroundTransparency = 1,
                            TextScaled = true,
                            Size = UDim2.fromScale(0.8, 0.8),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Text = p3.packDisplayName .. ": " .. tostring(p3.rate) .. "%",
                            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                            TextColor3 = ColorUtil.WHITE
                        }),
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        }),
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(1, 0)
                        })
                    })
                })
            end

            return nil
        end

        local t12 = {}
        local n1 = 0

        for v29, v30 in v8 do
            local v31 = v28(v30, v29 - 1, v8)

            if v31 ~= nil then
                n1 += 1
                t12[n1] = v31
            end
        end

        local t13 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.3, 1),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0.05, 0.97),
            BackgroundColor3 = ColorUtil.WHITE
        }
        local t14 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Unlock Probability",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        }
        local v32 = #t14

        for v33, v34 in t12 do
            t14[v32 + v33] = v34
        end

        v27 = src.createFragment({
            ArmorTrimProbabilities = src.createElement("Frame", t13, t14)
        })
    end

    if v27 then
        t3[v20 + 2] = v27
    end

    local v35 = #t3
    local v36 = p1.State == "LOCKED" and src.createFragment({
        ArmorTrimLocked = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.2, 0.2),
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(0.95, 0.95)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.LOCK_SOLID,
                ImageColor3 = ColorUtil.WHITE,
                ScaleType = Enum.ScaleType.Fit
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v36 then
        t3[v35 + 1] = v36
    end

    return src.createElement("Frame", t2, t3)
end

return {
    ArmorTrimPreview = src2.new(src)(v2)
}
