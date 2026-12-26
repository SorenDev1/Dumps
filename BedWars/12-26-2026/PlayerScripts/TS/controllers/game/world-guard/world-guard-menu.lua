-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Button, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.Button, out.ColorUtil, out.DeviceUtil
local Empty, OfflinePlayerUtil, SlideIn, WidgetComponent = out.Empty, out.OfflinePlayerUtil, out.SlideIn, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), SlideIn (copy), WidgetComponent (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), HostPanelSetting (copy), HostPanelTextBox (copy), AutoCompleteSearchbar (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2

    if DeviceUtil.isHoarceKat() then
        v2 = {
            OfflinePlayerUtil.Dummy.oiogy,
            OfflinePlayerUtil.Dummy.spleenhook,
            OfflinePlayerUtil.Dummy.SnickTrix
        }
    else
        local Players2 = Players:GetPlayers()

        local function v3(p3) -- line: 29
            -- upvalues: OfflinePlayerUtil (copy)
            return OfflinePlayerUtil.getOfflinePlayer(p3)
        end

        v2 = table.create(#Players2)

        for v5, player in Players2 do
            local _ = v5 - 1

            v2[v5] = OfflinePlayerUtil.getOfflinePlayer(player)
        end
    end

    local v6, v7 = useState(v2)
    local v8, v9 = useState(p1.AddedOfflinePlayers)
    local v10, v11 = useState(p1.RegionId)

    local function v12(p4, p5) -- line: 46
        -- upvalues: v2 (ref), v7 (copy)
        if p4 == "" then
            return v7(v2)
        end

        local t1 = {}
        local n1 = 0

        for v13, v14 in v2 do
            local _ = v13 - 1
            local displayName = v14.displayName
            local v15 = table.find(p5, displayName) ~= nil

            if not v15 then
                local name = v14.name

                v15 = table.find(p5, name) ~= nil
            end

            if v15 == true then
                n1 += 1
                t1[n1] = v14
            end
        end

        v7(t1)
    end

    local v16

    local function v17(p6, p7) -- line: 75
        -- upvalues: v16 (ref)
        local t2 = {}

        for v18, v19 in p6 do
            local v20 = v18 - 1

            table.insert(t2, (v16(v19, v20, p7)))
        end

        return t2
    end

    v16 = function(p8, p9, p10) -- line: 87
        -- upvalues: v8 (copy), v9 (copy), Button (copy), ColorUtil (copy), Empty (copy), KnitClient (copy), src (copy), Theme (copy)
        local v22 = KnitClient.Controllers.CustomMatchController.playerAvatarImages[p8.userId]

        return src.createFragment({
            PlayerRow = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = Theme.backgroundPrimary,
                LayoutOrder = p9
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.12, 0)
                }),
                src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIPadding", {
                        PaddingTop = UDim.new(0.15, 0),
                        PaddingBottom = UDim.new(0.15, 0),
                        PaddingLeft = UDim.new(0.03, 0),
                        PaddingRight = UDim.new(0.03, 0)
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 12)
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(0.4, 1)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            VerticalAlignment = "Center",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0.05, 0)
                        }),
                        src.createElement("ImageLabel", {
                            LayoutOrder = 1,
                            ScaleType = "Fit",
                            SizeConstraint = "RelativeYY",
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            Image = v22
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(100, 0)
                            })
                        }),
                        src.createElement(Empty, {
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(0.76, 1)
                        }, {
                            src.createElement("UIListLayout", {
                                FillDirection = "Vertical",
                                VerticalAlignment = "Center",
                                SortOrder = "LayoutOrder",
                                Padding = UDim.new(0.05, 0)
                            }),
                            src.createElement(Empty, {
                                LayoutOrder = 1,
                                Size = UDim2.fromScale(1, 0.55)
                            }, {
                                src.createElement("UIListLayout", {
                                    FillDirection = "Horizontal",
                                    SortOrder = "LayoutOrder",
                                    Padding = UDim.new(0.03, 0)
                                }),
                                src.createElement("TextLabel", {
                                    TextScaled = true,
                                    RichText = true,
                                    Font = "Roboto",
                                    TextXAlignment = "Left",
                                    TextYAlignment = "Center",
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    AutoLocalize = false,
                                    Position = UDim2.fromScale(0, 0),
                                    Size = UDim2.fromScale(1, 1),
                                    Text = "<b>" .. p8.displayName .. "</b>",
                                    TextColor3 = ColorUtil.WHITE
                                }, {
                                    src.createElement("UITextSizeConstraint", {
                                        MaxTextSize = 18
                                    })
                                })
                            }),
                            src.createElement("TextLabel", {
                                TextScaled = true,
                                RichText = true,
                                Font = "Roboto",
                                TextXAlignment = "Left",
                                TextYAlignment = "Center",
                                TextTransparency = 0.3,
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                AutoLocalize = false,
                                Size = UDim2.fromScale(1, 0.4),
                                Text = "@" .. p8.name,
                                TextColor3 = ColorUtil.WHITE
                            }, {
                                src.createElement("UITextSizeConstraint", {
                                    MaxTextSize = 16
                                })
                            })
                        })
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 2,
                        Size = UDim2.new(0.6, -12, 1, 0)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            HorizontalAlignment = "Right",
                            VerticalAlignment = "Center",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0, 8)
                        }),
                        RemoveButton = src.createElement(Button, {
                            Text = "Remove",
                            ZIndex = 2,
                            CornerRadius = UDim.new(0.12, 0),
                            Size = UDim2.fromScale(0.4, 1),
                            TextLabel = {
                                ZIndex = 2,
                                Font = Enum.Font.ArialBold,
                                Size = UDim2.fromScale(0.95, 0.65)
                            },
                            BackgroundColor3 = Color3.fromRGB(212, 57, 59),
                            OnClick = function() -- OnClick | line: 217
                                -- upvalues: p8 (copy), p10 (copy), v8 (copy), v9 (copy), KnitClient (copy)
                                if not KnitClient.Controllers.WorldGuardController:requestRemovePlayer(p10, p8.userId) then
                                    return
                                end

                                local t9 = {}
                                local n2 = 0

                                for v27, v28 in v8 do
                                    local _ = v27 - 1

                                    if v28.userId ~= p8.userId == true then
                                        n2 += 1
                                        t9[n2] = v28
                                    end
                                end

                                v9(t9)
                            end
                        })
                    })
                })
            })
        })
    end

    useEffect(function() -- line: 243
        -- upvalues: p1 (copy), Flamework (copy), DeviceUtil (copy), Maid (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v29 = Maid.new()
        local v30 = true

        v29:GiveTask(function() -- line: 249
            -- upvalues: v30 (ref)
            v30 = false

            return v30
        end)

        local Character = Players.LocalPlayer.Character

        task.delay(0.1, function() -- line: 255
            -- upvalues: v29 (copy), v30 (ref), Character (copy), p1 (copy), Flamework (copy)
            local v31 = Character

            if Character ~= nil then
                v31 = Character:FindFirstChildWhichIsA("Humanoid")
            end

            if v30 and v31 then
                v29:GiveTask(v31:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 262
                    -- upvalues: p1 (copy), Flamework (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                end))
            end
        end)
        task.delay(0.1, function() -- line: 268
            -- upvalues: v30 (ref), Character (copy), p1 (copy), Flamework (copy)
            local v32 = Character

            if Character ~= nil then
                v32 = Character.PrimaryPart

                if v32 ~= nil then
                    v32 = v32.Position
                end
            end

            if v32 then
                while true do
                    local v33 = task.wait(0.05)

                    if v33 ~= 0 and v33 == v33 then
                        v33 = v33 and v30
                    end

                    if v33 ~= 0 and v33 == v33 and v33 then
                        local PrimaryPart = Character.PrimaryPart

                        if PrimaryPart ~= nil then
                            PrimaryPart = PrimaryPart.Position
                        end

                        if PrimaryPart then
                            if ((PrimaryPart - v32) * Vector3.new(1, 0.3, 1)).Magnitude > 1 then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)

                                return nil
                            end

                            continue
                        end

                        break
                    end

                    return
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
            end

            return nil
        end)

        return function() -- line: 305
            -- upvalues: v29 (copy)
            v29:DoCleaning()
        end
    end)

    local t10 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t11 = {}
    local v34 = #t11
    local t12 = {}
    local _ = #t12
    local t13 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.25, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.7, 0.5)
    }
    local t14 = {}
    local v35 = #t14
    local t15 = {
        ClipsDescendents = false,
        Title = "World Guard Menu",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 334
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5)
        })
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 10)
        }),
        SpacerFrame = src.createElement(Empty, {
            LayoutOrder = 0
        })
    }
    local v36 = #t16
    local t17 = {
        Name = "Region Name",
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.11),
        LeftSize = UDim2.fromScale(0.27, 1),
        RightSize = UDim2.fromScale(0.73, 1)
    }
    local t18 = {}
    local v37 = #t18
    local t19 = {
        Text = v10
    }

    t19.PlaceholderText = if v10 == nil then "" else v10
    t19.NumbersOnly = false
    t19.MaxCharacters = 16

    t19.OnFocusLost = function(p11) -- line: 375
        -- upvalues: v10 (copy), v11 (copy), KnitClient (copy)
        if p11 == "" or #p11 < 2 then
            return nil
        end

        if KnitClient.Controllers.WorldGuardController:requestRenameRegion(v10, p11) then
            v11(p11)
        end
    end

    t18[v37 + 1] = src.createElement(HostPanelTextBox, t19)
    t18[v37 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.12, 0)
    })
    t16["Region Name"] = src.createElement(HostPanelSetting, t17, t18)

    local t20 = {
        Size = UDim2.fromScale(1, 0.11)
    }

    local function v38(p12, p13) -- line: 392
        table.insert(p12, {
            key = p13.displayName,
            aliases = { p13.name }
        })

        return p12
    end

    local t22 = {}

    for i = 1, #v2 do
        local v39 = v2[i]
        local _ = i - 1

        table.insert(t22, {
            key = v39.displayName,
            aliases = { v39.name }
        })
    end

    t20.Items = t22
    t20.InputText = ""
    t20.OnTextChange = v12
    t20.PlaceHolderText = "Add Player"

    t20.OnFocusLost = function(p14) -- line: 412
        -- upvalues: v6 (copy), v8 (copy), v9 (copy), v10 (copy), Flamework (copy), KnitClient (copy)
        if not p14 then
            return nil
        end

        if #v6 == 0 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "[WG]: No online player was found."
            })

            return nil
        end

        local v40 = v6[1]

        if KnitClient.Controllers.WorldGuardController:requestAddPlayer(v10, v40.userId) and table.find(v8, v40) == nil then
            local t24 = {}
            local v41 = #t24
            local v42 = #v8

            table.move(v8, 1, v42, v41 + 1, t24)
            t24[v41 + v42 + 1] = v40
            v9(t24)
        end

        KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
    end

    t20.LayoutOrder = 2
    t16.Searchbar = src.createElement(AutoCompleteSearchbar, t20)

    local t25 = {
        AdditionalSpace = 40,
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = if DeviceUtil.isMobileControls() then UDim2.new(1, 0, 0.4, 0) else UDim2.new(1, 0, 0.52, 0)
        }
    }
    local t27 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 4)
        })
    }
    local v43 = #t27

    for v44, v45 in v17(v8, v10) do
        t27[v43 + v44] = v45
    end

    t16[v36 + 1] = src.createElement(AutoCanvasScrollingFrame, t25, t27)
    t16["Delete Button"] = src.createElement(Empty, {
        LayoutOrder = 10,
        Size = UDim2.fromScale(0.3, 0.11),
        Position = UDim2.fromScale(0, 0)
    }, {
        src.createElement(Button, {
            Text = "Delete Region",
            ZIndex = 2,
            CornerRadius = UDim.new(0.12, 0),
            Size = UDim2.fromScale(1, 1),
            TextLabel = {
                ZIndex = 2,
                Font = Enum.Font.ArialBold,
                Size = UDim2.fromScale(0.95, 0.65)
            },
            BackgroundColor3 = Color3.fromRGB(212, 57, 59),
            OnClick = function() -- OnClick | line: 472
                -- upvalues: p1 (copy), v10 (copy), Flamework (copy), KnitClient (copy)
                if KnitClient.Controllers.WorldGuardController:requestRegionDeletion(v10) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                end
            end
        })
    })
    t14[v35 + 1] = src.createElement(WidgetComponent, t15, t16)
    t12[p1.AppId] = src.createElement("Frame", t13, t14)
    t11[v34 + 1] = src.createElement(SlideIn, {}, t12)

    return src.createElement("ScreenGui", t10, t11)
end

local v46 = src2.new(src)(v1)

return {
    WorldGuardMenu = src3.connect(function(p15, p16) -- line: 487
        local t30 = {
            store = p15
        }

        for v47, v48 in p16 do
            t30[v47] = v48
        end

        return t30
    end)(v46)
}
