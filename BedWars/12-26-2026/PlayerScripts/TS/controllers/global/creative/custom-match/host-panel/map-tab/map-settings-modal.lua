-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DarkBackground, DividerComponent = out.ButtonComponent, out.ColorUtil, out.DarkBackground, out.DividerComponent
local Empty, ScaleComponent, SlideIn, TextInputComponent = out.Empty, out.ScaleComponent, out.SlideIn, out.TextInputComponent
local WidgetComponent = out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local MapBrowserTagsGrid = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lobby", "custom-matches", "ui", "tabs", "map-browser", "map-browser-tags-grid").MapBrowserTagsGrid
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), TextInputComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), MapBrowserTagsGrid (copy), ToggleButton (copy), ToggleButtonGroup (copy), MapSaveUtil (copy), Theme (copy)
    local useState = p2.useState
    local v2, v3 = useState(false)
    local t1 = {}

    for v4, v5 in p1.MapSaveDisplayInfo do
        t1[v4] = v5
    end

    local v6, v7 = useState(t1)

    local function v8() -- line: 31
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), Flamework (copy), KnitClient (copy)
        v3(true)
        KnitClient.Controllers.CustomMatchController:updateMapSaveSettings(p1.MapSaveDisplayInfo.code, {
            name = v6.name,
            description = v6.description,
            image = v6.image,
            tags = v6.tags,
            copylock = v6.copylock
        }):andThen(function(p3) -- line: 41
            -- upvalues: v3 (copy), Flamework (copy)
            v3(false)

            if if p3 == nil then p3 else p3.success then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Succesfully saved map settings"
                })
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Failed to save map settings"
                })
            end
        end)
    end

    local v9 = v6.image == nil or v6.image == ""
    local t2 = {
        ResetOnSpawn = false,
        DisplayOrder = 1000
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = "MapSettingsModal"
        })
    }
    local v10 = #t3
    local t4 = {}
    local v11 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(500, 600)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(700, 840),
            ScreenPadding = Vector2.new(12, 12)
        })
    }
    local v12 = #t6
    local t7 = {
        AppId = "MapSettingsModal",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = "Map Settings: <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. p1.MapSaveDisplayInfo.name .. "</font>",
        OnClose = function() -- OnClose | line: 91
            -- upvalues: Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MapSettingsModal")
        end
    }
    local t8 = {}
    local v13 = #t8
    local t9 = {
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.3,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.fromScale(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        MapNameField = src.createElement(Empty, {
            AutomaticSize = "Y",
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "<b>Map Name</b>",
                RichText = true,
                TextTransparency = 0.1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 14),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            }),
            src.createElement(TextInputComponent, {
                TextBox = {
                    ClearTextOnFocus = false,
                    Position = UDim2.fromOffset(0, 17),
                    Size = UDim2.fromOffset(140, 28),
                    Text = v6.name,
                    TextXAlignment = Enum.TextXAlignment.Left
                },
                OnFocusLost = function(p4) -- OnFocusLost | line: 138
                    -- upvalues: v6 (copy), v7 (copy)
                    local t13 = {}

                    for v15, v16 in v6 do
                        t13[v15] = v16
                    end

                    t13.name = p4

                    return v7(t13)
                end,
                MaxCharacters = MapSaveUtil.MAP_NAME_MAX_CHARS
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.05, 0),
                    PaddingBottom = UDim.new(0.05, 0),
                    PaddingLeft = UDim.new(0.05, 0),
                    PaddingRight = UDim.new(0.05, 0)
                })
            })
        })
    }
    local v17 = #t10
    local t14 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t15 = {}
    local v18 = #t15
    local t16 = {
        Size = UDim2.new(0.5, 0, 0, 36)
    }
    local t17 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "<b>Thumbnail Asset Id</b>",
            RichText = true,
            TextTransparency = 0.1,
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.Roboto
        })
    }
    local v19 = #t17
    local t18 = {}
    local t19 = {
        Position = UDim2.fromOffset(0, 22),
        Size = UDim2.fromOffset(140, 28)
    }
    local image = v6.image

    t19.Text = if image ~= nil then string.gsub(image, "rbxassetid://", "") else image
    t19.PlaceholderText = "14181700012"
    t19.ClearTextOnFocus = false
    t19.TextXAlignment = Enum.TextXAlignment.Left
    t18.TextBox = t19

    t18.OnFocusLost = function(p5) -- line: 197
        -- upvalues: v6 (copy), v7 (copy)
        local t20 = {}

        for v20, v21 in v6 do
            t20[v20] = v21
        end

        t20.image = p5

        return v7(t20)
    end

    t18.MaxCharacters = 20
    t17[v19 + 1] = src.createElement(TextInputComponent, t18, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    })
    t15[v18 + 1] = src.createElement(Empty, t16, t17)

    local t21 = {
        Size = UDim2.new(0.5, 0, 0, 42),
        Position = UDim2.new(0, 150, 1, 0),
        AnchorPoint = Vector2.new(0, 1)
    }

    if v9 then
        t21.Image = ""
    else
        local image = v6.image

        if image ~= nil then
            image = string.gsub(image, "rbxassetid://", "")
        end

        t21.Image = "rbxassetid://" .. tostring(image)
    end

    t21.BackgroundColor3 = Theme.backgroundTertiary
    t21.BackgroundTransparency = 0
    t21.BorderSizePixel = 0
    t15[v18 + 2] = src.createElement("ImageLabel", t21, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t10.MapThumbnailField = src.createElement(Empty, t14, t15)
    t10.MapDescriptionField = src.createElement(Empty, {
        AutomaticSize = "Y",
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "<b>Description</b>",
            RichText = true,
            TextTransparency = 0.1,
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.Roboto
        }),
        src.createElement(TextInputComponent, {
            TextBox = {
                PlaceholderText = "Introduce your map to the public!",
                ClearTextOnFocus = false,
                TextWrapped = true,
                Position = UDim2.fromOffset(0, 22),
                Size = UDim2.new(0.8, 0, 0, 60),
                Text = p1.MapSaveDisplayInfo.description,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            },
            OnFocusLost = function(p6) -- OnFocusLost | line: 270
                -- upvalues: v6 (copy), v7 (copy)
                local t24 = {}

                for v23, v24 in v6 do
                    t24[v23] = v24
                end

                t24.description = p6

                return v7(t24)
            end,
            MaxCharacters = MapSaveUtil.MAP_DESCRIPTION_MAX_CHARS
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.1, 0),
                PaddingBottom = UDim.new(0.1, 0),
                PaddingLeft = UDim.new(0.02, 0),
                PaddingRight = UDim.new(0.02, 0)
            })
        })
    })
    t10.MapTags = src.createElement(Empty, {
        AutomaticSize = "Y",
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0)
    }, {
        src.createElement(Empty, {
            Size = UDim2.new(0.5, 0, 0, 36)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextTransparency = 0.1,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 14),
                Text = "<b>Tags</b> <font transparency=\".3\">(Max " .. tostring(MapSaveUtil.MAP_MAX_TAGS) .. ")</font>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            })
        }),
        src.createElement(MapBrowserTagsGrid, {
            DefaultTags = v6.tags or {},
            OnChange = function(_, _, p9) -- OnChange | line: 310
                -- upvalues: v6 (copy), v7 (copy)
                local t29 = {}

                for v26, v27 in v6 do
                    t29[v26] = v27
                end

                t29.tags = p9
                v7(t29)
            end,
            FrameProps = {
                Size = UDim2.new(1, 0, 0, 24),
                Position = UDim2.new(0, 0, 0, 20)
            }
        })
    })
    t10[v17 + 1] = src.createElement(Empty, {
        AutomaticSize = "Y",
        LayoutOrder = 5,
        Size = UDim2.fromScale(1, 0)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "<b>Copylock Map</b> <font transparency=\".3\">(Locking the map will prevent players from copying the map)</font>",
            RichText = true,
            TextWrapped = true,
            TextTransparency = 0.1,
            TextSize = 14,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.Roboto
        }),
        src.createElement(ToggleButtonGroup, {
            Value = v6.copylock and "locked" or "copyable",
            OnChange = function(p10) -- OnChange | line: 343
                -- upvalues: v6 (copy), v7 (copy)
                local t32 = {}

                for v30, v31 in v6 do
                    t32[v30] = v31
                end

                t32.copylock = p10 == "locked"
                v7(t32)
            end,
            FrameProps = {
                Size = UDim2.fromOffset(130, 28),
                Position = UDim2.fromOffset(0, 22)
            }
        }, {
            src.createElement(ToggleButton, {
                Value = "copyable",
                Text = "Copyable"
            }),
            src.createElement(ToggleButton, {
                Value = "locked",
                Text = "Locked"
            })
        })
    })
    t10[v17 + 2] = src.createElement(DividerComponent, {
        LayoutOrder = 6
    })
    t10.ActionsList = src.createElement(Empty, {
        AutomaticSize = "Y",
        LayoutOrder = 7,
        Size = UDim2.new(1, 0, 0, 0)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(ButtonComponent, {
            Text = "Save Settings",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 22),
            OnClick = v8,
            Loading = v2
        })
    })
    t8[v13 + 1] = src.createElement("ScrollingFrame", t9, t10)
    t6[v12 + 1] = src.createElement(WidgetComponent, t7, t8)
    t4[v11 + 1] = src.createElement("Frame", t5, t6)
    t3[v10 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", t2, t3)
end

local v32 = src2.new(src)(v1)

return {
    MapSettingsModal = src3.connect(function(_, p12) -- line: 396
        local t33 = {}

        for v33, v34 in p12 do
            t33[v33] = v34
        end

        return t33
    end)(v32)
}
