-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil = out.AutoCanvasScrollingFrame, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GlobalStats = RuntimeLib.import(script, script.Parent.Parent.Parent, "stats-board", "ui", "global-stats").GlobalStats
local QueueStatsSection = RuntimeLib.import(script, script.Parent.Parent.Parent, "stats-board", "ui", "queue-stats-section").QueueStatsSection
local RankStats = RuntimeLib.import(script, script.Parent.Parent.Parent, "stats-board", "ui", "rank-stats").RankStats
local CurrentlyEquipped = RuntimeLib.import(script, script.Parent, "currently-equipped").CurrentlyEquipped
local FavoriteKits = RuntimeLib.import(script, script.Parent, "favorite-kits").FavoriteKits

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), src (copy), Players (copy), Theme (copy), GlobalStats (copy), QueueStatsSection (copy), RankStats (copy), CurrentlyEquipped (copy), FavoriteKits (copy)
    local _ = p2.useState
    local v2 = if next(p1.ProfileData.favoriteKitData) == nil then 0 else 0.27
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v5 = #t2
    local t3 = {
        ScrollingFrameProps = {
            LayoutOrder = 0,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 1 or 0.6, 1),
            Position = UDim2.fromScale(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y
        }
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        })
    }
    local v6 = #t5
    local t6 = {
        store = p1.store,
        RankStats = p1.ProfileData.rankStats
    }
    local blitzRankRating = p1.ProfileData.blitzRankRating

    t6.BlitzRankRating = if blitzRankRating == nil then 0 else blitzRankRating
    t6.BlitzLeaderboardPosition = p1.ProfileData.blitzRankLeaderboardPosition
    t6.OtherPlayerViewing = p1.ProfileData.userId ~= Players.LocalPlayer.UserId
    t6.OnSurfaceGui = false
    t5[v6 + 1] = src.createElement(RankStats, t6)
    t5[v6 + 2] = src.createElement(GlobalStats, {
        store = p1.store,
        GlobalStats = p1.ProfileData.globalStats,
        Queues = p1.ProfileData.queues,
        Honor = p1.ProfileData.honor
    })
    t5[v6 + 3] = src.createElement(QueueStatsSection, {
        store = p1.store,
        Queues = p1.ProfileData.queues
    })
    t2.Stats = src.createElement(AutoCanvasScrollingFrame, t3, t5)

    local v7 = not DeviceUtil.isSmallScreen()

    if v7 then
        local t7 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.4, 1)
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            })
        }
        local v8 = #t8
        local v9 = next(p1.ProfileData.favoriteKitData) ~= nil and src.createElement(FavoriteKits, {
            ProfileData = p1.ProfileData,
            Size = UDim2.fromScale(1, v2)
        })

        if v9 then
            t8[v8 + 1] = v9
        end

        t8[#t8 + 1] = src.createElement(CurrentlyEquipped, {
            ProfileData = p1.ProfileData,
            Size = UDim2.fromScale(1, if next(p1.ProfileData.favoriteKitData) == nil then 1 else 1 - v2 - 0.01)
        })
        v7 = src.createFragment({
            PlayerProfileRight = src.createElement("Frame", t7, t8)
        })
    end

    if v7 then
        t2[v5 + 1] = v7
    end

    return src.createElement("Frame", t1, t2)
end

return {
    PlayerProfileStats = src2.new(src)(v1)
}
