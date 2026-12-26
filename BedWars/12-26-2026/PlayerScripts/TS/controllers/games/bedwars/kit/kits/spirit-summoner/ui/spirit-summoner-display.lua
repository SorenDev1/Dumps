-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GLOW_PANEL_BLUE = BedwarsImageId.GLOW_PANEL_BLUE

local function v1(_, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), TooltipContainer (copy), Maid (copy), src (copy), Players (copy), SummonedSpiritType (copy), BedwarsImageId (copy), GLOW_PANEL_BLUE (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = if DeviceUtil.isSmallScreen() then 1.5 else 1
    local v3 = if DeviceUtil.isHoarceKat() then nil else Players.LocalPlayer
    local v4 = if v3 == nil then v3 else v3:GetAttribute("SpiritSummonerTier")

    if v4 == nil then
        v4 = 1
    end

    local v5, v6 = useState(v4)
    local v7, v8 = useState(0)
    local v9, v10 = useState(0)

    if v3 ~= nil then
        v3 = v3:GetAttribute("SpiritSummonerAffinity")
    end

    if v3 == nil then
        v3 = SummonedSpiritType.ATTACK
    end

    local v11, v12 = useState(v3)
    local v13 = Color3.fromRGB(255, 148, 235)
    local v14 = if v5 == 1 then BedwarsImageId.SPIRIT_SUMMONER_TIER_1_LARGE
        elseif v5 == 2 then BedwarsImageId.SPIRIT_SUMMONER_TIER_2_LARGE
        elseif v5 == 3 then BedwarsImageId.SPIRIT_SUMMONER_TIER_3_LARGE
        else BedwarsImageId.SPIRIT_SUMMONER_TIER_1_LARGE

    useEffect(function() -- line: 62
        -- upvalues: v6 (copy), v8 (copy), v10 (copy), v12 (copy), DeviceUtil (copy), Maid (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v15 = Maid.new()

        v15:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SpiritSummonerTier"):Connect(function() -- line: 67
            -- upvalues: v6 (copy), Players (copy)
            v6(Players.LocalPlayer:GetAttribute("SpiritSummonerTier"))
        end))
        v15:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("ReadySummonedAttackSpirits"):Connect(function() -- line: 70
            -- upvalues: v8 (copy), Players (copy)
            v8(Players.LocalPlayer:GetAttribute("ReadySummonedAttackSpirits"))
        end))
        v15:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("ReadySummonedHealSpirits"):Connect(function() -- line: 73
            -- upvalues: v10 (copy), Players (copy)
            v10(Players.LocalPlayer:GetAttribute("ReadySummonedHealSpirits"))
        end))
        v15:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SpiritSummonerAffinity"):Connect(function() -- line: 76
            -- upvalues: v12 (copy), Players (copy)
            v12(Players.LocalPlayer:GetAttribute("SpiritSummonerAffinity"))
        end))

        return function() -- line: 79
            -- upvalues: v15 (copy)
            v15:DoCleaning()
        end
    end)

    return src.createFragment({
        SpiritSummonerDisplay = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement("Frame", {
                Transparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(v2 * 0.13, v2 * 0.24),
                Position = UDim2.fromScale(0.025, DeviceUtil.isMobileControls() and 0.25 or 0.3)
            }, {
                OuterContainer = src.createElement("ImageLabel", {
                    BorderSizePixel = 0,
                    ImageTransparency = 0.35,
                    BackgroundTransparency = 0,
                    Image = GLOW_PANEL_BLUE,
                    Size = UDim2.fromScale(0.5, 1),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0.01),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }),
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Transparency = 0.5,
                        Color = Color3.fromRGB(0, 247, 255)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 4)
                    }),
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 0.4
                    }),
                    src.createElement("UIGradient", {
                        Rotation = 90,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 196, 250)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(94, 189, 255))
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.3),
                            NumberSequenceKeypoint.new(1, 0.3)
                        })
                    }),
                    CurrentSpiritTierWrapper = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 0.3)
                    }, {
                        CurrentSpiritTier = src.createElement("ImageLabel", {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(0.9, 0.9),
                            Image = v14,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5)
                        }, {
                            src.createElement("UIAspectRatioConstraint", {
                                AspectRatio = 1
                            }),
                            src.createElement(TooltipContainer, {}, {
                                src.createElement(AutoSizedText, {
                                    Text = "Current Spirit Tier",
                                    TextSize = 16,
                                    Font = Enum.Font.SourceSansBold,
                                    Limits = Vector2.new(300, 60)
                                })
                            })
                        })
                    }),
                    AttackSpirits = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(1, 0.3)
                    }, {
                        AttackSpiritContainer = src.createElement("Frame", {
                            Size = UDim2.fromScale(0.8, 0.9),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            BackgroundTransparency = v11 == SummonedSpiritType.ATTACK and 0.5 or 1,
                            BackgroundColor3 = v13
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 2,
                                Color = ColorUtil.WHITE,
                                Transparency = v11 == SummonedSpiritType.ATTACK and 0.5 or 1
                            }),
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0, 6)
                            }),
                            src.createElement("ImageLabel", {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.45, 1),
                                Image = BedwarsImageId.ATTACK_SPIRIT_ICON,
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.fromScale(0.05, 0.5)
                            }, {
                                src.createElement(TooltipContainer, {}, {
                                    src.createElement(AutoSizedText, {
                                        Text = "Ready Attack Spirits",
                                        TextSize = 16,
                                        Font = Enum.Font.SourceSansBold,
                                        Limits = Vector2.new(300, 60)
                                    })
                                }),
                                src.createElement("UIAspectRatioConstraint", {
                                    AspectRatio = 1
                                })
                            }),
                            src.createElement("TextLabel", {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                Size = UDim2.fromScale(0.45, 0.45),
                                Text = tostring(v7),
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                                TextColor3 = ColorUtil.WHITE,
                                AnchorPoint = Vector2.new(1, 0.5),
                                Position = UDim2.fromScale(0.95, 0.5)
                            })
                        })
                    }),
                    HealSpirits = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(1, 0.3)
                    }, {
                        HealSpiritContainer = src.createElement("Frame", {
                            Size = UDim2.fromScale(0.8, 0.9),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            BackgroundTransparency = v11 == SummonedSpiritType.HEAL and 0.5 or 1,
                            BackgroundColor3 = v13
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 2,
                                Color = ColorUtil.WHITE,
                                Transparency = v11 == SummonedSpiritType.HEAL and 0.5 or 1
                            }),
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0, 6)
                            }),
                            src.createElement("ImageLabel", {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.45, 1),
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.fromScale(0.05, 0.5),
                                Image = BedwarsImageId.HEAL_SPIRIT_ICON
                            }, {
                                src.createElement(TooltipContainer, {}, {
                                    src.createElement(AutoSizedText, {
                                        Text = "Ready Heal Spirits",
                                        TextSize = 16,
                                        Font = Enum.Font.SourceSansBold,
                                        Limits = Vector2.new(300, 60)
                                    })
                                }),
                                src.createElement("UIAspectRatioConstraint", {
                                    AspectRatio = 1
                                })
                            }),
                            src.createElement("TextLabel", {
                                BackgroundTransparency = 1,
                                TextScaled = true,
                                Size = UDim2.fromScale(0.45, 0.45),
                                AnchorPoint = Vector2.new(1, 0.5),
                                Position = UDim2.fromScale(0.95, 0.5),
                                Text = tostring(v9),
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                                TextColor3 = ColorUtil.WHITE
                            })
                        })
                    })
                })
            })
        })
    })
end

return {
    SpiritSummonerDisplay = src2.new(src)(v1)
}
