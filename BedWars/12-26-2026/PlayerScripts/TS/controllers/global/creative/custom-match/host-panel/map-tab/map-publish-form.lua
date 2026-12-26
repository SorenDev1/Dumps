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

            if if p3 == nil then p3 else p3.success then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Successfully published map"
                })
            else
                local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local v10 = if p3 == nil then p3 else p3.errorMessage

                if v10 == nil then
                    v10 = "Failed to publish map"
                end

                v9:sendErrorNotification({
                    message = v10
                })
            end
        end):catch(function() -- line: 63
            -- upvalues: v3 (copy), Flamework (copy)
            v3(false)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "Map publishing is temporarily unavailable. Please try again."
            })
        end)
    end

    local v11 = v6.image == nil or v6.image == ""
    local t3 = {
        ResetOnSpawn = false,
        DisplayOrder = 1000
    }
    local t4 = {
        src.createElement(DarkBackground, {
            AppId = "PublishMapModal"
        })
    }
    local v12 = #t4
    local t5 = {}
    local v13 = #t5
    local t6 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(900, 600)
    }
    local t7 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(700, 640),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v14 = #t7
    local t8 = {
        AppId = "PublishMapModal",
        AutomaticContainerSize = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = "Publish Map: <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. p1.MapSaveDisplayInfo.name .. "</font>",
        OnClose = function() -- OnClose | line: 103
            -- upvalues: Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PublishMapModal")
        end
    }
    local t9 = {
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
                OnFocusLost = function(p4) -- OnFocusLost | line: 137
                    -- upvalues: v6 (copy), v7 (copy)
                    local t12 = {}

                    for v16, v17 in v6 do
                        t12[v16] = v17
                    end

                    t12.name = p4

                    return v7(t12)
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
    local v18 = #t9
    local t13 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t14 = {}
    local v19 = #t14
    local t15 = {
        Size = UDim2.new(0.5, 0, 0, 36)
    }
    local t16 = {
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
    local v20 = #t16
    local t17 = {}
    local t18 = {
        Position = UDim2.fromOffset(0, 22),
        Size = UDim2.fromOffset(140, 28)
    }
    local image = v6.image

    t18.Text = if image ~= nil then string.gsub(image, "rbxassetid://", "") else image
    t18.PlaceholderText = "14181700012"
    t18.ClearTextOnFocus = false
    t18.TextXAlignment = Enum.TextXAlignment.Left
    t17.TextBox = t18

    t17.OnFocusLost = function(p5) -- line: 196
        -- upvalues: v6 (copy), v7 (copy)
        local t19 = {}

        for v21, v22 in v6 do
            t19[v21] = v22
        end

        t19.image = p5

        return v7(t19)
    end

    t17.MaxCharacters = 20
    t16[v20 + 1] = src.createElement(TextInputComponent, t17, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    })
    t14[v19 + 1] = src.createElement(Empty, t15, t16)

    local t20 = {
        Size = UDim2.new(0.5, 0, 0, 42),
        Position = UDim2.new(0, 150, 1, 0),
        AnchorPoint = Vector2.new(0, 1)
    }

    if v11 then
        t20.Image = ""
    else
        local image = v6.image

        if image ~= nil then
            image = string.gsub(image, "rbxassetid://", "")
        end

        t20.Image = "rbxassetid://" .. tostring(image)
    end

    t20.BackgroundColor3 = Theme.backgroundTertiary
    t20.BackgroundTransparency = 0
    t20.BorderSizePixel = 0
    t14[v19 + 2] = src.createElement("ImageLabel", t20, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t9.MapThumbnailField = src.createElement(Empty, t13, t14)
    t9.MapDescriptionField = src.createElement(Empty, {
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
            OnFocusLost = function(p6) -- OnFocusLost | line: 268
                -- upvalues: v6 (copy), v7 (copy)
                local t23 = {}

                for v24, v25 in v6 do
                    t23[v24] = v25
                end

                t23.description = p6

                return v7(t23)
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
    t9.MapTags = src.createElement(Empty, {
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
            OnChange = function(_, _, p9) -- OnChange | line: 308
                -- upvalues: v6 (copy), v7 (copy)
                local t28 = {}

                for v27, v28 in v6 do
                    t28[v27] = v28
                end

                t28.tags = p9
                v7(t28)
            end,
            FrameProps = {
                Size = UDim2.new(1, 0, 0, 24),
                Position = UDim2.new(0, 0, 0, 20)
            }
        })
    })
    t9[v18 + 1] = src.createElement(DividerComponent, {
        LayoutOrder = 5
    })
    t9.ActionsList = src.createElement(Empty, {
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
    t7[v14 + 1] = src.createElement(WidgetComponent, t8, t9)
    t5[v13 + 1] = src.createElement("Frame", t6, t7)
    t4[v12 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createElement("ScreenGui", t3, t4)
end

local v29 = src2.new(src)(v1)

return {
    MapPublishForm = src3.connect(function(_, p11) -- line: 355
        local t29 = {}

        for v30, v31 in p11 do
            t29[v30] = v31
        end

        return t29
    end)(v29)
}
