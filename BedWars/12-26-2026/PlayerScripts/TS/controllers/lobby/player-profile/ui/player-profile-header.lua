-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AchievementIcon = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "achievements", "ui", "achievement-icon").AchievementIcon
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local UserInputType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "user-input", "user-input-type").UserInputType
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent, "title", "ui", "lobby-title").LobbyTitle
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), TweenService (copy), AchievementIcon (copy), BedwarsAppIds (copy), BedwarsImageId (copy), BadgeType (copy), TitleType (copy), PlayerLevelUtil (copy), Theme (copy), UserInputType (copy), LobbyTitle (copy), images (copy)
    local _ = p2.useState
    local ProfileData = p1.ProfileData

    if ProfileData ~= nil then
        ProfileData = ProfileData.userId
    end

    local v2 = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(ProfileData) .. "&w=150&h=150"
    local ProfileData2 = p1.ProfileData

    if ProfileData2 ~= nil then
        ProfileData2 = ProfileData2.level
    end

    local ProfileData3 = p1.ProfileData

    if ProfileData3 ~= nil then
        ProfileData3 = ProfileData3.equipped.selectedTitle
    end

    if ProfileData3 == nil then
        ProfileData3 = TitleType.NONE
    end

    local ProfileData4 = p1.ProfileData

    if ProfileData4 ~= nil then
        ProfileData4 = ProfileData4.name
    end

    if ProfileData4 == nil then
        ProfileData4 = ""
    end

    local ProfileData5 = p1.ProfileData

    if ProfileData5 ~= nil then
        ProfileData5 = ProfileData5.region
    end

    local ProfileData6 = p1.ProfileData

    if ProfileData6 ~= nil then
        ProfileData6 = ProfileData6.platform
    end

    local ProfileData7 = p1.ProfileData

    if ProfileData7 ~= nil then
        ProfileData7 = ProfileData7.equipped.featuredBadges[1]
    end

    local ProfileData8

    if ProfileData7 ~= BadgeType.NONE then
        ProfileData8 = p1.ProfileData

        if ProfileData8 ~= nil then
            ProfileData8 = ProfileData8.equipped.featuredBadges[1]
        end
    end

    local t1 = {
        [UserInputType.PC] = BedwarsImageId.PC_ICON,
        [UserInputType.GAMEPAD] = BedwarsImageId.GAMEPAD_ICON,
        [UserInputType.MOBILE] = BedwarsImageId.MOBILE_ICON
    }
    local t2 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t2[v3] = v4
        end
    end

    local t3 = {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = images.ui.kit_selection.kit_draft_icon,
            ScaleType = Enum.ScaleType.Crop
        })
    }
    local v5 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0.02, 0)
        }),
        AvatarImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.2, 0.95),
            Image = v2,
            ScaleType = Enum.ScaleType.Fit
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local _ = #t5
    local t6 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.45 or 0.41, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v6 = #t7
    local t8 = {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0, 0.25),
        AutomaticSize = Enum.AutomaticSize.X
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v7 = #t9
    local v8 = ProfileData2 ~= nil and src.createFragment({
        Level = src.createElement("Frame", {
            LayoutOrder = 0,
            BackgroundTransparency = 0.7,
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                PaddingTop = UDim.new(0, 1)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "Lv. " .. tostring(ProfileData2),
                TextColor3 = PlayerLevelUtil.getLevelColor(ProfileData2),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromScale(0, 0.7),
                AutomaticSize = Enum.AutomaticSize.X,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.4, 0)
            })
        })
    })

    if v8 then
        t9[v7 + 1] = v8
    end

    local v9 = #t9
    local v10 = ProfileData8 ~= nil and src.createElement(AchievementIcon, {
        Darkened = false,
        Simple = true,
        ShowTooltip = true,
        Id = ProfileData8
    })

    if v10 then
        t9[v9 + 1] = v10
    end

    t7[v6 + 1] = src.createElement("Frame", t8, t9)
    t7.Title = src.createElement("Frame", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.25 or 0.17),
        Visible = ProfileData3 ~= TitleType.NONE
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 5)
        }),
        src.createElement(LobbyTitle, {
            TitleType = ProfileData3,
            TextLabelProps = {
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X
            }
        })
    })

    local t11 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.25 or 0.2)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        Name = src.createElement("TextLabel", {
            TextScaled = true,
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = ProfileData4,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local _ = #t12
    local t13 = {
        Image = if ProfileData6 then t1[ProfileData6] else nil,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ImageTransparency = 0.4,
        LayoutOrder = 1,
        ScaleType = Enum.ScaleType.Fit,
        Visible = ProfileData6 ~= nil
    }

    t12.Platform = src.createElement("ImageLabel", t13, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t12.RegionIcon = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ImageTransparency = 0.4,
        LayoutOrder = 2,
        Image = BedwarsImageId.SERVER_ICON,
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit,
        Visible = ProfileData5 ~= nil
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t12.Region = src.createElement("TextLabel", {
        TextScaled = true,
        TextTransparency = 0.4,
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        Text = ProfileData5,
        TextColor3 = ColorUtil.WHITE,
        Visible = ProfileData5 ~= nil
    })
    t7[v6 + 2] = src.createElement("Frame", t11, t12)
    t5.PlayerInfo = src.createElement("Frame", t6, t7)

    local t14 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.32, 0.9)
    }
    local t15 = {}
    local v11 = #t15
    local t16 = {
        BackgroundTransparency = 0.4,
        Size = UDim2.fromScale(0.9, DeviceUtil.isSmallScreen() and 0.66 or 0.6),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local ProfileData9 = p1.ProfileData

    if ProfileData9 ~= nil then
        ProfileData9 = ProfileData9.clan
    end

    t16.Visible = ProfileData9 ~= nil

    local t17 = {}
    local v12 = #t17
    local t18 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t19
    local ProfileData10 = p1.ProfileData

    if ProfileData10 ~= nil then
        ProfileData10 = ProfileData10.clan

        if ProfileData10 ~= nil then
            ProfileData10 = ProfileData10.image
        end
    end

    local t20 = {
        Image = ProfileData10,
        Size = UDim2.fromScale(0.5, 0.9),
        ScaleType = Enum.ScaleType.Fit,
        BackgroundTransparency = 1,
        LayoutOrder = 0
    }

    t19.ClanIcon = src.createElement("ImageLabel", t20, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    local t21 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.49, 0.45)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.1, 0)
        })
    }
    local _ = #t22
    local t23 = {
        Size = UDim2.fromScale(1, 0.5)
    }
    local ProfileData11 = p1.ProfileData

    if ProfileData11 ~= nil then
        ProfileData11 = ProfileData11.clan

        if ProfileData11 ~= nil then
            ProfileData11 = ProfileData11.name
        end
    end

    t23.Text = ProfileData11
    t23.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t23.TextColor3 = Theme.textPrimary
    t23.TextScaled = true
    t23.TextXAlignment = Enum.TextXAlignment.Left
    t23.BackgroundTransparency = 1
    t23.LayoutOrder = 0
    t22.ClanName = src.createElement("TextLabel", t23)

    local t24 = {
        Size = UDim2.fromScale(1, 0.5)
    }
    local ProfileData12 = p1.ProfileData

    if ProfileData12 ~= nil then
        ProfileData12 = ProfileData12.clan

        if ProfileData12 ~= nil then
            ProfileData12 = ProfileData12.tag
        end
    end

    t24.Text = "[" .. tostring(ProfileData12) .. "]"
    t24.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t24.TextColor3 = Theme.textSecondary
    t24.TextScaled = true
    t24.TextXAlignment = Enum.TextXAlignment.Left
    t24.BackgroundTransparency = 1
    t24.LayoutOrder = 1
    t22.ClanTag = src.createElement("TextLabel", t24)
    t19.ClanInfo = src.createElement("Frame", t21, t22)
    t17[v12 + 1] = src.createElement("Frame", t18, t19)

    local t25 = {
        Size = UDim2.fromScale(0.28, 0.28),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }

    t25.Position = UDim2.fromScale(1, 1) - UDim2.fromOffset(5, 5)
    t25.Image = BedwarsImageId.EYE_SOLID
    t25.BackgroundTransparency = 1
    t25.ScaleType = Enum.ScaleType.Fit
    t25.ImageTransparency = 0.4

    t25[src.Event.Activated] = function() -- line: 401
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        local ProfileData = p1.ProfileData

        if ProfileData ~= nil then
            ProfileData = ProfileData.clan
        end

        if ProfileData then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                ClanId = p1.ProfileData.clan.id
            })
        end
    end

    t25[src.Event.MouseEnter] = function(p3) -- line: 412
        -- upvalues: TweenService (copy)
        TweenService:Create(p3, TweenInfo.new(0.15), {
            ImageTransparency = 0.2
        }):Play()
    end

    t25[src.Event.MouseLeave] = function(p4) -- line: 417
        -- upvalues: TweenService (copy)
        TweenService:Create(p4, TweenInfo.new(0.15), {
            ImageTransparency = 0.4
        }):Play()
    end

    t17.ClanViewButton = src.createElement("ImageButton", t25)
    t17[v12 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.2, 0)
    })
    t15[v11 + 1] = src.createElement("Frame", t16, t17)
    t5.Clan = src.createElement("Frame", t14, t15)
    t3[v5 + 1] = src.createElement(Empty, t4, t5)

    return src.createElement("Frame", t2, t3)
end

return {
    PlayerProfileHeader = src2.new(src)(v1)
}
