-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getGameMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-meta").getGameMeta
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AdvancedStats = RuntimeLib.import(script, script.Parent, "advanced-stats").AdvancedStats
local SectionTitle = RuntimeLib.import(script, script.Parent, "section-title").SectionTitle

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), getGameMeta (copy), getQueueMeta (copy), TrackType (copy), Theme (copy), AdvancedStats (copy), SectionTitle (copy)
    local v2, v3 = p2.useState(false)
    local v4 = p1.Queues or p1.store.Leaderboard.queues
    local v5 = getQueueMeta(p1.QueueType)
    local title = v5.title
    local v6 = v4[p1.QueueType]
    local v7 = if v6 == nil then v6 else v6.wins
    local v8 = if v6 == nil then v6 else v6.bedBreaks
    local v9 = if v6 == nil then v6 else v6.finalKills
    local v10 = if v6 == nil then v6 else v6.highestWinStreak
    local v11 = if v6 == nil then v6 else v6.currentWinStreak
    local v12 = getGameMeta(v5.game)
    local t1 = {}
    local v13 = #t1
    local v14 = v5.excludedStats or {}
    local v15 = #v14

    table.move(v14, 1, v15, v13 + 1, t1)

    local v16 = v13 + v15
    local v17 = v12.excludedStats or {}

    table.move(v17, 1, #v17, v16 + 1, t1)

    local BEDBREAKS = TrackType.BEDBREAKS
    local v18 = table.find(t1, BEDBREAKS) ~= nil
    local disabledFeatures = v5.disabledFeatures

    if disabledFeatures ~= nil then
        disabledFeatures = disabledFeatures.disableTitan
    end

    if disabledFeatures then
        table.insert(t1, TrackType.TITANKILLS)
    end

    local disabledFeatures2 = v5.disabledFeatures

    if disabledFeatures2 ~= nil then
        disabledFeatures2 = disabledFeatures2.disableDiamondGuardians
    end

    if disabledFeatures2 then
        table.insert(t1, TrackType.DIAMONDGUARDIANKILLS)
    end

    local disabledFeatures3 = v5.disabledFeatures

    if disabledFeatures3 ~= nil then
        disabledFeatures3 = disabledFeatures3.disableEnchantTable
    end

    if disabledFeatures3 then
        table.insert(t1, TrackType.ENCHANTS)
    end

    local function v19(p3, p4, p5, p6) -- line: 85
        -- upvalues: src (copy), Theme (copy)
        return src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 16,
            RichText = true,
            Text = p3 .. "  <b>" .. p4 .. ":</b> <font color=\"" .. Theme.textPrimaryRichText .. "\">" .. tostring(p5) .. "</font>",
            AutomaticSize = Enum.AutomaticSize.XY,
            Font = Enum.Font.Roboto,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            LayoutOrder = p6
        })
    end

    local function v20(p7) -- line: 98
        -- upvalues: ColorUtil (copy), src (copy)
        local statElements, xSize, layoutOrder, minSize = p7.statElements, p7.xSize, p7.layoutOrder, p7.minSize

        local function v21(p8) -- line: 103
            return p8
        end

        local v22 = table.create(#statElements)

        for v23, v24 in statElements do
            local _ = v23 - 1

            v22[v23] = v24
        end

        local t2 = {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.new(xSize, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundColor3 = ColorUtil.hexColor(7567033),
            LayoutOrder = layoutOrder
        }
        local t3 = {
            src.createElement("UISizeConstraint", {
                MinSize = minSize
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
                PaddingLeft = UDim.new(0, 16),
                PaddingRight = UDim.new(0, 16)
            })
        }
        local v25 = #t3

        for v26, v27 in v22 do
            t3[v25 + v26] = v27
        end

        return src.createElement("Frame", t2, t3)
    end

    local t4 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = p1.LayoutOrder
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(SectionTitle, {
            title = title,
            Checkbox = {
                Text = "Show Advanced Stats",
                Value = v2,
                SetValue = function(p9) -- SetValue | line: 165
                    -- upvalues: v3 (copy)
                    v3(p9)
                end
            }
        })
    }
    local v29 = #t7
    local t8 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v30 = #t9
    local v31 = not v18 and src.createElement(v20, {
        xSize = 1,
        layoutOrder = 0,
        statElements = { v19("🏆", "Wins", v7, 1) }
    })

    if v31 then
        t9[v30 + 1] = v31
    end

    local v32 = #t9

    t9[v32 + 1] = src.createElement(Empty, {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(v20, {
            xSize = 0.491,
            layoutOrder = 1,
            statElements = if v18 then {
                v19("🏆", "Wins", v7, 1),
                v19("🎖️", "Final Kills", v9, 2)
            } else {
                v19("🛏️", "Bed Breaks", v8, 1),
                v19("🎖️", "Final Kills", v9, 2)
            }
        }),
        src.createElement(v20, {
            xSize = 0.491,
            layoutOrder = 1,
            statElements = {
                v19("🔥", "Highest", v10, 1),
                v19("🔥", "Current", v11, 2)
            }
        })
    })

    if v6 then
        local t12 = {
            FrameProps = {
                LayoutOrder = 2,
                Visible = v2
            },
            QueueStats = v6,
            GameType = v5.game
        }
        local t13 = {}
        local v35 = #t13
        local v36 = #t1

        table.move(t1, 1, v36, v35 + 1, t13)

        local v37 = v35 + v36

        t13[v37 + 1] = TrackType.BEDBREAKS
        t13[v37 + 2] = TrackType.FINALKILLS
        t12.Exclude = t13
        v6 = src.createElement(AdvancedStats, t12)
    end

    if v6 then
        t9[v32 + 2] = v6
    end

    t7[v29 + 1] = src.createElement(Empty, t8, t9)

    return src.createElement(Empty, t4, t7)
end

return {
    QueueStatsDisplay = src2.new(src)(v1)
}
