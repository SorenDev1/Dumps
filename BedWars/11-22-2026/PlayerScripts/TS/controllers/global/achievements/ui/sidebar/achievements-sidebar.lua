-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AchievementsSidebarBottom = RuntimeLib.import(script, script.Parent, "achievements-sidebar-bottom").AchievementsSidebarBottom
local AchievementsSidebarCenter = RuntimeLib.import(script, script.Parent, "achievements-sidebar-center").AchievementsSidebarCenter
local AchievementsSidebarTop = RuntimeLib.import(script, script.Parent, "achievements-sidebar-top").AchievementsSidebarTop

local function v1(p1, p2) -- line: 16
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), AchievementUtil (copy), Theme (copy), AchievementsSidebarBottom (copy), AchievementsSidebarCenter (copy), AchievementsSidebarTop (copy)
    local _ = p2.useState
    local SelectedAch = p1.SelectedAch
    local ProfileData, v2

    if SelectedAch then
        v2 = AchievementUtil.getMeta(SelectedAch)
        ProfileData = p1.ProfileData

        if ProfileData ~= nil then
            ProfileData = ProfileData.achievements[SelectedAch]
        end
    end

    local v3 = if ProfileData == nil then ProfileData else ProfileData.achieved

    if v3 == nil then
        v3 = false
    end

    local v4 = if ProfileData == nil then ProfileData else ProfileData.dateAchieved
    local v5 = if DeviceUtil.isSmallScreen() then 5 else 10
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    }
    local v8 = #t2
    local t3 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 1),
            CanvasSize = if not DeviceUtil.isSmallScreen() or not SelectedAch then UDim2.fromScale(1, 1) else nil
        }
    }
    local t5 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, v5),
            PaddingBottom = UDim.new(0, v5),
            PaddingLeft = UDim.new(0, v5),
            PaddingRight = UDim.new(0, v5)
        })
    }
    local v9 = #t5
    local v10 = SelectedAch == nil and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement("TextLabel", {
            Text = "(Select an achievement)",
            TextSize = 24,
            BackgroundTransparency = 1,
            TextTransparency = 0.3,
            TextWrapped = true,
            Size = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AutomaticSize = Enum.AutomaticSize.Y,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Center
        })
    })

    if v10 then
        t5[v9 + 1] = v10
    end

    local v11 = #t5
    local v12 = SelectedAch ~= nil and src.createFragment({
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 0),
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }),
        src.createElement(AchievementsSidebarTop, {
            DateAchieved = v4,
            Achieved = v3,
            FrameProps = {
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.03)
            }
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0, 0.02)
        }),
        src.createElement(AchievementsSidebarCenter, {
            AchievementId = SelectedAch,
            AchievementMeta = v2,
            ProfileData = p1.ProfileData,
            FrameProps = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.75)
            }
        }),
        src.createElement(AchievementsSidebarBottom, {
            AchievementId = SelectedAch,
            AchievementMeta = v2,
            AchievementData = ProfileData,
            FrameProps = {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.2)
            }
        })
    })

    if v12 then
        t5[v11 + 1] = v12
    end

    t2[v8 + 1] = src.createElement(AutoCanvasScrollingFrame, t3, t5)

    return src.createElement("Frame", t1, t2)
end

local v13 = src2.new(src)(v1)

return {
    AchievementsSidebar = src3.connect(function(p3, p4) -- line: 146
        local t6 = {}

        for v14, v15 in p4 do
            t6[v14] = v15
        end

        t6.store = p3

        return t6
    end)(v13)
}
