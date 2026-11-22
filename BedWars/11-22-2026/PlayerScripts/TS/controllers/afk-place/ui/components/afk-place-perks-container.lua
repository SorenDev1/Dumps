-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local VIPUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vip", "vip-util").VIPUtil

local function v1(p1, p2) -- line: 17
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), src (copy), MarketplaceService (copy), Players (copy), AfkPlaceUtils (copy), BedwarsImageId (copy), Gamepass (copy), VIPUtil (copy)
    local _, _ = p2.useEffect, p2.useState
    local v2 = AfkPlaceUtils.vipMultiplier * 100
    local v3 = AfkPlaceUtils.premiumMultiplier * 100
    local createElement = src.createElement
    local t1 = {
        Size = p1.Size,
        Position = UDim2.fromScale(0.45, 0.7),
        AnchorPoint = Vector2.new(0.5, 0),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        }))
    }
    local createElement2 = src.createElement
    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.LayoutOrder
    }
    local t4 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20)
        }))
    }
    local createElement3 = src.createElement
    local t5 = {
        Size = UDim2.fromScale(0.42, 1),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        LayoutOrder = 4,
        ClipsDescendants = true,
        AutoButtonColor = not p1.isVip,
        [src.Event.Activated] = function() -- line: 56
            -- upvalues: p1 (copy), Flamework (copy), MarketplaceService (copy), Players (copy), Gamepass (copy), VIPUtil (copy)
            if p1.isVip then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "You already have VIP!"
                })

                return nil
            end

            if not VIPUtil.isPlayerVIP(Players.LocalPlayer) then
                MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, Gamepass.VIP)
            end
        end
    }
    local t6 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIStroke", {
            Color = Color3.fromRGB(59, 59, 59)
        }),
        (src.createElement("ImageLabel", {
            ImageTransparency = 0.93,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ScaleType = Enum.ScaleType.Crop,
            Image = BedwarsImageId.BED_RED_RENDER,
            BackgroundColor3 = ColorUtil.BLACK
        }))
    }
    local createElement4 = src.createElement
    local t7 = {
        Size = UDim2.fromScale(1, 1)
    }
    local v4 = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0.05, 0),
        PaddingBottom = UDim.new(0.05, 0),
        PaddingLeft = UDim.new(0.05, 0),
        PaddingRight = UDim.new(0.05, 0)
    })
    local v5 = src.createElement("TextLabel", {
        Text = "VIP",
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.52),
        Position = UDim2.fromScale(0, 0.15),
        Size = UDim2.fromScale(0.6, 0.35),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    local v6 = src.createElement("TextLabel", {
        TextScaled = true,
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "+" .. tostring(v2) .. "% faster",
        AnchorPoint = Vector2.new(0, 0.52),
        Position = UDim2.fromScale(0, 0.375),
        Size = UDim2.fromScale(0.6, 0.2),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    local createElement5 = src.createElement
    local t8 = {
        BorderSizePixel = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.55, 0.38),
        Position = UDim2.fromScale(0, 0.57),
        BackgroundTransparency = p1.isVip and 1 or 0.2,
        BackgroundColor3 = Color3.fromRGB(59, 144, 80)
    }
    local v7 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    local createElement6 = src.createElement
    local t9 = {
        TextScaled = true,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        ZIndex = 2
    }
    local v8 = if p1.isVip then "PURCHASED" else "PURCHASE"
    local t10 = {
        v4
    }

    t10.Title = v5
    t10.Subtitle = v6
    t9.Text = v8
    t9.Size = UDim2.fromScale(0.8, 0.8)
    t9.Position = UDim2.fromScale(0.5, 0.485)
    t9.AnchorPoint = Vector2.new(0.5, 0.5)
    t9.FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold)
    t9.TextColor3 = Color3.fromRGB(108, 255, 141)
    t9.TextXAlignment = Enum.TextXAlignment.Center
    t9.TextYAlignment = Enum.TextYAlignment.Center

    local v9 = createElement5("Frame", t8, {
        v7,
        createElement6("TextLabel", t9)
    })

    t10.PerkPill = v9

    local createElement7 = src.createElement
    local t11 = {
        SizeConstraint = "RelativeYY",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        ScaleType = Enum.ScaleType.Crop,
        Image = BedwarsImageId.BED_RED_RENDER
    }

    t6.Content = createElement4(Empty, t7, {
        Title = v5,
        Subtitle = v6,
        PerkPill = v9,
        t10[1],
        createElement7("ImageLabel", t11)
    })
    t4.VipButton = createElement3("ImageButton", t5, t6)

    local createElement8 = src.createElement
    local t12 = {
        Size = UDim2.fromScale(0.42, 1),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        LayoutOrder = 5,
        ClipsDescendants = true,
        AutoButtonColor = not p1.isPremium,
        [src.Event.Activated] = function() -- line: 167
            -- upvalues: p1 (copy), Flamework (copy), MarketplaceService (copy), Players (copy)
            if p1.isPremium then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "You already have Roblox Plus!"
                })

                return nil
            end

            MarketplaceService:PromptPremiumPurchase(Players.LocalPlayer)
        end
    }
    local t13 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIStroke", {
            Color = Color3.fromRGB(59, 59, 59)
        }),
        (src.createElement("ImageLabel", {
            Image = "rbxasset://textures/ui/PlayerList/PremiumIcon@3x.png",
            ImageTransparency = 0.93,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ScaleType = Enum.ScaleType.Crop,
            BackgroundColor3 = ColorUtil.BLACK
        }))
    }
    local createElement9 = src.createElement
    local t14 = {
        Size = UDim2.fromScale(1, 1)
    }
    local v10 = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0.05, 0),
        PaddingBottom = UDim.new(0.05, 0),
        PaddingLeft = UDim.new(0.05, 0),
        PaddingRight = UDim.new(0.05, 0)
    })
    local v11 = src.createElement("TextLabel", {
        Text = "ROBLOX PLUS",
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.52),
        Position = UDim2.fromScale(0, 0.15),
        Size = UDim2.fromScale(0.6, 0.35),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    local v12 = src.createElement("TextLabel", {
        TextScaled = true,
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "+" .. tostring(v3) .. "% faster",
        AnchorPoint = Vector2.new(0, 0.52),
        Position = UDim2.fromScale(0, 0.375),
        Size = UDim2.fromScale(0.6, 0.2),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })
    local createElement10 = src.createElement
    local t15 = {
        BorderSizePixel = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.55, 0.38),
        Position = UDim2.fromScale(0, 0.57),
        BackgroundTransparency = p1.isVip and 1 or 0.2,
        BackgroundColor3 = Color3.fromRGB(59, 144, 80)
    }
    local v13 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    local createElement11 = src.createElement
    local t16 = {
        TextScaled = true,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        ZIndex = 2,
        Text = p1.isPremium and "PURCHASED" or "PURCHASE",
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.485),
        AnchorPoint = Vector2.new(0.5, 0.5),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold)
    }
    local v14 = if p1.isPremium then Color3.fromRGB(130, 130, 130) else Color3.fromRGB(108, 255, 141)
    local t17 = {
        v10
    }

    t17.Title = v11
    t17.Subtitle = v12
    t16.TextColor3 = v14
    t16.TextXAlignment = Enum.TextXAlignment.Center
    t16.TextYAlignment = Enum.TextYAlignment.Center

    local v15 = createElement10("Frame", t15, {
        v13,
        createElement11("TextLabel", t16)
    })

    t17.PerkPill = v15

    local createElement12 = src.createElement
    local t18 = {
        Image = "rbxasset://textures/ui/PlayerList/PremiumIcon@3x.png",
        SizeConstraint = "RelativeYY",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.65),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        ScaleType = Enum.ScaleType.Fit
    }

    t13.Content = createElement9(Empty, t14, {
        Title = v11,
        Subtitle = v12,
        PerkPill = v15,
        t17[1],
        createElement12("ImageLabel", t18)
    })
    t4.PremiumButton = createElement8("ImageButton", t12, t13)
    t2.PerksContainer = createElement2("Frame", t3, t4)

    return createElement(Empty, t1, t2)
end

local v16 = src2.new(src)(v1)

return {
    AfkPlacePerksContainer = src3.connect(function(_, p4) -- line: 272
        local t19 = {}

        for v17, v18 in p4 do
            t19[v17] = v18
        end

        return t19
    end)(v16)
}
