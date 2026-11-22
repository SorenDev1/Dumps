-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local EmptyButton, TabComponentVariant, TabsComponent, UIUtil = out.EmptyButton, out.TabComponentVariant, out.TabsComponent, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v2.CustomMatchRole, v2.CustomMatchRoleAttribute
local SettingMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-meta").SettingMeta
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types")
local SettingSection, SettingsTab = v3.SettingSection, v3.SettingsTab
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CompactSettingsRow = RuntimeLib.import(script, script.Parent, "compact-settings-row").CompactSettingsRow
local SettingsKeyboardControlPage = RuntimeLib.import(script, script.Parent, "keyboard-controls", "settings-keyboard-controls-page").SettingsKeyboardControlPage
local MobileLayoutCustomizationApp = RuntimeLib.import(script, script.Parent, "mobile-controls", "mobile-layout-customization-app").MobileLayoutCustomizationApp
local SettingsTabPage = RuntimeLib.import(script, script.Parent, "settings-tab-page").SettingsTabPage
local t1 = {
    {
        text = "GENERAL",
        layoutOrder = 1,
        value = SettingsTab.GENERAL
    },
    {
        text = "VIDEO",
        layoutOrder = 2,
        value = SettingsTab.VIDEO
    },
    {
        text = "AUDIO",
        layoutOrder = 3,
        value = SettingsTab.AUDIO
    },
    {
        text = "CONTROLS",
        layoutOrder = 4,
        value = SettingsTab.CONTROLS
    }
}
local t2 = {
    {
        text = "GAMEPLAY",
        layoutOrder = 1,
        value = SettingSection.GAME
    },
    {
        text = "PC SETTINGS",
        layoutOrder = 2,
        value = SettingSection.PC
    },
    {
        text = "SOCIAL",
        layoutOrder = 3,
        value = SettingSection.FRIENDS
    },
    {
        text = "PRIVACY",
        layoutOrder = 4,
        value = SettingSection.PRIVACY
    }
}
local t3 = {
    t2[1],
    {
        text = "MOBILE SETTINGS",
        layoutOrder = 2,
        value = SettingSection.MOBILE
    },
    t2[3],
    t2[4]
}

