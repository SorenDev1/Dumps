-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, ShineEffect = out.Button, out.ColorUtil, out.DeviceUtil, out.ShineEffect
local ShineEffectVariation = out.ShineEffectVariation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, TweenService = services.Players, services.RunService, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta
local tweenDisplayTimer

local function v1(p1, p2) -- line: 26
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), ShineEffect (copy), ShineEffectVariation (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Players (copy), RunService (copy), TweenService (copy), ClientSyncEvents (copy), ClientStore (copy), default (copy), Theme (copy), PlaceUtil (copy), MatchEndScreensMeta (copy), tweenDisplayTimer (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(false)
    local v6, v7 = useState(false)
    local v8, v9 = useState(false)
    local userId = p1.store.Party.leader.userId
    local queueType = p1.store.Game.queueType
    local v10 = src2.createRef()
    local v11 = src2.createRef()
    local v12 = if DeviceUtil.isSmallScreen() then 30 else 10
    local v13 = if DeviceUtil.isSmallScreen() then 18 else 20
    local v14 = if DeviceUtil.isSmallScreen() then 50 else 65
    local v15 = if DeviceUtil.isHoarceKat() then nil else KnitClient2.Controllers.MatchController:getCustomMatchConfig()
    local v16 = not not (RunService:IsStudio() or PlaceUtil.isStaging() or not v15)

    useEffect(function() -- line: 51
        -- upvalues: v3 (copy), v7 (copy), v9 (copy), v10 (copy), v11 (copy), DeviceUtil (copy), TweenService (copy), ClientSyncEvents (copy), MatchEndScreensMeta (copy), tweenDisplayTimer (ref)
        local v17 = v10:getValue()
        local v18 = v11:getValue()
        local v19

        local function v20(p3) -- line: 55
            -- upvalues: v18 (copy), v19 (ref), v9 (copy), MatchEndScreensMeta (copy), tweenDisplayTimer (ref)
            local displaySecs = MatchEndScreensMeta[p3].displaySecs

            if displaySecs == nil then
                displaySecs = 0
            end

            v19 = tweenDisplayTimer(displaySecs, v18)
            v9(false)
            task.delay(0.1, function() -- line: 62
                -- upvalues: v9 (copy)
                v9(true)
            end)
        end

        v20(1)
        v7(true)
        ClientSyncEvents.MatchEndScreenEnd:connect(function(_) -- line: 70
            -- upvalues: v19 (ref), v7 (copy)
            local v21 = v19

            if v21 ~= nil then
                v21:Cancel()
            end

            v7(false)
        end)
        ClientSyncEvents.MatchEndScreenStart:connect(function(p5) -- line: 78
            -- upvalues: v20 (copy), v7 (copy)
            v20(p5.matchEndScreenType)
            v7(true)
        end)
        ClientSyncEvents.MatchEndScreenStart:connect(function(p6) -- line: 83
            -- upvalues: v3 (copy)
            if p6.matchEndScreenType ~= 7 then
                return nil
            end

            v3(true)
        end)
        task.spawn(function() -- line: 90
            -- upvalues: v17 (copy), DeviceUtil (copy), TweenService (copy)
            if DeviceUtil.isHoarceKat() then
                task.wait(0.5)
            end

            TweenService:Create(v17, TweenInfo.new(0.25, Enum.EasingStyle.Cubic), {
                Position = UDim2.fromScale(0.5, 1)
            }):Play()
        end)
    end, {})

    local t1 = {
        Size = UDim2.new(1, 0, 0, v14),
        AnchorPoint = Vector2.new(0.5, 1)
    }

    t1.Position = UDim2.fromScale(0.5, 1) + UDim2.fromOffset(0, v14)
    t1.BorderSizePixel = 0
    t1.BackgroundTransparency = 0
    t1.BackgroundColor3 = ColorUtil.hexColor(1710618)
    t1[src2.Ref] = v10

    local t2 = {
        DisplayTimer = src2.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 5)
        }, {
            DisplayTimerProgress = src2.createElement("Frame", {
                [src2.Ref] = v11,
                Size = UDim2.fromScale(0, 1),
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.backgroundPrimary,
                ZIndex = 101,
                Visible = not v2
            })
        })
    }
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        ZIndex = 100,
        Size = UDim2.new(1, 0, 1, -20),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, v12, 0.5, 0)
    }
    local t4 = {
        src2.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        NextButton = src2.createElement(Button, {
            LayoutOrder = 1,
            Text = "<b>" .. (if not v2 then "NEXT" elseif v4 then "HIDE SUMMARY" else "VIEW SUMMARY") .. "</b>",
            BackgroundColor3 = Theme.Gray,
            Size = UDim2.fromScale(0.28, 1),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            OnClick = function() -- OnClick | line: 148
                -- upvalues: v2 (copy), v4 (copy), v5 (copy), v8 (copy), KnitClient (copy), ClientStore (copy)
                if v2 then
                    if v4 then
                        ClientStore:dispatch({
                            type = "SetMatchEndSummaryVisible",
                            visible = false
                        })
                        v5(false)
                    else
                        ClientStore:dispatch({
                            type = "SetMatchEndSummaryVisible",
                            visible = true
                        })
                        v5(true)
                    end
                elseif v8 then
                    KnitClient.Controllers.MatchEndController:skipCurrDisplay()
                end
            end,
            TextLabel = {
                TextScaled = false,
                TextSize = v13
            },
            CornerRadius = UDim.new(0, 6),
            Visible = v6 or v2
        }, {
            src2.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    }
    local v22 = #t4

    v16 = v16 and not not (DeviceUtil.isHoarceKat() or not KnitClient.Controllers.SpectateController:isObserver(Players.LocalPlayer)) and src2.createFragment({
        HonorButton = src2.createElement(Button, {
            Text = "<b>HONOR</b>",
            LayoutOrder = 2,
            BackgroundColor3 = Theme.Gray,
            Size = UDim2.fromScale(0.28, 1),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            OnClick = function() -- OnClick | line: 191
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.HonorController:toggleGui(true)
            end,
            TextLabel = {
                TextScaled = false,
                TextSize = v13
            },
            CornerRadius = UDim.new(0, 6),
            Visible = v6 or v2
        }, {
            src2.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    })

    if v16 then
        t4[v22 + 1] = v16
    end

    t2.LeftButtons = src2.createElement("Frame", t3, t4)
    t2.RightButtons = src2.createElement("Frame", {
        BackgroundTransparency = 1,
        ZIndex = 100,
        Size = UDim2.new(1, 0, 1, -20),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -v12, 0.5, 0)
    }, {
        src2.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        LobbyButton = src2.createElement(Button, {
            Text = "<b>LOBBY</b>",
            LayoutOrder = 1,
            BackgroundColor3 = Theme.backgroundSecondary,
            Size = UDim2.fromScale(0.28, 1),
            OnClick = function() -- OnClick | line: 230
                -- upvalues: default (copy)
                default.Client:Get("TeleportToLobby"):SendToServer()
            end,
            TextLabel = {
                TextScaled = false,
                TextSize = v13
            },
            CornerRadius = UDim.new(0, 6)
        }, {
            src2.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        }),
        PlayAgainButton = src2.createElement("ImageButton", {
            Size = UDim2.fromScale(0.344, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            [src2.Event.Activated] = function() -- line: 250
                -- upvalues: userId (copy), queueType (copy), Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy)
                if not DeviceUtil.isHoarceKat() then
                    if userId == Players.LocalPlayer.UserId then
                        KnitClient2.Controllers.QueueController:joinQueue(queueType)

                        return
                    end

                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "Only the Party Leader can enter the queue."
                    })
                end

                return nil
            end
        }, {
            src2.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src2.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4.65,
                DominantAxis = "Height"
            }),
            src2.createElement(ShineEffect, {
                Loop = false,
                OnHover = true,
                Color = ColorUtil.WHITE,
                Variation = ShineEffectVariation.solid
            }),
            src2.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromRGB(54, 235, 94), Color3.fromRGB(0, 186, 99))
            }),
            src2.createElement("TextLabel", {
                Text = "<b>PLAY AGAIN</b>",
                Font = "Roboto",
                BackgroundTransparency = 1,
                RichText = true,
                Size = UDim2.fromScale(0.7, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = ColorUtil.WHITE,
                TextSize = v13
            })
        })
    })

    return src2.createElement("Frame", t1, t2)
end

function tweenDisplayTimer(p7, p8) -- line: 295
    -- upvalues: TweenService (copy)
    local v23 = TweenService:Create(p8, TweenInfo.new(p7 - 0.01, Enum.EasingStyle.Linear), {
        Size = UDim2.fromScale(1, 1)
    })

    v23:Play()
    v23.Completed:Connect(function() -- line: 300
        -- upvalues: p8 (copy)
        p8.Size = UDim2.fromScale(0, 1)
    end)

    return v23
end

local v24

local function LobbyControlsWrapper(p9) -- line: 306
    -- upvalues: src2 (copy), v24 (ref)
    return src2.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 150,
        ScreenInsets = Enum.ScreenInsets.None
    }, {
        src2.createElement(v24, {
            store = p9.store,
            DisableViewSummary = p9.DisableViewSummary
        })
    })
end

v24 = src3.new(src2)(v1)

return {
    LobbyControlsWrapper = LobbyControlsWrapper,
    LobbyControls = v24
}
