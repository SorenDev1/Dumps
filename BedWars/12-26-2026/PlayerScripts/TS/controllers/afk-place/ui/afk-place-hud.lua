-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, RandomUtil = out.ColorUtil, out.DeviceUtil, out.Empty, out.RandomUtil
local ScaleComponent = out.ScaleComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players, RunService, TweenService = services.MarketplaceService, services.Players, services.RunService, services.TweenService
local Workspace = services.Workspace
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AFKHeader = RuntimeLib.import(script, script.Parent, "components", "afk-place-header").AFKHeader
local AfkPlacePerksContainer = RuntimeLib.import(script, script.Parent, "components", "afk-place-perks-container").AfkPlacePerksContainer
local AfkPlaceProgressBar = RuntimeLib.import(script, script.Parent, "components", "afk-place-progress-bar").AfkPlaceProgressBar
local AfkPlaceReturnButton = RuntimeLib.import(script, script.Parent, "components", "afk-place-return-button").AfkPlaceReturnButton
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v2(p1, p2) -- line: 29
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), RandomUtil (copy), ScaleComponent (copy), v1 (copy), Maid (copy), src (copy), MarketplaceService (copy), Players (copy), RunService (copy), TweenService (copy), Workspace (copy), AfkPlaceUtils (copy), QueueMeta (copy), Gamepass (copy), default (copy), AFKHeader (copy), AfkPlacePerksContainer (copy), AfkPlaceProgressBar (copy), AfkPlaceReturnButton (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5, v6 = useState(false)
    local v7, v8 = useState(false)
    local v9, v10 = useState(nil)
    local v11 = src.createRef()
    local v12 = src.createRef()
    local v13 = src.createRef()
    local v14 = src.createRef()
    local v15 = src.createRef()
    local v16 = src.createRef()

    local function v17(p3) -- line: 42
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p3 then
            return nil
        end

        local v18 = TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        })

        v18:Play()

        return v18
    end

    local function v19(p4, p5) -- line: 53
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p4 then
            return nil
        end

        local v21 = TweenService:Create(p4, TweenInfo.new(AfkPlaceUtils.Tween.loadingScreenTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = if p5 then UDim2.new(0, 0, -1.4, 0) else UDim2.new(0, 0, 0, 0)
        })

        v21:Play()

        return v21
    end

    local function v22(p6, p7) -- line: 63
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p6 then
            return nil
        end

        local v24 = TweenService:Create(p6, TweenInfo.new(AfkPlaceUtils.Tween.loadingScreenTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = if p7 then UDim2.new(0, 0, -1.6, 0) else UDim2.new(0, 0, -0.2, 0)
        })

        v24:Play()

        return v24
    end

    local function v25(p8) -- line: 73
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p8 then
            return nil
        end

        local v26 = TweenService:Create(p8, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 0,
            TextStrokeTransparency = 1
        })

        v26:Play()

        return v26
    end

    local function v27(p9) -- line: 84
        -- upvalues: TweenService (copy)
        if not p9 then
            return nil
        end

        local v28 = TweenService:Create(p9, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
            Rotation = 360
        })

        v28:Play()

        return v28
    end

    local function v29(p10) -- line: 94
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p10 then
            return nil
        end

        local v30 = TweenService:Create(p10, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0
        })

        v30:Play()

        return v30
    end

    useEffect(function() -- line: 104
        -- upvalues: v3 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v19 (copy), v22 (copy), v25 (copy), v27 (copy), v29 (copy)
        local v31 = v13:getValue()
        local v32 = v14:getValue()
        local v33 = v15:getValue()
        local v34 = v12:getValue()
        local v35 = v16:getValue()

        if not (v3 and v31 and v34) then
            return
        end

        v27(v33)
        v31.BackgroundTransparency = 0
        v34.BackgroundTransparency = 0
        v17(v35).Completed:Connect(function() -- line: 114
            -- upvalues: v31 (copy), v32 (copy), v33 (copy), v34 (copy), v19 (copy), v22 (copy), v25 (copy), v29 (copy)
            task.wait(0.3)
            v19(v34)
            v22(v31).Completed:Connect(function() -- line: 117
                -- upvalues: v31 (copy), v32 (copy), v33 (copy), v34 (copy), v19 (copy), v22 (copy), v25 (copy), v29 (copy)
                task.wait(0.3)
                v19(v34, true)
                v22(v31, true).Completed:Connect(function() -- line: 120
                    -- upvalues: v31 (copy), v32 (copy), v33 (copy), v34 (copy), v25 (copy), v29 (copy)
                    v25(v32)
                    v29(v33)
                    v31.BackgroundTransparency = 1
                    v34.BackgroundTransparency = 1
                end)
            end)
        end)
    end, { v3 })
    useEffect(function() -- line: 131
        -- upvalues: v6 (copy), v8 (copy), DeviceUtil (copy), MarketplaceService (copy), Players (copy), Gamepass (copy), default (copy)
        local v36

        if DeviceUtil.isHoarceKat() then
            v36 = true
        else
            v36 = default.Client:Get("IsVip"):CallServer()

            if v36 == nil then
                v36 = false
            end
        end

        v6(v36)

        local connection = if not v36 then MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(p11, p12, p13) -- line: 147
            -- upvalues: v6 (copy), Players (copy), Gamepass (copy)
            if p13 and p11 == Players.LocalPlayer and p12 == Gamepass.VIP then
                v6(true)
            end
        end) else nil
        local connection2, v37

        v37 = if DeviceUtil.isHoarceKat() then true else Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium
        v8(v37)

        if not v37 then
            connection2 = MarketplaceService.PromptPremiumPurchaseFinished:Connect(function() -- line: 158
                -- upvalues: v8 (copy), Players (copy)
                v8(Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium)
            end)
        end

        return function() -- line: 162
            -- upvalues: connection (copy), connection2 (ref)
            if connection ~= nil then
                connection:Disconnect()
            end

            local connection3 = connection2

            if connection3 ~= nil then
                connection3:Disconnect()
            end
        end
    end, {})
    useEffect(function() -- line: 174
        -- upvalues: v10 (copy), v11 (copy), RandomUtil (copy), v1 (copy), Maid (copy), RunService (copy), TweenService (copy), QueueMeta (copy)
        local v38 = v11:getValue()

        if not v38 then
            return nil
        end

        local v39 = v1.values(QueueMeta)

        local function v40(p14) -- line: 182
            local backgroundImageRender = p14.backgroundImageRender

            if backgroundImageRender ~= nil then
                backgroundImageRender = backgroundImageRender[1]
            end

            return backgroundImageRender
        end

        local t3 = {}
        local n1 = 0

        for v41, v42 in v39 do
            local _ = v41 - 1
            local backgroundImageRender = v42.backgroundImageRender

            if backgroundImageRender ~= nil then
                backgroundImageRender = backgroundImageRender[1]
            end

            if backgroundImageRender ~= nil then
                n1 += 1
                t3[n1] = backgroundImageRender
            end
        end

        local v43 = RandomUtil.shuffleArray(t3)

        v10(v43[1])

        local v44 = Maid.new()
        local v45 = if RunService:IsStudio() then 5 else 60

        v44:GiveTask(task.spawn(function() -- line: 205
            -- upvalues: v38 (copy), v43 (copy), v44 (copy), v45 (copy), v10 (copy), TweenService (copy)
            local n2 = 0

            while true do
                local v46 = task.wait(v45)

                if v46 ~= 0 and v46 == v46 and v46 then
                    local v47 = n2 + 1
                    local v48 = v43[n2 % #v43 + 1]

                    v38.Image = v48
                    v38.ImageTransparency = 1

                    local v49 = TweenService:Create(v38, TweenInfo.new(1), {
                        ImageTransparency = 0.94
                    })

                    v49:Play()
                    v44:GiveTask(v49.Completed:Once(function() -- line: 222
                        -- upvalues: v48 (copy), v49 (copy), v10 (copy)
                        v10(v48)
                        v49:Destroy()
                    end))
                    v44:GiveTask(function() -- line: 226
                        -- upvalues: v49 (copy)
                        v49:Cancel()
                        v49:Destroy()
                    end)
                    n2 = v47
                    continue
                end

                break
            end
        end))

        return function() -- line: 232
            -- upvalues: v44 (copy)
            v44:Destroy()
        end
    end, {})

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize
    end

    local v50 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.X
    local v51 = if v50 ~= 0 and v50 == v50 and v50 then CurrentCamera.X * (if DeviceUtil.isSmallScreen() then 0.75 else 0.65) else 1280
    local v52 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.Y
    local v53 = 750

    if v52 ~= 0 and v52 == v52 and v52 then
        local Y = CurrentCamera.Y

        if DeviceUtil.isSmallScreen() then
        end

        v53 = Y * 0.9
    end

    local t4 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true
    }
    local t5 = {
        GradientBottomGlow = src.createElement("Frame", {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(109, 114, 188))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.8)
                })
            })
        })
    }
    local v54 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ScaleType = Enum.ScaleType.Crop
    }

    t6.Image = if v9 == nil then images.queue.backgrounds.queue_pvp_arena_background_render else v9
    t6.BackgroundTransparency = 0
    t6.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
    t6.BorderSizePixel = 0
    t6.ImageTransparency = 0.94
    t6[src.Ref] = v11
    t5.ImageBackground = src.createElement("ImageLabel", t6)

    local t7 = {
        Size = UDim2.fromOffset(v51, v53),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t8 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(v51, v53)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalFlex = "SpaceEvenly"
        }),
        src.createElement(AFKHeader, {
            AppId = "AFK Header",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.2),
            AfkStartTime = p1.DailyAfkTime,
            ReturnButtonPressed = v3,
            MountedStartTime = p1.MountStartTime
        }),
        Section = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.08)
        }, {
            src.createElement("TextLabel", {
                Text = "Welcome! Staying AFK will automatically earn you <b>Rewards</b> 🎁\nThe Afk Area will automatically rejoin you every <b>18 minutes</b> ♻️",
                TextTransparency = 0.2,
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Regular),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE
            })
        })
    }
    local _ = #t8
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.35)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 10)
        }),
        src.createElement("TextLabel", {
            Text = "REWARDS",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 14 or 24),
            FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
            Font = AfkPlaceUtils.Theme.font,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 32
            })
        })
    }
    local v56 = #t12
    local t13 = {
        MountStartTime = p1.MountStartTime,
        BattlePassDto = p1.BattlePassDto,
        AfkStartTime = p1.DailyAfkTime,
        AfkCoinStart = p1.AfkCoinStart,
        BedCoinStart = p1.BedCoinStart,
        ReturnButtonPressed = v3,
        isVip = v5,
        isPremium = v7 ~= nil and v7
    }

    t12[v56 + 1] = src.createElement(AfkPlaceProgressBar, t13)
    t8.Section2 = src.createElement(Empty, t9, t12)
    t8.Section3 = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.135)
    }, {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 10)
        }),
        src.createElement("TextLabel", {
            Text = "EARN MORE WHILE AFK!",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 14 or 24),
            FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
            Font = AfkPlaceUtils.Theme.font,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 32
            })
        }),
        src.createElement(AfkPlacePerksContainer, {
            LayoutOrder = 6,
            Size = UDim2.fromScale(0.5, 1),
            isVip = v5,
            isPremium = v7
        })
    })
    t5.Content = src.createElement(Empty, t7, t8)
    t5[v54 + 1] = src.createElement(AfkPlaceReturnButton, {
        Text = "Lobby",
        OnClick = function() -- OnClick | line: 411
            -- upvalues: v4 (copy), default (copy)
            v4(true)
            default.Client:Get("TeleportToLobby"):SendToServer()
        end,
        ReturnButtonPressed = v3
    })

    return src.createFragment({
        AFKGui = src.createElement("ScreenGui", t4, t5)
    })
end

local v59 = src2.new(src)(v2)

return {
    AfkPlaceHud = src3.connect(function(_, p16) -- line: 422
        local t18 = {}

        for v60, v61 in p16 do
            t18[v60] = v61
        end

        return t18
    end)(v59)
}
