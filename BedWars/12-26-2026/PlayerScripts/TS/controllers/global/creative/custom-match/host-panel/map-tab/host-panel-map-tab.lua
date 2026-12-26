-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, AudioManager = out.ColorUtil, out.DeviceUtil, out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto")
local HostPanelToggle, HostPanelToggleValue = v1.HostPanelToggle, v1.HostPanelToggleValue
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent, "components", "host-panel-setting").HostPanelSetting
local MapSaveCard = RuntimeLib.import(script, script.Parent, "map-save-card").MapSaveCard

local function v2(p1, p2) -- line: 27
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), Workspace (copy), ToggleButton (copy), ToggleButtonGroup (copy), HostPanelToggle (copy), HostPanelToggleValue (copy), BedwarsImageId (copy), MapSaveUtil (copy), GameSound (copy), Theme (copy), HostPanelSetting (copy), MapSaveCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5, v6 = useState(not p1.store.CustomMatch.mapSaves)
    local v7, v8 = useState(0)
    local v9 = DeviceUtil.isMobileControls()
    local mapSaveData = p1.store.CustomMatch.mapSaveData

    if mapSaveData then
        local LocalPlayer = Players.LocalPlayer
        local mapSaveData2 = p1.store.CustomMatch.mapSaveData

        if mapSaveData2 ~= nil then
            mapSaveData2 = mapSaveData2.creatorUserId
        end

        mapSaveData = MapSaveUtil:canBypassCopylock(LocalPlayer, mapSaveData2)
    end

    useEffect(function() -- line: 45
        -- upvalues: v6 (copy), v8 (copy), KnitClient (copy), Maid (copy), Workspace (copy)
        local v10 = Maid.new()
        local Map = Workspace:FindFirstChild("Map")

        if Map ~= nil then
            Map = Map:FindFirstChild("Worlds")

            if Map ~= nil then
                Map = Map:FindFirstChildWhichIsA("Folder")
            end
        end

        if Map ~= nil then
            v8(#Map.Blocks:GetChildren() + #Map.BreakableBlocks:GetChildren())
        else
            v10:GiveTask(Workspace.ChildAdded:Connect(function(p3) -- line: 60
                -- upvalues: v8 (copy), Workspace (copy)
                if p3.Name == "Map" then
                    local Map = Workspace:FindFirstChild("Map")

                    if Map ~= nil then
                        Map = Map:FindFirstChild("Worlds")

                        if Map ~= nil then
                            Map = Map:FindFirstChildWhichIsA("Folder")
                        end
                    end

                    if not Map then
                        return nil
                    end

                    v8(#Map.Blocks:GetChildren() + #Map.BreakableBlocks:GetChildren())
                end
            end))
        end

        local v15 = KnitClient.Controllers.CustomMatchController:getMySavedMaps()

        v15:andThen(function() -- line: 80
            -- upvalues: v6 (copy)
            v6(false)
        end)

        return function() -- line: 84
            -- upvalues: v10 (copy), v15 (copy)
            v10:DoCleaning()
            v15:cancel()
        end
    end, {})

    local mapSaveData2 = p1.store.CustomMatch.mapSaveData

    if mapSaveData2 ~= nil then
        mapSaveData2 = mapSaveData2.copylocked
    end

    local v16

    if mapSaveData2 == true and not mapSaveData then
        local t1 = {
            Size = UDim2.fromScale(1, 0.6)
        }
        local t2 = {}
        local v17 = #t2
        local t3 = {
            Size = UDim2.fromScale(1, 1)
        }
        local v18 = ColorUtil.richTextColor(ColorUtil.WHITE)
        local mapSaveData = p1.store.CustomMatch.mapSaveData

        if mapSaveData ~= nil then
            mapSaveData = mapSaveData.mapTitle
        end

        t3.Text = "<b>Copying this map<font color=\"" .. v18 .. "\">(" .. mapSaveData .. ")</font> has been disabled by the creator (" .. tostring(p1.store.CustomMatch.mapSaveData.creatorUserId) .. ")</b>"
        t3.TextScaled = true
        t3.RichText = true
        t3.Font = "Roboto"
        t3.TextColor3 = Theme.backgroundError
        t3.TextXAlignment = "Center"
        t3.TextYAlignment = "Center"
        t3.BackgroundTransparency = 1
        t3.LayoutOrder = 0
        t2[v17 + 1] = src.createElement("TextLabel", t3, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
        v16 = src.createElement(Empty, t1, t2)
    else
        local t4 = {}
        local v19 = #t4
        local t5 = {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Size = UDim2.fromScale(1, 0)
        }
        local mapSaves = p1.store.CustomMatch.mapSaves

        if mapSaves ~= nil then
            mapSaves = #mapSaves
        end

        if mapSaves == nil then
            mapSaves = 0
        end

        t5.Text = "<b>MAP (" .. tostring(mapSaves) .. "/" .. tostring(MapSaveUtil.MAX_MAP_SAVES) .. ")</b>"
        t5.TextScaled = true
        t5.RichText = true
        t5.Font = "Roboto"
        t5.TextColor3 = Theme.textPrimary
        t5.TextXAlignment = "Left"
        t5.TextYAlignment = "Bottom"
        t5.BackgroundTransparency = 1
        t5.LayoutOrder = 1
        t4[v19 + 1] = src.createElement("TextLabel", t5, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })

        local v21

        if v5 then
            v21 = src.createElement("TextLabel", {
                Text = "LOADING MAP SAVES",
                TextScaled = true,
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 20
                })
            })
        else
            local mapSaves = p1.store.CustomMatch.mapSaves

            if mapSaves ~= nil then
                local function v22(p4, p5) -- line: 191
                    -- upvalues: src (copy), MapSaveCard (copy)
                    return src.createFragment({
                        [p4.code] = src.createElement(MapSaveCard, {
                            MapSave = p4,
                            ContainerProps = {
                                LayoutOrder = p5
                            }
                        })
                    })
                end

                local v24 = table.create(#mapSaves)

                for v25, v26 in mapSaves do
                    v24[v25] = v22(v26, v25 - 1, mapSaves)
                end

                mapSaves = v24
            end

            local t6 = {}
            local v27 = #t6

            if mapSaves then
                for v28, v29 in mapSaves do
                    t6[v27 + v28] = v29
                end
            end

            local v30 = #t6
            local mapSaves2 = p1.store.CustomMatch.mapSaves

            if mapSaves2 ~= nil then
                mapSaves2 = #mapSaves2
            end

            if mapSaves2 == nil then
                mapSaves2 = 0
            end

            local v31 = mapSaves2 < MapSaveUtil.MAX_MAP_SAVES

            v31 = v31 and src.createFragment({
                SaveMap = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.3, 1),
                    BackgroundColor3 = Theme.backgroundTertiary,
                    BorderSizePixel = 0,
                    LayoutOrder = MapSaveUtil.MAX_MAP_SAVES,
                    [src.Event.Activated] = function() -- line: 233
                        -- upvalues: v3 (copy), v4 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                        if v3 then
                            return nil
                        end

                        AudioManager:playAudio(GameSound.UI_CLICK)
                        v4(true)
                        KnitClient.Controllers.CustomMatchController:saveMap():andThen(function(p6) -- line: 92
                            -- upvalues: v4 (copy), Flamework (copy)
                            v4(false)

                            if not p6 then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                                    message = "Error: Could not save the map."
                                })
                            end
                        end)
                    end,
                    AutoButtonColor = not v3
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        VerticalAlignment = "Center",
                        HorizontalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.075, 0)
                    }),
                    if v3 then src.createElement("TextLabel", {
                        Text = "<b>SAVING...</b>",
                        RichText = true,
                        TextScaled = true,
                        TextTransparency = 0.5,
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.75, 0.25),
                        TextColor3 = ColorUtil.hexColor(9541119)
                    }) else src.createFragment({
                        src.createElement("ImageLabel", {
                            ScaleType = "Fit",
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(0.25, 0.25),
                            Image = BedwarsImageId.PLUS
                        }),
                        src.createElement("TextLabel", {
                            Text = "<b>SAVE MAP</b>",
                            RichText = true,
                            TextScaled = true,
                            TextTransparency = 0.5,
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(0.75, 0.25),
                            TextColor3 = ColorUtil.hexColor(9541119)
                        })
                    })
                })
            })

            if v31 then
                t6[v30 + 1] = v31
            end

            v21 = src.createFragment(t6)
        end

        local t10 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, v9 and 0.54 or 0.6),
            CanvasSize = UDim2.fromScale(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            ScrollingDirection = Enum.ScrollingDirection.X,
            ScrollBarThickness = v9 and 4 or 6
        }
        local t11 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            })
        }

        t11[#t11 + 1] = v21
        t4[v19 + 2] = src.createElement("ScrollingFrame", t10, t11)
        v16 = src.createFragment(t4)
    end

    local t12 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, v9 and 6 or 10)
        })
    }

    t14[#t14 + 1] = v16

    local v34 = #t14

    t14[v34 + 1] = src.createElement("TextLabel", {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Bottom",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0),
        Text = "<b>" .. tostring(v7) .. " blocks in the map</b>",
        TextColor3 = Theme.textPrimary
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })
    t14[v34 + 2] = src.createElement(HostPanelSetting, {
        Name = "Ignore Build Restricted Regions",
        Hint = "(ex. Allows block placing near spawn points and outside the map)",
        LayoutOrder = 4,
        Size = UDim2.new(0.95, 0, 0, 50)
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.IgnoreBuildRestrictedRegions],
            OnChange = function(p7) -- OnChange | line: 347
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.IgnoreBuildRestrictedRegions, p7)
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
    t14[v34 + 3] = src.createElement(HostPanelSetting, {
        Name = "Out of bounds damage",
        Hint = "Apply damage when players go outside of the map borders",
        LayoutOrder = 5,
        Size = UDim2.new(0.95, 0, 0, 50)
    }, {
        src.createElement(ToggleButtonGroup, {
            Value = p1.store.CustomMatch.generalToggles[HostPanelToggle.MapBorderDamage],
            OnChange = function(p8) -- OnChange | line: 374
                -- upvalues: KnitClient (copy), HostPanelToggle (copy)
                KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.MapBorderDamage, p8)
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

    return src.createElement(Empty, t12, t14)
end

return {
    HostPanelMapTab = src2.new(src)(v2)
}
