-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, StringUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = Font.fromName("Roboto", Enum.FontWeight.Bold)
local v2 = Color3.fromRGB(150, 150, 150)

local function v3() -- line: 21
    -- upvalues: ClientStore (copy), Thanksgiving2026Constants (copy)
    local v4 = ClientStore:getState().Event.profileData.events[Thanksgiving2026Constants.EVENT_TYPE]

    if v4 ~= nil then
        v4 = v4.totalGlobalTeamContribution
    end

    if v4 == nil then
        v4 = 0
    end

    return v4
end

local function v5(p1) -- line: 38
    -- upvalues: RewardUtils (copy)
    local v6 = RewardUtils.getRewardName(p1)

    if p1.consumable == nil then
        return v6
    end

    return tostring(p1.consumable.amount) .. "x " .. v6
end

local function v7(_, p3) -- line: 52
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), StringUtil (copy), src (copy), ClientStore (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), RewardUtils (copy), Theme (copy), v1 (copy), v2 (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v8 = ClientStore:getState().Event.profileData.events[Thanksgiving2026Constants.EVENT_TYPE]

    if v8 ~= nil then
        v8 = v8.totalGlobalTeamContribution
    end

    if v8 == nil then
        v8 = 0
    end

    local v9, v10 = useState(v8)

    useEffect(function() -- line: 56
        -- upvalues: v10 (copy), ClientStore (copy), Thanksgiving2026Constants (copy)
        local v11 = ClientStore.changed:connect(function(p4, p5) -- line: 57
            -- upvalues: v10 (copy), ClientStore (copy), Thanksgiving2026Constants (copy)
            if p4.Event == p5.Event then
                return nil
            end

            local v12 = ClientStore:getState().Event.profileData.events[Thanksgiving2026Constants.EVENT_TYPE]

            if v12 ~= nil then
                v12 = v12.totalGlobalTeamContribution
            end

            if v12 == nil then
                v12 = 0
            end

            v10(v12)
        end)

        return function() -- line: 63
            -- upvalues: v11 (copy)
            return v11:disconnect()
        end
    end, {})

    local MILESTONES = Thanksgiving2026Constants.MILESTONES
    local v13 = Thanksgiving2026Constants.getMilestoneProgress(v9)
    local name = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].name
    local v14 = if v13.nextMilestone then "You donated " .. StringUtil.formatNumberWithCommas(v9) .. " " .. name .. "  •  Next reward in " .. StringUtil.formatNumberWithCommas(v13.nextMilestone.foodRequired - v9) .. " " .. name else "You donated " .. StringUtil.formatNumberWithCommas(v9) .. " " .. name .. "  •  All milestones complete!"
    local t1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        Header = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 20,
            TextWrapped = true,
            Size = UDim2.new(1, -24, 0, 44),
            Position = UDim2.fromOffset(12, 0),
            Text = v14,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = v1
        })
    }
    local _ = #t2

    local function v15(p6, p7) -- line: 91
        -- upvalues: v13 (copy), name (copy), ColorUtil (copy), StringUtil (copy), src (copy), RewardUtils (copy), Theme (copy), v1 (copy), v2 (copy)
        local v16 = p7 < v13.reachedCount
        local v17 = if v16 then 1 elseif p7 == v13.reachedCount then v13.percent else 0
        local createElement = src.createElement
        local t3 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 170, 1, -16),
            LayoutOrder = p7 + 1
        }
        local t4 = {}
        local createElement2 = src.createElement
        local t5 = {
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(6, 0),
            Size = UDim2.new(1, -12, 1, -60),
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local v18 = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
        local v19 = src.createElement("UIStroke", {
            Thickness = 2,
            Color = if v16 then Theme.backgroundSuccess else ColorUtil.BLACK,
            Transparency = v16 and 0 or 0.6
        })
        local t6 = {}

        t6[1] = v18
        t6[2] = v19
        t6.RewardImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.06),
            Size = UDim2.fromScale(0.8, 0.46),
            Image = RewardUtils.getRewardImageId(p6.reward),
            ImageTransparency = v16 and 0 or 0.35,
            ScaleType = Enum.ScaleType.Fit
        })
        t6.RewardType = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextTransparency = 0.4,
            TextScaled = true,
            Position = UDim2.fromScale(0.05, 0.55),
            Size = UDim2.fromScale(0.9, 0.1),
            Text = tostring((RewardUtils.getRewardType(p6.reward))),
            TextColor3 = ColorUtil.WHITE,
            FontFace = v1
        })

        local createElement6 = src.createElement
        local t10 = {
            BackgroundTransparency = 1,
            TextScaled = true,
            Position = UDim2.fromScale(0.05, 0.66),
            Size = UDim2.fromScale(0.9, 0.16)
        }
        local reward = p6.reward
        local v21 = RewardUtils.getRewardName(reward)

        t10.Text = if reward.consumable ~= nil then tostring(reward.consumable.amount) .. "x " .. v21 else v21
        t10.TextColor3 = ColorUtil.WHITE
        t10.FontFace = v1
        t6.RewardName = createElement6("TextLabel", t10)
        t6.Status = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Position = UDim2.fromScale(0.05, 0.85),
            Size = UDim2.fromScale(0.9, 0.1),
            Text = v16 and "Unlocked!" or "Locked",
            TextColor3 = if v16 then Theme.backgroundSuccess else v2,
            FontFace = v1
        })
        t4.RewardCard = createElement2("Frame", t5, t6)
        t4.ProgressBarSegment = src.createElement("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, -30),
            Size = UDim2.new(1, 0, 0, 18),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            Fill = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(v17, 1),
                BackgroundColor3 = Theme.backgroundSuccess,
                Visible = v17 > 0
            }),
            MilestoneMarker = src.createElement("Frame", {
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                ZIndex = 2,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.new(0, 2, 1, 0),
                BackgroundColor3 = ColorUtil.BLACK
            })
        })
        t4.FoodRequired = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 18,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, -4, 0, 26),
            Text = StringUtil.formatNumberWithCommas(p6.foodRequired) .. " " .. name,
            TextColor3 = ColorUtil.WHITE,
            TextTransparency = v16 and 0 or 0.4,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = v1
        })

        return createElement("Frame", t3, t4)
    end

    local v22 = table.create(#MILESTONES)

    for v23, v24 in MILESTONES do
        v22[v23] = v15(v24, v23 - 1, MILESTONES)
    end

    local t13 = {
        AdditionalSpace = 24,
        ScrollingFrameProps = {
            ScrollBarThickness = 8,
            BorderSizePixel = 0,
            Selectable = false,
            Position = UDim2.fromOffset(12, 44),
            Size = UDim2.new(1, -24, 1, -44),
            ScrollingDirection = Enum.ScrollingDirection.X
        }
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v25 = #t14

    for v26, v27 in v22 do
        t14[v25 + v26] = v27
    end

    t2.CornucopiaMilestonesList = src.createElement(AutoCanvasScrollingFrame, t13, t14)

    return src.createFragment({
        CornucopiaMilestonesPage = src.createElement("Frame", t1, t2)
    })
end

return {
    CornucopiaMilestonesPage = src2.new(src)(v7)
}
