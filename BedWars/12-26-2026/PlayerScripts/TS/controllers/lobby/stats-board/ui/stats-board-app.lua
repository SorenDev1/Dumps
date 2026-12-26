-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AutoCanvasScrollingFrame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AutoCanvasScrollingFrame
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local StatsBoardHeader = RuntimeLib.import(script, script.Parent, "board-header").StatsBoardHeader
local GlobalStats = RuntimeLib.import(script, script.Parent, "global-stats").GlobalStats
local LevelStats = RuntimeLib.import(script, script.Parent, "level-stats").LevelStats
local QueueStatsSection = RuntimeLib.import(script, script.Parent, "queue-stats-section").QueueStatsSection
local RankStats = RuntimeLib.import(script, script.Parent, "rank-stats").RankStats

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), src (copy), Theme (copy), StatsBoardHeader (copy), GlobalStats (copy), LevelStats (copy), QueueStatsSection (copy), RankStats (copy)
    local _ = p2.useState
    local v2 = UDim2.fromScale(1, 0.125)

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src.createElement(StatsBoardHeader, {
            Size = v2
        }),
        src.createElement(AutoCanvasScrollingFrame, {
            ScrollingFrameProps = {
                Size = UDim2.fromScale(1, 1 - v2.Y.Scale),
                Position = UDim2.fromScale(0, v2.Y.Scale)
            }
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 20)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.01, 0),
                PaddingBottom = UDim.new(0.03, 0),
                PaddingLeft = UDim.new(0.075, 0),
                PaddingRight = UDim.new(0.075, 0)
            }),
            src.createElement(LevelStats, {
                AppId = "LevelStats"
            }),
            src.createElement(RankStats, {
                store = p1.store
            }),
            src.createElement(GlobalStats, {
                store = p1.store
            }),
            src.createElement(QueueStatsSection, {
                store = p1.store
            })
        })
    })
end

local v3 = src2.new(src)(v1)

return {
    StatsBoardUIWrapper = function(p3) -- StatsBoardUIWrapper | line: 58
        -- upvalues: src (copy), v3 (copy)
        local t1 = {
            LightInfluence = 0.25,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        }
        local t2 = {}
        local v4 = #t2
        local t3 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -30, 1, -30)
        }
        local t4 = {}
        local v5 = #t4
        local t5 = {}

        for v6, v7 in p3 do
            t5[v6] = v7
        end

        t4[v5 + 1] = src.createElement(v3, t5)
        t2[v4 + 1] = src.createElement("Frame", t3, t4)

        return src.createElement("SurfaceGui", t1, t2)
    end,
    StatsBoard = v3
}
