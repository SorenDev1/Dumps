-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, TooltipContainer = out.AutoSizedText, out.Button, out.ColorUtil, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getArmorTrimEffect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-definition").getArmorTrimEffect
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil

local function v1(p1) -- line: 20
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), TooltipContainer (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), getArmorTrimEffect (copy), ArmorTrimEffectType (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimUtil (copy), BedwarsImageId (copy), PlaceUtil (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.DefaultColor = nil
    t1.SelectedKit = nil
    t1.ArmorTrimType = nil
    t1.ArmorTrimEffectRank = nil

    local t2 = {
        OnClick = function() -- OnClick | line: 31
            -- upvalues: p1 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy), getArmorTrimEffect (copy), ArmorTrimEffectType (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimUtil (copy), PlaceUtil (copy)
            if not PlaceUtil.isLobbyServer() then
                return nil
            end

            local BLACK_LISTED_ARMOR_TRIM_KITS = ArmorTrimUtil.BLACK_LISTED_ARMOR_TRIM_KITS
            local SelectedKit = p1.SelectedKit

            if table.find(BLACK_LISTED_ARMOR_TRIM_KITS, SelectedKit) ~= nil then
                return nil
            end

            local effects = ArmorTrimMeta[p1.ArmorTrimType].effects

            if effects ~= nil then
                effects = effects.definition
            end

            local v4 = if effects == nil then ArmorTrimEffectType.DEFAULT else getArmorTrimEffect(effects, p1.DefaultColor)
            local t3 = {
                armorSet = "LEATHER",
                type = p1.ArmorTrimType,
                color = p1.DefaultColor,
                effectRank = ArmorTrimEffectRank.T7,
                effectType = v4
            }

            KnitClient.Controllers.LockerPreviewController:openFullscreenPreview({
                armorTrim = t3,
                kit = p1.SelectedKit
            }, {
                fromLocker = false,
                onOpen = function() -- onOpen | line: 58
                    -- upvalues: KnitClient (copy)
                    KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                    KnitClient.Controllers.HotbarController:unmountHotbar()
                end,
                onClose = function() -- onClose | line: 62
                    -- upvalues: p1 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ARMOR_TRIM_APP, {
                        SelectedKit = p1.SelectedKit
                    })
                    KnitClient.Controllers.LockerPreviewController:closePreview()
                end
            })
        end
    }

    for v5, v6 in t1 do
        t2[v5] = v6
    end

    return src.createElement(Button, t2, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            ZIndex = 3,
            BackgroundColor3 = ColorUtil.BLACK,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.22, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 3,
                Image = BedwarsImageId.SPARKLE_SOLID,
                Size = UDim2.fromScale(0.65, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY
            })
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Switch Effect",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })
end

return {
    ArmorTrimEffectButton = src2.new(src)(v1)
}
