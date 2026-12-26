-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, Empty = out.Countdown, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local NumberCounter = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "number-counter").NumberCounter
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: Countdown (copy), Empty (copy), src (copy), NumberCounter (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(0.025, 0.05),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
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
        })
    }
    local v4 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 0.2)
    }
    local CurrentTimedGoalData = p1.CurrentTimedGoalData

    t3.Text = if CurrentTimedGoalData ~= nil then CurrentTimedGoalData.timedGoal.name else CurrentTimedGoalData
    t3.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t3.TextColor3 = Color3.fromRGB(255, 255, 255)
    t3.TextXAlignment = Enum.TextXAlignment.Left
    t3.TextYAlignment = Enum.TextYAlignment.Center
    t3.TextScaled = true
    t3.BackgroundTransparency = 1
    t3.LayoutOrder = 1
    t2.TimeGoalTrackName = src.createElement("TextLabel", t3)

    local t4 = {
        Size = UDim2.fromScale(1, 0.1)
    }
    local _os = os
    local CurrentTimedGoalData2 = p1.CurrentTimedGoalData

    if CurrentTimedGoalData2 ~= nil then
        CurrentTimedGoalData2 = CurrentTimedGoalData2.timedGoal.startTime
    end

    local v5 = _os.date("%b %d", CurrentTimedGoalData2)
    local _os2 = os
    local CurrentTimedGoalData3 = p1.CurrentTimedGoalData

    if CurrentTimedGoalData3 ~= nil then
        CurrentTimedGoalData3 = CurrentTimedGoalData3.timedGoal.endTime
    end

    t4.Text = v5 .. " - " .. _os2.date("%b %d", CurrentTimedGoalData3)
    t4.TextColor3 = Color3.fromRGB(255, 255, 255)
    t4.FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    t4.TextXAlignment = Enum.TextXAlignment.Left
    t4.TextYAlignment = Enum.TextYAlignment.Center
    t4.TextScaled = true
    t4.TextTransparency = 0.3
    t4.BackgroundTransparency = 1
    t4.LayoutOrder = 2
    t2.TimedGoalDates = src.createElement("TextLabel", t4)

    local CurrentTimedGoalData4 = p1.CurrentTimedGoalData

    if CurrentTimedGoalData4 then
        local CurrentTimedGoalData = p1.CurrentTimedGoalData

        if CurrentTimedGoalData ~= nil then
            CurrentTimedGoalData = CurrentTimedGoalData.timedGoal.endTime
        end

        local t5 = {}

        t5.EndTime = CurrentTimedGoalData

        local CurrentTimedGoalData2 = p1.CurrentTimedGoalData

        if CurrentTimedGoalData2 ~= nil then
            CurrentTimedGoalData2 = CurrentTimedGoalData2.timedGoal.startTime
        end

        local v6 = CurrentTimedGoalData2 <= os.time()

        if v6 then
            local CurrentTimedGoalData = p1.CurrentTimedGoalData

            if CurrentTimedGoalData ~= nil then
                CurrentTimedGoalData = CurrentTimedGoalData.timedGoal.endTime
            end

            v6 = os.time() < CurrentTimedGoalData
        end

        t5.PreText = v6 and "Ends: " or "Starts: "
        t5.TextLabel = {
            RichText = false,
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            TextTransparency = 0.3,
            Size = UDim2.fromScale(1, 0.1),
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        }
        CurrentTimedGoalData4 = src.createElement(Countdown, t5)
    end

    if CurrentTimedGoalData4 then
        t2[v4 + 1] = CurrentTimedGoalData4
    end

    local v7 = #t2

    t2[v7 + 1] = src.createElement(Empty, {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0)
    })

    local t6 = {
        Size = UDim2.fromScale(1, 0.2)
    }
    local CurrentTimedGoalData5 = p1.CurrentTimedGoalData

    t6.Text = if CurrentTimedGoalData5 ~= nil then CurrentTimedGoalData5.timedGoal.description else CurrentTimedGoalData5
    t6.TextColor3 = Color3.fromRGB(255, 255, 255)
    t6.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t6.TextXAlignment = Enum.TextXAlignment.Left
    t6.TextYAlignment = Enum.TextYAlignment.Center
    t6.TextScaled = true
    t6.BackgroundTransparency = 1
    t6.LayoutOrder = 5
    t2.TimedGoalDescription = src.createElement("TextLabel", t6)

    local v8 = p1.CurrentTimedGoalData and src.createFragment({
        Count = src.createElement(NumberCounter, {
            Value = p1.CurrentTimedGoalData.score,
            TextLabelProps = {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 6,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0),
                Size = UDim2.fromScale(1, 0.25),
                TextColor3 = Color3.fromRGB(255, 235, 77),
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }
        })
    })

    if v8 then
        t2[v7 + 2] = v8
    end

    return src.createFragment({
        TimedGoalsOverviewCard = src.createElement("Frame", t1, t2)
    })
end

return {
    GlobalTeamEventGoalsOverview = src2.new(src)(v1)
}
