-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, Padding = out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ClanBorderMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-border-meta").ClanBorderMeta
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local ClanWarLeaderboardType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-leaderboard").ClanWarLeaderboardType
local ClanWarMedalsDisplay = RuntimeLib.import(script, script.Parent.Parent, "clan-war-medals-display").ClanWarMedalsDisplay
local crown_icon = images.ui.interaction_prompts.crown_icon

local function v1(p1) -- line: 16
    -- upvalues: Flamework (copy), Empty (copy), Padding (copy), src (copy), BedwarsAppIds (copy), ClanBorderMeta (copy), ClanWarUtils (copy), ClanWarLeaderboardType (copy), ClanWarMedalsDisplay (copy), crown_icon (copy)
    local t1 = {
        Size = UDim2.new(0.96, 0, 0, 100),
        BackgroundColor3 = Color3.fromRGB(47, 49, 80),
        [src.Event.Activated] = function() -- line: 21
            -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_PROFILE)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                ClanId = p1.ClanId
            })
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v2 = #t2
    local v3 = if p1.Placement <= 3 then src.createFragment({
        CrownIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Rotation = -25,
            ZIndex = 3,
            Position = UDim2.fromOffset(-10, -12),
            Size = UDim2.fromOffset(26, 20.8),
            Image = crown_icon,
            ImageColor3 = if p1.Placement == 1 then Color3.fromRGB(255, 192, 79) elseif p1.Placement == 2 then Color3.fromRGB(229, 206, 172) else Color3.fromRGB(255, 142, 80)
        })
    }) else nil

    if v3 then
        t2[v2 + 1] = v3
    end

    local v4 = #t2
    local t5 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0)
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = {
                Vertical = 6,
                Horizontal = 12
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        PlacementSquare = src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.1, 1),
            BackgroundColor3 = Color3.fromRGB(38, 38, 64)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            PlacementText = src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = tostring(p1.Placement),
                Size = UDim2.fromScale(0.45, 0.45),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local v5 = #t6
    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.15, 1)
    }
    local t11 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local _ = #t11
    local v6 = p1.ClanWarLeaderboardType == ClanWarLeaderboardType.WEEKLY

    if v6 then
        local t12 = {
            Medals = p1.Medals
        }
        local t13 = {
            Size = UDim2.fromScale(0.8, 0.25)
        }
        local Border = p1.Border

        t13.Position = if Border == 0 then UDim2.fromScale(1, 0.95) elseif Border == Border and Border then UDim2.fromScale(1.1, 0.85) else UDim2.fromScale(1, 0.95)

        local Border2 = p1.Border

        t13.AnchorPoint = if Border2 ~= 0 and Border2 == Border2 and Border2 then Vector2.new(1, 0) else Vector2.new(1, 1)
        t13.ZIndex = 15
        t12.FrameProps = t13
        v6 = src.createElement(ClanWarMedalsDisplay, t12)
    end

    local t14 = {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = p1.Icon,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t15 = {}
    local v7 = #t15

    if v6 then
        t15[v7 + 1] = v6
    end

    t11.ClanIcon = src.createElement("ImageLabel", t14, t15)

    local t16 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit
    }
    local Border = p1.Border

    t16.Image = if Border ~= 0 and Border == Border and Border then ClanBorderMeta[p1.Border].borderImage else nil
    t16.ZIndex = 10
    t11.ClanEmblemBorder = src.createElement("ImageLabel", t16)
    t6[v5 + 1] = src.createElement(Empty, t10, t11)
    t6.ClanIdentity = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.2, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        }),
        ClanName = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 18,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 16),
            Text = p1.Name,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        ClanTag = src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextSize = 14,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 10),
            Text = "[" .. p1.Tag .. "]",
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
        })
    })

    local t19 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.45, 0.6)
    }
    local t20 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 7)
        })
    }
    local v8 = #t20
    local v9 = p1.Division ~= nil and src.createFragment({
        Score = src.createElement("TextLabel", {
            AutomaticSize = "X",
            SizeConstraint = "RelativeYY",
            TextXAlignment = "Right",
            TextSize = 14,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 1),
            Text = "Division " .. tostring(p1.Division),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    })

    if v9 then
        t20[v8 + 1] = v9
    end

    local v10 = #t20 + 1

    if p1.ClanWarLeaderboardType == ClanWarLeaderboardType.WEEKLY then
        t20[v10] = src.createFragment({
            TrophyIcon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.5),
                Image = ClanWarUtils.CLAN_WAR_POINT_ICON,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    else
        t20[v10] = src.createElement(ClanWarMedalsDisplay, {
            Medals = p1.Medals
        })
    end

    local _ = #t20

    t20.Score = src.createElement("TextLabel", {
        AutomaticSize = "X",
        SizeConstraint = "RelativeYY",
        TextXAlignment = "Right",
        TextSize = 14,
        BackgroundTransparency = 1,
        LayoutOrder = 30,
        Size = UDim2.fromScale(0, 1),
        Text = tostring(p1.Score),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    })
    t6.ClanStats = src.createElement(Empty, t19, t20)
    t2[v4 + 1] = src.createElement(Empty, t5, t6)

    return src.createFragment({
        ClanSearchListingCard = src.createElement("ImageButton", t1, t2)
    })
end

return {
    ClanWarLeaderboardCard = src2.new(src)(v1)
}
