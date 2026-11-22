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
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), TextInputComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), MapBrowserTagsGrid (copy), MapSaveUtil (copy), Theme (copy)
    local useState = p2.useState
    local v2, v3 = useState(false)
    local t1 = {}

    for v4, v5 in p1.MapSaveDisplayInfo do
        t1[v4] = v5
    end

    local v6, v7 = useState(t1)

    local function v8() -- line: 29
        -- upvalues: p1 (copy), v3 (copy), v6 (copy), Flamework (copy), KnitClient (copy)
        v3(true)
        KnitClient.Controllers.CustomMapBrowserController:publishMap(p1.MapSaveDisplayInfo.code, {
            mapTitle = v6.name,
            mapDescription = v6.description,
            thumbnailImage = v6.image,
            tags = v6.tags
        }):andThen(function(p3) -- line: 37
            -- upvalues: v3 (copy), Flamework (copy)
            v3(false)

            if p3.success then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Successfully published map"
                })
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = p3.errorMessage
                })
            end
        end):catch(function() -- line: 49
            -- upvalues: v3 (copy), Flamework (copy)
            v3(false)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "Map publishing is temporarily unavailable. Please try again."
            })
        end)
    end

    local v9 = v6.image == nil or v6.image == ""
    local t2 = {
        ResetOnSpawn = false,
        DisplayOrder = 1000
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = "PublishMapModal"
        })
    }
    local v10 = #t3
    local t4 = {}
    local v11 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(900, 600)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(700, 640),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v12 = #t6
    local t7 = {
        AppId = "PublishMapModal",
        AutomaticContainerSize = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = "Publish Map: <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. p1.MapSaveDisplayInfo.name .. "</font>",
        OnClose = function() -- OnClose | line: 89
            -- upvalues: Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PublishMapModal")
        end
    }
    local t8 = {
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
                OnFocusLost = function(p4) -- OnFocusLost | line: 123
                    -- upvalues: v6 (copy), v7 (copy)
                    local t11 = {}

                    for v14, v15 in v6 do
                        t11[v14] = v15
                    end

                    t11.name = p4

                    return v7(t11)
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
    local v16 = #t8
    local t12 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t13 = {}
    local v17 = #t13
    local t14 = {
        Size = UDim2.new(0.5, 0, 0, 36)
    }
    local t15 = {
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
    local v18 = #t15
    local t16 = {}
    local t17 = {
        Position = UDim2.fromOffset(0, 22),
        Size = UDim2.fromOffset(140, 28)
    }
    local image = v6.image

    t17.Text = if image ~= nil then string.gsub(image, "rbxassetid://", "") else image
    t17.PlaceholderText = "14181700012"
    t17.ClearTextOnFocus = false
    t17.TextXAlignment = Enum.TextXAlignment.Left
    t16.TextBox = t17

    t16.OnFocusLost = function(p5) -- line: 182
        -- upvalues: v6 (copy), v7 (copy)
        local t18 = {}

        for v19, v20 in v6 do
            t18[v19] = v20
        end

        t18.image = p5

        return v7(t18)
    end

    t16.MaxCharacters = 20
    t15[v18 + 1] = src.createElement(TextInputComponent, t16, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    })
    t13[v17 + 1] = src.createElement(Empty, t14, t15)

    local t19 = {
        Size = UDim2.new(0.5, 0, 0, 42),
        Position = UDim2.new(0, 150, 1, 0),
        AnchorPoint = Vector2.new(0, 1)
    }

    if v9 then
        t19.Image = ""
    else
        local image = v6.image

        if image ~= nil then
            image = string.gsub(image, "rbxassetid://", "")
        end

        t19.Image = "rbxassetid://" .. tostring(image)
    end

    t19.BackgroundColor3 = Theme.backgroundTertiary
    t19.BackgroundTransparency = 0
    t19.BorderSizePixel = 0
    t13[v17 + 2] = src.createElement("ImageLabel", t19, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t8.MapThumbnailField = src.createElement(Empty, t12, t13)
    t8.MapDescriptionField = src.createElement(Empty, {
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
                TextWrapped = true,
                Position = UDim2.fromOffset(0, 22),
                Size = UDim2.new(0.8, 0, 0, 60),
                Text = p1.MapSaveDisplayInfo.description,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            },
            OnFocusLost = function(p6) -- OnFocusLost | line: 254
                -- upvalues: v6 (copy), v7 (copy)
                local t22 = {}

                for v22, v23 in v6 do
                    t22[v22] = v23
                end

                t22.description = p6

                return v7(t22)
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
    t8.MapTags = src.createElement(Empty, {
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
                Text = "<b>Tags (Max " .. tostring(MapSaveUtil.MAP_MAX_TAGS) .. ")</b>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Enum.Font.Roboto
            })
        }),
        src.createElement(MapBrowserTagsGrid, {
            DefaultTags = v6.tags or {},
            OnChange = function(_, _, p9) -- OnChange | line: 294
                -- upvalues: v6 (copy), v7 (copy)
                local t27 = {}

                for v25, v26 in v6 do
                    t27[v25] = v26
                end

                t27.tags = p9
                v7(t27)
            end,
            FrameProps = {
                Size = UDim2.new(1, 0, 0, 24),
                Position = UDim2.new(0, 0, 0, 20)
            }
        })
    })
    t8[v16 + 1] = src.createElement(DividerComponent, {
        LayoutOrder = 5
    })
    t8.ActionsList = src.createElement(Empty, {
        LayoutOrder = 6,
        Size = UDim2.new(1, 0, 0, 50)
    }, {
        src.createElement("TextLabel", {
            Text = "Publishing a map will let other players search and play your map! Published maps are a different copy of your map save.",
            TextTransparency = 0.3,
            TextWrapped = true,
            TextSize = 14,
            BackgroundTransparency = 1,
            Size = UDim2.new(0.7, 0, 0, 44),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Color3.new(1, 1, 1),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Medium)
        }),
        src.createElement(ButtonComponent, {
            Text = "Publish Map",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            OnClick = v8,
            BackgroundColor3 = Theme.backgroundSuccess,
            Loading = v2
        })
    })
    t6[v12 + 1] = src.createElement(WidgetComponent, t7, t8)
    t4[v11 + 1] = src.createElement("Frame", t5, t6)
    t3[v10 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", t2, t3)
end

local v27 = src2.new(src)(v1)

return {
    MapPublishForm = src3.connect(function(_, p11) -- line: 341
        local t28 = {}

        for v28, v29 in p11 do
            t28[v28] = v29
        end

        return t28
    end)(v27)
}
