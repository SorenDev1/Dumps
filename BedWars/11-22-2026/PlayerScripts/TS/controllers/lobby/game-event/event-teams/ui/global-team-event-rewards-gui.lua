-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, AudioManager, StringUtil = out.Padding, out.AudioManager, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local GlobalTeamsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-util").GlobalTeamsUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GlobalTeamEventRewardBox = RuntimeLib.import(script, script.Parent, "global-team-event-reward-box").GlobalTeamEventRewardBox

local function v1(p1, p2) -- line: 22
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), StringUtil (copy), KnitClient (copy), src (copy), ClientStore (copy), EventCurrencyMeta (copy), EventMeta (copy), GlobalTeamsUtil (copy), default (copy), GameSound (copy), Theme (copy), GlobalTeamEventRewardBox (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(0)
    local v3, v4 = useState({})
    local v5, v6 = useState(0)
    local v7 = EventMeta[p1.EventType]
    local globalTeamEventKey = v7.globalTeamEventKey
    local n1 = 0
    local v8 = GlobalTeamsUtil.getGlobalTeamMissionsForTeam(globalTeamEventKey, p1.GlobalTeamKey)
    local v9

    if DeviceUtil.isHoarceKat() then
        v9 = 2E+07
    else
        v9 = KnitClient.Controllers.GlobalTeamsController:getLocalGlobalTeamScore(globalTeamEventKey, p1.GlobalTeamKey)

        if v9 == nil then
            v9 = 0
        end
    end

    local n2 = 0

    for v10, v11 in v8 do
        local _ = v10 - 1

        if v11.globalTeamScoreRequired > n2 then
            n2 = v11.globalTeamScoreRequired
        end
    end

    local v12 = 1500 / #v8
    local n3 = 0

    for v13, v14 in v8 do
        local _ = v13 - 1

        if v14.globalTeamScoreRequired <= v9 then
            n3 += 1
        end
    end

    local n4 = -1

    for v15, v16 in v8 do
        local _ = v15 - 1

        if v9 < v16.globalTeamScoreRequired == true then
            n4 = v15 - 1
            break
        end
    end

    local v17 = n4 - 1

    if v8[#v8 - 1 + 1].globalTeamScoreRequired <= v9 then
        n4 = #v8 - 1
        v17 = #v8 - 1
    end

    local v18 = v8[n4 + 1].globalTeamScoreRequired - (if v17 > 0 then v8[v17 + 1].globalTeamScoreRequired else 0)
    local v19 = if v18 == 0 then 0 else (v9 - (if v17 > 0 then v8[v17 + 1].globalTeamScoreRequired else 0)) / v18
    local v20 = n3 * v12 + v19 * v12

    useEffect(function() -- line: 88
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v6 (copy), v9 (ref), n2 (ref), ClientStore (copy)
        local v21 = ClientStore:getState().Event.profileData.events[p1.EventType]
        local v22 = if v21 == nil then v21 else v21.claimedGlobalTeamRewards

        if v22 == nil then
            v22 = {}
        end

        v4(v22)
        v2((math.clamp(v9 / n2, 0, 1)))

        if v21 ~= nil then
            v21 = v21.totalGlobalTeamContribution
        end

        if v21 == nil then
            v21 = 0
        end

        v6(v21)
    end, {})

    local function v24(p3) -- line: 110
        -- upvalues: v3 (copy), v4 (copy), globalTeamEventKey (copy), n1 (ref), AudioManager (copy), default (copy), GameSound (copy)
        if table.find(v3, p3) ~= nil or tick() - n1 < 0.5 then
            return nil
        end

        n1 = tick()

        if not default.Client:Get("TryToClaimGlobalTeamReward"):CallServer({
            globalTeamEventKey = globalTeamEventKey,
            rewardId = p3
        }) then
            return nil
        end

        AudioManager:playAudio(GameSound.UI_REWARD)

        local t1 = {}
        local v25 = #t1
        local v26 = #v3

        table.move(v3, 1, v26, v25 + 1, t1)
        t1[v25 + v26 + 1] = p3
        v4(t1)
    end

    local t2 = {
        ScrollingFrameProps = {
            LayoutOrder = 2,
            Selectable = false,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(1, 0, 0, 1620)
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

    local function v27(p4, p5) -- line: 178
        -- upvalues: v12 (copy), ColorUtil (copy), StringUtil (copy), src (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, 1500 - (p5 + 1) * v12),
            Size = UDim2.fromScale(1, 0.015)
        }, {
            GlobalTeamEventRewardScoreRequirement = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextXAlignment = "Right",
                Text = StringUtil.formatNumberWithCommas(p4.globalTeamScoreRequired),
                Size = UDim2.fromScale(1, 1),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        })
    end

    local v28 = table.create(#v8)

    for v29, v30 in v8 do
        v28[v29] = v27(v30, v29 - 1, v8)
    end

    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 100,
        Size = UDim2.new(0.3, 0, 0, 1500)
    }
    local t7 = {}
    local v31 = #t7

    for v32, v33 in v28 do
        t7[v31 + v32] = v33
    end

    t5.GlobalTeamEventRewardScoreRequirementsColumn = src.createElement("Frame", t6, t7)

    local function v34(_, p7) -- line: 213
        -- upvalues: v12 (copy), ColorUtil (copy), src (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, 1500 - (p7 + 1) * v12),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        })
    end

    local v35 = table.create(#v8)

    for v36, v37 in v8 do
        v35[v36] = v34(v37, v36 - 1, v8)
    end

    local t8 = {
        BorderSizePixel = 5,
        BackgroundTransparency = 0,
        LayoutOrder = 200,
        Size = UDim2.new(0, 75, 0, 1500),
        BackgroundColor3 = Theme.backgroundTertiary,
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t9 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        GlobalTeamEventRewardProgressBar = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            Size = UDim2.new(0.9, 0, 0, v20),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = Theme.backgroundSuccess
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
                Image = EventCurrencyMeta[v7.currencies[1]].icon,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.new(0.65, 0, 0, 30)
            })
        })
    }
    local v38 = #t9

    for v39, v40 in v35 do
        t9[v38 + v39] = v40
    end

    t5.GlobalTeamEventRewardProgressBarContainer = src.createElement("Frame", t8, t9)

    local function v41(p8, p9) -- line: 272
        -- upvalues: v3 (copy), v5 (copy), globalTeamEventKey (copy), v9 (ref), v12 (copy), v24 (copy), src (copy), GlobalTeamEventRewardBox (copy)
        local t10 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, 1500 - (p9 + 1) * v12),
            Size = UDim2.new(1, 0, 0, 80)
        }
        local t11 = {}
        local v42 = #t11
        local t12 = {
            RewardData = p8,
            Score = v9
        }
        local globalTeamRewardId = p8.globalTeamRewardId

        t12.Claimed = table.find(v3, globalTeamRewardId) ~= nil
        t12.GlobalTeamEventKey = globalTeamEventKey

        t12.OnClaimClick = function() -- line: 288
            -- upvalues: p8 (copy), v24 (copy)
            return v24(p8.globalTeamRewardId)
        end

        t12.HasEnoughPoints = v9 >= p8.globalTeamScoreRequired
        t12.PersonalScoreContribution = v5
        t11[v42 + 1] = src.createElement(GlobalTeamEventRewardBox, t12)

        return src.createElement("Frame", t10, t11)
    end

    local v43 = table.create(#v8)

    for v44, v45 in v8 do
        v43[v44] = v41(v45, v44 - 1, v8)
    end

    local t13 = {
        BackgroundTransparency = 1,
        LayoutOrder = 300,
        Size = UDim2.new(0.4, 0, 0, 1500),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t14 = {}
    local v46 = #t14

    for v47, v48 in v43 do
        t14[v46 + v47] = v48
    end

    t5.GlobalTeamEventRewardBoxesColumn = src.createElement("Frame", t13, t14)
    t3.GlobalTeamFrameContainer = src.createElement(Empty, t4, t5)

    return src.createFragment({
        GlobalTeamRewardsList = src.createElement(AutoCanvasScrollingFrame, t2, t3)
    })
end

return {
    GlobalTeamEventRewardsGUI = src2.new(src)(v1)
}
