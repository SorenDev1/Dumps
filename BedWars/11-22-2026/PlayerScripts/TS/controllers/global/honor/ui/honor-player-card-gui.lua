-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, Padding = out.ColorUtil, out.DeviceUtil, out.Empty, out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), BedwarsKit (copy), BedwarsKitMeta (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4, v5 = useState(nil)

    local function v6() -- line: 22
        -- upvalues: v4 (copy), src (copy), BedwarsKitMeta (copy), BedwarsImageId (copy)
        return src.createFragment({
            PlayerKitFrame = src.createElement("Frame", {
                BackgroundTransparency = 0.35,
                Size = UDim2.fromScale(0.35, 0.35),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                PlayerKitImage = src.createElement("ImageLabel", {
                    ScaleType = "Crop",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = if v4 then BedwarsKitMeta[v4].renderImage else BedwarsImageId.X,
                    Size = UDim2.fromScale(0.875, 0.875),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        })
    end

    useEffect(function() -- line: 50
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), BedwarsImageId (copy)
        local v7 = v3:getValue()

        if v7 then
            if DeviceUtil.isHoarceKat() then
                v7.Image = BedwarsImageId.QUESTION_MARK_SOLID
            else
                v7.Image = Players:GetUserThumbnailAsync(p1.Player.userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
            end
        end

        if DeviceUtil.isHoarceKat() then
            v5(BedwarsKit.AERY)
        else
            local PlayerByUserId = Players:GetPlayerByUserId(p1.Player.userId)

            if PlayerByUserId then
                v5((KnitClient.Controllers.KitController:getPrimaryActiveKit(PlayerByUserId)))
            end
        end
    end, {})

    local createFragment = src.createFragment
    local t5 = {}
    local createElement = src.createElement
    local t6 = {
        Size = UDim2.new(1, 0, 1, 0),
        SizeConstraint = "RelativeYY",
        [src.Ref] = v2,
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = 0,
        LayoutOrder = p1.Index
    }
    local t7 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.75
        }),
        (src.createElement("UIListLayout", {
            Padding = UDim.new(0),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }))
    }
    local createElement2 = src.createElement
    local t8 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.7)
    }
    local t9 = {
        (src.createElement(Padding, {
            Padding = UDim.new(0.05, 0)
        }))
    }
    local v9 = src.createElement("ImageLabel", {
        [src.Ref] = v3,
        Size = UDim2.fromScale(1, 0.78),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.7,
        ScaleType = Enum.ScaleType.Crop,
        LayoutOrder = 1
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })

    t9.PlayerAvatar = v9

    local v10 = src.createElement(v6)

    t9 = {
        PlayerAvatar = v9,
        t9[1],
        v10
    }
    t9.DisplayName = src.createElement("TextLabel", {
        TextScaled = true,
        TextYAlignment = "Bottom",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AutoLocalize = false,
        Size = UDim2.fromScale(1, 0.45),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Text = p1.Player.displayName,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = Color3.new(1, 1, 1)
    }, {
        src.createElement("UIStroke", {
            Transparency = 0.3
        })
    })
    t7.TopSection = createElement2(Empty, t8, t9)
    t7["GiveHonorButton_" .. tostring(p1.Player.userId)] = src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 0.3),
        BackgroundColor3 = if p1.IsHonored then Color3.fromRGB(72, 168, 120) elseif p1.Disabled then Color3.fromRGB(66, 66, 66) else Color3.fromRGB(212, 213, 235),
        BorderSizePixel = 0,
        LayoutOrder = 2,
        BackgroundTransparency = (p1.IsHonored or p1.Disabled) and 0.3 or 0,
        [src.Event.Activated] = function() -- line: 140
            -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy)
            if p1.Disabled or p1.IsHonored then
                return nil
            end

            if DeviceUtil.isHoarceKat() then
                ClientStore:dispatch({
                    type = "GameAddHonoredPlayer",
                    userId = p1.Player.userId
                })
            else
                KnitClient.Controllers.HonorController:honorPlayer(p1.Player.userId)
            end
        end,
        Interactable = not (p1.Disabled or p1.IsHonored)
    }, {
        src.createElement("UICorner"),
        HonorImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Image = BedwarsImageId.THUMBS_UP,
            ImageColor3 = if p1.IsHonored then Color3.fromRGB(99, 255, 143) else Color3.fromRGB(26, 26, 26),
            Size = UDim2.new(0.8, 0, 0.8, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ImageTransparency = (p1.IsHonored or p1.Disabled) and 0.6 or 0
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })
    t5.HonorPlayerCard = createElement(Empty, t6, t7)

    return createFragment(t5)
end

return {
    HonorPlayerCardGUI = src2.new(src)(v1)
}
