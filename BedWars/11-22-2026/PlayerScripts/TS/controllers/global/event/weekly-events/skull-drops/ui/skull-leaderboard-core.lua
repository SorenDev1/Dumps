-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, StringUtil = out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local LeaderboardList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lobby", "leaderboard", "leaderboard-list").LeaderboardList
local StatRankElement = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lobby", "leaderboard", "ui", "stat-rank-element").StatRankElement
local getLeaderboardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta").getLeaderboardMeta
local PlayfabLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").PlayfabLeaderboard
local RobloxLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "roblox-leaderboards").RobloxLeaderboard
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1) -- line: 15
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local SkullLeaderboardCore = src.Component:extend("SkullLeaderboardCore")

function SkullLeaderboardCore.init(p2, _) -- line: 22
    -- upvalues: src (copy), RobloxLeaderboard (copy)
    p2.resetTimerActive = true
    p2.defaultLeaderboard = RobloxLeaderboard.MARROWS_MADNESS
    p2:handleSelectLeaderboard(p2.defaultLeaderboard)

    local v2, v3 = src.createBinding("")

    p2.resetsInText = v2
    p2.setResetsInText = v3
end

function SkullLeaderboardCore.didMount(p4) -- line: 28
    p4:setupResetTimer(p4.state.leaderboard)
end

function SkullLeaderboardCore.didUpdate(p5, p6, p7) -- line: 31
    if p6.store.Leaderboard.leaderboards ~= p5.props.store.Leaderboard.leaderboards then
        p5:refreshLeaderboard()

        return true
    end

    if p7.leaderboard == p5.state.leaderboard then
        return nil
    end

    local leaderboardData = p5.state.leaderboardData

    if leaderboardData ~= nil then
        leaderboardData = leaderboardData.nextReset
    end

    if leaderboardData ~= 0 and leaderboardData == leaderboardData and leaderboardData then
        p5:setupResetTimer(p5.state.leaderboard)
        p5.resetTimerActive = true
    end

    if leaderboardData == 0 or leaderboardData ~= leaderboardData or not leaderboardData then
        p5.resetTimerActive = false
        p5.setResetsInText("")
    end

    return true
end

function SkullLeaderboardCore.setupResetTimer(p8, p9) -- line: 56
    -- upvalues: RuntimeLib (copy), StringUtil (copy), PlayfabLeaderboard (copy), RobloxLeaderboard (copy)
    RuntimeLib.Promise.defer(function() -- line: 57
        -- upvalues: p8 (copy), p9 (copy), StringUtil (copy), PlayfabLeaderboard (copy), RobloxLeaderboard (copy)
        local v4 = if PlayfabLeaderboard[p9] == nil and RobloxLeaderboard[p9] == nil then nil else p8.props.store.Leaderboard.leaderboards[p9]

        if v4 then
            while true do
                if p8.resetTimerActive then
                    local nextReset = v4.nextReset

                    if nextReset ~= 0 and nextReset == nextReset and nextReset then
                        local v5 = os.time()
                        local v7 = math.max(0, v4.nextReset - v5)
                        local v8 = StringUtil.formatCountdownTime(v7, {
                            hours = true,
                            days = true,
                            seperator = ":"
                        })

                        p8.setResetsInText("Resets in: <font color=\"rgb(185, 188, 255)\">" .. v8 .. "</font>")
                        task.wait(1)
                        continue
                    end

                    break
                end

                return
            end
        end

        return nil
    end)
end

function SkullLeaderboardCore.refreshLeaderboard(p10) -- line: 95
    local leaderboard = p10.state.leaderboard
    local v9 = p10.props.store.Leaderboard.leaderboards[leaderboard]

    if v9 then
        p10:setState({
            leaderboard = leaderboard,
            leaderboardData = v9
        })
    else
        p10:setState({
            leaderboard = leaderboard
        })
    end
end

function SkullLeaderboardCore.handleSelectLeaderboard(p11, p12) -- line: 109
    local v10 = p11.props.store.Leaderboard.leaderboards[p12]

    if v10 then
        p11:setState({
            leaderboard = p12,
            leaderboardData = v10
        })
    else
        p11:setState({
            leaderboard = p12
        })
    end
end

