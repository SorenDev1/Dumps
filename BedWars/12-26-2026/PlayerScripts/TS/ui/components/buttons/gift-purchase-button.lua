-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, DeviceUtil, TooltipContainer = out.AutoSizedText, out.Button, out.DeviceUtil, out.TooltipContainer
local UILayers = out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent, "types", "app-config").BedwarsAppIds
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), DeviceUtil (copy), TooltipContainer (copy), UILayers (copy), src (copy), BedwarsAppIds (copy), GiftMeta (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {
        BorderSizePixel = 0,
        Selectable = true,
        AutoButtonColor = true,
        Size = p1.Size or UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        OnClick = function() -- OnClick | line: 23
            -- upvalues: p1 (copy), Flamework (copy), UILayers (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                GiftType = p1.GiftType
            }, UILayers.OVERLAY)
        end,
        LayoutOrder = p1.LayoutOrder
    }
    local ZIndex = p1.ZIndex

    if ZIndex == nil then
        ZIndex = 1
    end

    t1.ZIndex = ZIndex + 1

    local t3 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1000, 0)
        }),
        src.createElement("UIStroke", {
            Transparency = 0.65,
            Color = Color3.fromRGB(49, 252, 255),
            Thickness = DeviceUtil.isSmallScreen() and 1 or 2
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(84, 203, 198)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 136, 142))
            })
        })
    }
    local v4 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        Image = BedwarsImageId.GIFT_SOLID,
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Size = UDim2.fromScale(0.65, 0.65),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local ZIndex2 = p1.ZIndex

    if ZIndex2 == nil then
        ZIndex2 = 1
    end

    t4.ZIndex = ZIndex2 + 1
    t3[v4 + 1] = src.createElement("ImageLabel", t4)

    local t5 = {
        src.createElement(AutoSizedText, {
            Text = "Gift Item",
            TextSize = 16,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v5 = #t5
    local v6 = GiftMeta[p1.GiftType]

    if v6 ~= nil then
        v6 = v6.name
    end

    local t6 = {
        Text = v6,
        Font = Enum.Font.SourceSansSemibold,
        TextSize = 14,
        Limits = Vector2.new(300, 500)
    }

    t5[v5 + 1] = src.createElement(AutoSizedText, t6)
    t3[v4 + 2] = src.createElement(TooltipContainer, {}, t5)

    return src.createFragment({
        GiftKitButton = src.createElement(Button, t1, t3)
    })
end

return {
    GiftPurchaseButton = src2.new(src)(v1)
}
