-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ButtonComponent, ColorUtil = out.AutoSizedText, out.Button, out.ButtonComponent, out.ColorUtil
local DeviceUtil, Empty, ImageId, TooltipContainer = out.DeviceUtil, out.Empty, out.ImageId, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta")
local BedwarsKitSkinMeta, getSkinsForKit = v1.BedwarsKitSkinMeta, v1.getSkinsForKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local getKitSkinPriceRobuxAsync = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitSkinPriceRobuxAsync
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "misc", "kit-viewport").KitViewport
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "misc", "player-viewport").PlayerViewport
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v2(p1, p2) -- line: 30
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), TooltipContainer (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getSkinsForKit (copy), getBedwarsKitMeta (copy), GiftMeta (copy), BedwarsImageId (copy), default (copy), getKitSkinPriceRobuxAsync (copy), KitViewport (copy), PlayerViewport (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(0)

    useEffect(function() -- line: 34
        -- upvalues: p1 (copy), v4 (copy), getKitSkinPriceRobuxAsync (copy)
        if not p1.SelectedSkin then
            return nil
        end

        getKitSkinPriceRobuxAsync(p1.SelectedSkin):andThen(function(p3) -- line: 39
            -- upvalues: v4 (copy)
            if p3 ~= 0 and p3 == p3 and p3 then
                v4(p3)
            end
        end):catch(function() -- line: 44
        end)
    end, { p1.SelectedSkin })

    local v5 = false

    if p1.SelectedKit then
        local store = p1.store

        if store ~= nil then
            store = store.Bedwars.favoriteKits[p1.SelectedKit] ~= nil
        end

        if store == nil then
            store = false
        end

        v5 = store
    end

    local v6 = false

    if p1.SelectedKit then
        local store = p1.store

        if store ~= nil then
            local ownedKits = store.Bedwars.ownedKits
            local SelectedKit = p1.SelectedKit

            store = table.find(ownedKits, SelectedKit) ~= nil
        end

        v6 = store or getBedwarsKitMeta(p1.SelectedKit).freeKit
    end

    local v7 = not DeviceUtil.isHoarceKat() and KnitClient.Controllers.UnlockController.allKitsUnlocked
    local v8 = v6 or v7
    local v9 = BedwarsKitSkin.DEFAULT
    local SelectedKit = p1.SelectedKit

    if SelectedKit then
        local store = p1.store

        if store ~= nil then
            store = store.Bedwars.equippedKitSkins
        end

        SelectedKit = store
    end

    if SelectedKit then
        local v10 = p1.store.Bedwars.equippedKitSkins[p1.SelectedKit]

        if v10 then
            v9 = v10
        end
    end

    local v11, v12

    if p1.SelectedSkin and p1.store then
        local v13 = p1.SelectedSkin == BedwarsKitSkin.DEFAULT
        local v14

        if v13 then
            v14 = v13
        elseif DeviceUtil.isHoarceKat() then
            local ownedKitSkins = p1.store.Bedwars.ownedKitSkins
            local SelectedSkin = p1.SelectedSkin

            v14 = table.find(ownedKitSkins, SelectedSkin) ~= nil
        else
            v14 = KnitClient.Controllers.UnlockController:isKitSkinUnlocked(p1.SelectedSkin)
        end

        v12 = v14

        local product = BedwarsKitSkinMeta[p1.SelectedSkin].product

        if product ~= nil then
            product = product.devProductId
        end

        v11 = product ~= nil
    else
        v12 = false
        v11 = false
    end

    local function v15() -- line: 117
        -- upvalues: p1 (copy), KnitClient (copy)
        if p1.SelectedSkin and p1.SelectedKit then
            KnitClient.Controllers.KitSkinController:purchaseKitSkin(p1.SelectedSkin, p1.SelectedKit)
        end
    end

    local function v16() -- line: 122
        -- upvalues: p1 (copy), Flamework (copy), src (copy), BedwarsAppIds (copy), KitViewport (copy)
        if not p1.SelectedSkin then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
            GiftType = p1.SelectedSkin,
            CustomImage = src.createElement(KitViewport, {
                SizeConstraint = "RelativeYY",
                Kit = p1.SelectedKit,
                Skin = p1.SelectedSkin,
                Size = UDim2.fromScale(1, 1)
            })
        })
    end

    local function v17() -- line: 136
        -- upvalues: p1 (copy), v5 (ref), v8 (copy), DeviceUtil (copy), ClientStore (copy), default (copy)
        if p1.SelectedKit then
            if v5 then
                ClientStore:dispatch({
                    type = "RemoveFavoriteKit",
                    kit = p1.SelectedKit
                })
            else
                if not v8 then
                    return nil
                end

                ClientStore:dispatch({
                    type = "AddFavoriteKit",
                    kit = p1.SelectedKit
                })
            end

            local store = p1.store

            if store ~= nil then
                store = store.Bedwars.favoriteKits
            end

            if not store or DeviceUtil.isHoarceKat() then
                return
            end

            local FavoriteKitUpdate = default.Client:Get("FavoriteKitUpdate")
            local store2 = p1.store

            if store2 ~= nil then
                store2 = store2.Bedwars.favoriteKits
            end

            FavoriteKitUpdate:SendToServer({
                favoriteKits = store2
            })
        end
    end

    local t2 = {}

    for v18, v19 in p1 do
        t2[v18] = v19
    end

    t2.SelectedKit = nil
    t2.SelectedSkin = nil
    t2.ItemImage = nil
    t2.store = nil

    local function v20(p4) -- line: 182
        -- upvalues: p1 (copy), v16 (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), ImageId (copy), TooltipContainer (copy), src (copy), GiftMeta (copy)
        local Size = p4.Size

        return src.createElement(Button, {
            BackgroundTransparency = 0.6,
            AutoButtonColor = true,
            Size = Size,
            OnClick = v16,
            BackgroundColor3 = ColorUtil.hexColor(7631988),
            CornerRadius = UDim.new(0, 0)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Image = ImageId.GIFTS_SOLID,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.65, 0.65)
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Gift Kit Skin",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = if p1.SelectedSkin then GiftMeta[p1.SelectedSkin].name else "",
                    Font = Enum.Font.SourceSansSemibold,
                    Limits = Vector2.new(300, 500)
                })
            })
        })
    end

    local function v23(p5) -- line: 219
        -- upvalues: v5 (ref), v17 (copy), AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), BedwarsImageId (copy)
        local Size = p5.Size

        return src.createElement("ImageButton", {
            Size = Size,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            Image = if v5 then BedwarsImageId.STAR_ALT_SOLID else BedwarsImageId.STAR_ALT_OUTLINE,
            ImageTransparency = v5 and 0 or 0.5,
            ImageColor3 = if v5 then ColorUtil.hexColor(16765535) else ColorUtil.WHITE,
            [src.Event.Activated] = function() -- line: 229
                -- upvalues: v17 (copy)
                v17()
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Favorite Kit",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    end

    local function v24(p6) -- line: 246
        -- upvalues: v3 (copy), ColorUtil (copy), ImageId (copy), src (copy)
        local Size = p6.Size

        return src.createElement("Frame", {
            BackgroundTransparency = 0.6,
            Size = Size,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0.05, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0.05)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = ImageId.ROBUX,
                Size = UDim2.fromScale(0.5, 0.6),
                ImageColor3 = Color3.fromRGB(255, 255, 255)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "X",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                Text = tostring(v3),
                Size = UDim2.fromScale(0, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    end

    local function v28(p7) -- line: 286
        -- upvalues: p1 (copy), v9 (ref), v15 (copy), ButtonComponent (copy), ColorUtil (copy), src (copy)
        local Size = p7.Size

        return src.createElement(ButtonComponent, {
            Text = "BUY SKIN",
            AutoButtonColor = true,
            Size = Size,
            OnClick = v15,
            BackgroundColor3 = ColorUtil.WHITE,
            BackgroundTransparency = v9 == p1.SelectedSkin and 0.8 or 0.6,
            TextColor3 = ColorUtil.WHITE,
            CornerRadius = UDim.new(0, 0)
        })
    end

    local t10 = {
        ImageTransparency = 0.7,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Image = images.ui.shop.kit_shop_showcase_background,
        BackgroundColor3 = ColorUtil.hexColor(3092567),
        ScaleType = Enum.ScaleType.Crop
    }

    for v29, v30 in t2 do
        t10[v29] = v30
    end

    local v31 = p1.SelectedKit ~= nil and getSkinsForKit(p1.SelectedKit) ~= nil

    if v31 then
        local t11 = {
            Size = UDim2.new(1, 0, 0.2, 0),
            Position = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(1, 1)
        }
        local t12 = {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 30)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Bottom",
                HorizontalAlignment = "Right"
            })
        }
        local v32 = #t12
        local v33 = v11 and not DeviceUtil.isSmallScreen() and src.createElement(v24, {
            Size = UDim2.fromScale(0.25, 1)
        })

        if v33 then
            t12[v32 + 1] = v33
        end

        local v34 = #t12
        local createElement, t13, fromScale, v35, v36

        if v11 then
            local v37 = not v12

            if v37 then
                createElement = src.createElement
                t13 = {}
                fromScale = UDim2.fromScale
                v35 = if DeviceUtil.isSmallScreen() then 0.6 else 0.4
                t13.Size = fromScale(v35, 1)
                v36 = createElement(v28, t13)
            else
                v36 = v37
            end
        else
            v36 = v11
        end

        if v36 then
            t12[v34 + 1] = v36
        end

        local v38 = #t12

        v11 = v11 and src.createElement(v20, {
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.2 or 0.125, 1)
        })

        if v11 then
            t12[v38 + 1] = v11
        end

        v31 = src.createFragment({
            ActionButtons = src.createElement(Empty, t11, t12)
        })
    end

    local t15 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0)
        }),
        if p1.SelectedKit ~= nil then src.createElement(KitViewport, {
            SizeConstraint = "RelativeYY",
            Kit = p1.SelectedKit,
            Skin = p1.SelectedSkin,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        })
            elseif p1.ItemImage == nil then src.createElement(PlayerViewport, {
                SizeConstraint = "RelativeYY",
                Rotate = true,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0)
            })
            else src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.85, 0.85),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = p1.ItemImage
            })
    }
    local v41 = #t15

    if v31 then
        t15[v41 + 1] = v31
    end

    local v42 = #t15
    local SelectedKit2 = p1.SelectedKit and v8 and src.createFragment({
        FavoriteButton = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.15)
        }, {
            src.createElement(v23, {
                Size = UDim2.fromScale(1, 1)
            })
        })
    })

    if SelectedKit2 then
        t15[v42 + 1] = SelectedKit2
    end

    return src.createFragment({
        TopSection = src.createElement("ImageLabel", t10, t15)
    })
end

return {
    KitShopShowcase = src2.new(src)(v2)
}
