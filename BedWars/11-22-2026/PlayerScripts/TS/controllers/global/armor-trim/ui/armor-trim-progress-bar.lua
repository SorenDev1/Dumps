-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank")
local ArmorTrimEffectRank, ArmorTrimEffectRankMeta = v2.ArmorTrimEffectRank, v2.ArmorTrimEffectRankMeta
local ArmorTrimProgressUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "progress", "armor-trim-progress-util").ArmorTrimProgressUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v3(p1, p2) -- line: 18
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), v1 (copy), src (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimEffectRankMeta (copy), ArmorTrimProgressUtil (copy), BedwarsImageId (copy), Theme (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {}
    local v6 = math.min(ArmorTrimProgressUtil.getTier(p1.xp), #v1.values(ArmorTrimEffectRank) - 1)
    local v9 = math.min(ArmorTrimProgressUtil.getTierProgress(p1.xp), #v1.values(ArmorTrimEffectRank) - 1)
    local v10 = v9 - v6
    local v11 = v1.values(ArmorTrimEffectRank)

    local function v12(p3, p4) -- line: 26
        return p3 < p4
    end

    table.sort(v11, v12)

    local v13 = #v11 + 1
    local v15 = math.min(ArmorTrimProgressUtil.getXpAtTier(v6 + 1), ArmorTrimProgressUtil.getXpAtTier(ArmorTrimProgressUtil.getMaxTier()))

    local function v16(p5) -- line: 33
        if p5 > 1000 then
            return tostring(math.round(p5) / 1000) .. "k"
        end

        return (tostring((math.round(p5))))
    end

    local n1 = 0
    local v19 = false

    while true do
        if v19 then
            n1 += 1
        else
            v19 = true
        end

        if not (n1 < v13) then
            break
        end

        local v20 = n1 == v13 - 1
        local t2 = {
            Size = UDim2.fromScale(1 / v13, 1),
            LayoutOrder = n1
        }
        local t3 = {}
        local v21 = #t3
        local v22 = n1 == ArmorTrimProgressUtil.NEXT_ARMOR_TRIM_TIER_UNLOCK and src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.1, 1),
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = ColorUtil.brighten(Theme.backgroundSecondary, 0.3)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.15, 1),
                    NumberSequenceKeypoint.new(0.45, 0),
                    NumberSequenceKeypoint.new(0.5, 0),
                    NumberSequenceKeypoint.new(0.55, 0),
                    NumberSequenceKeypoint.new(0.85, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })

        if v22 then
            t3[v21 + 1] = v22
        end

        local v23 = #t3
        local v24 = false

        if n1 == v6 + 1 then
            local createElement = src.createElement
            local t4 = {
                BackgroundTransparency = 1,
                TextScaled = true
            }

            t4.Position = UDim2.fromScale(n1 == #v11 and 0 or 1, 0.33)
            t4.Size = UDim2.fromScale(1, 0.1)
            t4.AnchorPoint = Vector2.new(0.5, 1)

            local xp = p1.xp

            t4.Text = (if xp > 1000 then tostring(math.round(xp) / 1000) .. "k" else tostring((math.round(xp)))) .. "/" .. (if v15 > 1000 then tostring(math.round(v15) / 1000) .. "k" else tostring((math.round(v15)))) .. " XP"
            t4.TextColor3 = ColorUtil.WHITE
            t4.Font = Enum.Font.SourceSansBold
            t4.TextXAlignment = Enum.TextXAlignment.Center
            t4.TextYAlignment = Enum.TextYAlignment.Bottom
            v24 = createElement("TextLabel", t4, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 26,
                    MinTextSize = 8
                })
            })
        end

        if v24 then
            t3[v23 + 1] = v24
        end

        local v31 = #t3
        local t5 = {
            Size = UDim2.new(1, 0, 0, 12),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local t6 = {}
        local v32 = #t6
        local createElement, t7, createElement2, t8, v33, v34, v35

        if n1 == 0 then
            createElement = src.createElement
            t7 = {
                BorderSizePixel = 0,
                ZIndex = 2
            }
            t7.Size = UDim2.fromScale(1, 1)
            t7.BackgroundColor3 = Theme.Gray
            createElement2 = src.createElement
            t8 = {}
            v33 = if v20 then 180 else 0
            v35 = false
        elseif v20 then
            createElement = src.createElement
            t7 = {
                BorderSizePixel = 0,
                ZIndex = 2
            }
            t7.Size = UDim2.fromScale(1, 1)
            t7.BackgroundColor3 = Theme.Gray
            createElement2 = src.createElement
            t8 = {}
            v33 = 180
            v35 = false
        else
            v34 = v20
            v35 = true
        end

        if not v35 then
            t8.Rotation = v33
            t8.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
            v34 = createElement("Frame", t7, { createElement2("UIGradient", t8) })
        end

        if v34 then
            t6[v32 + 1] = v34
        end

        t6[#t6 + 1] = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.Gray
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(math.min(if v6 + 1 <= n1 and n1 <= v9 + 1 then v10
                    elseif n1 <= v9 + 1 then 1
                    elseif n1 ~= #v11 or not (n1 <= v9 + 1) then 0
                    else 1, 1), 1),
                BackgroundColor3 = Theme.backgroundSuccess
            })
        })
        t3[v31 + 1] = src.createElement(Empty, t5, t6)

        local v38 = not v20

        v38 = v38 and src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = if v6 <= n1 and n1 <= v9 or n1 <= v9 or n1 == #v11 - 1 and n1 <= v9 or n1 == 0 then Theme.backgroundSuccess else Theme.Gray
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })

        if v38 then
            t3[v31 + 2] = v38
        end

        local v39 = #t3
        local v40 = n1 < v13 - 1

        if v40 then
            local t12 = {
                Size = UDim2.fromScale(1, 1)
            }
            local t13 = {}
            local v41 = #t13
            local t14 = {
                Size = UDim2.fromScale(0.4, 0.4),
                Position = UDim2.fromScale(1, 0.825),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }
            local t15 = {}
            local v42 = #t15
            local v43 = p1.ArmorTrimType ~= nil

            if v43 then
                local effects = ArmorTrimMeta[p1.ArmorTrimType].effects

                if effects ~= nil then
                    effects = effects.tierOverrides
                end

                local v44 = if effects == nil then { -1 } else effects

                v43 = table.find(v44, n1) ~= nil and src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("ImageLabel", {
                        ZIndex = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.3, 0.3),
                        Position = UDim2.fromScale(1.1, 0.9),
                        AnchorPoint = Vector2.new(1, 1),
                        Image = BedwarsImageId.STAR_SOLID
                    }),
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            Text = "Special Effect",
                            TextSize = 26,
                            Font = Enum.Font.SourceSansBold,
                            Limits = Vector2.new(300, 60)
                        })
                    })
                })
            end

            local t16 = {
                BackgroundTransparency = 1,
                TextScaled = true,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Text = ArmorTrimEffectRankMeta[v11[n1 + 1]].text,
                TextColor3 = ColorUtil.brighten(ArmorTrimEffectRankMeta[v11[n1 + 1]].color, 0.65),
                Font = Enum.Font.SourceSansBold,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Bottom
            }
            local t17 = {}
            local v45 = #t17

            if v43 then
                t17[v45 + 1] = v43
            end

            t15[v42 + 1] = src.createElement("TextLabel", t16, t17)
            t13[v41 + 1] = src.createElement(Empty, t14, t15)

            local v46 = n1 == ArmorTrimProgressUtil.NEXT_ARMOR_TRIM_TIER_UNLOCK and not ArmorTrimProgressUtil.isNextArmorTrimUnlockable(p1.xp) and src.createElement(Empty, {
                Size = UDim2.fromScale(0.4, 0.4),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("ImageLabel", {
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.6, 0.6),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = BedwarsImageId.LOCK_SOLID
                }),
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        Text = "Next Trim Unlock",
                        TextSize = 26,
                        Font = Enum.Font.SourceSansBold,
                        Limits = Vector2.new(300, 60)
                    })
                })
            })

            if v46 then
                t13[v41 + 2] = v46
            end

            v40 = src.createElement(Empty, t12, t13)
        end

        if v40 then
            t3[v39 + 1] = v40
        end

        table.insert(t1, (src.createElement(Empty, t2, t3)))
    end

    local t18 = {}

    for v48, v49 in p1 do
        t18[v48] = v49
    end

    t18.xp = nil
    t18.unlocked = nil
    t18.ArmorTrimType = nil
    t18.SelectedKit = nil

    local t19 = {}

    for v50, v51 in t18 do
        t19[v50] = v51
    end

    t19.BackgroundTransparency = 1
    t19.BorderSizePixel = 0

    local t20 = {}
    local v52 = #t20
    local t21 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t22 = {}
    local v53 = #t22
    local v54 = not p1.unlocked and src.createElement("Frame", {
        ZIndex = 100,
        Transparency = 0.4,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.1, 0),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.9, 0),
                NumberSequenceKeypoint.new(1, 1)
            })
        }),
        src.createElement("TextLabel", {
            Text = "Equip a trim to view",
            Transparency = 0.1,
            BackgroundTransparency = 1,
            TextScaled = true,
            ZIndex = 100,
            Size = UDim2.fromScale(1, 0.4),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v54 then
        t22[v53 + 1] = v54
    end

    local v55 = #t22
    local t23 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t24 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v56 = #t24

    for v57, v58 in t1 do
        t24[v56 + v57] = v58
    end

    t22[v55 + 1] = src.createElement(Empty, t23, t24)
    t20[v52 + 1] = src.createElement(Empty, t21, t22)

    return src.createFragment({
        ArmorTrimProgress = src.createElement("Frame", t19, t20)
    })
end

return {
    ArmorTrimProgressBar = src2.new(src)(v3)
}
