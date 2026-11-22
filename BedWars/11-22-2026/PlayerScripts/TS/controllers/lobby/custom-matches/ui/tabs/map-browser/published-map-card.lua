-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, CodesUtil, ColorUtil, DividerComponent = out.CircularSpinner, out.CodesUtil, out.ColorUtil, out.DividerComponent
local Empty, Padding, AudioManager, StringUtil = out.Empty, out.Padding, out.AudioManager, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 22
    -- upvalues: CircularSpinner (copy), CodesUtil (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), Padding (copy), AudioManager (copy), StringUtil (copy), KnitClient (copy), src (copy), ClientStore (copy), QueueType (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), images (copy)
    local useBinding, useState, useEffect = p2.useBinding, p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = useBinding(ClientStore:getState().Lobby.mapBrowserProfileData.ratings[p1.Map.mapId])
    local v5, v6 = useState(ClientStore:getState().Lobby.mapBrowserProfileData.ratings[p1.Map.mapId])
    local v7, v8 = useState("")
    local Map = p1.Map
    local likes = Map.likes
    local v9 = if (not v4:getValue() or v4:getValue() ~= "like") and v5 == "like" then likes + 1 elseif v4:getValue() == "like" and (v5 == "dislike" or v5 == "unset") then likes - 1 else likes

    useEffect(function() -- line: 51
        -- upvalues: v7 (copy), v8 (copy), AudioManager (copy), GameSound (copy)
        local v10 = true

        if v7 ~= "" then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
            task.delay(3, function() -- line: 55
                -- upvalues: v10 (ref), v8 (copy)
                if v10 then
                    v8("")
                end
            end)
        end

        return function() -- line: 61
            -- upvalues: v10 (ref)
            v10 = false
        end
    end, { v7 })

    local thumbnailImage = p1.Map.metadata.thumbnailImage
    local v11 = if thumbnailImage == "" or not thumbnailImage then images.ui.common.placeholders.no_image else "rbxassetid://" .. string.gsub(p1.Map.metadata.thumbnailImage, "rbxassetid://", "")
    local v12 = p1.Map.featured == true
    local star_icon_2 = images.ui.common.star_icon_2
    local t1 = {
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.new(0.98, 0, 0, 82),
        BackgroundColor3 = Color3.fromRGB(47, 49, 80),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        MapImage = src.createElement("ImageLabel", {
            ScaleType = "Crop",
            BackgroundTransparency = 0.3,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Image = v11,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        })
    }
    local _ = #t2
    local t3 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t4 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 10
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.08, 0)
        })
    }
    local _ = #t4
    local t5 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.6)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        }),
        MapName = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextScaled = true,
            AutoLocalize = false,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.35),
            Text = Map.metadata.mapTitle,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }),
        SubTitleRow = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.275)
        }, {
            Subtitle = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                AutomaticSize = "X",
                TextSize = 10,
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                AutoLocalize = false,
                Size = UDim2.fromScale(0, 1),
                Text = "By: @" .. Map.metadata.creator .. "  |  " .. StringUtil.formatNumberWithCommas(Map.joins) .. " joins  ",
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        })
    }
    local _ = #t6
    local tags = Map.metadata.tags

    local function v13(p3) -- line: 162
        -- upvalues: ColorUtil (copy), Padding (copy), src (copy)
        return src.createFragment({
            TagPill = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.3,
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                }),
                src.createElement(Padding, {
                    Padding = {
                        Vertical = 3,
                        Horizontal = 6
                    }
                }),
                Tag = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextSize = 7,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 1),
                    Text = string.upper(p3),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                })
            })
        })
    end

    local v14 = table.create(#tags)

    for v15, v16 in tags do
        v14[v15] = v13(v16, v15 - 1, tags)
    end

    local t10 = {
        LayoutOrder = 3,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 0.275)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.005, 0)
        })
    }
    local v17 = #t11

    for v18, v19 in v14 do
        t11[v17 + v18] = v19
    end

    t6.Tags = src.createElement(Empty, t10, t11)
    t4.MapInfoHeader = src.createElement(Empty, t5, t6)
    t4.MapDescription = src.createElement("TextLabel", {
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Top",
        TextSize = 10,
        TextWrapped = true,
        TextTruncate = "AtEnd",
        AutoLocalize = false,
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.32),
        Text = Map.metadata.mapDescription,
        TextColor3 = ColorUtil.WHITE
    })
    t2.MapInfo = src.createElement(Empty, t3, t4)

    local t12, t13, v20, v21, v22

    if v7 == "" then
        t12 = {
            LayoutOrder = 1,
            BackgroundTransparency = 0
        }
        t12.Size = UDim2.fromScale(1, 0.3)
        t12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        t13 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            })
        }
        v20 = #t13
        v21 = v12 and src.createFragment({
            FeaturedStar = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = star_icon_2,
                Size = UDim2.fromScale(0.85, 0.85),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ImageColor3 = Color3.fromRGB(255, 184, 38),
                AnchorPoint = Vector2.new(0, 0)
            })
        })
        v22 = false
    elseif v7 then
        v22 = true
    else
        t12 = {
            LayoutOrder = 1,
            BackgroundTransparency = 0
        }
        t12.Size = UDim2.fromScale(1, 0.3)
        t12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        t13 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            })
        }
        v20 = #t13
        v21 = v12 and src.createFragment({
            FeaturedStar = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = star_icon_2,
                Size = UDim2.fromScale(0.85, 0.85),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ImageColor3 = Color3.fromRGB(255, 184, 38),
                AnchorPoint = Vector2.new(0, 0)
            })
        })
        v22 = false
    end

    local v23

    if v22 then
        v23 = src.createFragment({
            RatingsContainer = src.createElement(Empty, {
                LayoutOrder = 1,
                BackgroundTransparency = 0,
                Size = UDim2.fromScale(1, 0.3),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("TextLabel", {
                    TextXAlignment = "Right",
                    TextYAlignment = "Center",
                    TextScaled = true,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1.6, 0.8),
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.fromScale(1, 0),
                    Text = v7,
                    TextColor3 = Theme.backgroundError,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        })
    else
        if v21 then
            t13[v20 + 1] = v21
        end

        local v24 = #t13

        t13.ThumbsUp = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 0.8),
            SizeConstraint = "RelativeYY",
            Image = BedwarsImageId.THUMBS_UP,
            ImageColor3 = if v5 == "like" then Color3.fromRGB(113, 255, 110) else Color3.fromRGB(199, 199, 199),
            BackgroundTransparency = 1,
            [src.Event.Activated] = function() -- line: 296
                -- upvalues: v5 (copy), v6 (copy), v8 (copy), Map (copy), KnitClient (copy)
                if v5 == "like" then
                    local t21 = {
                        rating = "unset",
                        mapId = Map.mapId
                    }
                    local v25 = KnitClient.Controllers.CustomMapBrowserController:userRateMap(t21)

                    if v25.success then
                        v6(t21.rating)
                    else
                        v8(v25.errorMessage)
                    end
                else
                    local t22 = {
                        rating = "like",
                        mapId = Map.mapId
                    }
                    local v26 = KnitClient.Controllers.CustomMapBrowserController:userRateMap(t22)

                    if v26.success then
                        v6(t22.rating)
                    else
                        v8(v26.errorMessage)
                    end
                end
            end,
            [src.Event.MouseEnter] = function(p4) -- line: 309
                -- upvalues: v5 (copy)
                if v5 == "like" then
                    p4.ImageColor3 = Color3.fromRGB(113, 255, 110)
                else
                    p4.ImageColor3 = Color3.fromRGB(255, 255, 255)
                end
            end,
            [src.Event.MouseLeave] = function(p5) -- line: 312
                -- upvalues: v5 (copy)
                if v5 == "like" then
                    p5.ImageColor3 = Color3.fromRGB(113, 255, 110)
                else
                    p5.ImageColor3 = Color3.fromRGB(199, 199, 199)
                end
            end,
            LayoutOrder = 2
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
        t13.TotalLikes = src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0.9),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            Text = StringUtil.formatNumberWithCommas(v9),
            TextColor3 = ColorUtil.WHITE
        })
        t13[v24 + 1] = src.createElement(DividerComponent, {
            Direction = "Y",
            LayoutOrder = 3,
            Size = UDim2.new(0, 1, 0.8, 0)
        })
        t13.ThumbsDown = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 0.8),
            SizeConstraint = "RelativeYY",
            Image = BedwarsImageId.THUMBS_DOWN,
            ImageColor3 = if v5 == "dislike" then Color3.fromRGB(255, 121, 136) else Color3.fromRGB(199, 199, 199),
            BackgroundTransparency = 1,
            [src.Event.Activated] = function() -- line: 342
                -- upvalues: v5 (copy), v6 (copy), v8 (copy), Map (copy), KnitClient (copy)
                if v5 == "dislike" then
                    local t24 = {
                        rating = "unset",
                        mapId = Map.mapId
                    }
                    local v27 = KnitClient.Controllers.CustomMapBrowserController:userRateMap(t24)

                    if v27.success then
                        v6(t24.rating)
                    else
                        v8(v27.errorMessage)
                    end
                else
                    local t25 = {
                        rating = "dislike",
                        mapId = Map.mapId
                    }
                    local v28 = KnitClient.Controllers.CustomMapBrowserController:userRateMap(t25)

                    if v28.success then
                        v6(t25.rating)
                    else
                        v8(v28.errorMessage)
                    end
                end
            end,
            [src.Event.MouseEnter] = function(p6) -- line: 355
                -- upvalues: v5 (copy)
                if v5 == "dislike" then
                    p6.ImageColor3 = Color3.fromRGB(255, 121, 136)
                else
                    p6.ImageColor3 = Color3.fromRGB(255, 255, 255)
                end
            end,
            [src.Event.MouseLeave] = function(p7) -- line: 358
                -- upvalues: v5 (copy)
                if v5 == "dislike" then
                    p7.ImageColor3 = Color3.fromRGB(255, 121, 136)
                else
                    p7.ImageColor3 = Color3.fromRGB(199, 199, 199)
                end
            end,
            LayoutOrder = 4
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
        v23 = src.createFragment({
            RatingsContainer = src.createElement(Empty, t12, t13)
        })
    end

    local t26 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.2, 1)
    }
    local t27 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 10,
                Right = 8
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        })
    }

    t27[#t27 + 1] = v23

    local _ = #t27

    t27.MapJoinCode = src.createElement("Frame", {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.3),
        BackgroundColor3 = Color3.fromRGB(94, 98, 186)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        MapCode = src.createElement("TextBox", {
            TextScaled = true,
            TextXAlignment = "Center",
            BackgroundTransparency = 1,
            ClearTextOnFocus = false,
            TextEditable = false,
            AutoLocalize = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.7),
            Text = CodesUtil.displayCode(Map.joinCode, "-", 4),
            Font = Enum.Font.GothamBold,
            TextColor3 = Theme.textPrimary
        })
    })
    t27.HostMatchButton = src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 0.3),
        BackgroundColor3 = Color3.fromRGB(60, 156, 107),
        BackgroundTransparency = v2 and 0.3 or 0,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        [src.Event.Activated] = function() -- line: 423
            -- upvalues: p1 (copy), v2 (copy), v3 (copy), KnitClient (copy), QueueType (copy)
            if v2 then
                return nil
            end

            v3(true)
            KnitClient.Controllers.LobbyCustomMatchesController:createMatch(QueueType.BEDWARS_TO4, p1.Map.joinCode, {
                isPublishedMap = true
            }):andThen(function(p8) -- line: 431
                -- upvalues: v3 (copy)
                if not p8 then
                    v3(false)
                end
            end)
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.5, 0)
        }),
        if v2 then src.createElement(CircularSpinner, {
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }) else src.createFragment({
            Button = src.createElement("TextLabel", {
                Text = "CREATE",
                TextScaled = true,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 0.7),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(99, 255, 143)
            })
        })
    })
    t2.Actions = src.createElement(Empty, t26, t27)

    return src.createFragment({
        [p1.Map.mapId .. "_PublishedMapCard"] = src.createElement("Frame", t1, t2)
    })
end

local v31 = src2.new(src)(v1)

return {
    PublishedMapCard = src3.connect(function(_, p10) -- line: 470
        local t32 = {}

        for v32, v33 in p10 do
            t32[v32] = v33
        end

        return t32
    end)(v31)
}
