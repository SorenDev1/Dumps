-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent, Empty, StringUtil = out.ColorUtil, out.DropdownComponent, out.Empty, out.StringUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta")
local getLeaderboardMeta, LeaderboardMeta = v2.getLeaderboardMeta, v2.LeaderboardMeta
local PlayfabLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").PlayfabLeaderboard
local RobloxLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "roblox-leaderboards").RobloxLeaderboard
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LeaderboardList = RuntimeLib.import(script, script.Parent.Parent, "leaderboard-list").LeaderboardList
local StatRankElement = RuntimeLib.import(script, script.Parent, "stat-rank-element").StatRankElement
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v3(p1) -- line: 19
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local LeaderboardCore = src.Component:extend("LeaderboardCore")

function LeaderboardCore.init(p2, _) -- line: 26
    -- upvalues: v1 (copy), src (copy), LeaderboardMeta (copy)
    p2.resetTimerActive = true

    local t1 = {}
    local v4 = #t1
    local v5 = v1.entries(LeaderboardMeta)

    table.move(v5, 1, #v5, v4 + 1, t1)

    local function v6(p4) -- line: 32
        local _ = p4[1]

        return p4[2].displayInLobby
    end

    local t2 = {}
    local n1 = 0

    for v7, v8 in t1 do
        local _ = v7 - 1
        local _ = v8[1]

        if v8[2].displayInLobby == true then
            n1 += 1
            t2[n1] = v8
        end
    end

    local function v9(p5, p6) -- line: 47
        return p5[2].displayName < p6[2].displayName
    end

    table.sort(t2, v9)

    local function v10(p7, p8) -- line: 51
        local displayName = p8[2].displayName
        local t3 = {
            text = displayName,
            value = displayName
        }
        local t4 = {}
        local v11 = #t4
        local v12 = #p7

        table.move(p7, 1, v12, v11 + 1, t4)
        t4[v11 + v12 + 1] = t3

        return t4
    end

    local v13 = {}

    for i = 1, #t2 do
        v13 = v10(v13, t2[i], i - 1, t2)
    end

    p2.dropdownItems = v13

    local DefaultLeaderboard = p2.props.DefaultLeaderboard

    if DefaultLeaderboard == nil then
        local v14 = v1.entries(LeaderboardMeta)

        local function v15(p9) -- line: 76
            local _ = p9[1]

            return p9[2].displayInLobby
        end

        local t5 = {}
        local n2 = 0

        for v16, v17 in v14 do
            local _ = v16 - 1
            local _ = v17[1]

            if v17[2].displayInLobby == true then
                n2 += 1
                t5[n2] = v17
            end
        end

        DefaultLeaderboard = t5[1][1]
    end

    p2.defaultLeaderboard = DefaultLeaderboard
    p2:handleSelectLeaderboard(p2.defaultLeaderboard)

    local v18, v19 = src.createBinding("")

    p2.resetsInText = v18
    p2.setResetsInText = v19
end

function LeaderboardCore.didMount(p10) -- line: 97
    p10:setupResetTimer(p10.state.leaderboard)
end

function LeaderboardCore.didUpdate(p11, p12, p13) -- line: 100
    if p12.store.Leaderboard.leaderboards ~= p11.props.store.Leaderboard.leaderboards then
        p11:refreshLeaderboard()

        return true
    end

    if p13.leaderboard == p11.state.leaderboard then
        return nil
    end

    local leaderboardData = p11.state.leaderboardData

    if leaderboardData ~= nil then
        leaderboardData = leaderboardData.nextReset
    end

    if leaderboardData ~= 0 and leaderboardData == leaderboardData and leaderboardData then
        p11:setupResetTimer(p11.state.leaderboard)
        p11.resetTimerActive = true
    end

    if leaderboardData == 0 or leaderboardData ~= leaderboardData or not leaderboardData then
        p11.resetTimerActive = false
        p11.setResetsInText("")
    end

    return true
end

function LeaderboardCore.setupResetTimer(p14, p15) -- line: 125
    -- upvalues: RuntimeLib (copy), StringUtil (copy), PlayfabLeaderboard (copy), RobloxLeaderboard (copy)
    RuntimeLib.Promise.defer(function() -- line: 126
        -- upvalues: p14 (copy), p15 (copy), StringUtil (copy), PlayfabLeaderboard (copy), RobloxLeaderboard (copy)
        local v20 = if PlayfabLeaderboard[p15] == nil and RobloxLeaderboard[p15] == nil then nil else p14.props.store.Leaderboard.leaderboards[p15]

        if v20 then
            while true do
                if p14.resetTimerActive then
                    local nextReset = v20.nextReset

                    if nextReset ~= 0 and nextReset == nextReset and nextReset then
                        local v21 = os.time()
                        local v23 = math.max(0, v20.nextReset - v21)
                        local v24 = StringUtil.formatCountdownTime(v23, {
                            hours = true,
                            days = true,
                            seperator = ":"
                        })

                        p14.setResetsInText("Resets in: <font color=\"rgb(185, 188, 255)\">" .. v24 .. "</font>")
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

function LeaderboardCore.refreshLeaderboard(p16) -- line: 164
    local leaderboard = p16.state.leaderboard
    local v25 = p16.props.store.Leaderboard.leaderboards[leaderboard]

    if v25 then
        p16:setState({
            leaderboard = leaderboard,
            leaderboardData = v25
        })
    else
        p16:setState({
            leaderboard = leaderboard
        })
    end
end

function LeaderboardCore.handleSelectLeaderboard(p17, p18) -- line: 178
    local v26 = p17.props.store.Leaderboard.leaderboards[p18]

    if v26 then
        p17:setState({
            leaderboard = p18,
            leaderboardData = v26
        })
    else
        p17:setState({
            leaderboard = p18
        })
    end
end

function LeaderboardCore.render(p19) -- line: 194
    -- upvalues: ColorUtil (copy), DropdownComponent (copy), Empty (copy), v1 (copy), src (copy), getLeaderboardMeta (copy), LeaderboardMeta (copy), Theme (copy), LeaderboardList (copy), StatRankElement (copy), images (copy)
    local v27 = getLeaderboardMeta(p19.state.leaderboard)
    local leaderboardData = p19.state.leaderboardData
    local v28 = if leaderboardData == nil then leaderboardData else leaderboardData.leaderboardPosition
    local t6 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t7 = {}
    local v29 = #t7
    local t8 = {
        BorderSizePixel = 0,
        Image = images.ui.leaderboard.leaderboard_header,
        Size = UDim2.new(1, 0, 0.125, 0),
        BackgroundColor3 = ColorUtil.hexColor(3092550)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.2, 0),
            PaddingBottom = UDim.new(0.2, 0),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        })
    }
    local v30 = #t9
    local t10 = {
        Text = "Leaderboard: " .. tostring(if v27 == nil then v27 else v27.displayName),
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

    t9[v30 + 1] = src.createElement("TextLabel", t10)

    local t11 = {
        Text = tostring(if v27 == nil then v27 else v27.description),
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

    t9[v30 + 2] = src.createElement("TextLabel", t11)
    t7[v29 + 1] = src.createElement("ImageLabel", t8, t9)

    local t12 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0.875, -0)
    }
    local t13 = {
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
        })
    }
    local v33 = #t13
    local t14 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.06)
    }
    local t15 = {}
    local v34 = #t15
    local t16 = {
        OnSurfaceGui = true,
        Size = UDim2.new(0.425, 0, 1, 0),
        DefaultItem = {
            text = getLeaderboardMeta(p19.defaultLeaderboard).displayName,
            value = getLeaderboardMeta(p19.defaultLeaderboard).displayName
        }
    }
    local v35 = getLeaderboardMeta(p19.defaultLeaderboard)

    t16.PlaceholderText = if v35 ~= nil then v35.displayName else v35
    t16.Items = p19.dropdownItems

    t16.OnItemSelected = function(p20) -- line: 300
        -- upvalues: p19 (copy), v1 (copy), LeaderboardMeta (copy)
        local t17 = {}
        local v36 = #t17
        local v37 = v1.entries(LeaderboardMeta)

        table.move(v37, 1, #v37, v36 + 1, t17)

        local t18 = {}
        local n3 = 0

        for v38, v39 in t17 do
            local _ = v38 - 1
            local _ = v39[1]

            if v39[2].displayName == p20 == true then
                n3 += 1
                t18[n3] = v39
            end
        end

        local function v40(p21) -- line: 320
            local v41 = p21[1]
            local _ = p21[2]

            return v41
        end

        local v42 = table.create(#t18)

        for v43, v44 in t18 do
            local _ = v43 - 1
            local v45 = v44[1]
            local _ = v44[2]

            v42[v43] = v45
        end

        p19:handleSelectLeaderboard(v42[1])
    end

    t15[v34 + 1] = src.createElement(DropdownComponent, t16)
    t15[v34 + 2] = p19.resetsInText and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        TextTransparency = 0.2,
        Text = p19.resetsInText,
        Size = UDim2.new(0.5, 0, 0.75, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    t13.Header = src.createElement(Empty, t14, t15)
    t13[v33 + 1] = leaderboardData and src.createElement(LeaderboardList, {
        LeaderboardType = p19.state.leaderboard,
        LeaderboardData = leaderboardData,
        FrameProps = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0.8200000000000001, 0),
            Position = UDim2.fromScale(0, 0.08)
        }
    })

    local _ = #t13
    local t19 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(1, 0.07)
    }
    local t20 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        })
    }
    local v46 = #t20
    local v47 = false

    if v28 ~= nil then
        local createElement = src.createElement
        local t21 = {
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            LayoutOrder = 1
        }
        local v48 = "<b>YOUR POSITION:</b> <font color=\"rgb(185, 188, 255)\">"
        local v49

        if v28 > 0 then
            local v50 = tostring(v28)

            v49 = string.gsub(string.reverse((string.gsub(string.reverse(v50), "%d%d%d", "%1,"))), "^,", "")
        else
            v49 = "Not on leaderboard"
        end

        t21.Text = v48 .. v49 .. "</font>"
        t21.Size = UDim2.new(1, 0, 0.5, -2)
        t21.Font = Enum.Font.RobotoMono
        t21.TextXAlignment = Enum.TextXAlignment.Left
        t21.TextColor3 = Color3.fromRGB(255, 255, 255)
        v47 = createElement("TextLabel", t21)
    end

    if v47 then
        t20[v46 + 1] = v47
    end

    local v51 = #t20
    local t22 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.5, -2)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v52 = #t23
    local t24 = {
        Text = "YOUR " .. tostring(if v27 == nil then v27 else string.upper(v27.statName)) .. ":",
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = "X",
        BackgroundTransparency = 1,
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        LayoutOrder = 1
    }

    t23[v52 + 1] = src.createElement("TextLabel", t24)

    local v54 = (if leaderboardData == nil then leaderboardData else leaderboardData.localStatRank) and src.createElement(StatRankElement, {
        LayoutOrder = 2,
        StatRank = leaderboardData.localStatRank
    })

    if v54 then
        t23[v52 + 2] = v54
    end

    local v55 = #t23
    local v57 = tostring(if if leaderboardData == nil then leaderboardData else leaderboardData.localStatRank then leaderboardData.localStatRank.rankStatValue elseif leaderboardData == nil then leaderboardData else leaderboardData.localStatValue)
    local v58 = string.gsub(string.reverse((string.gsub(string.reverse(v57), "%d%d%d", "%1,"))), "^,", "")

    if leaderboardData ~= nil then
        leaderboardData = leaderboardData.localStatRank
    end

    local t25 = {
        Text = "<font color=\"rgb(185, 188, 255)\">" .. v58 .. " " .. (if leaderboardData and v27 then v27.metric else "") .. "</font>",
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

    t23[v55 + 1] = src.createElement("TextLabel", t25)
    t20[v51 + 1] = src.createElement(Empty, t22, t23)
    t13.LeaderboardExtraInfo = src.createElement("Frame", t19, t20)
    t7[v29 + 2] = src.createElement("Frame", t12, t13)

    return src.createElement("Frame", t6, t7)
end

function LeaderboardCore.willUnmount(p22) -- line: 477
    p22.resetTimerActive = false
end

return {
    LeaderboardUIWrapper = function(p23) -- LeaderboardUIWrapper | line: 481
        -- upvalues: src (copy), LeaderboardCore (copy)
        local t26 = {
            LightInfluence = 0.25,
            Face = Enum.NormalId.Front,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        }
        local t27 = {}
        local v59 = #t27
        local t28 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -30, 1, -30)
        }
        local t29 = {}
        local v60 = #t29
        local t30 = {}

        for v61, v62 in p23 do
            t30[v61] = v62
        end

        t29[v60 + 1] = src.createElement(LeaderboardCore, t30)
        t27[v59 + 1] = src.createElement("Frame", t28, t29)

        return src.createElement("SurfaceGui", t26, t27)
    end,
    LeaderboardCore = LeaderboardCore
}
