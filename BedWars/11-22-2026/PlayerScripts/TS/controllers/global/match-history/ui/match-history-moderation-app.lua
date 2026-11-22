-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, DarkBackground, DeviceUtil, Empty = out.CircularSpinner, out.DarkBackground, out.DeviceUtil, out.Empty
local ScaleComponent, SlideIn, WidgetComponent = out.ScaleComponent, out.SlideIn, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local PlayerProfileEmpty = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "player-profile", "ui", "player-profile-empty").PlayerProfileEmpty
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent, "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local MatchHistoryCore = RuntimeLib.import(script, script.Parent, "match-history-core").MatchHistoryCore

local function v1(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), CircularSpinner (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), KnitClient (copy), src (copy), Workspace (copy), PlayerProfileEmpty (copy), Theme (copy), HostPanelTextBox (copy), MatchHistoryCore (copy)
    local useState = p2.useState
    local v2, v3 = useState(p1.player.displayName)
    local v4, v5 = useState({
        player = p1.player,
        matchHistory = p1.matchHistory
    })
    local v6, v7 = useState(false)
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v8 = #t2
    local t3 = {}
    local v9 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(800, 600)
    }
    local t5 = {}
    local v10 = #t5
    local t6 = {
        MaximumSize = Vector2.new(1040, 780)
    }

    t6.ScreenPadding = Workspace.CurrentCamera.ViewportSize * Vector2.new(0.03, 0.045)
    t5[v10 + 1] = src.createElement(ScaleComponent, t6)
    t5[v10 + 2] = src.createElement(WidgetComponent, {
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = v4.player.displayName .. "'s Match History",
        OnClose = function() -- OnClose | line: 66
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        Searchbar = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.05, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 4)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "UserID/Username:",
                TextSize = 14,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            CopyUserId = src.createElement(HostPanelTextBox, {
                TextEditable = true,
                TextScaled = true,
                LayoutOrder = 2,
                TextSize = 14,
                LeftPadding = 0.05,
                Size = UDim2.new(0.3, 0, 1, 0),
                Text = tostring(v2),
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                OnFocusLost = function(p3) -- OnFocusLost | line: 103
                    -- upvalues: v3 (copy), v5 (copy), v7 (copy), KnitClient (copy)
                    v7(true)
                    KnitClient.Controllers.MatchHistoryController:requestMatchHistory(p3):andThen(function(p4) -- line: 106
                        -- upvalues: p3 (copy), v3 (copy), v5 (copy), v7 (copy)
                        if p4 then
                            v5({
                                player = p4.player,
                                matchHistory = p4.matchHistory
                            })
                            v3(p3)
                        end

                        v7(false)
                    end)
                end
            })
        }),
        if v6 then src.createElement(CircularSpinner, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.3)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
            elseif #v4.matchHistory == 0 then src.createElement(PlayerProfileEmpty, {
                Text = "No match history available.",
                Size = UDim2.fromScale(1, 0.9)
            })
            else src.createElement(MatchHistoryCore, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.9),
                userId = v4.player.userId,
                matchHistory = v4.matchHistory
            })
    })
    t3[v9 + 1] = src.createElement("Frame", t4, t5)
    t2[v8 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v12 = src2.new(src)(v1)

return {
    MatchHistoryModerationApp = src3.connect(function(_, p6) -- line: 145
        local t12 = {}

        for v13, v14 in p6 do
            t12[v13] = v14
        end

        return t12
    end)(v12)
}
