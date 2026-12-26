-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1) -- line: 10
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local function v2(p2, _) -- line: 13
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), images (copy)
    local myTeam = p2.store.Game.myTeam

    if myTeam ~= nil then
        myTeam = myTeam.id
    end

    local v3 = myTeam == p2.WinningTeamId

    if not (v3 or DeviceUtil.isHoarceKat()) then
        return src.createFragment()
    end

    local queueType = p2.store.Game.queueType
    local v4

    if queueType then
        local v5 = Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(queueType)

        if v5 ~= nil then
            v5 = v5.title
        end

        v4 = v5
    end

    if DeviceUtil.isHoarceKat() then
        v4 = "Ranked (Squads)"
    end

    local t1 = {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(61, 64, 122)
    }
    local FrameProps = p2.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local createFragment = src.createFragment
    local t2 = {}
    local createElement = src.createElement
    local v8 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })
    local v9 = src.createElement("UIPadding", {
        PaddingBottom = UDim.new(0.05, 0),
        PaddingLeft = UDim.new(0.05, 0),
        PaddingRight = UDim.new(0.05, 0),
        PaddingTop = UDim.new(0.05, 0)
    })
    local v10 = src.createElement("TextLabel", {
        Text = "Win Streak",
        BackgroundTransparency = 1,
        TextScaled = true,
        Position = UDim2.fromScale(0, 0.15),
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.fromScale(0.5, 0.4),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = ColorUtil.hexColor(16759852)
    })
    local v11 = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 0.85),
        Text = tostring(v4),
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.fromScale(0.5, 0.3),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(179, 179, 179)
    })
    local createElement2 = src.createElement
    local t3 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.fromScale(0, 0.8),
        AutomaticSize = Enum.AutomaticSize.X
    }
    local v12 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 10)
    })
    local v13 = src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = images.ui.hud.streaks.winstreak_section,
        Size = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit
    })
    local createElement3 = src.createElement
    local t4 = {
        BackgroundTransparency = 1,
        TextScaled = true
    }
    local v14, v15

    if queueType then
        v14 = p2.store.Leaderboard.queues[queueType]

        if v14 ~= nil then
            v14 = v14.currentWinStreak
        end

        v15 = false
    else
        v15 = true
    end

    local v17 = tostring(if v15 or v14 == nil then 0 elseif v3 then v14 + 1 else 0)

    t4.Text = string.gsub(string.reverse((string.gsub(string.reverse(v17), "%d%d%d", "%1,"))), "^,", "")
    t4.Size = UDim2.fromScale(0, 0.4)
    t4.AutomaticSize = Enum.AutomaticSize.X
    t4.FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    t4.TextColor3 = ColorUtil.hexColor(16759852)
    t2.PostgameWinstreakSection = createElement("Frame", t1, {
        v8,
        v9,
        v10,
        v11,
        createElement2("Frame", t3, {
            v12,
            v13,
            createElement3("TextLabel", t4)
        })
    })

    return createFragment(t2)
end

return src2.new(src)(v2)
