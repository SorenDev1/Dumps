-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, DropdownComponent = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.DropdownComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto")
local HostPanelDropdown, HostPanelDropdownMeta, HostPanelToggle, HostPanelToggleValue = v1.HostPanelDropdown, v1.HostPanelDropdownMeta, v1.HostPanelToggle, v1.HostPanelToggleValue
local LiveServerVisibilityMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-types").LiveServerVisibilityMode
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants")
local VALID_WINTER_CROWN_QUEUE_TYPES, WinterCrownNames = v2.VALID_WINTER_CROWN_QUEUE_TYPES, v2.WinterCrownNames
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-textbox").HostPanelTextBox
local v3 = UDim2.new(0.95, 0, 0, 50)

local function v4(p1, p2) -- line: 27
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), DropdownComponent (copy), KnitClient (copy), src (copy), ToggleButton (copy), ToggleButtonGroup (copy), StudioQueueType (copy), getQueueMeta (copy), HostPanelDropdown (copy), HostPanelDropdownMeta (copy), HostPanelToggle (copy), HostPanelToggleValue (copy), LiveServerVisibilityMode (copy), VALID_WINTER_CROWN_QUEUE_TYPES (copy), WinterCrownNames (copy), Theme (copy), HostPanelSetting (copy), HostPanelTextBox (copy), v3 (copy)
    local useState = p2.useState

    useState = p2.useEffect

    local v5, v6, customMatchConfig

    if DeviceUtil.isHoarceKat() then
        v6 = StudioQueueType
        customMatchConfig = getQueueMeta(StudioQueueType)
    else
        v5 = KnitClient.Controllers.MatchController:getCustomMatchConfig()
        v6 = if v5 ~= nil then v5.queueType else v5

        if if v5 == nil then v5 else v5.queueType then
            customMatchConfig = getQueueMeta(v5.queueType)
        end
    end

    v5 = v6 ~= nil and table.find(VALID_WINTER_CROWN_QUEUE_TYPES, v6) ~= nil

    local v7, disabledToggles

    if customMatchConfig ~= nil then
        v6 = customMatchConfig.customMatchConfig

        if v6 ~= nil then
            v6 = v6.hostPanel

            if v6 ~= nil then
                disabledToggles = v6.disabledToggles
                v7 = HostPanelToggle.GameVisibilityMode
                v6 = table.find(disabledToggles, v7) ~= nil
            end
        end
    else
        v6 = customMatchConfig
    end

    disabledToggles = not v6 and src.createElement(HostPanelSetting, {
        Name = "Visibility Mode",
        Hint = "(Let others find your game)",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.GameVisibilityMode],
            OnChange = function(p3) -- OnChange | line: 75
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.GameVisibilityMode, p3)
            end
        }, {
            src.createElement(ToggleButton, {
                Value = HostPanelToggleValue.ON,
                Text = string.upper(LiveServerVisibilityMode.PUBLIC)
            }),
            src.createElement(ToggleButton, {
                Value = HostPanelToggleValue.OFF,
                Text = string.upper(LiveServerVisibilityMode.PRIVATE),
                ActiveColor = Theme.backgroundError
            })
        })
    })
    v6 = {
        AdditionalSpace = 150,
        ScrollingFrameProps = {
            Size = UDim2.new(1, 0, 1, 0)
        }
    }
    v7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 10)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Text = "<b>SERVER SETTINGS</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    }

    local v8 = #v7

    if disabledToggles then
        v7[v8 + 1] = disabledToggles
    end

    v8 = #v7

    local disabledToggles2, v9

    if customMatchConfig ~= nil then
        disabledToggles = customMatchConfig.customMatchConfig

        if disabledToggles ~= nil then
            disabledToggles = disabledToggles.hostPanel

            if disabledToggles ~= nil then
                disabledToggles2 = disabledToggles.disabledToggles
                v9 = HostPanelToggle.LockServer
                disabledToggles = table.find(disabledToggles2, v9) ~= nil
            end
        end
    else
        disabledToggles = customMatchConfig
    end

    disabledToggles2 = not disabledToggles and src.createElement(HostPanelSetting, {
        Name = "Lock Server",
        Hint = "(Blocks player joins)",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.LockServer],
            OnChange = function(p4) -- OnChange | line: 148
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.LockServer, p4)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if disabledToggles2 then
        v7[v8 + 1] = disabledToggles2
    end

    v8 = #v7
    v9 = v8 + 1

    local createElement = src.createElement
    local v10 = {
        Name = "Server Max Players",
        Size = v3
    }
    local createElement2 = src.createElement
    local v11 = {
        NumbersOnly = true
    }

    v11.Text = tostring(p1.store.CustomMatch.serverMaxPlayers)

    local serverMaxPlayers = p1.store.CustomMatch.serverMaxPlayers

    v11.PlaceholderText = tostring(serverMaxPlayers)

    function v11.OnFocusLost(p5) -- line: 176
        -- upvalues: KnitClient (copy)
        local v12 = tonumber(p5)

        if v12 ~= 0 and v12 == v12 and v12 then
            KnitClient.Controllers.CustomMatchController:setSeverMaxPlayers(v12)
        end
    end

    v7[v9] = createElement(HostPanelSetting, v10, { createElement2(HostPanelTextBox, v11) })

    if customMatchConfig ~= nil then
        disabledToggles2 = customMatchConfig.customMatchConfig

        if disabledToggles2 ~= nil then
            disabledToggles2 = disabledToggles2.hostPanel

            if disabledToggles2 ~= nil then
                disabledToggles = disabledToggles2.disabledToggles
                v9 = HostPanelToggle.TeamOverflow
                disabledToggles2 = table.find(disabledToggles, v9) ~= nil
            end
        end
    else
        disabledToggles2 = customMatchConfig
    end

    v9 = not disabledToggles2 and src.createElement(HostPanelSetting, {
        Name = "Team Overflow",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.TeamOverflow],
            OnChange = function(p6) -- OnChange | line: 204
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.TeamOverflow, p6)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v9 then
        v7[v8 + 2] = v9
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v9 = customMatchConfig.customMatchConfig

        if v9 ~= nil then
            v9 = v9.hostPanel

            if v9 ~= nil then
                disabledToggles2 = v9.disabledToggles
                createElement = HostPanelToggle.TeamSwitching
                v9 = table.find(disabledToggles2, createElement) ~= nil
            end
        end
    else
        v9 = customMatchConfig
    end

    createElement = not v9 and src.createElement(HostPanelSetting, {
        Name = "Team Switching",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.TeamSwitching],
            OnChange = function(p7) -- OnChange | line: 244
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.TeamSwitching, p7)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if createElement then
        v7[v8 + 1] = createElement
    end

    v8 = #v7

    local v13

    if customMatchConfig ~= nil then
        createElement = customMatchConfig.customMatchConfig

        if createElement ~= nil then
            createElement = createElement.hostPanel

            if createElement ~= nil then
                v9 = createElement.disabledToggles
                v13 = HostPanelToggle.LateJoining
                createElement = table.find(v9, v13) ~= nil
            end
        end
    else
        createElement = customMatchConfig
    end

    v13 = not createElement and src.createElement(HostPanelSetting, {
        Name = "Late Joining",
        Hint = "(Allow players to join while the match is running)",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.LateJoining],
            OnChange = function(p8) -- OnChange | line: 285
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.LateJoining, p8)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v13 then
        v7[v8 + 1] = v13
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v13 = customMatchConfig.customMatchConfig

        if v13 ~= nil then
            v13 = v13.hostPanel

            if v13 ~= nil then
                createElement = v13.disabledToggles
                v10 = HostPanelToggle.LateJoining
                v13 = table.find(createElement, v10) ~= nil
            end
        end
    else
        v13 = customMatchConfig
    end

    v10 = not v13

    local v14, createElement3, v15, createElement4

    if v10 then
        createElement3 = src.createElement
        v14 = {
            Name = "Late Joiner Team",
            Hint = "(Team assignment for late joiners)",
            Size = v3
        }
        v15 = src.createElement
        createElement4 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            DefaultItem = {
                text = p1.store.CustomMatch.dropdowns[HostPanelDropdown.LateJoinTeam],
                value = p1.store.CustomMatch.dropdowns[HostPanelDropdown.LateJoinTeam]
            }
        }

        if DeviceUtil.isHoarceKat() then
            createElement4.PlaceholderText = "hi"
        else
            createElement4.PlaceholderText = KnitClient.Controllers.CustomMatchController:generateDropdownItems(HostPanelDropdown.LateJoinTeam)[1].text
        end

        if DeviceUtil.isHoarceKat() then
            createElement4.Items = {
                {
                    text = "hi",
                    value = "hi"
                }
            }
        else
            createElement4.Items = KnitClient.Controllers.CustomMatchController:generateDropdownItems(HostPanelDropdown.LateJoinTeam)
        end

        function createElement4.OnItemSelected(p9) -- line: 335
            -- upvalues: DeviceUtil (copy), KnitClient (copy), HostPanelDropdown (copy)
            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.CustomMatchController:setDropdown(HostPanelDropdown.LateJoinTeam, p9)
            end
        end

        v10 = createElement3(HostPanelSetting, v14, { v15(DropdownComponent, createElement4) })
    end

    if v10 then
        v7[v8 + 1] = v10
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v10 = customMatchConfig.customMatchConfig

        if v10 ~= nil then
            v10 = v10.hostPanel

            if v10 ~= nil then
                v13 = v10.disabledToggles
                createElement3 = HostPanelToggle.AutoRestartGame
                v10 = table.find(v13, createElement3) ~= nil
            end
        end
    else
        v10 = customMatchConfig
    end

    createElement3 = not v10 and src.createElement(HostPanelSetting, {
        Name = "Auto Restart Game",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.AutoRestartGame],
            OnChange = function(p10) -- OnChange | line: 370
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.AutoRestartGame, p10)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if createElement3 then
        v7[v8 + 1] = createElement3
    end

    v8 = #v7
    v7[v8 + 1] = src.createElement("TextLabel", {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        Text = "<b>GAME SETTINGS</b>",
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        TextColor3 = Theme.textPrimary
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })
    createElement2 = v8 + 2
    v14 = src.createElement
    v15 = {
        Name = "Deathmatch Time",
        Hint = "(Seconds into the match that the bed will automatically break)",
        Size = v3
    }
    createElement4 = src.createElement

    local v16 = {
        NumbersOnly = true
    }

    v16.Text = tostring(p1.store.CustomMatch.deathmatchTime)

    local deathmatchTime = p1.store.CustomMatch.deathmatchTime

    v16.PlaceholderText = tostring(deathmatchTime)

    function v16.OnFocusLost(p11) -- line: 416
        -- upvalues: KnitClient (copy)
        local v17 = tonumber(p11)

        if v17 ~= 0 and v17 == v17 and v17 then
            KnitClient.Controllers.CustomMatchController:setDeathmatchTime(v17)
        end
    end

    v7[createElement2] = v14(HostPanelSetting, v15, { createElement4(HostPanelTextBox, v16) })

    if customMatchConfig ~= nil then
        createElement3 = customMatchConfig.customMatchConfig

        if createElement3 ~= nil then
            createElement3 = createElement3.hostPanel

            if createElement3 ~= nil then
                v10 = createElement3.disabledToggles
                createElement2 = HostPanelToggle.Emotes
                createElement3 = table.find(v10, createElement2) ~= nil
            end
        end
    else
        createElement3 = customMatchConfig
    end

    createElement2 = not createElement3 and src.createElement(HostPanelSetting, {
        Name = "Emote Effects",
        Hint = "Toggles emote effects",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.Emotes],
            OnChange = function(p12) -- OnChange | line: 445
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.Emotes, p12)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if createElement2 then
        v7[v8 + 3] = createElement2
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        createElement2 = customMatchConfig.customMatchConfig

        if createElement2 ~= nil then
            createElement2 = createElement2.hostPanel

            if createElement2 ~= nil then
                createElement3 = createElement2.disabledToggles
                v14 = HostPanelToggle.BypassPlacementLimits
                createElement2 = table.find(createElement3, v14) ~= nil
            end
        end
    else
        createElement2 = customMatchConfig
    end

    v14 = not createElement2 and src.createElement(HostPanelSetting, {
        Name = "Bypass Placement Limits",
        Hint = "(Ex. Removes tesla placement limit)",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BypassPlacementLimits],
            OnChange = function(p13) -- OnChange | line: 486
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.BypassPlacementLimits, p13)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v14 then
        v7[v8 + 1] = v14
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v14 = customMatchConfig.customMatchConfig

        if v14 ~= nil then
            v14 = v14.hostPanel

            if v14 ~= nil then
                createElement2 = v14.disabledToggles
                v11 = HostPanelToggle.PvP
                v14 = table.find(createElement2, v11) ~= nil
            end
        end
    else
        v14 = customMatchConfig
    end

    v11 = not v14 and src.createElement(HostPanelSetting, {
        Name = "PvP",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.PvP],
            OnChange = function(p14) -- OnChange | line: 526
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.PvP, p14)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            }),
            src.createElement(ToggleButton, {
                Text = "Host Only",
                Value = HostPanelToggleValue.HOST_ONLY
            })
        })
    })

    if v11 then
        v7[v8 + 1] = v11
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v11 = customMatchConfig.customMatchConfig

        if v11 ~= nil then
            v11 = v11.hostPanel

            if v11 ~= nil then
                v14 = v11.disabledToggles
                v15 = HostPanelToggle.BedBreaking
                v11 = table.find(v14, v15) ~= nil
            end
        end
    else
        v11 = customMatchConfig
    end

    v15 = not v11 and src.createElement(HostPanelSetting, {
        Name = "Bed Breaking",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BedBreaking],
            OnChange = function(p15) -- OnChange | line: 570
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.BedBreaking, p15)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            }),
            src.createElement(ToggleButton, {
                Text = "Host Only",
                Value = HostPanelToggleValue.HOST_ONLY
            })
        })
    })

    if v15 then
        v7[v8 + 1] = v15
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v15 = customMatchConfig.customMatchConfig

        if v15 ~= nil then
            v15 = v15.hostPanel

            if v15 ~= nil then
                v11 = v15.disabledToggles
                serverMaxPlayers = HostPanelToggle.BlockBreaking
                v15 = table.find(v11, serverMaxPlayers) ~= nil
            end
        end
    else
        v15 = customMatchConfig
    end

    serverMaxPlayers = not v15 and src.createElement(HostPanelSetting, {
        Name = "Block Breaking",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BlockBreaking],
            OnChange = function(p16) -- OnChange | line: 614
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.BlockBreaking, p16)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            }),
            src.createElement(ToggleButton, {
                Text = "Host Only",
                Value = HostPanelToggleValue.HOST_ONLY
            })
        })
    })

    if serverMaxPlayers then
        v7[v8 + 1] = serverMaxPlayers
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        serverMaxPlayers = customMatchConfig.customMatchConfig

        if serverMaxPlayers ~= nil then
            serverMaxPlayers = serverMaxPlayers.hostPanel

            if serverMaxPlayers ~= nil then
                v15 = serverMaxPlayers.disabledToggles
                createElement4 = HostPanelToggle.BlockPlacing
                serverMaxPlayers = table.find(v15, createElement4) ~= nil
            end
        end
    else
        serverMaxPlayers = customMatchConfig
    end

    createElement4 = not serverMaxPlayers and src.createElement(HostPanelSetting, {
        Name = "Block Placing",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BlockPlacing],
            OnChange = function(p17) -- OnChange | line: 658
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.BlockPlacing, p17)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            }),
            src.createElement(ToggleButton, {
                Text = "Host Only",
                Value = HostPanelToggleValue.HOST_ONLY
            })
        })
    })

    if createElement4 then
        v7[v8 + 1] = createElement4
    end

    v8 = #v7

    local v18

    if customMatchConfig ~= nil then
        createElement4 = customMatchConfig.customMatchConfig

        if createElement4 ~= nil then
            createElement4 = createElement4.hostPanel

            if createElement4 ~= nil then
                serverMaxPlayers = createElement4.disabledToggles
                v18 = HostPanelToggle.HideAllNametags
                createElement4 = table.find(serverMaxPlayers, v18) ~= nil
            end
        end
    else
        createElement4 = customMatchConfig
    end

    v18 = not createElement4 and src.createElement(HostPanelSetting, {
        Name = "Hide All Nametags",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.HideAllNametags],
            OnChange = function(p18) -- OnChange | line: 702
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.HideAllNametags, p18)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            }),
            src.createElement(ToggleButton, {
                Text = "Host Only",
                Value = HostPanelToggleValue.HOST_ONLY
            })
        })
    })

    if v18 then
        v7[v8 + 1] = v18
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v18 = customMatchConfig.customMatchConfig

        if v18 ~= nil then
            v18 = v18.hostPanel

            if v18 ~= nil then
                createElement4 = v18.disabledToggles
                v16 = HostPanelToggle.KeepInventoryOnDeath
                v18 = table.find(createElement4, v16) ~= nil
            end
        end
    else
        v18 = customMatchConfig
    end

    v16 = not v18 and src.createElement(HostPanelSetting, {
        Name = "Keep Inventory on Death",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.KeepInventoryOnDeath],
            OnChange = function(p19) -- OnChange | line: 746
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.KeepInventoryOnDeath, p19)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v16 then
        v7[v8 + 1] = v16
    end

    v8 = #v7

    local v19

    if customMatchConfig ~= nil then
        v16 = customMatchConfig.customMatchConfig

        if v16 ~= nil then
            v16 = v16.hostPanel

            if v16 ~= nil then
                v18 = v16.disabledToggles
                v19 = HostPanelToggle.AllowRandomlySelectedShopItems
                v16 = table.find(v18, v19) ~= nil
            end
        end
    else
        v16 = customMatchConfig
    end

    v19 = not v16 and src.createElement(HostPanelSetting, {
        Name = "Allow Randomly Selected Shop Items",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.AllowRandomlySelectedShopItems],
            OnChange = function(p20) -- OnChange | line: 786
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.AllowRandomlySelectedShopItems, p20)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v19 then
        v7[v8 + 1] = v19
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v19 = customMatchConfig.customMatchConfig

        if v19 ~= nil then
            v19 = v19.hostPanel

            if v19 ~= nil then
                v16 = v19.disabledToggles
                deathmatchTime = HostPanelToggle.AllowRandomlySelectedShopItems
                v19 = table.find(v16, deathmatchTime) ~= nil
            end
        end
    else
        v19 = customMatchConfig
    end

    deathmatchTime = not v19

    local v20, v21, v22, randomlySelectedShopItemCount

    if deathmatchTime then
        v19 = {
            Name = "Randomly Selected Shop Item Count",
            Hint = "",
            Size = v3
        }

        local t1 = {}

        v21 = #t1
        v22 = {}
        randomlySelectedShopItemCount = p1.store.CustomMatch.randomlySelectedShopItemCount

        if randomlySelectedShopItemCount == nil then
            randomlySelectedShopItemCount = 0
        end

        v22.Text = tostring(randomlySelectedShopItemCount)
        randomlySelectedShopItemCount = p1.store.CustomMatch.randomlySelectedShopItemCount

        if randomlySelectedShopItemCount == nil then
            randomlySelectedShopItemCount = 0
        end

        v22.PlaceholderText = tostring(randomlySelectedShopItemCount)
        v22.NumbersOnly = true

        v22.OnFocusLost = function(p21) -- line: 839
            -- upvalues: KnitClient (copy)
            local v23 = tonumber(p21)

            if v23 ~= 0 and v23 == v23 and v23 then
                KnitClient.Controllers.CustomMatchController:setRandomlySelectedShopItemCount(v23)
            end
        end

        t1[v21 + 1] = src.createElement(HostPanelTextBox, v22)
        deathmatchTime = src.createElement(HostPanelSetting, v19, t1)
    end

    if deathmatchTime then
        v7[v8 + 1] = deathmatchTime
    end

    v8 = #v7
    v7[v8 + 1] = src.createElement("TextLabel", {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        Text = "<b>FEATURE SETTINGS</b>",
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        TextColor3 = Theme.textPrimary
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })

    if customMatchConfig ~= nil then
        deathmatchTime = customMatchConfig.customMatchConfig

        if deathmatchTime ~= nil then
            deathmatchTime = deathmatchTime.hostPanel

            if deathmatchTime ~= nil then
                v20 = deathmatchTime.disabledToggles
                v21 = HostPanelToggle.SpawnOres
                deathmatchTime = table.find(v20, v21) ~= nil
            end
        end
    else
        deathmatchTime = customMatchConfig
    end

    v20 = not deathmatchTime and src.createElement(HostPanelSetting, {
        Name = "Spawn Ores",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnOres],
            OnChange = function(p22) -- OnChange | line: 889
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.SpawnOres, p22)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v20 then
        v7[v8 + 2] = v20
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v20 = customMatchConfig.customMatchConfig

        if v20 ~= nil then
            v20 = v20.hostPanel

            if v20 ~= nil then
                deathmatchTime = v20.disabledToggles
                v21 = HostPanelToggle.SpawnGuardians
                v20 = table.find(deathmatchTime, v21) ~= nil
            end
        end
    else
        v20 = customMatchConfig
    end

    v21 = not v20 and src.createElement(HostPanelSetting, {
        Name = "Spawn Diamond Guardians",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnGuardians],
            OnChange = function(p23) -- OnChange | line: 929
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.SpawnGuardians, p23)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v21 then
        v7[v8 + 1] = v21
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v21 = customMatchConfig.customMatchConfig

        if v21 ~= nil then
            v21 = v21.hostPanel

            if v21 ~= nil then
                v20 = v21.disabledToggles
                v22 = HostPanelToggle.SpawnTitan
                v21 = table.find(v20, v22) ~= nil
            end
        end
    else
        v21 = customMatchConfig
    end

    v22 = not v21 and src.createElement(HostPanelSetting, {
        Name = "Spawn Titan",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnTitan],
            OnChange = function(p24) -- OnChange | line: 969
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.SpawnTitan, p24)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v22 then
        v7[v8 + 1] = v22
    end

    v8 = #v7

    local createElement5, v24, createElement6, v25, v26

    if v5 then
        if customMatchConfig ~= nil then
            v21 = customMatchConfig.customMatchConfig

            if v21 ~= nil then
                v21 = v21.hostPanel

                if v21 ~= nil then
                    local disabledToggles = v21.disabledToggles

                    randomlySelectedShopItemCount = HostPanelToggle.SpawnWinterCrown
                    v21 = table.find(disabledToggles, randomlySelectedShopItemCount) ~= nil
                end
            end
        else
            v21 = customMatchConfig
        end

        v22 = not v21

        if v22 then
            createElement5 = src.createElement
            v24 = {
                Name = "Spawn " .. WinterCrownNames.EVENT,
                Size = v3
            }
            createElement6 = src.createElement
            v25 = {}
            v25.Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnWinterCrown] or HostPanelToggleValue.ON

            function v25.OnChange(p25) -- line: 1011
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.SpawnWinterCrown, p25)
            end

            v26 = createElement5(HostPanelSetting, v24, {
                createElement6(ToggleButtonGroup, v25, {
                    src.createElement(ToggleButton, {
                        Text = "On",
                        Value = HostPanelToggleValue.ON
                    }),
                    src.createElement(ToggleButton, {
                        Text = "Off",
                        Value = HostPanelToggleValue.OFF,
                        ActiveColor = Theme.backgroundError
                    })
                })
            })
        else
            v26 = v22
        end
    else
        v26 = v5
    end

    if v26 then
        v7[v8 + 1] = v26
    end

    v8 = #v7

    local v27

    if customMatchConfig ~= nil then
        v26 = customMatchConfig.customMatchConfig

        if v26 ~= nil then
            v26 = v26.hostPanel

            if v26 ~= nil then
                createElement5 = v26.disabledToggles
                v27 = HostPanelToggle.Recalling
                v26 = table.find(createElement5, v27) ~= nil
            end
        end
    else
        v26 = customMatchConfig
    end

    createElement5 = not v26 and src.createElement(HostPanelSetting, {
        Name = "Base Recalling",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.Recalling],
            OnChange = function(p26) -- OnChange | line: 1052
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.Recalling, p26)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if createElement5 then
        v7[v8 + 1] = createElement5
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        createElement5 = customMatchConfig.customMatchConfig

        if createElement5 ~= nil then
            createElement5 = createElement5.hostPanel

            if createElement5 ~= nil then
                v26 = createElement5.disabledToggles
                v27 = HostPanelToggle.LateJoining
                createElement5 = table.find(v26, v27) ~= nil
            end
        end
    else
        createElement5 = customMatchConfig
    end

    v27 = not createElement5

    if v27 then
        v27 = src.createElement(HostPanelSetting, {
            Name = "Weather Type",
            Hint = "",
            Size = v3
        }, {
            src.createElement(DropdownComponent, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                MaxItemsPerDisplay = #HostPanelDropdownMeta[HostPanelDropdown.Weather],
                DefaultItem = {
                    text = p1.store.CustomMatch.dropdowns[HostPanelDropdown.Weather],
                    value = p1.store.CustomMatch.dropdowns[HostPanelDropdown.Weather]
                },
                PlaceholderText = if DeviceUtil.isHoarceKat() then "hi" else KnitClient.Controllers.CustomMatchController:generateDropdownItems(HostPanelDropdown.Weather)[1].text,
                Items = if DeviceUtil.isHoarceKat() then {
                    {
                        text = "hi",
                        value = "hi"
                    }
                } else KnitClient.Controllers.CustomMatchController:generateDropdownItems(HostPanelDropdown.Weather),
                OnItemSelected = function(p27) -- OnItemSelected | line: 1103
                    -- upvalues: DeviceUtil (copy), KnitClient (copy), HostPanelDropdown (copy)
                    if not DeviceUtil.isHoarceKat() then
                        KnitClient.Controllers.CustomMatchController:setDropdown(HostPanelDropdown.Weather, p27)
                    end
                end
            })
        })
    end

    if v27 then
        v7[v8 + 1] = v27
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        v27 = customMatchConfig.customMatchConfig

        if v27 ~= nil then
            v27 = v27.hostPanel

            if v27 ~= nil then
                createElement5 = v27.disabledToggles
                v24 = HostPanelToggle.PassiveWeatherEffectsEnabled
                v27 = table.find(createElement5, v24) ~= nil
            end
        end
    else
        v27 = customMatchConfig
    end

    v24 = not v27 and src.createElement(HostPanelSetting, {
        Name = "Passive Weather Effects",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.PassiveWeatherEffectsEnabled],
            OnChange = function(p28) -- OnChange | line: 1138
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.PassiveWeatherEffectsEnabled, p28)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v24 then
        v7[v8 + 1] = v24
    end

    v8 = #v7

    if customMatchConfig ~= nil then
        customMatchConfig = customMatchConfig.customMatchConfig

        if customMatchConfig ~= nil then
            customMatchConfig = customMatchConfig.hostPanel

            if customMatchConfig ~= nil then
                v27 = customMatchConfig.disabledToggles

                local WeatherEventsEnabled = HostPanelToggle.WeatherEventsEnabled

                customMatchConfig = table.find(v27, WeatherEventsEnabled) ~= nil
            end
        end
    end

    local v28 = not customMatchConfig and src.createElement(HostPanelSetting, {
        Name = "Major Weather Events",
        Size = v3
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.WeatherEventsEnabled],
            OnChange = function(p29) -- OnChange | line: 1178
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.WeatherEventsEnabled, p29)
            end
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })
    })

    if v28 then
        v7[v8 + 1] = v28
    end

    return src.createElement(AutoCanvasScrollingFrame, v6, v7)
end

return {
    HostPanelGeneralTab = src2.new(src)(v4)
}
