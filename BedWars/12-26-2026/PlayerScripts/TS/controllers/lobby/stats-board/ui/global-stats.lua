-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local StatTrackingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking-util").StatTrackingUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AdvancedStats = RuntimeLib.import(script, script.Parent, "advanced-stats").AdvancedStats
local SectionTitle = RuntimeLib.import(script, script.Parent, "section-title").SectionTitle

local function v2(p1, p2) -- line: 12
    -- upvalues: Empty (copy), v1 (copy), src (copy), TrackType (copy), StatTrackingUtil (copy), Theme (copy), AdvancedStats (copy), SectionTitle (copy)
    local v3, v4 = p2.useState(false)
    local v5 = p1.Queues or p1.store.Leaderboard.queues
    local v6 = p1.GlobalStats or p1.store.Leaderboard.globalStats
    local Honor = p1.Honor

    if Honor == nil then
        local profileData = p1.store.Lobby.profileData

        if profileData ~= nil then
            profileData = profileData.honor
        end

        Honor = profileData
    end

    local v7 = StatTrackingUtil.getAccumulatedQueueStats(v1.entries(v5))

    if v6 ~= nil then
        v6 = v6.wins
    end

    local v8 = if Honor == nil then Honor else Honor.honorPointsReceived

    if v8 == nil then
        v8 = 0
    end

    if Honor ~= nil then
        Honor = Honor.honorPointsGiven
    end

    local function v9(p3, p4, p5) -- line: 50
        -- upvalues: src (copy), Theme (copy)
        return src.createElement("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0.24, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.backgroundSecondary,
            LayoutOrder = p5
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0.075, 0),
                PaddingRight = UDim.new(0.075, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 15,
                TextTransparency = 0.4,
                Text = p3,
                AutomaticSize = Enum.AutomaticSize.XY,
                Position = UDim2.new(0, 10, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextColor3 = Theme.textPrimary
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 19,
                Text = tostring(p4),
                AutomaticSize = Enum.AutomaticSize.XY,
                Position = UDim2.new(0, 10, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    end

    local t1 = {
        Wins = {
            layoutOrder = 1,
            value = v6
        },
        ["Bed Breaks"] = {
            layoutOrder = 2,
            value = v7.bedBreaks
        },
        ["Final Kills"] = {
            layoutOrder = 3,
            value = v7.finalKills
        },
        Honor = {
            layoutOrder = 4,
            value = v8
        }
    }
    local t2 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        }),
        src.createElement(SectionTitle, {
            title = "Global Totals",
            SectionDivider = true,
            Checkbox = {
                Text = "Show Advanced Stats",
                Value = v3,
                SetValue = function(p6) -- SetValue | line: 135
                    -- upvalues: v4 (copy)
                    v4(p6)
                end
            }
        })
    }
    local v11 = #t5
    local t6 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v12 = #t7
    local v13 = v1.entries(t1)

    local function v14(p7) -- line: 157
        -- upvalues: v9 (copy)
        local v15 = p7[1]
        local v16 = p7[2]
        local value = v16.value

        if value == nil then
            value = 0
        end

        return v9(v15, value, v16.layoutOrder)
    end

    local v18 = table.create(#v13)

    for v19, v20 in v13 do
        local _ = v19 - 1
        local v21 = v20[1]
        local v22 = v20[2]
        local value = v22.value

        if value == nil then
            value = 0
        end

        v18[v19] = v9(v21, value, v22.layoutOrder)
    end

    local t8 = {
        LayoutOrder = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v23 = #t9

    for v24, v25 in v18 do
        t9[v23 + v24] = v25
    end

    t7[v12 + 1] = src.createElement(Empty, t8, t9)
    t7[v12 + 2] = src.createElement(AdvancedStats, {
        Global = true,
        FrameProps = {
            LayoutOrder = 2,
            Visible = v3
        },
        QueueStats = v7,
        Exclude = {
            TrackType.FINALKILLS,
            TrackType.BEDBREAKS
        }
    })
    t5[v11 + 1] = src.createElement(Empty, t6, t7)

    return src.createElement(Empty, t2, t5)
end

return {
    GlobalStats = src2.new(src)(v2)
}