local function v4(p1, p2) -- line: 72
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), TabComponentVariant (copy), TabsComponent (copy), UIUtil (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), RunService (copy), BedwarsAppIds (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), SettingMeta (copy), SettingSection (copy), SettingsTab (copy), Theme (copy), CompactSettingsRow (copy), SettingsKeyboardControlPage (copy), MobileLayoutCustomizationApp (copy), SettingsTabPage (copy), t1 (copy), t2 (copy), t3 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState(SettingsTab.GENERAL)
    local v7, v8 = useState(SettingSection.GAME)
    local v9, v10 = useState(RunService:IsStudio())
    local v11 = src.createRef()
    local v12 = DeviceUtil.isMobileControls()
    local v13 = DeviceUtil.isSmallScreen()
    local t4 = if v12 then t3 else t2
    local v14 = if v12 then 0.28 else 0.23
    local v16 = if v13 then 42 else 34
    local v17 = if v13 then 14 else 16
    local v15 = if v13 then 82 else 90
    local v18 = if v12 then 1 else 0.84
    local v19 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.76),
        NumberSequenceKeypoint.new(1, 1)
    })
    local v20 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.34),
        NumberSequenceKeypoint.new(1, 0.84)
    })
    local v21 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.82),
        NumberSequenceKeypoint.new(1, 1)
    })
    local v22 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.46),
        NumberSequenceKeypoint.new(1, 0.9)
    })

    useEffect(function() -- line: 91
        -- upvalues: v10 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        if KnitClient.Controllers.PermissionController:hasPermission("freecam") or Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute) == CustomMatchRole.COHOST then
            v10(true)
        end
    end, {})
    useEffect(function() -- line: 100
        -- upvalues: v11 (copy), DeviceUtil (copy), UIUtil (copy)
        if DeviceUtil.isHoarceKat() or not DeviceUtil.isGamepadControls() then
            return nil
        end

        task.defer(function() -- line: 104
            -- upvalues: v11 (copy), UIUtil (copy)
            local v23 = v11:getValue()

            if v23 then
                UIUtil:selectGui(v23)
            end
        end)
    end, { v5, v7 })

    local function v24(p3, p4) -- line: 111
        -- upvalues: v1 (copy), SettingMeta (copy)
        local v25 = v1.entries(SettingMeta)

        local function v26(p5, p6) -- line: 113
            local v27 = p5[2]
            local v28 = p6[2]
            local displayOrder = v27.displayOrder

            if displayOrder == nil then
                displayOrder = 1e999
            end

            local displayOrder2 = v28.displayOrder

            if displayOrder2 == nil then
                displayOrder2 = 1e999
            end

            if displayOrder == displayOrder2 then
                return v27.name < v28.name
            end

            return displayOrder < displayOrder2
        end

        table.sort(v25, v26)

        local t5 = {}
        local n1 = 0

        for v29, v30 in v25 do
            local _ = v29 - 1
            local v31 = v30[1]
            local v32 = v30[2]

            if v32.tab ~= p3 or p4 ~= nil and v32.section ~= p4 then
                v31 = nil
            end

            if v31 ~= nil then
                n1 += 1
                t5[n1] = v31
            end
        end

        return t5
    end

    local v33 = if v5 == SettingsTab.GENERAL then v24(v5, v7) else v24(v5)

    local function v34(p7) -- line: 154
        -- upvalues: v5 (copy), v9 (copy), Flamework (copy), ButtonComponent (copy), DeviceUtil (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), SettingSection (copy), SettingsTab (copy), Theme (copy), CompactSettingsRow (copy)
        if v5 ~= SettingsTab.GENERAL or p7 ~= SettingSection.GAME or not v9 then
            return nil
        end

        return src.createFragment({
            EnableFreecamButton = src.createElement(CompactSettingsRow, {
                Name = "FREECAM",
                Hint = "Enable the camera for map inspection",
                ControlWidth = UDim.new(DeviceUtil.isSmallScreen() and 0.45 or 0, DeviceUtil.isSmallScreen() and 0 or 220),
                FrameProps = {
                    LayoutOrder = 10
                }
            }, {
                src.createElement(ButtonComponent, {
                    Text = "ENABLE",
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.78, 0.72),
                    BackgroundColor3 = Theme.buttonPrimary,
                    OnClick = function() -- OnClick | line: 173
                        -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                        KnitClient.Controllers.FreecamController:enableFreecamController()
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("SettingsApp")
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP)
                    end
                })
            })
        })
    end

    local v35 = src.createFragment({
        ["SettingsPage_" .. v5 .. "_" .. v7] = src.createElement(SettingsTabPage, {
            Settings = v33,
            PlayerSettings = p1.Settings,
            ExtraSettings = v34,
            ScrollingFrameRef = v11
        })
    })
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.85),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
    }
    local _ = #t9
    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(v18, 0.18)
    }
    local t11 = {
        src.createElement("TextLabel", {
            Text = "SETTINGS",
            TextScaled = true,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.01, 0.5),
            Size = UDim2.fromScale(0.22, 0.8),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ColorUtil.WHITE),
                    ColorSequenceKeypoint.new(1, ColorUtil.darken(ColorUtil.WHITE, 0.6))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 0.75)
                })
            }),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 38,
                MinTextSize = 18
            })
        })
    }
    local v36 = #t11

    local function v37(p8) -- line: 235
        -- upvalues: v5 (copy), v21 (copy), v22 (copy), v15 (copy), ColorUtil (copy), src (copy), Theme (copy)
        local v38 = v5 == p8.value

        return src.createFragment({
            [p8.value .. "Surface"] = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(0, v15, 1, 0),
                BackgroundColor3 = if v38 then ColorUtil.darken(Theme.buttonPrimary, 0.32) else Theme.backgroundPrimary,
                LayoutOrder = p8.layoutOrder
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Transparency = if v38 then v22 else v21
                })
            })
        })
    end

    local v41 = table.create(#t1)

    for v42, v43 in t1 do
        v41[v42] = v37(v43, v42 - 1, t1)
    end

    local t15 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.new(0.75, 0, 0, v16),
        Position = UDim2.new(0.25, 0, 0.5, -v16 / 2)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v44 = #t16

    for v45, v46 in v41 do
        t16[v44 + v45] = v46
    end

    t11.PrimaryTabSurfaces = src.createElement("Frame", t15, t16)
    t11[v36 + 1] = src.createElement(TabsComponent, {
        Value = v5,
        Tabs = t1,
        Variant = TabComponentVariant.STANDARD,
        OnChange = function(p9) -- OnChange | line: 285
            -- upvalues: v6 (copy)
            v6(p9.value)
        end,
        UIListLayout = {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8)
        },
        FrameProps = {
            LayoutOrder = 2,
            ZIndex = 2,
            Size = UDim2.new(0.75, 0, 0, v16),
            Position = UDim2.new(0.25, 0, 0.5, -v16 / 2)
        },
        ButtonProps = {
            TextWrapped = false,
            Size = UDim2.new(0, v15, 1, 0),
            AutomaticSize = Enum.AutomaticSize.None,
            TextSize = v17
        },
        ButtonUIConfig = {
            InactiveBGTransparency = 1,
            ActiveBGTransparency = 1,
            ActiveColor = Theme.buttonPrimary,
            ActiveTextColor = Theme.buttonPrimary
        }
    })

    local function v48(p10) -- line: 312
        -- upvalues: v5 (copy), v15 (copy), src (copy), Theme (copy)
        local t18 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, v15, 1, 0),
            LayoutOrder = p10.layoutOrder
        }
        local t19 = {}
        local v49 = #t19
        local v50 = v5 == p10.value and src.createFragment({
            Underline = src.createElement("Frame", {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.new(0.7, 0, 0, 2),
                BackgroundColor3 = Theme.buttonPrimary
            })
        })

        if v50 then
            t19[v49 + 1] = v50
        end

        return src.createFragment({
            [p10.value .. "UnderlineSlot"] = src.createElement("Frame", t18, t19)
        })
    end

    local v51 = table.create(#t1)

    for v52, v53 in t1 do
        v51[v52] = v48(v53, v52 - 1, t1)
    end

    local t20 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.new(0.75, 0, 0, v16),
        Position = UDim2.new(0.25, 0, 0.5, -v16 / 2)
    }
    local t21 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v54 = #t21

    for v55, v56 in v51 do
        t21[v54 + v55] = v56
    end

    t11.PrimaryTabUnderlines = src.createElement("Frame", t20, t21)
    t9.SettingsHeader = src.createElement(Empty, t10, t11)

    local v57

    if v5 == SettingsTab.GENERAL then
        local t22 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1)
        }
        local t23 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12)
            })
        }
        local _ = #t23
        local t24 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(v14, 1)
        }
        local t25 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2)
            })
        }
        local v58 = #t25

        local function v59(p11) -- line: 395
            -- upvalues: v7 (copy), v13 (copy), v19 (copy), v20 (copy), ColorUtil (copy), src (copy), Theme (copy)
            local v60 = v7 == p11.value

            return src.createFragment({
                [p11.value .. "Surface"] = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, v13 and 42 or 30),
                    BackgroundColor3 = if v60 then ColorUtil.darken(Theme.buttonPrimary, 0.32) else Theme.backgroundPrimary,
                    LayoutOrder = p11.layoutOrder
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 3)
                    }),
                    src.createElement("UIGradient", {
                        Transparency = if v60 then v20 else v19
                    })
                })
            })
        end

        local v63 = table.create(#t4)

        for v64, v65 in t4 do
            v63[v64] = v59(v65, v64 - 1, t4)
        end

        local t29 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1)
        }
        local t30 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 3)
            })
        }
        local v66 = #t30

        for v67, v68 in v63 do
            t30[v66 + v67] = v68
        end

        t25.GeneralSidebarSurfaces = src.createElement("Frame", t29, t30)
        t25[v58 + 1] = src.createElement(TabsComponent, {
            Value = v7,
            Tabs = t4,
            OnChange = function(p12) -- OnChange | line: 442
                -- upvalues: v8 (copy)
                v8(p12.value)
            end,
            UIListLayout = {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, 3)
            },
            FrameProps = {
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1)
            },
            ButtonProps = {
                TextTransparency = 0.18,
                TextWrapped = false,
                Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 42 or 30),
                AutomaticSize = Enum.AutomaticSize.None,
                TextXAlignment = Enum.TextXAlignment.Left
            },
            ButtonUIConfig = {
                InactiveBGTransparency = 1,
                ActiveBGTransparency = 1,
                ActiveColor = Theme.buttonPrimary,
                ActiveTextColor = Color3.fromRGB(255, 255, 255),
                MaxTextSize = DeviceUtil.isSmallScreen() and 12 or 14,
                Padding = {
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 6),
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4)
                }
            }
        })
        t23.GeneralSidebar = src.createElement("Frame", t24, t25)
        t23.GeneralContent = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(1 - v14, -12, 1, 0)
        }, { v35 })
        v57 = src.createElement("Frame", t22, t23)
    else
        v57 = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1)
        }, {
            if v5 ~= SettingsTab.CONTROLS then src.createFragment({
                ["SettingsPage_" .. v5] = src.createElement(SettingsTabPage, {
                    Settings = v33,
                    PlayerSettings = p1.Settings,
                    ScrollingFrameRef = v11
                })
            })
                elseif v12 then src.createFragment({
                    CustomizeMobileLayoutRow = src.createElement(CompactSettingsRow, {
                        Name = "MOBILE LAYOUT",
                        Hint = "Customize your on-screen controls",
                        ControlWidth = UDim.new(0.5, 0),
                        FrameProps = {
                            LayoutOrder = 1,
                            Size = UDim2.new(1, -8, 0, 44)
                        }
                    }, {
                        CustomizeMobileLayoutButton = src.createElement(ButtonComponent, {
                            Text = "CUSTOMIZE",
                            LayoutOrder = 1,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            Size = UDim2.fromScale(0.82, 0.72),
                            BackgroundColor3 = Theme.buttonPrimary,
                            OnClick = function() -- OnClick | line: 508
                                -- upvalues: Flamework (copy), MobileLayoutCustomizationApp (copy)
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                                    appId = "MobileCustomizationApp",
                                    app = MobileLayoutCustomizationApp
                                }, {})
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("SettingsApp")
                            end
                        })
                    })
                })
                else src.createElement(SettingsKeyboardControlPage, {
                    ScrollingFrameRef = v11
                })
        })
    end

    local t36 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(v18, 0.72)
    }
    local t37 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingBottom = UDim.new(0, 2)
        })
    }

    t37[#t37 + 1] = v57
    t9.SettingsBody = src.createElement("Frame", t36, t37)
    t9.SettingsFooter = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.new(v18, 0, 0, v13 and 34 or 30)
    }, {
        src.createElement(ButtonComponent, {
            Text = "RESET ALL",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.new(0, v13 and 120 or 104, 0, v13 and 32 or 28),
            BackgroundColor3 = ColorUtil.darken(Theme.backgroundError, 0.12),
            OnClick = function() -- OnClick | line: 554
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.SettingsController:requestResetAllSettings()
            end
        })
    })

    return src.createFragment({
        SettingsCore = src.createElement(EmptyButton, t8, t9)
    })
end

return {
    SettingsCore = src2.new(src)(v4)
}
