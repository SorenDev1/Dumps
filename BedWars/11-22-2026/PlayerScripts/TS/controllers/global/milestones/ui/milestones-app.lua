-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, ScaleComponent, SlideIn = out.DarkBackground, out.DeviceUtil, out.ScaleComponent, out.SlideIn
local WidgetComponent = out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MilestonesProgress = RuntimeLib.import(script, script.Parent, "milestones-progress").MilestonesProgress
local MilestonesRewardsContainer = RuntimeLib.import(script, script.Parent, "milestones-rewards-container").MilestonesRewardsContainer

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), src (copy), Theme (copy), MilestonesProgress (copy), MilestonesRewardsContainer (copy)
    local _ = p2.useState

    local function v2() -- line: 18
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = Theme.widgetSize
            }, {
                src.createElement(ScaleComponent, {
                    MaximumSize = Theme.widgetScaleComponentMaxSize,
                    ScreenPadding = Theme.widgetScaleComponentScreenPadding
                }),
                src.createElement(WidgetComponent, {
                    Title = "Milestones",
                    AppId = p1.AppId,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    OnClose = function() -- OnClose | line: 46
                        -- upvalues: v2 (copy)
                        return v2()
                    end
                }, {
                    src.createElement("ScrollingFrame", {
                        ScrollBarThickness = 6,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Selectable = false,
                        Size = UDim2.fromScale(1, 1),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        AutomaticCanvasSize = Enum.AutomaticSize.XY,
                        ScrollingDirection = Enum.ScrollingDirection.X
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10)
                        }),
                        src.createElement(MilestonesRewardsContainer, {
                            LayoutOrder = 1,
                            store = p1.store,
                            Size = UDim2.fromScale(1, 0.7)
                        }),
                        src.createElement(MilestonesProgress, {
                            LayoutOrder = 2,
                            store = p1.store,
                            Size = UDim2.fromScale(1, 0.1)
                        })
                    })
                })
            })
        })
    })
end

local v5 = src2.new(src)(v1)

return {
    MilestonesApp = src3.connect(function(p3, p4) -- line: 84
        local t5 = {}

        for v6, v7 in p4 do
            t5[v6] = v7
        end

        t5.store = p3

        return t5
    end)(v5)
}
