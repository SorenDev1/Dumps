-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, DeviceUtil, Empty, TooltipContainer = out.AutoSizedText, out.DeviceUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-knight-balance")
local getVoidKnightDefinitionForTier, VoidKnightBalance = v1.getVoidKnightDefinitionForTier, v1.VoidKnightBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v2(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), DeviceUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy), BedwarsImageId (copy)
    local _, _ = p2.useState, p2.useEffect
    local v3 = src.createRef()

    local function v4(p3) -- line: 19
        -- upvalues: p1 (copy), AutoSizedText (copy), TooltipContainer (copy), src (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy)
        local v5 = p3 <= p1.tier
        local v6 = getVoidKnightDefinitionForTier(p3)
        local v7 = if p3 == VoidKnightBalance.ProgressTiers.BASE or p3 == VoidKnightBalance.ProgressTiers.ENHANCED then ""
            elseif p3 == VoidKnightBalance.ProgressTiers.EMPOWERED then ": Unlocks Void Decay Passive"
            elseif p3 == VoidKnightBalance.ProgressTiers.CORRUPTED then ": Unlocks Void Shield Passive"
            elseif p3 == VoidKnightBalance.ProgressTiers.CHOSEN then ": Unlocks Void Ascension Ability"
            else ""

        return src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScaleType = "Fit",
            LayoutOrder = 5 - p3,
            Image = v6.icon,
            Size = if p3 == VoidKnightBalance.ProgressTiers.CHOSEN then UDim2.fromScale(1, 1) else UDim2.fromScale(0.9, 0.25),
            ImageColor3 = if v5 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(41, 41, 41),
            ImageTransparency = v5 and 0 or 0.5
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    TextSize = 16,
                    Text = v6.name .. v7,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    end

    local function v8(p4) -- line: 64
        -- upvalues: p1 (copy), src (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy)
        local v9 = p1.tier == VoidKnightBalance.ProgressTiers.CHOSEN
        local progressionRequirements = getVoidKnightDefinitionForTier(p4).progressionRequirements

        if progressionRequirements ~= nil then
            progressionRequirements = progressionRequirements.resourceCount
        end

        if progressionRequirements == nil then
            progressionRequirements = 1
        end

        local v10 = p1.tier < p4
        local v11 = p4 < p1.tier or v9
        local createFragment = src.createFragment
        local t2 = {}
        local v12 = "OuterProgressBar_" .. tostring(p4)
        local createElement = src.createElement
        local t3 = {
            Transparency = 0.2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.3, 0.21875),
            Position = UDim2.fromScale(0.5, 0.52),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(33, 33, 33)
        }
        local t4 = {
            (src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }))
        }
        local v13 = "InnerProgressBar_" .. tostring(p4)
        local createElement2 = src.createElement
        local t5 = {
            Transparency = 0.1,
            BorderSizePixel = 0
        }
        local fromScale = UDim2.fromScale
        local v14 = if v10 then 0 elseif v11 then 1 else math.clamp(p1.progress / progressionRequirements, 0, 1)

        t5.Size = fromScale(0.5, v14 * 0.97)
        t5.Position = UDim2.fromScale(0.25, 0.985)
        t5.AnchorPoint = Vector2.new(0, 1)
        t5.BackgroundColor3 = if v9 then Color3.fromRGB(237, 171, 74) else Color3.fromRGB(220, 163, 255)
        t4[v13] = createElement2("Frame", t5, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        })
        t2[v12] = createElement("Frame", t3, t4)

        return createFragment(t2)
    end

    local function v16(p5) -- line: 104
        -- upvalues: p1 (copy), src (copy), getVoidKnightDefinitionForTier (copy), VoidKnightBalance (copy)
        local v17 = p1.tier == VoidKnightBalance.ProgressTiers.CHOSEN
        local progressionRequirements = getVoidKnightDefinitionForTier(p5).progressionRequirements

        if progressionRequirements ~= nil then
            progressionRequirements = progressionRequirements.killsAssists
        end

        if progressionRequirements == nil then
            progressionRequirements = 1
        end

        local v18 = p1.tier < p5
        local v19 = p5 < p1.tier or v17
        local createFragment = src.createFragment
        local t6 = {}
        local v20 = "OuterProgressBar_" .. tostring(p5)
        local createElement = src.createElement
        local t7 = {
            Transparency = 0.2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.3, 0.21875),
            Position = UDim2.fromScale(0.5, 0.52),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(33, 33, 33)
        }
        local t8 = {
            (src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }))
        }
        local v21 = "InnerProgressBar_" .. tostring(p5)
        local createElement2 = src.createElement
        local t9 = {
            Transparency = 0.1,
            BorderSizePixel = 0
        }
        local fromScale = UDim2.fromScale
        local v22 = if v18 then 0 elseif v19 then 1 else math.clamp(p1.kills / progressionRequirements, 0, 1)

        t9.Size = fromScale(0.5, v22 * 0.97)
        t9.Position = UDim2.fromScale(0.25, 0.985)
        t9.AnchorPoint = Vector2.new(0, 1)
        t9.BackgroundColor3 = if v17 then Color3.fromRGB(237, 171, 74) else Color3.fromRGB(220, 100, 100)
        t8[v21] = createElement2("Frame", t9, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        })
        t6[v20] = createElement("Frame", t7, t8)

        return createFragment(t6)
    end

    return src.createFragment({
        VoidKnightSidebar = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement("Frame", {
                Transparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.2, 0.34),
                Position = UDim2.fromScale(0.025, DeviceUtil.isMobileControls() and 0.25 or 0.3)
            }, {
                OuterContainer = src.createElement("ImageLabel", {
                    ImageTransparency = 0.3,
                    BorderSizePixel = 3,
                    BackgroundTransparency = 1,
                    ScaleType = "Crop",
                    Image = BedwarsImageId.VOID_BG,
                    ImageColor3 = Color3.fromRGB(90, 27, 160),
                    Size = UDim2.fromScale(0.5, 1)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 8)
                    }),
                    src.createElement("UIStroke", {
                        Thickness = 2,
                        Transparency = 0.1,
                        Color = Color3.fromRGB(63, 29, 101)
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0.02),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }),
                    src.createElement(Empty, {
                        Size = UDim2.fromScale(1, 0.15)
                    }, { v4(VoidKnightBalance.ProgressTiers.CHOSEN) }),
                    src.createElement(Empty, {
                        Size = UDim2.fromScale(1, 0.8)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0.02),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        }),
                        ContainerLeft = src.createElement("Frame", {
                            LayoutOrder = 1,
                            [src.Ref] = v3,
                            Size = UDim2.fromScale(0.5, 0.95),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ClipsDescendants = false
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0, 8)
                            }),
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                Padding = UDim.new(0.02),
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            v4(VoidKnightBalance.ProgressTiers.CORRUPTED),
                            v4(VoidKnightBalance.ProgressTiers.EMPOWERED),
                            v4(VoidKnightBalance.ProgressTiers.ENHANCED),
                            v4(VoidKnightBalance.ProgressTiers.BASE)
                        }),
                        ContainerMiddle = src.createElement("Frame", {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ClipsDescendants = false,
                            Size = UDim2.fromScale(0.25, 0.99)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0.03),
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            v8(VoidKnightBalance.ProgressTiers.CORRUPTED),
                            v8(VoidKnightBalance.ProgressTiers.EMPOWERED),
                            v8(VoidKnightBalance.ProgressTiers.ENHANCED),
                            v8(VoidKnightBalance.ProgressTiers.BASE)
                        }),
                        ContainerRight = src.createElement("Frame", {
                            LayoutOrder = 3,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ClipsDescendants = false,
                            Size = UDim2.fromScale(0.25, 0.99)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                Padding = UDim.new(0.03),
                                SortOrder = Enum.SortOrder.LayoutOrder
                            }),
                            v16(VoidKnightBalance.ProgressTiers.CORRUPTED),
                            v16(VoidKnightBalance.ProgressTiers.EMPOWERED),
                            v16(VoidKnightBalance.ProgressTiers.ENHANCED),
                            v16(VoidKnightBalance.ProgressTiers.BASE)
                        })
                    })
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 0.75
                })
            })
        })
    })
end

return {
    VoidKnightSidebar = src2.new(src)(v2)
}
