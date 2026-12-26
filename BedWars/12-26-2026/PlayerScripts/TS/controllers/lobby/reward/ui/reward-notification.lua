-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RewardNotificationTile = RuntimeLib.import(script, script.Parent, "reward-notification-tile").RewardNotificationTile

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), RewardNotificationTile (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        DisplayOrder = 10,
        ResetOnSpawn = false
    }
    local t2 = {}
    local v2 = #t2
    local RewardsToDisplay = p1.RewardsToDisplay

    if RewardsToDisplay ~= nil then
        RewardsToDisplay = #RewardsToDisplay == 0
    end

    local v3 = not RewardsToDisplay

    v3 = v3 and src.createFragment({
        NewRewardsText = src.createElement("TextLabel", {
            Text = "New Rewards!",
            TextSize = 14,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            ZIndex = 1,
            Size = UDim2.fromOffset(200, 25),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Thickness = 1,
                Transparency = 0.6,
                Color = Color3.fromRGB(0, 0, 0)
            }),
            NewRewardsTextBackground = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }),
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, ColorUtil.WHITE),
                        ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.93, 0)),
                        ColorSequenceKeypoint.new(1, ColorUtil.WHITE)
                    })
                })
            })
        })
    })

    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v4 = #t7

    if v3 then
        t7[v4 + 1] = v3
    end

    local _ = #t7
    local RewardsToDisplay2 = p1.RewardsToDisplay

    if RewardsToDisplay2 ~= nil then
        local function v5(p3, p4) -- line: 75
            -- upvalues: src (copy), RewardNotificationTile (copy)
            return src.createElement(RewardNotificationTile, {
                Reward = p3,
                Index = p4
            })
        end

        local v7 = table.create(#RewardsToDisplay2)

        for v8, v9 in RewardsToDisplay2 do
            local v10 = v8 - 1

            v7[v8] = src.createElement(RewardNotificationTile, {
                Reward = v9,
                Index = v10
            })
        end

        RewardsToDisplay2 = v7
    end

    local t8 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t9 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 6,
            FillDirection = Enum.FillDirection.Horizontal,
            CellSize = UDim2.new(0, 60, 0, 60),
            CellPadding = UDim2.new(0, 8, 0, 8),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v11 = #t9

    for v12, v13 in RewardsToDisplay2 do
        t9[v11 + v12] = v13
    end

    t7.RewardNotificationGrid = src.createElement(Empty, t8, t9)
    t2[v2 + 1] = src.createElement("Frame", t6, t7)

    return src.createFragment({
        RewardNotification = src.createElement("ScreenGui", t1, t2)
    })
end

local v14 = src2.new(src)(v1)

return {
    RewardNotification = src3.connect(function(p5, p6) -- line: 116
        local t10 = {}

        for v15, v16 in p6 do
            t10[v15] = v16
        end

        t10.RewardsToDisplay = p5.Lobby.rewardsToDisplay

        return t10
    end)(v14)
}
