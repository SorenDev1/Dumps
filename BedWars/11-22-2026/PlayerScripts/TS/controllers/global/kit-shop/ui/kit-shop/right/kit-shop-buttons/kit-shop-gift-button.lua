-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, DeviceUtil = out.AutoSizedText, out.Button, out.ColorUtil, out.DeviceUtil
local ImageId, TooltipContainer, UILayers = out.ImageId, out.TooltipContainer, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "misc", "kit-viewport").KitViewport

local function v1(p1, p2) -- line: 19
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), ImageId (copy), TooltipContainer (copy), UILayers (copy), src (copy), BedwarsAppIds (copy), BedwarsKit (copy), GiftMeta (copy), GiftUtils (copy), KitViewport (copy)
    local _ = p2.useState

    if not GiftMeta[p1.GiftType] then
        return src.createFragment()
    end

    local v2 = GiftUtils.isKitGift(p1.GiftType)
    local v3 = p1.GiftType == BedwarsKit.NONE

    if v2 and v3 then
        return src.createFragment()
    end

    return src.createFragment({
        GiftKitButton = src.createElement(Button, {
            BackgroundTransparency = 1,
            Selectable = true,
            Size = p1.Size,
            OnClick = function() -- OnClick | line: 37
                -- upvalues: p1 (copy), v2 (copy), v3 (copy), Flamework (copy), UILayers (copy), src (copy), BedwarsAppIds (copy), KitViewport (copy)
                local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

                if v4:isAppOpen(BedwarsAppIds.GIFTING) then
                    return nil
                end

                v4:openApp(BedwarsAppIds.GIFTING, {
                    GiftType = p1.GiftType,
                    CustomImage = if not v2 or v3 then nil else src.createElement(KitViewport, {
                        SizeConstraint = "RelativeYY",
                        Kit = p1.GiftType,
                        Size = UDim2.fromScale(1, 1)
                    })
                }, UILayers.OVERLAY)
            end,
            LayoutOrder = p1.LayoutOrder
        }, {
            src.createElement("UIStroke", {
                Color = ColorUtil.hexColor(13934614),
                Thickness = DeviceUtil.isSmallScreen() and 1 or 2
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1000, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                Image = ImageId.GIFTS_SOLID,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.65, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Gift Item",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 14,
                    Text = GiftMeta[p1.GiftType].name,
                    Font = Enum.Font.SourceSansSemibold,
                    Limits = Vector2.new(300, 500)
                })
            })
        })
    })
end

return {
    KitShopGiftButton = src2.new(src)(v1)
}
