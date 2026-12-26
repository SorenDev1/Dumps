-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, Empty, Padding = out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty, out.Padding
local StringUtil = out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local Thanksgiving2026CornucopiaStages = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-cornucopia-stages").Thanksgiving2026CornucopiaStages
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CornucopiaCommunityRewardBox = RuntimeLib.import(script, script.Parent, "cornucopia-community-reward-box").CornucopiaCommunityRewardBox

local function v1() -- line: 21
    -- upvalues: ClientStore (copy), Thanksgiving2026Constants (copy)
    local Event = ClientStore:getState().Event
    local v2 = Event.globalTeamEventDataMap[Thanksgiving2026Constants.GLOBAL_TEAM_EVENT_KEY]

    if v2 ~= nil then
        v2 = v2.globalTeams[Thanksgiving2026Constants.GLOBAL_TEAM_KEY]
    end

    local v3 = Event.profileData.events[Thanksgiving2026Constants.EVENT_TYPE]

    if v2 ~= nil then
        v2 = v2.score
    end

    if v2 == nil then
        v2 = 0
    end

    local t1 = {
        communityTotal = v2
    }

    if v3 ~= nil then
        v3 = v3.totalGlobalTeamContribution
    end

    t1.totalDonated = if v3 == nil then 0 else v3

    return t1
end

local function v4(_, p2) -- line: 66
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), src (copy), ClientStore (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), Thanksgiving2026CornucopiaStages (copy), Theme (copy), CornucopiaCommunityRewardBox (copy), v1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState((v1()))

    useEffect(function() -- line: 70
        -- upvalues: v6 (copy), ClientStore (copy), v1 (copy)
        local v7 = ClientStore.changed:connect(function(p3, p4) -- line: 71
            -- upvalues: v6 (copy), v1 (copy)
            if p3.Event == p4.Event then
                return nil
            end

            v6((v1()))
        end)

        return function() -- line: 77
            -- upvalues: v7 (copy)
            return v7:disconnect()
        end
    end, {})

    local v8 = Thanksgiving2026CornucopiaStages.getCommunityRewards()
    local communityTotal = v5.communityTotal
    local v10 = math.max(#v8, 1) * 130
    local n1 = 0

    for v11, v12 in v8 do
        local _ = v11 - 1

        if v12.globalTeamScoreRequired <= communityTotal then
            n1 += 1
        end
    end

    local v13 = v8[n1 + 1]
    local v14 = 0

    if v13 then
        local v15 = if n1 > 0 then v8[n1 - 1 + 1].globalTeamScoreRequired else 0
        local v16 = v13.globalTeamScoreRequired - v15

        v14 = if v16 <= 0 then 0 else math.clamp((communityTotal - v15) / v16, 0, 1)
    end

    local v18 = (n1 + v14) * 130
    local t2 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Selectable = false,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(1, 0, 0, v10 + 120)
        }
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 60
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 10)
        })
    }
    local _ = #t5

    local function v19(p5, p6) -- line: 132
        -- upvalues: v10 (copy), ColorUtil (copy), StringUtil (copy), src (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, v10 - (p6 + 1) * 130),
            Size = UDim2.new(1, 0, 0, 22)
        }, {
            ScoreRequirement = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextXAlignment = "Right",
                Text = StringUtil.formatNumberWithCommas(p5.globalTeamScoreRequired),
                Size = UDim2.fromScale(1, 1),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        })
    end

    local v21 = table.create(#v8)

    for v22, v23 in v8 do
        v21[v22] = v19(v23, v22 - 1, v8)
    end

    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 100,
        Size = UDim2.new(0.3, 0, 0, v10)
    }
    local t7 = {}
    local v24 = #t7

    for v25, v26 in v21 do
        t7[v24 + v25] = v26
    end

    t5.CornucopiaCommunityScoreRequirementsColumn = src.createElement("Frame", t6, t7)

    local function v27(_, p8) -- line: 167
        -- upvalues: v10 (copy), ColorUtil (copy), src (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, v10 - (p8 + 1) * 130),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        })
    end

    local v29 = table.create(#v8)

    for v30, v31 in v8 do
        v29[v30] = v27(v31, v30 - 1, v8)
    end

    local t8 = {
        BorderSizePixel = 5,
        BackgroundTransparency = 0,
        LayoutOrder = 200,
        Size = UDim2.new(0, 75, 0, v10),
        BackgroundColor3 = Theme.backgroundTertiary,
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t9 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        CornucopiaCommunityProgressBar = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            Size = UDim2.new(0.9, 0, 0, v18),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            Visible = v18 > 0
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.75,
                ZIndex = 3,
                Size = UDim2.fromScale(0.8, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].icon,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.new(0.65, 0, 0, 30)
            })
        })
    }
    local v32 = #t9

    for v33, v34 in v29 do
        t9[v32 + v33] = v34
    end

    t5.CornucopiaCommunityProgressBarContainer = src.createElement("Frame", t8, t9)

    local function v35(p9, p10) -- line: 227
        -- upvalues: v5 (copy), v10 (copy), src (copy), CornucopiaCommunityRewardBox (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, v10 - (p10 + 1) * 130),
            Size = UDim2.new(1, 0, 0, 80)
        }, {
            src.createElement(CornucopiaCommunityRewardBox, {
                RewardData = p9,
                PersonalScoreContribution = v5.totalDonated
            })
        })
    end

    local v37 = table.create(#v8)

    for v38, v39 in v8 do
        v37[v38] = v35(v39, v38 - 1, v8)
    end

    local t10 = {
        BackgroundTransparency = 1,
        LayoutOrder = 300,
        Size = UDim2.new(0.4, 0, 0, v10),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t11 = {}
    local v40 = #t11

    for v41, v42 in v37 do
        t11[v40 + v41] = v42
    end

    t5.CornucopiaCommunityRewardBoxesColumn = src.createElement("Frame", t10, t11)
    t3.CornucopiaCommunityFrameContainer = src.createElement(Empty, t4, t5)

    return src.createFragment({
        CornucopiaCommunityRewardsList = src.createElement(AutoCanvasScrollingFrame, t2, t3)
    })
end

return {
    CornucopiaCommunityPage = src2.new(src)(v4)
}
