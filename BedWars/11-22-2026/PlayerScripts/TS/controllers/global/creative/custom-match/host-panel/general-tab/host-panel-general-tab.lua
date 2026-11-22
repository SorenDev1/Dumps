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
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-textbox").HostPanelTextBox
local v2 = UDim2.new(0.95, 0, 0, 50)

local function v3(p1, p2) -- line: 24
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), DropdownComponent (copy), KnitClient (copy), src (copy), ToggleButton (copy), ToggleButtonGroup (copy), StudioQueueType (copy), getQueueMeta (copy), HostPanelDropdown (copy), HostPanelDropdownMeta (copy), HostPanelToggle (copy), HostPanelToggleValue (copy), LiveServerVisibilityMode (copy), Theme (copy), HostPanelSetting (copy), HostPanelTextBox (copy), v2 (copy)
    local useState = p2.useState

    useState = p2.useEffect

    local v4, v5

    if DeviceUtil.isHoarceKat() then
        v4 = getQueueMeta(StudioQueueType)
    else
        v5 = KnitClient.Controllers.MatchController:getCustomMatchConfig()

        if if v5 == nil then v5 else v5.queueType then
            v4 = getQueueMeta(v5.queueType)
        end
    end

    local v6, disabledToggles

    if v4 ~= nil then
        v5 = v4.customMatchConfig

        if v5 ~= nil then
            v5 = v5.hostPanel

            if v5 ~= nil then
                disabledToggles = v5.disabledToggles
                v6 = HostPanelToggle.GameVisibilityMode
                v5 = table.find(disabledToggles, v6) ~= nil
            end
        end
    else
        v5 = v4
    end

    disabledToggles = not v5 and src.createElement(HostPanelSetting, {
        Name = "Visibility Mode",
        Hint = "(Let others find your game)",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.GameVisibilityMode],
            OnChange = function(p3) -- OnChange | line: 59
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
    v5 = {
        AdditionalSpace = 150,
        ScrollingFrameProps = {
            Size = UDim2.new(1, 0, 1, 0)
        }
    }
    v6 = {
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

    local v7 = #v6

    if disabledToggles then
        v6[v7 + 1] = disabledToggles
    end

    v7 = #v6

    local disabledToggles2, v8

    if v4 ~= nil then
        disabledToggles = v4.customMatchConfig

        if disabledToggles ~= nil then
            disabledToggles = disabledToggles.hostPanel

            if disabledToggles ~= nil then
                disabledToggles2 = disabledToggles.disabledToggles
                v8 = HostPanelToggle.LockServer
                disabledToggles = table.find(disabledToggles2, v8) ~= nil
            end
        end
    else
        disabledToggles = v4
    end

    disabledToggles2 = not disabledToggles and src.createElement(HostPanelSetting, {
        Name = "Lock Server",
        Hint = "(Blocks player joins)",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.LockServer],
            OnChange = function(p4) -- OnChange | line: 132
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
        v6[v7 + 1] = disabledToggles2
    end

    v7 = #v6
    v8 = v7 + 1

    local createElement = src.createElement
    local v9 = {
        Name = "Server Max Players",
        Size = v2
    }
    local createElement2 = src.createElement
    local v10 = {
        NumbersOnly = true
    }

    v10.Text = tostring(p1.store.CustomMatch.serverMaxPlayers)

    local serverMaxPlayers = p1.store.CustomMatch.serverMaxPlayers

    v10.PlaceholderText = tostring(serverMaxPlayers)

    function v10.OnFocusLost(p5) -- line: 160
        -- upvalues: KnitClient (copy)
        local v11 = tonumber(p5)

        if v11 ~= 0 and v11 == v11 and v11 then
            KnitClient.Controllers.CustomMatchController:setSeverMaxPlayers(v11)
        end
    end

    v6[v8] = createElement(HostPanelSetting, v9, { createElement2(HostPanelTextBox, v10) })

    if v4 ~= nil then
        disabledToggles2 = v4.customMatchConfig

        if disabledToggles2 ~= nil then
            disabledToggles2 = disabledToggles2.hostPanel

            if disabledToggles2 ~= nil then
                disabledToggles = disabledToggles2.disabledToggles
                v8 = HostPanelToggle.TeamOverflow
                disabledToggles2 = table.find(disabledToggles, v8) ~= nil
            end
        end
    else
        disabledToggles2 = v4
    end

    v8 = not disabledToggles2 and src.createElement(HostPanelSetting, {
        Name = "Team Overflow",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.TeamOverflow],
            OnChange = function(p6) -- OnChange | line: 188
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

    if v8 then
        v6[v7 + 2] = v8
    end

    v7 = #v6

    if v4 ~= nil then
        v8 = v4.customMatchConfig

        if v8 ~= nil then
            v8 = v8.hostPanel

            if v8 ~= nil then
                disabledToggles2 = v8.disabledToggles
                createElement = HostPanelToggle.TeamSwitching
                v8 = table.find(disabledToggles2, createElement) ~= nil
            end
        end
    else
        v8 = v4
    end

    createElement = not v8 and src.createElement(HostPanelSetting, {
        Name = "Team Switching",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.TeamSwitching],
            OnChange = function(p7) -- OnChange | line: 228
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
        v6[v7 + 1] = createElement
    end

    v7 = #v6

    local v12

    if v4 ~= nil then
        createElement = v4.customMatchConfig

        if createElement ~= nil then
            createElement = createElement.hostPanel

            if createElement ~= nil then
                v8 = createElement.disabledToggles
                v12 = HostPanelToggle.LateJoining
                createElement = table.find(v8, v12) ~= nil
            end
        end
    else
        createElement = v4
    end

    v12 = not createElement and src.createElement(HostPanelSetting, {
        Name = "Late Joining",
        Hint = "(Allow players to join while the match is running)",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.LateJoining],
            OnChange = function(p8) -- OnChange | line: 269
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

    if v12 then
        v6[v7 + 1] = v12
    end

    v7 = #v6

    if v4 ~= nil then
        v12 = v4.customMatchConfig

        if v12 ~= nil then
            v12 = v12.hostPanel

            if v12 ~= nil then
                createElement = v12.disabledToggles
                v9 = HostPanelToggle.LateJoining
                v12 = table.find(createElement, v9) ~= nil
            end
        end
    else
        v12 = v4
    end

    v9 = not v12

    local v13, createElement3, v14, createElement4

    if v9 then
        createElement3 = src.createElement
        v13 = {
            Name = "Late Joiner Team",
            Hint = "(Team assignment for late joiners)",
            Size = v2
        }
        v14 = src.createElement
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

        function createElement4.OnItemSelected(p9) -- line: 319
            -- upvalues: DeviceUtil (copy), KnitClient (copy), HostPanelDropdown (copy)
            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.CustomMatchController:setDropdown(HostPanelDropdown.LateJoinTeam, p9)
            end
        end

        v9 = createElement3(HostPanelSetting, v13, { v14(DropdownComponent, createElement4) })
    end

    if v9 then
        v6[v7 + 1] = v9
    end

    v7 = #v6

    if v4 ~= nil then
        v9 = v4.customMatchConfig

        if v9 ~= nil then
            v9 = v9.hostPanel

            if v9 ~= nil then
                v12 = v9.disabledToggles
                createElement3 = HostPanelToggle.AutoRestartGame
                v9 = table.find(v12, createElement3) ~= nil
            end
        end
    else
        v9 = v4
    end

    createElement3 = not v9 and src.createElement(HostPanelSetting, {
        Name = "Auto Restart Game",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.AutoRestartGame],
            OnChange = function(p10) -- OnChange | line: 354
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
        v6[v7 + 1] = createElement3
    end

    v7 = #v6
    v6[v7 + 1] = src.createElement("TextLabel", {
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
    createElement2 = v7 + 2
    v13 = src.createElement
    v14 = {
        Name = "Deathmatch Time",
        Hint = "(Seconds into the match that the bed will automatically break)",
        Size = v2
    }
    createElement4 = src.createElement

    local v15 = {
        NumbersOnly = true
    }

    v15.Text = tostring(p1.store.CustomMatch.deathmatchTime)

    local deathmatchTime = p1.store.CustomMatch.deathmatchTime

    v15.PlaceholderText = tostring(deathmatchTime)

    function v15.OnFocusLost(p11) -- line: 400
        -- upvalues: KnitClient (copy)
        local v16 = tonumber(p11)

        if v16 ~= 0 and v16 == v16 and v16 then
            KnitClient.Controllers.CustomMatchController:setDeathmatchTime(v16)
        end
    end

    v6[createElement2] = v13(HostPanelSetting, v14, { createElement4(HostPanelTextBox, v15) })

    if v4 ~= nil then
        createElement3 = v4.customMatchConfig

        if createElement3 ~= nil then
            createElement3 = createElement3.hostPanel

            if createElement3 ~= nil then
                v9 = createElement3.disabledToggles
                createElement2 = HostPanelToggle.Emotes
                createElement3 = table.find(v9, createElement2) ~= nil
            end
        end
    else
        createElement3 = v4
    end

    createElement2 = not createElement3 and src.createElement(HostPanelSetting, {
        Name = "Emote Effects",
        Hint = "Toggles emote effects",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.Emotes],
            OnChange = function(p12) -- OnChange | line: 429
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
        v6[v7 + 3] = createElement2
    end

    v7 = #v6

    if v4 ~= nil then
        createElement2 = v4.customMatchConfig

        if createElement2 ~= nil then
            createElement2 = createElement2.hostPanel

            if createElement2 ~= nil then
                createElement3 = createElement2.disabledToggles
                v13 = HostPanelToggle.BypassPlacementLimits
                createElement2 = table.find(createElement3, v13) ~= nil
            end
        end
    else
        createElement2 = v4
    end

    v13 = not createElement2 and src.createElement(HostPanelSetting, {
        Name = "Bypass Placement Limits",
        Hint = "(Ex. Removes tesla placement limit)",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BypassPlacementLimits],
            OnChange = function(p13) -- OnChange | line: 470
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

    if v13 then
        v6[v7 + 1] = v13
    end

    v7 = #v6

    if v4 ~= nil then
        v13 = v4.customMatchConfig

        if v13 ~= nil then
            v13 = v13.hostPanel

            if v13 ~= nil then
                createElement2 = v13.disabledToggles
                v10 = HostPanelToggle.PvP
                v13 = table.find(createElement2, v10) ~= nil
            end
        end
    else
        v13 = v4
    end

    v10 = not v13 and src.createElement(HostPanelSetting, {
        Name = "PvP",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.PvP],
            OnChange = function(p14) -- OnChange | line: 510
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

    if v10 then
        v6[v7 + 1] = v10
    end

    v7 = #v6

    if v4 ~= nil then
        v10 = v4.customMatchConfig

        if v10 ~= nil then
            v10 = v10.hostPanel

            if v10 ~= nil then
                v13 = v10.disabledToggles
                v14 = HostPanelToggle.BedBreaking
                v10 = table.find(v13, v14) ~= nil
            end
        end
    else
        v10 = v4
    end

    v14 = not v10 and src.createElement(HostPanelSetting, {
        Name = "Bed Breaking",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BedBreaking],
            OnChange = function(p15) -- OnChange | line: 554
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

    if v14 then
        v6[v7 + 1] = v14
    end

    v7 = #v6

    if v4 ~= nil then
        v14 = v4.customMatchConfig

        if v14 ~= nil then
            v14 = v14.hostPanel

            if v14 ~= nil then
                v10 = v14.disabledToggles
                serverMaxPlayers = HostPanelToggle.BlockBreaking
                v14 = table.find(v10, serverMaxPlayers) ~= nil
            end
        end
    else
        v14 = v4
    end

    serverMaxPlayers = not v14 and src.createElement(HostPanelSetting, {
        Name = "Block Breaking",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BlockBreaking],
            OnChange = function(p16) -- OnChange | line: 598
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
        v6[v7 + 1] = serverMaxPlayers
    end

    v7 = #v6

    if v4 ~= nil then
        serverMaxPlayers = v4.customMatchConfig

        if serverMaxPlayers ~= nil then
            serverMaxPlayers = serverMaxPlayers.hostPanel

            if serverMaxPlayers ~= nil then
                v14 = serverMaxPlayers.disabledToggles
                createElement4 = HostPanelToggle.BlockPlacing
                serverMaxPlayers = table.find(v14, createElement4) ~= nil
            end
        end
    else
        serverMaxPlayers = v4
    end

    createElement4 = not serverMaxPlayers and src.createElement(HostPanelSetting, {
        Name = "Block Placing",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.BlockPlacing],
            OnChange = function(p17) -- OnChange | line: 642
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
        v6[v7 + 1] = createElement4
    end

    v7 = #v6

    local v17

    if v4 ~= nil then
        createElement4 = v4.customMatchConfig

        if createElement4 ~= nil then
            createElement4 = createElement4.hostPanel

            if createElement4 ~= nil then
                serverMaxPlayers = createElement4.disabledToggles
                v17 = HostPanelToggle.HideAllNametags
                createElement4 = table.find(serverMaxPlayers, v17) ~= nil
            end
        end
    else
        createElement4 = v4
    end

    v17 = not createElement4 and src.createElement(HostPanelSetting, {
        Name = "Hide All Nametags",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.HideAllNametags],
            OnChange = function(p18) -- OnChange | line: 686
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

    if v17 then
        v6[v7 + 1] = v17
    end

    v7 = #v6

    if v4 ~= nil then
        v17 = v4.customMatchConfig

        if v17 ~= nil then
            v17 = v17.hostPanel

            if v17 ~= nil then
                createElement4 = v17.disabledToggles
                v15 = HostPanelToggle.KeepInventoryOnDeath
                v17 = table.find(createElement4, v15) ~= nil
            end
        end
    else
        v17 = v4
    end

    v15 = not v17 and src.createElement(HostPanelSetting, {
        Name = "Keep Inventory on Death",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.KeepInventoryOnDeath],
            OnChange = function(p19) -- OnChange | line: 730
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

    if v15 then
        v6[v7 + 1] = v15
    end

    v7 = #v6

    local v18

    if v4 ~= nil then
        v15 = v4.customMatchConfig

        if v15 ~= nil then
            v15 = v15.hostPanel

            if v15 ~= nil then
                v17 = v15.disabledToggles
                v18 = HostPanelToggle.AllowRandomlySelectedShopItems
                v15 = table.find(v17, v18) ~= nil
            end
        end
    else
        v15 = v4
    end

    v18 = not v15 and src.createElement(HostPanelSetting, {
        Name = "Allow Randomly Selected Shop Items",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.AllowRandomlySelectedShopItems],
            OnChange = function(p20) -- OnChange | line: 770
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

    if v18 then
        v6[v7 + 1] = v18
    end

    v7 = #v6

    if v4 ~= nil then
        v18 = v4.customMatchConfig

        if v18 ~= nil then
            v18 = v18.hostPanel

            if v18 ~= nil then
                v15 = v18.disabledToggles
                deathmatchTime = HostPanelToggle.AllowRandomlySelectedShopItems
                v18 = table.find(v15, deathmatchTime) ~= nil
            end
        end
    else
        v18 = v4
    end

    deathmatchTime = not v18

    local v19, v20, v21, randomlySelectedShopItemCount

    if deathmatchTime then
        v18 = {
            Name = "Randomly Selected Shop Item Count",
            Hint = "",
            Size = v2
        }

        local t1 = {}

        v20 = #t1
        v21 = {}
        randomlySelectedShopItemCount = p1.store.CustomMatch.randomlySelectedShopItemCount

        if randomlySelectedShopItemCount == nil then
            randomlySelectedShopItemCount = 0
        end

        v21.Text = tostring(randomlySelectedShopItemCount)
        randomlySelectedShopItemCount = p1.store.CustomMatch.randomlySelectedShopItemCount

        if randomlySelectedShopItemCount == nil then
            randomlySelectedShopItemCount = 0
        end

        v21.PlaceholderText = tostring(randomlySelectedShopItemCount)
        v21.NumbersOnly = true

        v21.OnFocusLost = function(p21) -- line: 823
            -- upvalues: KnitClient (copy)
            local v22 = tonumber(p21)

            if v22 ~= 0 and v22 == v22 and v22 then
                KnitClient.Controllers.CustomMatchController:setRandomlySelectedShopItemCount(v22)
            end
        end

        t1[v20 + 1] = src.createElement(HostPanelTextBox, v21)
        deathmatchTime = src.createElement(HostPanelSetting, v18, t1)
    end

    if deathmatchTime then
        v6[v7 + 1] = deathmatchTime
    end

    v7 = #v6
    v6[v7 + 1] = src.createElement("TextLabel", {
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

    if v4 ~= nil then
        deathmatchTime = v4.customMatchConfig

        if deathmatchTime ~= nil then
            deathmatchTime = deathmatchTime.hostPanel

            if deathmatchTime ~= nil then
                v19 = deathmatchTime.disabledToggles
                v20 = HostPanelToggle.SpawnOres
                deathmatchTime = table.find(v19, v20) ~= nil
            end
        end
    else
        deathmatchTime = v4
    end

    v19 = not deathmatchTime and src.createElement(HostPanelSetting, {
        Name = "Spawn Ores",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnOres],
            OnChange = function(p22) -- OnChange | line: 873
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

    if v19 then
        v6[v7 + 2] = v19
    end

    v7 = #v6

    if v4 ~= nil then
        v19 = v4.customMatchConfig

        if v19 ~= nil then
            v19 = v19.hostPanel

            if v19 ~= nil then
                deathmatchTime = v19.disabledToggles
                v20 = HostPanelToggle.SpawnGuardians
                v19 = table.find(deathmatchTime, v20) ~= nil
            end
        end
    else
        v19 = v4
    end

    v20 = not v19 and src.createElement(HostPanelSetting, {
        Name = "Spawn Diamond Guardians",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnGuardians],
            OnChange = function(p23) -- OnChange | line: 913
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

    if v20 then
        v6[v7 + 1] = v20
    end

    v7 = #v6

    if v4 ~= nil then
        v20 = v4.customMatchConfig

        if v20 ~= nil then
            v20 = v20.hostPanel

            if v20 ~= nil then
                v19 = v20.disabledToggles
                v21 = HostPanelToggle.SpawnTitan
                v20 = table.find(v19, v21) ~= nil
            end
        end
    else
        v20 = v4
    end

    v21 = not v20 and src.createElement(HostPanelSetting, {
        Name = "Spawn Titan",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.SpawnTitan],
            OnChange = function(p24) -- OnChange | line: 953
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

    if v21 then
        v6[v7 + 1] = v21
    end

    v7 = #v6

    if v4 ~= nil then
        v21 = v4.customMatchConfig

        if v21 ~= nil then
            v21 = v21.hostPanel

            if v21 ~= nil then
                v20 = v21.disabledToggles
                randomlySelectedShopItemCount = HostPanelToggle.Recalling
                v21 = table.find(v20, randomlySelectedShopItemCount) ~= nil
            end
        end
    else
        v21 = v4
    end

    randomlySelectedShopItemCount = not v21 and src.createElement(HostPanelSetting, {
        Name = "Base Recalling",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.Recalling],
            OnChange = function(p25) -- OnChange | line: 993
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.Recalling, p25)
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

    if randomlySelectedShopItemCount then
        v6[v7 + 1] = randomlySelectedShopItemCount
    end

    v7 = #v6

    local LateJoining

    if v4 ~= nil then
        randomlySelectedShopItemCount = v4.customMatchConfig

        if randomlySelectedShopItemCount ~= nil then
            randomlySelectedShopItemCount = randomlySelectedShopItemCount.hostPanel

            if randomlySelectedShopItemCount ~= nil then
                v21 = randomlySelectedShopItemCount.disabledToggles
                LateJoining = HostPanelToggle.LateJoining
                randomlySelectedShopItemCount = table.find(v21, LateJoining) ~= nil
            end
        end
    else
        randomlySelectedShopItemCount = v4
    end

    LateJoining = not randomlySelectedShopItemCount

    local createElement5

    if LateJoining then
        LateJoining = src.createElement(HostPanelSetting, {
            Name = "Weather Type",
            Hint = "",
            Size = v2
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
                OnItemSelected = function(p26) -- OnItemSelected | line: 1044
                    -- upvalues: DeviceUtil (copy), KnitClient (copy), HostPanelDropdown (copy)
                    if not DeviceUtil.isHoarceKat() then
                        KnitClient.Controllers.CustomMatchController:setDropdown(HostPanelDropdown.Weather, p26)
                    end
                end
            })
        })
    end

    if LateJoining then
        v6[v7 + 1] = LateJoining
    end

    v7 = #v6

    if v4 ~= nil then
        LateJoining = v4.customMatchConfig

        if LateJoining ~= nil then
            LateJoining = LateJoining.hostPanel

            if LateJoining ~= nil then
                randomlySelectedShopItemCount = LateJoining.disabledToggles
                createElement5 = HostPanelToggle.PassiveWeatherEffectsEnabled
                LateJoining = table.find(randomlySelectedShopItemCount, createElement5) ~= nil
            end
        end
    else
        LateJoining = v4
    end

    createElement5 = not LateJoining and src.createElement(HostPanelSetting, {
        Name = "Passive Weather Effects",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.PassiveWeatherEffectsEnabled],
            OnChange = function(p27) -- OnChange | line: 1079
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.PassiveWeatherEffectsEnabled, p27)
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
        v6[v7 + 1] = createElement5
    end

    v7 = #v6

    if v4 ~= nil then
        v4 = v4.customMatchConfig

        if v4 ~= nil then
            v4 = v4.hostPanel

            if v4 ~= nil then
                LateJoining = v4.disabledToggles
                v4 = HostPanelToggle.WeatherEventsEnabled
                v4 = table.find(LateJoining, v4) ~= nil
            end
        end
    end

    local v23 = not v4 and src.createElement(HostPanelSetting, {
        Name = "Major Weather Events",
        Size = v2
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.WeatherEventsEnabled],
            OnChange = function(p28) -- OnChange | line: 1119
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.WeatherEventsEnabled, p28)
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

    if v23 then
        v6[v7 + 1] = v23
    end

    return src.createElement(AutoCanvasScrollingFrame, v5, v6)
end

return {
    HostPanelGeneralTab = src2.new(src)(v3)
}
