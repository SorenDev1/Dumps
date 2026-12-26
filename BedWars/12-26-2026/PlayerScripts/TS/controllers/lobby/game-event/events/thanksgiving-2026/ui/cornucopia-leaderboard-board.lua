-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local LeaderboardList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "leaderboard", "leaderboard-list").LeaderboardList
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local getLeaderboardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta").getLeaderboardMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LEADERBOARD = Thanksgiving2026Constants.LEADERBOARD

local function v1(p1) -- line: 10
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local CornucopiaLeaderboardCore = src.Component:extend("CornucopiaLeaderboardCore")

function CornucopiaLeaderboardCore.init(_) -- line: 28
end

function CornucopiaLeaderboardCore.render(p3) -- line: 30
    -- upvalues: ColorUtil (copy), src (copy), LeaderboardList (copy), getLeaderboardMeta (copy), Theme (copy), LEADERBOARD (copy)
    local v2 = getLeaderboardMeta(LEADERBOARD)
    local v3 = p3.props.store.Leaderboard.leaderboards[LEADERBOARD]
    local v4 = if v3 == nil then v3 else v3.localStatValue

    if v4 == nil then
        v4 = 0
    end

    local v5 = tostring(v4)
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t2 = {}
    local v6 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.2)
    }
    local t4 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.14, 0),
            PaddingBottom = UDim.new(0.06, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        })
    }
    local v7 = #t4
    local t5 = {
        Text = "Leaderboard: " .. tostring(if v2 == nil then v2 else v2.displayName),
        Size = UDim2.fromScale(1, 0.56),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = ColorUtil.WHITE,
        AutoLocalize = false
    }

    t4[v7 + 1] = src.createElement("TextLabel", t5, {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = ColorUtil.BLACK
        })
    })

    local t6 = {
        Text = tostring(if v2 == nil then v2 else v2.description),
        Size = UDim2.fromScale(1, 0.36),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Theme.textPrimary
    }

    t4[v7 + 2] = src.createElement("TextLabel", t6)
    t2[v6 + 1] = src.createElement("Frame", t3, t4)

    local t7 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.8)
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.01, 0),
            PaddingBottom = UDim.new(0.03, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v10 = #t8
    local v11 = v3 and src.createElement(LeaderboardList, {
        LeaderboardType = LEADERBOARD,
        LeaderboardData = v3,
        FrameProps = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0.86, 0)
        }
    })

    if v11 then
        t8[v10 + 1] = v11
    end

    local v12 = #t8
    local t9 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.08)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v13 = #t10

    if v2 ~= nil then
        v2 = string.upper(v2.statName)
    end

    local t11 = {
        Text = "YOUR " .. tostring(v2) .. ":",
        Size = UDim2.new(0, 0, 0.5, -2),
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        LayoutOrder = 1
    }

    t10[v13 + 1] = src.createElement("TextLabel", t11)
    t10[v13 + 2] = src.createElement("TextLabel", {
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        LayoutOrder = 2,
        Text = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. string.gsub(string.reverse((string.gsub(string.reverse(v5), "%d%d%d", "%1,"))), "^,", "") .. "</font>",
        Size = UDim2.new(0, 0, 0.5, -2),
        Font = Enum.Font.RobotoMono,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    t8[v12 + 1] = src.createElement("Frame", t9, t10)
    t2[v6 + 2] = src.createElement("Frame", t7, t8)

    return src.createElement("Frame", t1, t2)
end

return {
    CornucopiaLeaderboardUIWrapper = function(p4) -- CornucopiaLeaderboardUIWrapper | line: 189
        -- upvalues: src (copy), CornucopiaLeaderboardCore (copy)
        local t12 = {
            LightInfluence = 0.25,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        }
        local t13 = {}
        local v14 = #t13
        local t14 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -30, 1, -30)
        }
        local t15 = {}
        local v15 = #t15
        local t16 = {}

        for v16, v17 in p4 do
            t16[v16] = v17
        end

        t15[v15 + 1] = src.createElement(CornucopiaLeaderboardCore, t16)
        t13[v14 + 1] = src.createElement("Frame", t14, t15)

        return src.createElement("SurfaceGui", t12, t13)
    end,
    CornucopiaLeaderboardCore = CornucopiaLeaderboardCore
}
