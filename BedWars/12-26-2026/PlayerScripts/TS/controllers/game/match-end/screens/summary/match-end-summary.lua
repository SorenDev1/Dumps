-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil = out.Button, out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerHighlights = RuntimeLib.import(script, script.Parent.Parent, "player-highlights", "ui", "player-highlights").PlayerHighlights
local MatchEndProgress = RuntimeLib.import(script, script.Parent.Parent, "progress", "ui", "match-end-progress").MatchEndProgress
local MatchEndStats = RuntimeLib.import(script, script.Parent.Parent, "stats", "ui", "match-end-stats").MatchEndStats
local LobbyTimer = RuntimeLib.import(script, script.Parent, "ui", "lobby-timer").LobbyTimer
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PROGRESS = "PROGRESS"
t1.PROGRESS = "PROGRESS"
self.STATS = "STATS"
t1.STATS = "STATS"
self.HIGHLIGHTS = "HIGHLIGHTS"
t1.HIGHLIGHTS = "HIGHLIGHTS"

local function v2(p1, p2) -- line: 28
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), TweenService (copy), Theme (copy), PlayerHighlights (copy), MatchEndProgress (copy), MatchEndStats (copy), LobbyTimer (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(self.PROGRESS)
    local v5 = src.createRef()
    local v6 = ColorUtil.hexColor(6645940)
    local v7 = ColorUtil.hexColor(3026766)

    useEffect(function() -- line: 35
        -- upvalues: v5 (copy), DeviceUtil (copy), TweenService (copy)
        local v8 = v5:getValue()

        task.spawn(function() -- line: 37
            -- upvalues: v8 (copy), DeviceUtil (copy), TweenService (copy)
            if DeviceUtil.isHoarceKat() then
                task.wait(0.5)
            end

            TweenService:Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Cubic), {
                Position = UDim2.fromScale(0, 0)
            }):Play()
        end)
    end)

    local t4 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, 110),
        BackgroundTransparency = 1
    }

    return src.createElement("Frame", t4, {
        LobbyTimerWrapper = src.createElement("Frame", {
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 50),
            Position = UDim2.fromOffset(0, -90),
            BackgroundTransparency = 1,
            [src.Ref] = v5
        }, {
            src.createElement(LobbyTimer, {
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.new(0.5, 0, 0, DeviceUtil.isSmallScreen() and 5 or 10)
            })
        }),
        MatchSummaryWrapper = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.98 or 0.8, 1),
            Position = UDim2.new(0.5, 0, 0.5, DeviceUtil.isSmallScreen() and 35 or 50),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Visible = if DeviceUtil.isHoarceKat() then true else p1.store.Game.matchEndSummaryVisible
        }, {
            MatchSummaryTabButtons = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 30 or 40),
                Position = UDim2.fromScale(0, 0),
                AnchorPoint = Vector2.new(0, 0)
            }, {
                MatchSummaryTabButtonsLeft = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5)
                    }),
                    src.createElement(Button, {
                        Text = "<b>PROGRESS</b>",
                        LayoutOrder = 0,
                        Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 90 or 150, 1, 0),
                        BackgroundColor3 = if v3 == self.PROGRESS then v6 else v7,
                        TextLabel = {
                            TextColor3 = if v3 == self.PROGRESS then ColorUtil.WHITE else Theme.textSecondary
                        },
                        CornerRadius = UDim.new(0, 10),
                        OnClick = function() -- OnClick | line: 95
                            -- upvalues: v4 (copy), self (copy)
                            v4(self.PROGRESS)
                        end
                    }),
                    src.createElement(Button, {
                        Text = "<b>STATS</b>",
                        LayoutOrder = 1,
                        Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 90 or 100, 1, 0),
                        BackgroundColor3 = if v3 == self.STATS then v6 else v7,
                        TextLabel = {
                            TextColor3 = if v3 == self.STATS then ColorUtil.WHITE else Theme.textSecondary
                        },
                        CornerRadius = UDim.new(0, 10),
                        OnClick = function() -- OnClick | line: 108
                            -- upvalues: v4 (copy), self (copy)
                            v4(self.STATS)
                        end
                    })
                }),
                MatchSummaryTabButtonsRight = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5)
                    }),
                    src.createElement(Button, {
                        Text = "<b>HIGHLIGHTS</b>",
                        LayoutOrder = 0,
                        Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 90 or 150, 1, 0),
                        BackgroundColor3 = if v3 ~= self.HIGHLIGHTS then v7 else v6,
                        TextLabel = {
                            TextColor3 = if v3 == self.HIGHLIGHTS then ColorUtil.WHITE else Theme.textSecondary
                        },
                        CornerRadius = UDim.new(0, 10),
                        OnClick = function() -- OnClick | line: 133
                            -- upvalues: v4 (copy), self (copy)
                            v4(self.HIGHLIGHTS)
                        end,
                        Visible = p1.PlayerHighlights ~= nil
                    })
                })
            }),
            src.createElement(MatchEndProgress, {
                DisableAnimation = true,
                WinningTeamId = p1.WinningTeamId,
                BattlePassMatchExperienceEarned = p1.BattlePassMatchExperienceEarned,
                PlayerMatchExperienceEarned = p1.PlayerMatchExperienceEarned,
                BedCoinsEarned = p1.BedCoinsEarned,
                ClanContributionEarned = p1.ClanContributionEarned,
                RankChangeData = p1.RankChangeData,
                MissionProgress = p1.MissionProgress,
                ArmorTrimXpEarned = p1.ArmorTrimXpEarned,
                KitStatsDelta = p1.KitStatsDelta,
                EquippedKit = p1.EquippedKit,
                Visible = v3 == self.PROGRESS
            }),
            src.createElement(MatchEndStats, {
                DisableAnimation = true,
                store = p1.store,
                TrackedStats = p1.TrackedStats,
                PreviousLeaderboardPosition = p1.PreviousLeaderboardPosition,
                NewLeaderboardPosition = p1.NewLeaderboardPosition,
                WinningTeamId = p1.WinningTeamId,
                Visible = v3 == self.STATS
            }),
            src.createElement(PlayerHighlights, {
                DisableAnimation = true,
                cards = p1.PlayerHighlights,
                Visible = v3 == self.HIGHLIGHTS
            })
        })
    })
end

local v12

local function MatchEndSummaryAppWrapper(p3) -- line: 173
    -- upvalues: src (copy), v12 (ref)
    local t19 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 101
    }
    local t20 = {}
    local v13 = #t20
    local t21 = {}

    for v14, v15 in p3 do
        t21[v14] = v15
    end

    t20[v13 + 1] = src.createElement(v12, t21)

    return src.createElement("ScreenGui", t19, t20)
end

v12 = src2.new(src)(v2)

return {
    MatchEndSummaryAppWrapper = MatchEndSummaryAppWrapper,
    MatchEndSummaryTab = self,
    MatchEndSummaryApp = v12
}
