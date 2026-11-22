-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty = out.AutoSizedText, out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v1.EventCurrencyType, v1.EventType
local GlobalTeamEventKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamEventKey
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v3 = useState(nil)
    local _, v4 = useState(true)

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (copy)
        if p1.globalTeamEventData then
            v4(false)
            v3(p1.globalTeamEventData.globalTeams)
        end
    end, {
        p1.localTeamKey,
        p1.globalTeamEventData
    })

    return src.createFragment({
        EventTeamSelectedContent = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            TeamProgressContainer = src.createElement("Frame", {
                BorderSizePixel = 0,
                AutomaticSize = "Y",
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.5),
                BackgroundColor3 = Theme.backgroundTertiary
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.25)
            }, {
                ContributionCount = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromScale(0.25, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }),
                    src.createElement(AutoSizedText, {
                        Text = "SHELL CONTRIBUTIONS:",
                        TextSize = 14,
                        LayoutOrder = 1,
                        Limits = Vector2.new(1000, 40),
                        Font = Enum.Font.GothamBold,
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Left
                    }),
                    CurrencyPills = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.5, 1)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 2)
                        }),
                        src.createElement("ImageLabel", {
                            ImageTransparency = 0,
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Image = p1.ContributionCurrencyImage,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(0.5, 1),
                            ScaleType = Enum.ScaleType.Fit
                        }),
                        src.createElement("TextLabel", {
                            TextSize = 14,
                            RichText = true,
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Text = "<b>" .. tostring(p1.CoinsCollected) .. "</b>",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(0.05, 1),
                            Font = Enum.Font.GothamBold,
                            TextColor3 = ColorUtil.WHITE,
                            TextXAlignment = Enum.TextXAlignment.Left
                        })
                    })
                }),
                src.createElement("Frame", {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.35, 1.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = Color3.fromHex("#0a8230")
                }, {
                    src.createElement("TextLabel", {
                        Text = "🔥2x shell bonus active!🔥",
                        RichText = true,
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        TextWrap = false,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(1, 1),
                        Font = Enum.Font.GothamBold,
                        TextColor3 = Color3.fromHex("#ffff15"),
                        TextXAlignment = Enum.TextXAlignment.Center
                    })
                })
            })
        })
    })
end

local v8 = src2.new(src)(v2)

return {
    EventTeamSelectedContent = src3.connect(function(p3, p4) -- line: 140
        -- upvalues: EventCurrencyType (copy), EventType (copy), GlobalTeamEventKey (copy)
        local t10 = {}

        for v9, v10 in p4 do
            t10[v9] = v10
        end

        local v11 = p3.Event.profileData.events[EventType.SUMMER_2024]

        t10.localTeamKey = if v11 ~= nil then v11.globalTeamKey else v11
        t10.summerEventProfileData = p3.Event.profileData.events[EventType.SUMMER_2024]
        t10.summerEventCurrencyData = p3.Event.profileData.currencies[EventCurrencyType.SUMMER_2024_CURRENCY]
        t10.globalTeamEventData = p3.Event.globalTeamEventDataMap[GlobalTeamEventKey.SUMMER_2024]

        return t10
    end)(v8)
}
