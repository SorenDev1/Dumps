-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, Empty = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.Empty
local IconButton, Padding, ScaleComponent, SlideIn = out.IconButton, out.Padding, out.ScaleComponent, out.SlideIn
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local no_image = images.ui.common.placeholders.no_image

local function v1(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), no_image (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = p1.PendingRating or p1.ProfileStoredRating

    useEffect(function() -- line: 38
        -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMapBrowserController:getExistingLocalRatings()
        end

        return function() -- line: 43
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v3 = #t2
    local t3 = {}
    local v4 = #t3
    local t4 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Modal = true,
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(190, 109),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(800, 459),
            ScreenPadding = Vector2.new(24, 24)
        }),
        CloseButton = src.createElement(IconButton, {
            Size = UDim2.fromScale(0.1, 0.1),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(0.99, 0.01),
            Image = BedwarsImageId.X,
            [src.Event.Activated] = function() -- line: 81
                -- upvalues: p1 (copy), Flamework (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local _ = #t5
    local t7 = {
        Size = UDim2.fromScale(1, 0.75)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.075, 0)
        }),
        src.createElement(Padding, {
            Padding = {
                Top = 4
            }
        })
    }
    local _ = #t8
    local t9 = {
        Size = UDim2.fromScale(1, 0.45)
    }
    local thumbnailImage = p1.mapData.thumbnailImage

    t9.Image = if thumbnailImage == "" or not thumbnailImage then no_image else "rbxassetid://" .. p1.mapData.thumbnailImage
    t9.BorderSizePixel = 0
    t9.BackgroundTransparency = 0.3
    t9.BackgroundColor3 = ColorUtil.BLACK
    t9.LayoutOrder = 1
    t8.MapThumbnail = src.createElement("ImageLabel", t9, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    })
    t8.MapTitle = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.75, 0.14),
        Text = "Enjoying <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">" .. p1.mapData.mapTitle .. "</font>?",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    })
    t8.MapSubtext = src.createElement("TextLabel", {
        TextScaled = true,
        TextTransparency = 0.3,
        TextYAlignment = "Top",
        RichText = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.75, 0.15),
        Text = "Feel free to leave a rating and help <b><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. Players:GetNameFromUserIdAsync(p1.mapData.creatorUserId) .. "</font></b> better understand your experience",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 24
        })
    })
    t5.Body = src.createElement(Empty, t7, t8)

    local t10 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.225),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1)
    }
    local t11 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        }))
    }
    local createElement2 = src.createElement
    local t12 = {
        Size = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = if v2 == "like" then Theme.backgroundSuccess else Theme.backgroundPrimary,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 172
            -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            if v2 == "like" then
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                KnitClient.Controllers.CustomMapBrowserController:userRateMap({
                    rating = "unset",
                    mapId = p1.mapData.mapId
                })
            else
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                KnitClient.Controllers.CustomMapBrowserController:userRateMap({
                    rating = "like",
                    mapId = p1.mapData.mapId
                })
            end
        end,
        LayoutOrder = 1
    }
    local v5 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Center",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.06, 0)
    })
    local v6 = src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.45),
        Image = BedwarsImageId.THUMBS_UP,
        ImageColor3 = if v2 == "like" then Color3.fromRGB(113, 255, 110) else Color3.fromRGB(255, 255, 255),
        ImageTransparency = v2 == "like" and 0 or 0.3
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    local createElement4 = src.createElement
    local t14 = {
        AutomaticSize = "X",
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0, 0.4)
    }

    t14.Text = v2 == "like" and "LIKED" or "LIKE"
    t14.TextColor3 = Color3.fromRGB(255, 255, 255)

    local v7 = if v2 == "like" then 0 else 0.3
    local t15 = {
        v5
    }

    t15.ThumbsUp = v6
    t14.TextTransparency = v7
    t14.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t11.LikeMapButton = createElement2("ImageButton", t12, {
        ThumbsUp = v6,
        t15[1],
        createElement4("TextLabel", t14)
    })

    local v8 = #t11
    local v9 = (v2 == nil or v2 == "unset") and src.createFragment({
        Divider = src.createElement("Frame", {
            BackgroundTransparency = 0.8,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.new(0, 1, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        })
    })

    if v9 then
        t11[v8 + 1] = v9
    end

    local _ = #t11
    local createElement5 = src.createElement
    local t16 = {
        Size = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = if v2 == "dislike" then Theme.backgroundError else Theme.backgroundPrimary,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 234
            -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            if v2 == "dislike" then
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                KnitClient.Controllers.CustomMapBrowserController:userRateMap({
                    rating = "unset",
                    mapId = p1.mapData.mapId
                })
            else
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                KnitClient.Controllers.CustomMapBrowserController:userRateMap({
                    rating = "dislike",
                    mapId = p1.mapData.mapId
                })
            end
        end,
        LayoutOrder = 3
    }
    local v10 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Center",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.06, 0)
    })
    local v11 = src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.45),
        Image = BedwarsImageId.THUMBS_DOWN,
        ImageColor3 = if v2 == "dislike" then Color3.fromRGB(255, 171, 178) else Color3.fromRGB(255, 255, 255),
        ImageTransparency = v2 == "dislike" and 0 or 0.3
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    local createElement7 = src.createElement
    local t18 = {
        AutomaticSize = "X",
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0, 0.4)
    }

    t18.Text = v2 == "dislike" and "DISLIKED" or "DISLIKE"
    t18.TextColor3 = Color3.fromRGB(255, 255, 255)

    local v12 = if v2 == "dislike" then 0 else 0.3
    local t19 = {
        v10
    }

    t19.ThumbsUp = v11
    t18.TextTransparency = v12
    t18.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t11.DislikeMapButton = createElement5("ImageButton", t16, {
        ThumbsUp = v11,
        t19[1],
        createElement7("TextLabel", t18)
    })
    t5.Actions = src.createElement("Frame", t10, t11)
    t3[v4 + 1] = src.createElement("ImageButton", t4, t5)
    t2[v3 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v13 = src2.new(src)(v1)

return {
    RateMapModal = src3.connect(function(p3, p4) -- line: 283
        local t20 = {}

        for v14, v15 in p4 do
            t20[v14] = v15
        end

        t20.PendingRating = p3.Lobby.pendingMapRatings[p4.mapData.mapId]
        t20.ProfileStoredRating = p3.Lobby.mapBrowserProfileData.ratings[p4.mapData.mapId]

        return t20
    end)(v13)
}
