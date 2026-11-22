-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Countdown, DarkBackground, DeviceUtil = out.Button, out.Countdown, out.DarkBackground, out.DeviceUtil
local Empty, IconButton, ScaleComponent, SlideIn = out.Empty, out.IconButton, out.ScaleComponent, out.SlideIn
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local BasePurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "base-purchase-button").BasePurchaseButton
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local v1 = Vector2.new(900, 600)

local function v2(p1, p2) -- line: 28
    -- upvalues: Flamework (copy), Button (copy), Countdown (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), src (copy), Workspace (copy), BedwarsAppIds (copy), BundleMeta (copy), BundleType (copy), BedwarsImageId (copy), default (copy), GameSound (copy), MarketplaceUtil (copy), BasePurchaseButton (copy), RewardTile (copy), v1 (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v3 = BundleMeta[BundleType.NEW_PLAYER_BUNDLE]
    local devProductId, originalPrice = v3.devProductId, v3.originalPrice

    if originalPrice == nil then
        originalPrice = v3.price
    end

    local v4, v5 = useState(v3.price)

    local function v6() -- line: 39
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL)
    end

    useEffect(function() -- line: 42
        -- upvalues: devProductId (copy), v5 (copy), MarketplaceUtil (copy)
        if devProductId == nil then
            return nil
        end

        local v7 = true

        MarketplaceUtil.getDevProductInfoAsync(devProductId):andThen(function(p3) -- line: 48
            -- upvalues: v7 (ref), v5 (copy)
            local v8 = v7

            v8 = v8 and (if p3 == nil then p3 else p3.PriceInRobux) ~= nil

            if v8 then
                v5(p3.PriceInRobux)
            end
        end):catch(function() -- line: 61
        end)

        return function() -- line: 62
            -- upvalues: v7 (ref)
            v7 = false
        end
    end, { devProductId })
    useEffect(function() -- line: 66
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), Workspace (copy), BedwarsAppIds (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_REWARD, {
            volumeMultiplier = 1.1
        })

        local v10 = math.max(0, p1.expiresAt - Workspace:GetServerTimeNow())
        local v11

        v11 = task.delay(v10, function() -- line: 72
            -- upvalues: v11 (ref), Flamework (copy), BedwarsAppIds (copy)
            v11 = nil
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL)
        end)

        return function() -- line: 76
            -- upvalues: v11 (ref), AudioManager (copy), GameSound (copy)
            if v11 ~= nil then
                task.cancel(v11)
            end

            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, { p1.expiresAt })

    if devProductId == nil then
        return src.createFragment()
    end

    local v14 = math.max(0, (math.round((originalPrice - v4) / originalPrice * 100)))
    local t1 = {
        DisplayOrder = 1600,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen(),
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.25,
            AppId = BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL
        })
    }
    local v15 = #t2
    local t3 = {
        TweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        StartPosition = UDim2.fromScale(0, 0.08)
    }
    local t4 = {}
    local _ = #t4
    local t5 = {
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Size = UDim2.fromOffset(v1.X, v1.Y),
        Position = UDim2.fromScale(0.5, 0.48),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(31, 34, 46)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = v1,
            ScreenPadding = Vector2.new(28, 28)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Transparency = 0.15,
            Color = Color3.fromRGB(255, 211, 88)
        }),
        CloseButton = src.createElement(IconButton, {
            ZIndex = 20,
            Size = UDim2.fromOffset(40, 40),
            Position = UDim2.fromScale(0.975, 0.025),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = BedwarsImageId.X,
            OnClick = v6
        })
    }
    local _ = #t6
    local t7 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 0.35),
        BackgroundColor3 = Color3.fromRGB(26, 29, 39)
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        })
    }
    local _ = #t8
    local t9 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local image = v3.image

    t9.Image = if image == nil then "" else image
    t9.ImageTransparency = 0.25
    t9.ScaleType = Enum.ScaleType.Crop
    t8.BundleArtwork = src.createElement("ImageLabel", t9)
    t8.ArtworkOverlay = src.createElement("Frame", {
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(18, 20, 28)
    }, {
        src.createElement("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.05),
                NumberSequenceKeypoint.new(1, 0.6)
            })
        })
    })
    t8.Eyebrow = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "FIRST MATCH COMPLETE!",
        TextScaled = true,
        ZIndex = 3,
        Size = UDim2.fromScale(0.72, 0.14),
        Position = UDim2.fromScale(0.06, 0.14),
        TextColor3 = Color3.fromRGB(255, 217, 105),
        TextXAlignment = Enum.TextXAlignment.Left,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 24
        })
    })
    t8.Title = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "Starter Pack Unlocked",
        TextScaled = true,
        ZIndex = 3,
        Size = UDim2.fromScale(0.82, 0.27),
        Position = UDim2.fromScale(0.06, 0.34),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 42
        })
    })
    t8.Discount = src.createElement("TextLabel", {
        BorderSizePixel = 0,
        TextScaled = true,
        ZIndex = 3,
        Size = UDim2.fromScale(0.2, 0.18),
        Position = UDim2.fromScale(0.94, 0.82),
        AnchorPoint = Vector2.new(1, 1),
        BackgroundColor3 = Color3.fromRGB(211, 47, 47),
        Text = "-" .. tostring(v14) .. "%",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 26
        })
    })
    t6.Hero = src.createElement("Frame", t7, t8)

    local t10 = {
        Size = UDim2.fromScale(0.88, 0.59),
        Position = UDim2.fromScale(0.5, 0.38),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t11 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalFlex = Enum.UIFlexAlignment.SpaceBetween,
            SortOrder = Enum.SortOrder.LayoutOrder
        }))
    }
    local v16 = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "Thanks for playing! This one-time offer is available for the next 24 hours.",
        TextScaled = true,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.1),
        TextColor3 = Color3.fromRGB(218, 222, 234),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Medium)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })

    t11.Description = v16

    local v17 = src.createElement(Countdown, {
        PreText = "Expires in: ",
        EndTime = p1.expiresAt,
        TextLabel = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.09),
            TextColor3 = Color3.fromRGB(100, 221, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Center
        }
    })

    t11 = {
        Description = v16,
        t11[1],
        v17
    }
    t11.IncludesLabel = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "INCLUDES",
        TextScaled = true,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.07),
        TextColor3 = Color3.fromRGB(255, 217, 105),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })

    local _ = #t11
    local rewards = v3.rewards

    local function v18(p4) -- line: 273
        -- upvalues: src (copy), RewardTile (copy)
        return src.createElement(RewardTile, {
            DisablePreview = true,
            Selectable = false,
            Reward = p4
        })
    end

    local v19 = table.create(#rewards)

    for v20, v21 in rewards do
        local _ = v20 - 1

        v19[v20] = src.createElement(RewardTile, {
            DisablePreview = true,
            Selectable = false,
            Reward = v21
        })
    end

    local t12 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.37)
    }
    local t13 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 6,
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            CellSize = UDim2.fromScale(0.145, 0.92),
            CellPadding = UDim2.fromScale(0.02, 0)
        })
    }
    local v22 = #t13

    for v23, v24 in v19 do
        t13[v22 + v23] = v24
    end

    t11.Rewards = src.createElement(Empty, t12, t13)
    t11.Actions = src.createElement(Empty, {
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.78, 0.18)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.025, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        MaybeLater = src.createElement(Button, {
            Text = "Maybe Later",
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.38, 1),
            BackgroundColor3 = Color3.fromRGB(72, 77, 94),
            CornerRadius = UDim.new(0, 5),
            TextLabel = {
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                Size = UDim2.fromScale(0.85, 0.55)
            },
            OnClick = v6
        }),
        src.createElement(BasePurchaseButton, {
            IgnoreAspectRatio = true,
            GamepadShouldAutoSelect = true,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.57, 1),
            Price = v4,
            Discount = {
                OriginalPrice = originalPrice
            },
            OnClick = function() -- OnClick | line: 337
                -- upvalues: default (copy)
                default.Client:Get("RequestPurchaseNewPlayerBundle"):SendToServer()
            end
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "GET PACK",
                TextScaled = true,
                LayoutOrder = 0,
                Size = UDim2.fromScale(0, 0.6),
                AutomaticSize = Enum.AutomaticSize.X,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        })
    })
    t6.Content = src.createElement(Empty, t10, t11)
    t4.Modal = src.createElement("Frame", t5, t6)
    t2[v15 + 1] = src.createElement(SlideIn, t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

local v26 = src2.new(src)(v2)

return {
    NewPlayerStarterPackModal = src3.connect(function(_, p6) -- line: 360
        local t18 = {}

        for v27, v28 in p6 do
            t18[v27] = v28
        end

        return t18
    end)(v26)
}
