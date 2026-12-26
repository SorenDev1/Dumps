-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, ProgressBar = out.ColorUtil, out.DeviceUtil, out.Empty, out.ProgressBar
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvpArenaAugmentTeamCard = RuntimeLib.import(script, script.Parent, "pvp-arena-augment-team-card").PvpArenaAugmentTeamCard

local function v2(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), ProgressBar (copy), v1 (copy), Maid (copy), src (copy), Players (copy), PvPArenaGameState (copy), default (copy), Theme (copy), PvpArenaAugmentTeamCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5, v6 = useState(false)
    local v7, v8 = useState(false)
    local v9 = src.createRef()
    local v10 = src.createRef()
    local v11 = v1.values(p1.teamHealth.team.members)
    local userId = if v11[1] == nil then nil else v11[1].userId
    local userId2 = if v11[2] == nil then nil else v11[2].userId
    local v12 = p1.teamHealth.health <= 0
    local v13

    if DeviceUtil.isHoarceKat() then
        v13 = false
    else
        local UserId = Players.LocalPlayer.UserId
        local v14 = v11[1]

        if v14 ~= nil then
            v14 = v14.userId
        end

        local v15 = UserId == v14

        if v15 then
            v13 = v15
        else
            local UserId = Players.LocalPlayer.UserId
            local v16 = v11[2]

            if v16 ~= nil then
                v16 = v16.userId
            end

            v13 = UserId == v16
        end
    end

    useEffect(function() -- line: 56
        -- upvalues: v3 (copy), v4 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), DeviceUtil (copy), Maid (copy), PvPArenaGameState (copy), default (copy)
        local v17 = v9:getValue()
        local v18 = v10:getValue()

        if not v17 or not v18 then
            return nil
        end

        local v19 = Maid.new()

        v19:GiveTask(v17.MouseEnter:Connect(function() -- line: 66
            -- upvalues: v6 (copy)
            v6(true)
        end))
        v19:GiveTask(v17.MouseLeave:Connect(function() -- line: 69
            -- upvalues: v3 (copy), v4 (copy), v6 (copy), v7 (copy)
            if not v7 then
                v6(false)

                if v3 then
                    v4(false)
                end
            end
        end))
        v19:GiveTask(v18.MouseEnter:Connect(function() -- line: 77
            -- upvalues: v8 (copy)
            v8(true)
        end))
        v19:GiveTask(v18.MouseLeave:Connect(function() -- line: 80
            -- upvalues: v3 (copy), v4 (copy), v6 (copy), v7 (copy), v8 (copy)
            v8(false)

            if v7 then
                v6(false)

                if v3 then
                    v4(false)
                end
            end
        end))

        if not DeviceUtil.isHoarceKat() then
            task.defer(function() -- line: 90
                -- upvalues: v19 (copy), v4 (copy), PvPArenaGameState (copy), default (copy)
                v19:GiveTask(default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p3) -- line: 91
                    -- upvalues: v4 (copy), PvPArenaGameState (copy)
                    if p3.gameState == PvPArenaGameState.IN_PROGRESS then
                        v4(false)
                    end
                end))
            end)
        end

        return function() -- line: 98
            -- upvalues: v19 (copy)
            v19:DoCleaning()
        end
    end, { v5, v7 })

    local t1 = {
        Size = UDim2.fromScale(1, 0.09),
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {
        src.createElement("ImageButton", {
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.fromScale(3, 1),
            Position = UDim2.fromScale(1, 0),
            BackgroundTransparency = 1,
            ImageTransparency = 1,
            [src.Event.MouseButton1Click] = function() -- line: 113
                -- upvalues: v3 (copy), v4 (copy), v5 (copy)
                if v5 then
                    v4(not v3)
                end
            end,
            [src.Ref] = v10,
            Active = v5,
            Interactable = v5
        })
    }
    local v20 = #t3
    local t4 = {
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(1, 0),
        BackgroundTransparency = 0,
        BackgroundColor3 = if v12 then ColorUtil.darken(Theme.backgroundPrimary, 0.8) elseif v13 then Color3.fromHex("#777BC7") else Theme.backgroundPrimary,
        ImageTransparency = 1,
        [src.Event.MouseButton1Click] = function() -- line: 131
            -- upvalues: v3 (copy), v4 (copy)
            v4(not v3)
        end,
        [src.Ref] = v9
    }
    local t5 = {}
    local v21 = #t5
    local v22 = if v3 or v5 then src.createElement(PvpArenaAugmentTeamCard, {
        AppId = "PvpArenaAugmentTeamCard",
        team = p1.teamHealth.team
    }) else v5

    if v22 then
        t5[v21 + 1] = v22
    end

    local v23 = #t5

    t5[v23 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 2.5
    })
    t5[v23 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 3)
    })
    t5[v23 + 3] = src.createElement("UIStroke", {
        Thickness = 3,
        Transparency = 0,
        Color = if v12 then ColorUtil.darken(Theme.backgroundSecondary, 0.8) elseif v13 then Color3.fromHex("#FFEF5E") else Theme.backgroundSecondary
    })

    local t7 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(0.7, 0.5),
        Position = UDim2.fromScale(0.1, 0.1)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        })
    }
    local _ = #t8
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.24, 0.24),
        SizeConstraint = Enum.SizeConstraint.RelativeXX,
        BackgroundTransparency = v12 and 0.5 or 0.1,
        BackgroundColor3 = if v12 then ColorUtil.darken(ColorUtil.WHITE, 0.8) else ColorUtil.WHITE,
        Image = if userId ~= 0 and userId == userId and userId then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId) .. "&w=48&h=48" else nil
    }
    local t11 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = if v12 then ColorUtil.darken(Theme.backgroundSecondary, 0.8) else Theme.backgroundSecondary
        })
    }
    local v26 = #t11
    local v27 = v12 and src.createFragment({
        CrossedOut = src.createElement("Frame", {
            Rotation = 45,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.1, 1),
            BorderColor3 = ColorUtil.darken(Theme.backgroundSecondary, 0.8),
            BackgroundColor3 = ColorUtil.darken(Theme.backgroundSecondary, 0.8)
        })
    })

    if v27 then
        t11[v26 + 1] = v27
    end

    t8.PlayerCard1 = src.createElement("ImageLabel", t9, t11)

    local t12 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.24, 0.24),
        SizeConstraint = Enum.SizeConstraint.RelativeXX,
        BackgroundTransparency = v12 and 0.5 or 0.1,
        BackgroundColor3 = if v12 then ColorUtil.darken(ColorUtil.WHITE, 0.8) else ColorUtil.WHITE,
        Image = if userId2 ~= 0 and userId2 == userId2 and userId2 then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId2) .. "&w=48&h=48" else nil
    }
    local t14 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = if v12 then ColorUtil.darken(Theme.backgroundSecondary, 0.8) else Theme.backgroundSecondary
        })
    }
    local v29 = #t14
    local v30 = v12 and src.createFragment({
        CrossedOut = src.createElement("Frame", {
            Rotation = 45,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.1, 1),
            BorderColor3 = ColorUtil.darken(Theme.backgroundSecondary, 0.8),
            BackgroundColor3 = ColorUtil.darken(Theme.backgroundSecondary, 0.8)
        })
    })

    if v30 then
        t14[v29 + 1] = v30
    end

    t8.PlayerCard2 = src.createElement("ImageLabel", t12, t14)
    t5.PlayerCardArea = src.createElement("Frame", t7, t8)
    t5["health-" .. p1.teamHealth.team.id] = src.createElement(ProgressBar, {
        ZIndex = 2,
        AcceptZero = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.9, 0.1),
        Progress = math.clamp(p1.teamHealth.health / 100, 0, 1),
        BarColor = p1.teamHealth.team.color,
        BarBackgroundColor = Theme.backgroundTertiary
    }, {
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = if v12 then ColorUtil.darken(Theme.backgroundSecondary, 0.8) else Theme.backgroundSecondary
        })
    })
    t5.PlayerHealthTextArea = src.createElement("Frame", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 1),
        Size = UDim2.fromScale(0.34, 0.6),
        Position = UDim2.fromScale(0.65, 0.65)
    }, {
        PlayerHealthText = src.createElement("TextLabel", {
            TextSize = 24,
            BackgroundTransparency = 1,
            TextScaled = true,
            TextStrokeTransparency = 0,
            Size = UDim2.fromScale(1, 0.55),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            Text = tostring(p1.teamHealth.health),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = if v12 then Color3.fromRGB(255, 0, 0) else Color3.fromHex("#29FF52"),
            TextTransparency = v12 and 0.5 or 0,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextStrokeColor3 = Theme.backgroundSecondary
        })
    })
    t3[v20 + 1] = src.createElement("ImageButton", t4, t5)

    return src.createFragment({
        TeamHealthBackground = src.createElement(Empty, t1, t3)
    })
end

return {
    PvPArenaTeamHealthPanel = src2.new(src)(v2)
}
