-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, StringUtil = out.DeviceUtil, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: DeviceUtil (copy), StringUtil (copy), KnitClient (copy), src (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(if DeviceUtil.isHoarceKat() then "I have keys but no locks, I have space but no room.\n You can enter, but not go outside—what am I" else "")
    local v4, v5

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), v4 (ref), v5 (ref), DeviceUtil (copy), KnitClient (copy)
        local v6 = v4()

        if not v6 then
            local v7 = v5()

            if v7 ~= nil then
                v7 = v7.riddleReward

                if v7 ~= nil then
                    v7 = v7.riddle
                end
            end

            v6 = v7
        end

        if v6 ~= nil and not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.RiddleController:getRiddle(v6):andThen(function(p3) -- line: 31
                -- upvalues: v3 (copy)
                if p3 then
                    v3(table.concat(p3, "\n"))
                end
            end)
        end
    end, { p1.CurrentTimedGoalData })

    local v8

    v4 = function() -- line: 40
        -- upvalues: v8 (ref)
        local v9 = v8()

        if v9 ~= nil then
            v9 = v9.riddleReward

            if v9 ~= nil then
                v9 = v9.riddle
            end
        end

        return v9
    end

    v8 = function() -- line: 50
        -- upvalues: p1 (copy)
        local CurrentTimedGoalData = p1.CurrentTimedGoalData

        if CurrentTimedGoalData ~= nil then
            CurrentTimedGoalData = CurrentTimedGoalData.score
        end

        if CurrentTimedGoalData == nil then
            CurrentTimedGoalData = 0
        end

        local CurrentTimedGoalData2 = p1.CurrentTimedGoalData

        if CurrentTimedGoalData2 ~= nil then
            local rewards = CurrentTimedGoalData2.timedGoal.rewards
            local t1 = {}
            local n1 = 0

            for v10, v11 in rewards do
                local _ = v10 - 1

                if (v11.riddleReward ~= nil and CurrentTimedGoalData < v11.globalTeamScoreRequired) == true then
                    n1 += 1
                    t1[n1] = v11
                end
            end

            local function v12(p4, p5) -- line: 76
                return p4.globalTeamScoreRequired < p5.globalTeamScoreRequired
            end

            table.sort(t1, v12)
            CurrentTimedGoalData2 = t1[1]
        end

        return CurrentTimedGoalData2
    end

    v5 = function() -- line: 84
        -- upvalues: p1 (copy)
        local CurrentTimedGoalData = p1.CurrentTimedGoalData

        if CurrentTimedGoalData ~= nil then
            local rewards = CurrentTimedGoalData.timedGoal.rewards

            local function v13(p6) -- line: 88
                return p6.riddleReward ~= nil
            end

            local t2 = {}
            local n2 = 0

            for v14, v15 in rewards do
                local _ = v14 - 1

                if v15.riddleReward ~= nil == true then
                    n2 += 1
                    t2[n2] = v15
                end
            end

            local function v16(p7, p8) -- line: 101
                return p7.globalTeamScoreRequired > p8.globalTeamScoreRequired
            end

            table.sort(t2, v16)
            CurrentTimedGoalData = t2[1]
        end

        return CurrentTimedGoalData
    end

    local t3 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(0.025, 0.05),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v17, v18 in FrameProps do
            t3[v17] = v18
        end
    end

    local t4 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.075, 0),
            PaddingBottom = UDim.new(0.075, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.025, 0)
        }),
        Title = src.createElement("TextLabel", {
            Text = "Riddle",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.2),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v19 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 0.125)
    }
    local v20 = v8()

    if v20 ~= nil then
        v20 = v20.globalTeamScoreRequired
    end

    if v20 == nil then
        v20 = 0
    end

    t5.Text = "Next reveal at <b>" .. StringUtil.formatNumberWithCommas(v20) .. "</b>"
    t5.TextColor3 = Color3.fromRGB(255, 255, 255)
    t5.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    t5.TextXAlignment = Enum.TextXAlignment.Left
    t5.TextYAlignment = Enum.TextYAlignment.Center
    t5.RichText = true
    t5.TextScaled = true
    t5.TextTransparency = 0.3
    t5.BackgroundTransparency = 1
    t5.LayoutOrder = 2
    t4.NextReveal = src.createElement("TextLabel", t5)

    local v21 = p1.CurrentTimedGoalData and src.createFragment({
        TimedGoalTrackScore = src.createElement("TextLabel", {
            LineHeight = 1.5,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            Size = UDim2.fromScale(1, 0.6),
            Text = v2,
            TextColor3 = Color3.fromRGB(255, 235, 77),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v21 then
        t4[v19 + 1] = v21
    end

    return src.createFragment({
        TimedGoalsRiddleCard = src.createElement("Frame", t3, t4)
    })
end

return {
    GlobalTeamEventTimedGoalsRiddleCard = src2.new(src)(v1)
}
