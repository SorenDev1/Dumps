-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, CornerFiller, Empty, StringUtil = out.ColorUtil, out.CornerFiller, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), CornerFiller (copy), Empty (copy), StringUtil (copy), src (copy), getBattlePassMetadata (copy), BattlePassUtils (copy), Theme (copy)
    local _ = p2.useState
    local v2 = getBattlePassMetadata(p1.battlepass)
    local endDate = v2.endDate
    local v3 = endDate - os.time() <= 86400

    local function v4(p3) -- line: 19
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), BattlePassUtils (copy), Theme (copy)
        local Size, AnchorPoint, Position = p3.Size, p3.AnchorPoint, p3.Position

        return src.createFragment({
            ProgressBarWrapper = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                LayoutOrder = 2,
                AnchorPoint = AnchorPoint,
                Position = Position,
                Size = Size or UDim2.new(1, 0, 0.1, 0),
                BackgroundColor3 = ColorUtil.hexColor(5921943)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                ProgressBar = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0,
                    Size = UDim2.new(math.min(BattlePassUtils.getCurrExperienceProgression(p1.store.BattlePass.experience, p1.store.BattlePass.level) / BattlePassUtils.getExperienceForLevel(p1.store.BattlePass.level + 1), 1), 0, 1, 0),
                    BackgroundColor3 = Theme.textPrimary
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                })
            })
        })
    end

    local t5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
    }
    local _ = #t6
    local t7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0.45, -2)
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.175, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.04, 0),
            PaddingRight = UDim.new(0.04, 0)
        }),
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.05, 0)
        }),
        BattlePassIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            ScaleType = "Fit",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = BattlePassUtils.BATTLE_PASS_SEASON_ICON
        })
    }
    local _ = #t8
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.75, 1)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v6 = #t10
    local t11 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0.5, -0.025)
    }
    local name = v2.name

    if name == nil then
        local seasonNumber = v2.seasonNumber

        name = if seasonNumber ~= 0 and seasonNumber == seasonNumber and seasonNumber then "Season " .. tostring(v2.seasonNumber) else ""
    end

    t11.Text = name
    t11.TextXAlignment = Enum.TextXAlignment.Left
    t11.TextColor3 = ColorUtil.WHITE
    t11.TextScaled = true
    t11.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t10[v6 + 1] = src.createElement("TextLabel", t11)
    t10[v6 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        TextScaled = true,
        RichText = true,
        Size = UDim2.new(1, 0, 0.5, -0.025),
        Text = StringUtil.fromNow(endDate, {
            hideIfZero = true,
            long = true,
            seconds = not not v3,
            minutes = not not v3
        }) .. "remaining",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })
    t8.SeasonInfoHeader = src.createElement(Empty, t9, t10)
    t6.CardHeader = src.createElement("Frame", t7, t8)
    t6.CardContentWrapper = src.createElement("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.55, -2),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement(CornerFiller, {
            TopRight = true,
            TopLeft = true,
            ZIndex = 2
        }),
        PersonalSeasonProgressContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
                PaddingLeft = UDim.new(0, 16),
                PaddingRight = UDim.new(0, 16)
            }),
            src.createElement("UIListLayout", {
                SortOrder = "LayoutOrder",
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0.4, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Size = UDim2.new(0.5, 0, 1, 0),
                    Text = "Lv. " .. tostring(p1.store.BattlePass.level),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextColor3 = Color3.new(1, 1, 1),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextTransparency = 0.3,
                    TextScaled = true,
                    Size = UDim2.new(0.5, 0, 1, 0),
                    Text = "Lv. " .. tostring(p1.store.BattlePass.level + 1),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextColor3 = Color3.new(1, 1, 1),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            }),
            src.createElement(v4, {
                Size = UDim2.new(1, 0, 0.2, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextTransparency = 0.3,
                TextScaled = true,
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 0.3, 0),
                Text = tostring((math.floor((BattlePassUtils.getCurrExperienceProgression(p1.store.BattlePass.experience, p1.store.BattlePass.level))))) .. " / " .. tostring(BattlePassUtils.getExperienceForLevel(p1.store.BattlePass.level + 1)),
                TextXAlignment = Enum.TextXAlignment.Right,
                TextYAlignment = Enum.TextYAlignment.Bottom,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            })
        })
    })

    return src.createFragment({
        BattlePassInfoCard = src.createElement("Frame", t5, t6)
    })
end

return {
    BattlePassInfoCard = src2.new(src)(v1)
}