function SkullLeaderboardCore.render(p13) -- line: 125
    -- upvalues: ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), LeaderboardList (copy), StatRankElement (copy), getLeaderboardMeta (copy), Theme (copy), images (copy)
    local v11 = getLeaderboardMeta(p13.state.leaderboard)
    local leaderboardData = p13.state.leaderboardData
    local v13 = tostring(if if leaderboardData == nil then leaderboardData else leaderboardData.localStatRank then leaderboardData.localStatRank.rankStatValue elseif leaderboardData == nil then leaderboardData else leaderboardData.localStatValue)
    local v14 = (if v11 == nil then v11 else v11.statsType) == "time" and (if leaderboardData == nil then leaderboardData else leaderboardData.localStatValue)

    if v14 ~= 0 and v14 == v14 and v14 then
        v13 = StringUtil.formatCountdownTime(leaderboardData.localStatValue)
    end

    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t2 = {}
    local v15 = #t2
    local t3 = {
        BorderSizePixel = 0,
        Image = images.ui.leaderboard.leaderboard_header,
        Size = UDim2.new(1, 0, 0.125, 0),
        BackgroundColor3 = ColorUtil.hexColor(3092550)
    }
    local t4 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.2, 0),
            PaddingBottom = UDim.new(0.2, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        })
    }
    local v16 = #t4
    local t5 = {
        Text = "Leaderboard: " .. tostring(if v11 == nil then v11 else v11.displayName),
        Size = UDim2.fromScale(1, 0.5),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundTransparency = 1,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        AutoLocalize = false
    }

    t4[v16 + 1] = src.createElement("TextLabel", t5)

    local t6 = {
        Text = tostring(if v11 == nil then v11 else v11.description),
        Size = UDim2.fromScale(1, 0.4),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundTransparency = 1,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Theme.textPrimary
    }

    t4[v16 + 2] = src.createElement("TextLabel", t6)
    t2[v15 + 1] = src.createElement("ImageLabel", t3, t4)

    local t7 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0.875, -0)
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.02, 0),
            PaddingBottom = UDim.new(0.03, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        Header = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.06)
        }, {
            p13.resetsInText and src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                TextTransparency = 0.2,
                Text = p13.resetsInText,
                Size = UDim2.new(0.5, 0, 0.75, 0),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Right,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }),
        leaderboardData and src.createElement(LeaderboardList, {
            LeaderboardType = p13.state.leaderboard,
            LeaderboardData = leaderboardData,
            FrameProps = {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0.8200000000000001, 0),
                Position = UDim2.fromScale(0, 0.08)
            }
        })
    }
    local _ = #t8
    local v19 = (if leaderboardData == nil then leaderboardData else leaderboardData.leaderboardPosition) ~= nil

    if v19 then
        local v20 = if leaderboardData == nil then leaderboardData else leaderboardData.leaderboardPosition
        local v21 = "<b>YOUR POSITION:</b> <font color=\"rgb(185, 188, 255)\">"
        local v22

        if v20 ~= 0 and v20 == v20 and v20 then
            local v23 = tostring(leaderboardData.leaderboardPosition)

            v22 = string.gsub(string.reverse((string.gsub(string.reverse(v23), "%d%d%d", "%1,"))), "^,", "")
        else
            v22 = "Not Placed"
        end

        local t11 = {
            Text = v21 .. v22 .. "</font>",
            Size = UDim2.new(1, 0, 0.5, -2),
            BackgroundTransparency = 1,
            Font = Enum.Font.RobotoMono,
            TextScaled = true,
            RichText = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            LayoutOrder = 1
        }

        v19 = src.createElement("TextLabel", t11)
    end

    local t12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.07)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        })
    }
    local v24 = #t13

    if v19 then
        t13[v24 + 1] = v19
    end

    local v25 = #t13
    local t14 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.5, -2)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v26 = #t15
    local t16 = {
        Text = "YOUR " .. tostring(if v11 == nil then v11 else string.upper(v11.statName)) .. ":",
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        LayoutOrder = 1
    }

    t15[v26 + 1] = src.createElement("TextLabel", t16)

    local v28 = (if leaderboardData == nil then leaderboardData else leaderboardData.localStatRank) and src.createElement(StatRankElement, {
        LayoutOrder = 2,
        StatRank = leaderboardData.localStatRank
    })

    if v28 then
        t15[v26 + 2] = v28
    end

    local v29 = #t15
    local v30 = string.gsub(string.reverse((string.gsub(string.reverse(v13), "%d%d%d", "%1,"))), "^,", "")

    if leaderboardData ~= nil then
        leaderboardData = leaderboardData.localStatRank
    end

    local t17 = {
        Text = "<font color=\"rgb(185, 188, 255)\">" .. v30 .. " " .. (if leaderboardData and v11 then v11.metric else "") .. "</font>",
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        Font = Enum.Font.RobotoMono,
        TextScaled = true,
        RichText = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        LayoutOrder = 3
    }

    t15[v29 + 1] = src.createElement("TextLabel", t17)
    t13[v25 + 1] = src.createElement(Empty, t14, t15)
    t8.LeaderboardExtraInfo = src.createElement("Frame", t12, t13)
    t2[v15 + 2] = src.createElement("Frame", t7, t8)

    return src.createElement("Frame", t1, t2)
end

function SkullLeaderboardCore.willUnmount(p14) -- line: 378
    p14.resetTimerActive = false
end

return {
    SkullLeaderboardUIWrapper = function(p15) -- SkullLeaderboardUIWrapper | line: 382
        -- upvalues: src (copy), SkullLeaderboardCore (copy)
        local t18 = {
            LightInfluence = 0.25,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        }
        local t19 = {}
        local v31 = #t19
        local t20 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -30, 1, -30)
        }
        local t21 = {}
        local v32 = #t21
        local t22 = {}

        for v33, v34 in p15 do
            t22[v33] = v34
        end

        t21[v32 + 1] = src.createElement(SkullLeaderboardCore, t22)
        t19[v31 + 1] = src.createElement("Frame", t20, t21)

        return src.createElement("SurfaceGui", t18, t19)
    end,
    SkullLeaderboardCore = SkullLeaderboardCore
}
