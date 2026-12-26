-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local UILayers = out.UILayers
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EventTeamSelectedContent = RuntimeLib.import(script, script.Parent, "event-team-selected-content").EventTeamSelectedContent

local function v1(p1, p2) -- line: 22
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), UILayers (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), ClientStore (copy), BedwarsAppIds (copy), EventMeta (copy), default (copy), Theme (copy), EventTeamSelectedContent (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = src.createRef()
    local v10 = src.createRef()
    local v11 = src.createRef()
    local v12 = EventMeta[p1.EventType]
    local v13 = false
    local v14 = Random.new():NextInteger(1, 2)
    local v15 = v14
    local customPagesConfig = v12.customPagesConfig

    if customPagesConfig ~= nil then
        customPagesConfig = customPagesConfig.setTeamPage
    end

    local totalGlobalTeamContribution
    local v16 = v14

    if customPagesConfig ~= nil then
        local v17 = ClientStore:getState().Event.profileData.events[p1.EventType]
        local v18 = if v17 == nil then v17 else v17.globalTeamKey

        if v18 then
            v13 = (if v17 == nil then v17 else v17.globalTeamKey) ~= nil
            totalGlobalTeamContribution = v17.totalGlobalTeamContribution

            if totalGlobalTeamContribution == nil then
                totalGlobalTeamContribution = 0
            end

            if v18 == v12.customPagesConfig.setTeamPage.team1.globalTeamKey then
                v15 = 1
                v16 = 1
            elseif v18 == v12.customPagesConfig.setTeamPage.team2.globalTeamKey then
                v15 = 2
                v16 = 2
            end
        else
            totalGlobalTeamContribution = 0
        end
    else
        totalGlobalTeamContribution = 0
    end

    local v19, v20 = useState(v16)

    useEffect(function() -- line: 69
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy), v13 (ref), v15 (ref), Maid (copy), TweenService (copy)
        if not v13 then
            return
        end

        local v21 = Maid.new()

        if v15 == 1 then
            local v22 = v2:getValue()
            local v23 = v4:getValue()

            if not v22 or not v23 then
                return nil
            end

            local v24 = TweenService:Create(v23, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = 5,
                Size = UDim2.fromScale(1, 1)
            })
            local v25 = TweenService:Create(v23, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = -5
            })
            local v26 = TweenService:Create(v23, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = 0
            })

            v21:GiveTask(v22.Activated:Connect(function() -- line: 89
                -- upvalues: v24 (copy), v25 (copy), v26 (copy)
                v24:Play()
                v24.Completed:Connect(function() -- line: 91
                    -- upvalues: v25 (copy), v26 (copy)
                    v25:Play()
                    v25.Completed:Connect(function() -- line: 93
                        -- upvalues: v26 (copy)
                        v26:Play()
                    end)
                end)
            end))
        end

        if v15 == 2 then
            local v27 = v3:getValue()
            local v28 = v5:getValue()

            if not v27 or not v28 then
                return nil
            end

            local v29 = TweenService:Create(v28, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = 5,
                Size = UDim2.fromScale(1, 1)
            })
            local v30 = TweenService:Create(v28, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = -5
            })
            local v31 = TweenService:Create(v28, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Rotation = 0
            })

            v21:GiveTask(v27.Activated:Connect(function() -- line: 116
                -- upvalues: v29 (copy), v30 (copy), v31 (copy)
                v29:Play()
                v29.Completed:Connect(function() -- line: 118
                    -- upvalues: v30 (copy), v31 (copy)
                    v30:Play()
                    v30.Completed:Connect(function() -- line: 120
                        -- upvalues: v31 (copy)
                        v31:Play()
                    end)
                end)
            end))
        end

        return function() -- line: 126
            -- upvalues: v21 (copy)
            v21:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 131
        -- upvalues: v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy), v13 (ref), DeviceUtil (copy), Maid (copy), TweenService (copy)
        if v13 then
            return
        end

        local v32 = v2:getValue()
        local v33 = v3:getValue()
        local v34 = v4:getValue()
        local v35 = v5:getValue()
        local v36 = v6:getValue()
        local v37 = v7:getValue()
        local v38 = v8:getValue()
        local v39 = v9:getValue()
        local v40 = v10:getValue()
        local v41 = v11:getValue()

        if not (v32 and v33 and v34 and v35 and v36 and v37 and v38 and v39 and v40 and v41) then
            return nil
        end

        local v42 = Maid.new()
        local v43 = TweenService:Create(v34, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 5,
            Size = UDim2.fromScale(1, 1)
        })
        local v44 = TweenService:Create(v34, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = -5
        })
        local v45 = TweenService:Create(v34, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0
        })
        local v46 = TweenService:Create(v34, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(0.9, 0.9)
        })
        local v47 = TweenService:Create(v35, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 5,
            Size = UDim2.fromScale(1, 1)
        })
        local v48 = TweenService:Create(v35, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = -5
        })
        local v49 = TweenService:Create(v35, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0
        })
        local v50 = TweenService:Create(v35, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Rotation = 0,
            Size = UDim2.fromScale(0.9, 0.9)
        })
        local v52 = TweenService:Create(v38, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextSize = DeviceUtil.isSmallScreen() and 24 or 45
        })
        local v54 = TweenService:Create(v38, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextSize = DeviceUtil.isSmallScreen() and 20 or 40
        })
        local v56 = TweenService:Create(v39, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextSize = DeviceUtil.isSmallScreen() and 24 or 45
        })
        local v58 = TweenService:Create(v39, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextSize = DeviceUtil.isSmallScreen() and 20 or 40
        })
        local v59 = TweenService:Create(v40, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        })
        local v60 = TweenService:Create(v40, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.7
        })
        local v61 = TweenService:Create(v41, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        })
        local v62 = TweenService:Create(v41, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.7
        })

        v42:GiveTask(v32.Activated:Connect(function() -- line: 202
            -- upvalues: v43 (copy), v44 (copy), v45 (copy), v50 (copy), v52 (copy), v58 (copy), v59 (copy), v62 (copy)
            v59:Play()
            v62:Play()
            v52:Play()
            v58:Play()
            v43:Play()
            v43.Completed:Connect(function() -- line: 208
                -- upvalues: v44 (copy), v45 (copy)
                v44:Play()
                v44.Completed:Connect(function() -- line: 210
                    -- upvalues: v45 (copy)
                    v45:Play()
                end)
            end)
            v50:Play()
        end))
        v42:GiveTask(v33.Activated:Connect(function() -- line: 216
            -- upvalues: v46 (copy), v47 (copy), v48 (copy), v49 (copy), v54 (copy), v56 (copy), v60 (copy), v61 (copy)
            v60:Play()
            v61:Play()
            v54:Play()
            v56:Play()
            v46:Play()
            v47:Play()
            v47.Completed:Connect(function() -- line: 223
                -- upvalues: v48 (copy), v49 (copy)
                v48:Play()
                v48.Completed:Connect(function() -- line: 225
                    -- upvalues: v49 (copy)
                    v49:Play()
                end)
            end)
        end))

        return function() -- line: 230
            -- upvalues: v42 (copy)
            v42:DoCleaning()
        end
    end, {})

    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t6
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t8
    local t9 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.5, 1)
    }
    local t11 = {
        src.createElement("Frame", {
            [src.Ref] = v10,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = not (v13 and v19 == 2) and 1 or 0.7,
            BackgroundColor3 = ColorUtil.BLACK,
            ZIndex = 5
        })
    }
    local _ = #t11
    local t12 = {
        [src.Ref] = v8
    }
    local customPagesConfig2 = v12.customPagesConfig

    if customPagesConfig2 ~= nil then
        customPagesConfig2 = customPagesConfig2.setTeamPage

        if customPagesConfig2 ~= nil then
            customPagesConfig2 = customPagesConfig2.team1.name
        end
    end

    t12.Text = "TEAM " .. tostring(customPagesConfig2)
    t12.AnchorPoint = Vector2.new(0.5, 0.5)
    t12.Position = UDim2.fromScale(0.5, 0.2)
    t12.Size = UDim2.fromScale(1, 0.2)
    t12.BackgroundTransparency = 1
    t12.Font = Enum.Font.LuckiestGuy
    t12.TextColor3 = Color3.fromRGB(255, 255, 255)
    t12.TextWrapped = true
    t12.TextSize = if not v13 or v19 ~= 2 then if DeviceUtil.isSmallScreen() then 24 else 45 elseif DeviceUtil.isSmallScreen() then 20 else 40
    t12.ZIndex = 4

    local t13 = {}
    local v63 = #t13
    local t14 = {
        Rotation = 90
    }
    local customPagesConfig3 = v12.customPagesConfig

    if customPagesConfig3 ~= nil then
        customPagesConfig3 = customPagesConfig3.setTeamPage

        if customPagesConfig3 ~= nil then
            customPagesConfig3 = customPagesConfig3.team1
        end
    end

    local teamColor = customPagesConfig3.teamColor

    if teamColor == nil then
        teamColor = ColorUtil.WHITE
    end

    local v64 = ColorSequenceKeypoint.new(0, ColorUtil.brighten(teamColor, 0.95))
    local customPagesConfig4 = v12.customPagesConfig

    if customPagesConfig4 ~= nil then
        customPagesConfig4 = customPagesConfig4.setTeamPage

        if customPagesConfig4 ~= nil then
            customPagesConfig4 = customPagesConfig4.team1
        end
    end

    local teamColor2 = customPagesConfig4.teamColor

    if teamColor2 == nil then
        teamColor2 = ColorUtil.WHITE
    end

    t14.Color = ColorSequence.new({
        v64,
        ColorSequenceKeypoint.new(1, ColorUtil.darken(teamColor2, 0.95))
    })
    t13[v63 + 1] = src.createElement("UIGradient", t14)
    t13[v63 + 2] = src.createElement("UIStroke", {
        Thickness = 2.5,
        Color = Color3.fromRGB(0, 0, 0)
    })
    t11.TeamName = src.createElement("TextLabel", t12, t13)

    local t15 = {
        [src.Ref] = v2
    }
    local customPagesConfig5 = v12.customPagesConfig

    if customPagesConfig5 ~= nil then
        customPagesConfig5 = customPagesConfig5.setTeamPage

        if customPagesConfig5 ~= nil then
            customPagesConfig5 = customPagesConfig5.team1.backgroundImage
        end
    end

    t15.Image = customPagesConfig5
    t15.Size = UDim2.fromScale(1, 1)
    t15.ImageTransparency = 0
    t15.ScaleType = Enum.ScaleType.Stretch
    t15.BorderSizePixel = 0
    t15.BackgroundTransparency = 1
    t15.BackgroundColor3 = Theme.backgroundTertiary

    t15[src.Event.Activated] = function(_) -- line: 349
        -- upvalues: v13 (ref), v20 (copy)
        if not v13 then
            v20(1)
        end
    end

    t11.BackgroundImage = src.createElement("ImageButton", t15)

    local t16 = {
        [src.Ref] = v4
    }
    local customPagesConfig6 = v12.customPagesConfig

    if customPagesConfig6 ~= nil then
        customPagesConfig6 = customPagesConfig6.setTeamPage

        if customPagesConfig6 ~= nil then
            customPagesConfig6 = customPagesConfig6.team1.iconImage
        end
    end

    t16.Image = customPagesConfig6
    t16.Position = UDim2.fromScale(0.5, 0.5)
    t16.AnchorPoint = Vector2.new(0.5, 0.5)
    t16.Size = if not v13 or v19 ~= 2 then UDim2.fromScale(1, 1) else UDim2.fromScale(0.9, 0.9)
    t16.ScaleType = Enum.ScaleType.Stretch
    t16.BackgroundTransparency = 1
    t16.ZIndex = 2
    t11.TeamIconImage = src.createElement("ImageLabel", t16)

    local t17 = {
        [src.Ref] = v6
    }
    local customPagesConfig7 = v12.customPagesConfig

    if customPagesConfig7 ~= nil then
        customPagesConfig7 = customPagesConfig7.setTeamPage

        if customPagesConfig7 ~= nil then
            customPagesConfig7 = customPagesConfig7.team1.foregroundImage
        end
    end

    t17.Image = customPagesConfig7
    t17.Position = UDim2.fromScale(0.5, 0.5)
    t17.AnchorPoint = Vector2.new(0.5, 0.5)
    t17.Size = UDim2.fromScale(1, 1)
    t17.ScaleType = Enum.ScaleType.Stretch
    t17.BackgroundTransparency = 1
    t17.ZIndex = 3
    t11.TeamForeground = src.createElement("ImageLabel", t17)
    t8.Team1 = src.createElement(Empty, t9, t11)

    local t18 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 1)
    }
    local t20 = {
        src.createElement("Frame", {
            [src.Ref] = v11,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = not (v13 and v19 == 2) and 0.7 or 1,
            BackgroundColor3 = ColorUtil.BLACK,
            ZIndex = 5
        })
    }
    local _ = #t20
    local t21 = {
        [src.Ref] = v9
    }
    local customPagesConfig8 = v12.customPagesConfig

    if customPagesConfig8 ~= nil then
        customPagesConfig8 = customPagesConfig8.setTeamPage

        if customPagesConfig8 ~= nil then
            customPagesConfig8 = customPagesConfig8.team2.name
        end
    end

    t21.Text = "TEAM " .. tostring(customPagesConfig8)
    t21.AnchorPoint = Vector2.new(0.5, 0.5)
    t21.Position = UDim2.fromScale(0.5, 0.2)
    t21.Size = UDim2.fromScale(1, 0.2)
    t21.BackgroundTransparency = 1
    t21.Font = Enum.Font.LuckiestGuy
    t21.TextColor3 = Color3.fromRGB(255, 255, 255)
    t21.TextWrapped = true
    t21.TextSize = if not v13 or v19 ~= 2 then if DeviceUtil.isSmallScreen() then 20 else 40 elseif DeviceUtil.isSmallScreen() then 24 else 45
    t21.ZIndex = 4

    local t22 = {}
    local v65 = #t22
    local t23 = {
        Rotation = 90
    }
    local customPagesConfig9 = v12.customPagesConfig

    if customPagesConfig9 ~= nil then
        customPagesConfig9 = customPagesConfig9.setTeamPage

        if customPagesConfig9 ~= nil then
            customPagesConfig9 = customPagesConfig9.team2
        end
    end

    local teamColor3 = customPagesConfig9.teamColor

    if teamColor3 == nil then
        teamColor3 = ColorUtil.WHITE
    end

    local v66 = ColorSequenceKeypoint.new(0, ColorUtil.brighten(teamColor3, 0.95))
    local customPagesConfig10 = v12.customPagesConfig

    if customPagesConfig10 ~= nil then
        customPagesConfig10 = customPagesConfig10.setTeamPage

        if customPagesConfig10 ~= nil then
            customPagesConfig10 = customPagesConfig10.team2
        end
    end

    local teamColor4 = customPagesConfig10.teamColor

    if teamColor4 == nil then
        teamColor4 = ColorUtil.WHITE
    end

    t23.Color = ColorSequence.new({
        v66,
        ColorSequenceKeypoint.new(1, ColorUtil.darken(teamColor4, 0.95))
    })
    t22[v65 + 1] = src.createElement("UIGradient", t23)
    t22[v65 + 2] = src.createElement("UIStroke", {
        Thickness = 2.5,
        Color = Color3.fromRGB(0, 0, 0)
    })
    t20.TeamName = src.createElement("TextLabel", t21, t22)

    local t24 = {
        [src.Ref] = v3
    }
    local customPagesConfig11 = v12.customPagesConfig

    if customPagesConfig11 ~= nil then
        customPagesConfig11 = customPagesConfig11.setTeamPage

        if customPagesConfig11 ~= nil then
            customPagesConfig11 = customPagesConfig11.team2.backgroundImage
        end
    end

    t24.Image = customPagesConfig11
    t24.Size = UDim2.fromScale(1, 1)
    t24.ImageTransparency = 0
    t24.ScaleType = Enum.ScaleType.Stretch
    t24.BorderSizePixel = 0
    t24.BackgroundTransparency = 1
    t24.BackgroundColor3 = Theme.backgroundTertiary

    t24[src.Event.Activated] = function(_) -- line: 482
        -- upvalues: v13 (ref), v20 (copy)
        if not v13 then
            v20(2)
        end
    end

    t20.BackgroundImage = src.createElement("ImageButton", t24)

    local t25 = {
        [src.Ref] = v5
    }
    local customPagesConfig12 = v12.customPagesConfig

    if customPagesConfig12 ~= nil then
        customPagesConfig12 = customPagesConfig12.setTeamPage

        if customPagesConfig12 ~= nil then
            customPagesConfig12 = customPagesConfig12.team2.iconImage
        end
    end

    t25.Image = customPagesConfig12
    t25.Position = UDim2.fromScale(0.5, 0.5)
    t25.AnchorPoint = Vector2.new(0.5, 0.5)
    t25.Size = if not v13 or v19 ~= 2 then UDim2.fromScale(0.9, 0.9) else UDim2.fromScale(1, 1)
    t25.ScaleType = Enum.ScaleType.Stretch
    t25.BackgroundTransparency = 1
    t25.ZIndex = 2
    t20.TeamIconImage = src.createElement("ImageLabel", t25)

    local t26 = {
        [src.Ref] = v7
    }
    local customPagesConfig13 = v12.customPagesConfig

    if customPagesConfig13 ~= nil then
        customPagesConfig13 = customPagesConfig13.setTeamPage

        if customPagesConfig13 ~= nil then
            customPagesConfig13 = customPagesConfig13.team2.foregroundImage
        end
    end

    t26.Image = customPagesConfig13
    t26.Position = UDim2.fromScale(0.5, 0.5)
    t26.AnchorPoint = Vector2.new(0.5, 0.5)
    t26.Size = UDim2.fromScale(1, 1)
    t26.ScaleType = Enum.ScaleType.Stretch
    t26.BackgroundTransparency = 1
    t26.ZIndex = 3
    t20.TeamForeground = src.createElement("ImageLabel", t26)
    t8.Team2 = src.createElement(Empty, t18, t20)
    t6.TeamImages = src.createElement(Empty, t7, t8)

    local v67 = not v13

    if v67 then
        local t27 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.25),
            Size = UDim2.fromScale(0.9, 0.4)
        }
        local t28 = {}
        local v68 = #t28
        local customPagesConfig = v12.customPagesConfig

        if customPagesConfig ~= nil then
            customPagesConfig = customPagesConfig.setTeamPage

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.eventDescription
            end
        end

        local t29 = {
            Text = "<b>" .. tostring(customPagesConfig) .. "</b>",
            TextSize = v13 and 20 or 14,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Font = Enum.Font.GothamBold,
            BorderColor3 = Color3.new(1, 1, 1),
            BorderMode = Enum.BorderMode.Inset,
            TextColor3 = ColorUtil.WHITE,
            RichText = true,
            BackgroundTransparency = 1
        }

        t28[v68 + 1] = src.createElement("TextLabel", t29)
        v67 = src.createFragment({
            EventDescription = src.createElement("Frame", t27, t28)
        })
    end

    local t30 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.25)
    }
    local t31 = {}
    local v69 = #t31

    if v67 then
        t31[v69 + 1] = v67
    end

    local v70 = #t31
    local v71

    if v13 then
        local t32 = {
            CoinsCollected = totalGlobalTeamContribution
        }
        local customPagesConfig = v12.customPagesConfig

        if customPagesConfig ~= nil then
            customPagesConfig = customPagesConfig.setTeamPage

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.eventContributionCurrency
            end
        end

        t32.ContributionCurrencyImage = if customPagesConfig == nil then "" else customPagesConfig
        t32.AppId = "EventTeamSelectedContent"
        v71 = src.createElement(EventTeamSelectedContent, t32)
    else
        v71 = v13
    end

    if v71 then
        t31[v70 + 1] = v71
    end

    local v72 = #t31
    local v73 = not v13

    if v73 then
        local t33 = {}

        if v19 == 1 then
            local customPagesConfig = v12.customPagesConfig

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.setTeamPage

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.team1.name
                end
            end

            t33.Text = "JOIN TEAM " .. tostring(customPagesConfig)
        else
            local customPagesConfig = v12.customPagesConfig

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.setTeamPage

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.team2.name
                end
            end

            t33.Text = "JOIN TEAM " .. tostring(customPagesConfig)
        end

        t33.Font = Enum.Font.GothamBold
        t33.AnchorPoint = Vector2.new(0.5, 0.5)
        t33.Position = UDim2.fromScale(0.5, 0.6)
        t33.Size = UDim2.new(0.5, 0, 0, 32)

        t33.OnClick = function() -- line: 623
            -- upvalues: v12 (copy), v19 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), Players (copy), BedwarsAppIds (copy), default (copy), Theme (copy)
            local v74 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            local CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
            local t34 = {}

            if v19 == 1 then
                local customPagesConfig = v12.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.team1.nameTagIcon
                    end
                end

                t34.Title = "Join Team " .. tostring(customPagesConfig)
            else
                local customPagesConfig = v12.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.team2.nameTagIcon
                    end
                end

                t34.Title = "Join Team " .. tostring(customPagesConfig)
            end

            if v19 == 1 then
                local customPagesConfig = v12.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.team1.teamColor
                    end
                end

                if customPagesConfig == nil then
                    customPagesConfig = ColorUtil.WHITE
                end

                local v75 = ColorUtil.richTextColor(customPagesConfig)
                local customPagesConfig2 = v12.customPagesConfig

                if customPagesConfig2 ~= nil then
                    customPagesConfig2 = customPagesConfig2.setTeamPage

                    if customPagesConfig2 ~= nil then
                        customPagesConfig2 = customPagesConfig2.team1.name
                    end
                end

                t34.Body = "Are you sure you want to join team <font transparency=\"0\" color=\"" .. v75 .. "\"><b>" .. tostring(customPagesConfig2) .. "</b></font>?\n\nOnce selected you will be locked in for the event."
            else
                local customPagesConfig = v12.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.team2.teamColor
                    end
                end

                if customPagesConfig == nil then
                    customPagesConfig = ColorUtil.WHITE
                end

                local v76 = ColorUtil.richTextColor(customPagesConfig)
                local customPagesConfig2 = v12.customPagesConfig

                if customPagesConfig2 ~= nil then
                    customPagesConfig2 = customPagesConfig2.setTeamPage

                    if customPagesConfig2 ~= nil then
                        customPagesConfig2 = customPagesConfig2.team2.name
                    end
                end

                t34.Body = "Are you sure you want to join team <font transparency=\"0\" color=\"" .. v76 .. "\"><b>" .. tostring(customPagesConfig2) .. "</b></font>?\n\nOnce selected you will be locked in for the event."
            end

            t34.PrimaryBtnProps = {
                Text = "Confirm",
                BackgroundColor3 = Theme.backgroundSuccess
            }
            t34.SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.backgroundError
            }

            t34.OnPrimaryBtnClick = function(_) -- line: 705
                -- upvalues: v12 (copy), v19 (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy), default (copy)
                local customPagesConfig = v12.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage

                    if customPagesConfig ~= nil then
                        customPagesConfig = customPagesConfig.globalTeamEventKey
                    end
                end

                local customPagesConfig2

                if v19 == 1 then
                    customPagesConfig2 = v12.customPagesConfig

                    if customPagesConfig2 ~= nil then
                        customPagesConfig2 = customPagesConfig2.setTeamPage

                        if customPagesConfig2 ~= nil then
                            customPagesConfig2 = customPagesConfig2.team1.globalTeamKey
                        end
                    end
                else
                    customPagesConfig2 = v12.customPagesConfig

                    if customPagesConfig2 ~= nil then
                        customPagesConfig2 = customPagesConfig2.setTeamPage

                        if customPagesConfig2 ~= nil then
                            customPagesConfig2 = customPagesConfig2.team2.globalTeamKey
                        end
                    end
                end

                if not customPagesConfig or not customPagesConfig2 then
                    return nil
                end

                default.Client:Get("GlobalTeamsSetTeam"):SendToServer({
                    player = Players.LocalPlayer,
                    globalTeamEventKey = customPagesConfig,
                    globalTeamKey = customPagesConfig2
                })
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.EVENT_APP)
            end

            t34.OnSecondaryBtnClick = function() -- line: 745
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end

            v74:openApp(CONFIRMATION_MODAL, t34)
        end

        t33.CornerRadius = UDim.new(0, 5)
        t33.TextSize = 24
        t33.BackgroundColor3 = Theme.backgroundSuccess
        t33.LayoutOrder = 1
        t33.Selectable = true
        v73 = src.createElement(ButtonComponent, t33)
    end

    if v73 then
        t31[v72 + 1] = v73
    end

    t6.TeamInfo = src.createElement(Empty, t30, t31)

    return src.createFragment({
        EventTeams = src.createElement(Empty, t5, t6)
    })
end

return {
    EventTeams = src2.new(src)(v1)
}
