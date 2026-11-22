-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, ShineEffect, ShineEffectVariation = out.Padding, out.ShineEffect, out.ShineEffectVariation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local CustomMatchTeamButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "creative", "custom-match", "custom-match-team-button").CustomMatchTeamButton
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local HotbarKitViewport = RuntimeLib.import(script, script.Parent.Parent, "kit", "hotbar-kit-viewport").HotbarKitViewport

local function v1(p1, p2) -- line: 29
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), ShineEffect (copy), ShineEffectVariation (copy), KnitClient (copy), QueueState (copy), src (copy), Players (copy), RunService (copy), CustomMatchTeamButton (copy), ClientStore (copy), BedwarsAppIds (copy), QueueMeta (copy), default (copy), Theme (copy), PlaceUtil (copy), HotbarKitViewport (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4, v5 = useState(false)
    local v6, v7 = useState(not not RunService:IsStudio())
    local v8 = if p1.QueueType then QueueMeta[p1.QueueType] else nil
    local v9

    if Players.LocalPlayer then
        v9 = p1.QueueType ~= nil

        if p1.PartyQueueState ~= QueueState.NONE then
            v9 = false
        end

        if p1.QueueType and (if v8 == nil then v8 else v8.disabled) then
            v9 = false
        end
    else
        v9 = true
    end

    local v10 = if DeviceUtil.isHoarceKat() then nil else KnitClient.Controllers.MatchController:getCustomMatchConfig()
    local v11 = v10 and Players.LocalPlayer.UserId == v10.hostUserId
    local v12 = not not (RunService:IsStudio() or PlaceUtil.isStaging() or not v10)

    useEffect(function() -- line: 72
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        v3(KnitClient.Controllers.SpectateUIController:getButtonsVisibility())

        local connection = KnitClient.Controllers.SpectateUIController.buttonVisibilityUpdate:Connect(function(p3) -- line: 77
            -- upvalues: v3 (copy)
            v3(p3)
        end)

        v5(Players.LocalPlayer:GetAttribute("SpectatorAllowPickTeam") == true)
        Players.LocalPlayer:GetAttributeChangedSignal("SpectatorAllowPickTeam"):Connect(function() -- line: 82
            -- upvalues: v5 (copy), Players (copy)
            v5(Players.LocalPlayer:GetAttribute("SpectatorAllowPickTeam") == true)
        end)
        v7(Players.LocalPlayer:GetAttribute("Eliminated") == true)
        Players.LocalPlayer:GetAttributeChangedSignal("Eliminated"):Connect(function() -- line: 88
            -- upvalues: v7 (copy), Players (copy)
            v7(Players.LocalPlayer:GetAttribute("Eliminated") == true)
        end)

        return function() -- line: 92
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Modal = true,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.7 or 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 3)
        })
    }
    local v13 = #t2
    local t3 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            HorizontalFlex = "SpaceBetween",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.01, 0)
        })
    }
    local v14 = #t4

    if v2 then
        if v9 then
            if v10 ~= nil then
                v9 = false
            else
                v9 = src.createFragment({
                    src.createElement("ImageButton", {
                        Size = UDim2.fromScale(0.344, 1.4),
                        BackgroundColor3 = ColorUtil.WHITE,
                        BorderSizePixel = 0,
                        LayoutOrder = 6,
                        [src.Event.Activated] = function() -- line: 135
                            -- upvalues: p1 (copy), Flamework (copy), KnitClient (copy), Players (copy)
                            if p1.PartyLeaderUserId ~= Players.LocalPlayer.UserId then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                                    message = "Only the Party Leader can enter the queue."
                                })

                                return nil
                            end

                            KnitClient.Controllers.QueueController:joinQueue(p1.QueueType)
                        end
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 4.65,
                            DominantAxis = "Height"
                        }),
                        src.createElement(ShineEffect, {
                            Loop = false,
                            OnHover = true,
                            Color = ColorUtil.WHITE,
                            Variation = ShineEffectVariation.solid
                        }),
                        src.createElement("UIStroke", {
                            Thickness = 2,
                            Color = Color3.fromRGB(114, 255, 120)
                        }, {
                            src.createElement("UIGradient", {
                                Rotation = -90,
                                Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 1)
                                })
                            })
                        }),
                        src.createElement("UIGradient", {
                            Rotation = 90,
                            Color = ColorSequence.new(Color3.fromRGB(35, 218, 53), Color3.fromRGB(54, 235, 94))
                        }),
                        Content = src.createElement(Empty, {
                            Size = UDim2.fromScale(1, 1)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = "Horizontal",
                                VerticalAlignment = "Center",
                                HorizontalAlignment = "Center"
                            }),
                            src.createElement(Padding, {
                                Padding = UDim.new(0, 6)
                            }),
                            src.createElement("TextLabel", {
                                Text = "<b>PLAY AGAIN</b>",
                                Font = "Roboto",
                                TextSize = 18,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                RichText = true,
                                Size = UDim2.fromScale(0.7, 0.75),
                                TextColor3 = ColorUtil.WHITE
                            })
                        })
                    })
                })
            end
        end
    else
        v9 = v2
    end

    if v9 then
        t4[v14 + 1] = v9
    end

    local v15 = #t4
    local v16 = v2 and v11 and src.createFragment({
        src.createElement(Button, {
            Text = "<b>RESTART</b>",
            LayoutOrder = 8,
            Size = UDim2.fromScale(0.28, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 201
                -- upvalues: Flamework (copy), default (copy)
                default.Client:GetNamespace("CustomMatches"):Get("RestartCustomMatch"):CallServerAsync():expect()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Restarting match..."
                })
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    })

    if v16 then
        t4[v15 + 1] = v16
    end

    local v17 = #t4
    local v18 = v2 and src.createFragment({
        src.createElement(Button, {
            Text = "<b>LOBBY</b>",
            LayoutOrder = 2,
            BackgroundColor3 = Theme.mcRed,
            Size = UDim2.fromScale(0.28, 1),
            OnClick = function() -- OnClick | line: 224
                -- upvalues: default (copy)
                default.Client:Get("TeleportToLobby"):SendToServer()
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    })

    if v18 then
        t4[v17 + 1] = v18
    end

    local v19 = #t4
    local v20 = v2 and src.createElement(Button, {
        Text = "<b>KITS</b>",
        LayoutOrder = 10,
        OnClick = function() -- OnClick | line: 241
            -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
                SelectedKit = ClientStore:getState().Bedwars.kit
            })
        end,
        Size = UDim2.fromScale(0.28, 1)
    }, {
        src.createElement(HotbarKitViewport, {
            store = p1.store,
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.02, 0.48)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
    })

    if v20 then
        t4[v19 + 1] = v20
    end

    local v21 = #t4
    local v22 = v2 and v6 and v12 and src.createFragment({
        src.createElement(Button, {
            Text = "<b>HONOR</b>",
            LayoutOrder = 11,
            Size = UDim2.fromScale(0.28, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 269
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.HonorController:toggleGui(true)
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    })

    if v22 then
        t4[v21 + 1] = v22
    end

    t2.SpectatorBar = src.createElement(Empty, t3, t4)

    local v23 = v4 and v8

    if v23 then
        local Teams = p1.Teams
        local v24 = table.create(#Teams)

        for v25, v26 in Teams do
            local v27 = v25 - 1

            v24[v25] = src.createElement(CustomMatchTeamButton, {
                AppId = "CustomMatchTeamButton_" .. v26.id,
                Team = v26,
                QueueMeta = v8,
                LayoutOrder = v27
            })
        end

        local t7 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1)
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.02, 0)
            })
        }
        local v28 = #t8

        for v29, v30 in v24 do
            t8[v28 + v29] = v30
        end

        v23 = src.createFragment({
            ["Team Selection Bar"] = src.createElement(Empty, t7, t8)
        })
    end

    if v23 then
        t2[v13 + 1] = v23
    end

    return src.createElement("ImageButton", t1, t2)
end

local v31 = src2.new(src)(v1)

return {
    HotbarSpectatorSection = src3.connect(function(p4, p5) -- line: 328
        local t9 = {}

        for v32, v33 in p5 do
            t9[v32] = v33
        end

        t9.store = p4
        t9.PartyLeaderUserId = p4.Party.leader.userId
        t9.PartyQueueState = p4.Party.queueState
        t9.QueueType = p4.Game.queueType
        t9.Teams = p4.Game.teams

        return t9
    end)(v31)
}
