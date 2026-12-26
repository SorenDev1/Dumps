-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, ImageId = out.AutoSizedText, out.ColorUtil, out.Empty, out.ImageId
local AudioManager, TooltipContainer, UIUtil = out.AudioManager, out.TooltipContainer, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local ownsKitBundleRewards = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-bundle-util").ownsKitBundleRewards
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local EmoteAssets = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").EmoteAssets
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitShopBundleCard = src.Component:extend("KitShopBundleCard")

function KitShopBundleCard.init(p1) -- line: 26
    -- upvalues: Maid (copy), src (copy)
    p1.hoverMaid = Maid.new()
    p1.ref = src.createRef()
    p1.maid = Maid.new()
end

function KitShopBundleCard.didMount(p2) -- line: 31
    -- upvalues: AudioManager (copy), UIUtil (copy), UserInputService (copy), GameSound (copy)
    if UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        local v1 = p2.ref:getValue()

        if v1 then
            p2.maid:GiveTask(v1.SelectionGained:Connect(function() -- line: 35
                -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                p2.props.OnClick()
            end))

            if p2.props.Selected then
                UIUtil:selectGui(v1)
            end
        end
    end
end

function KitShopBundleCard.willUnmount(p3) -- line: 45
    p3.maid:DoCleaning()
end

function KitShopBundleCard.render(p4) -- line: 48
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), ImageId (copy), AudioManager (copy), TooltipContainer (copy), src (copy), TweenService (copy), ownsKitBundleRewards (copy), getBattlePassMetadata (copy), BundleMeta (copy), EmoteAssets (copy), BedwarsImageId (copy), EmoteType (copy), GameSound (copy)
    local v2 = BundleMeta[p4.props.Bundle]
    local v3 = ownsKitBundleRewards(v2, p4.props.store)
    local v4 = v2.limitedTimeEndTime ~= nil
    local battlepass = v2.battlepass

    if battlepass == nil then
        battlepass = false
    end

    local t1 = {
        [src.Ref] = p4.ref,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = p4.props.Selected and 0.25 or 0.5,
        BorderSizePixel = 0,
        BorderMode = "Outline",
        BorderColor3 = ColorUtil.hexColor(16771973),
        LayoutOrder = p4.props.LayoutOrder,
        AutoButtonColor = false,
        Selectable = true,
        [src.Event.MouseButton1Click] = function() -- line: 68
            -- upvalues: p4 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p4.props.OnClick()
        end,
        [src.Event.MouseEnter] = function(p5) -- line: 72
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v5 = TweenService:Create(p5, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.25
            })

            p4.hoverMaid:GiveTask(function() -- line: 78
                -- upvalues: v5 (copy)
                v5:Cancel()
            end)
            v5:Play()
        end,
        [src.Event.MouseLeave] = function(p6) -- line: 84
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v7 = TweenService:Create(p6, TweenInfo.new(0.12), {
                BackgroundTransparency = p4.props.Selected and 0.25 or 0.5
            })

            p4.hoverMaid:GiveTask(function() -- line: 90
                -- upvalues: v7 (copy)
                v7:Cancel()
            end)
            v7:Play()
        end
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.02, 0)
        }),
        src.createElement("UIStroke", {
            Color = ColorUtil.darken(ColorUtil.WHITE, p4.props.Selected and 1 or 0.5),
            Thickness = p4.props.Selected and 2 or 1
        })
    }
    local v9 = #t4
    local t5 = {
        Size = UDim2.fromScale(0.92, 0.92),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t6 = {}
    local v10 = #t6
    local kitShopBundle = v2.kitShopBundle

    if kitShopBundle ~= nil then
        kitShopBundle = kitShopBundle.image
    end

    local t7 = {
        Image = kitShopBundle,
        ScaleType = "Crop",
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }

    t6[v10 + 1] = src.createElement("ImageLabel", t7)
    t4[v9 + 1] = src.createElement(Empty, t5, t6)

    local v11 = v4 and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.22),
        Image = ImageId.BANNER_HORIZONTAL,
        Position = UDim2.fromScale(0.5, -0.01),
        AnchorPoint = Vector2.new(0.5, 0),
        ImageColor3 = Color3.fromRGB(252, 122, 122)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.8421052631578947
        }),
        src.createElement("TextLabel", {
            Text = "LIMITED",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            Size = UDim2.fromScale(0.75, 0.45),
            Position = UDim2.fromScale(0.5, 0.13),
            AnchorPoint = Vector2.new(0.5, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    if v11 then
        t4[v9 + 2] = v11
    end

    local v12 = #t4
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.16),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.97, 0.03)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v13 = #t9
    local t10 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1)
    }

    t10.Image = EmoteAssets[EmoteType.LUCKY_GIFT]
    t10.ScaleType = "Fit"
    t10.BackgroundTransparency = 1
    t9[v13 + 1] = src.createElement("ImageLabel", t10, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Kit Bundle",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    local v14

    if v3 or battlepass then
        local battlepass = v2.battlepass

        if battlepass ~= nil then
            battlepass = battlepass.season
        end

        if battlepass then
            local t11 = {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(1, 1)
            }
            local battlepass = v2.battlepass

            if battlepass ~= nil then
                battlepass = battlepass.season
            end

            t11.Image = getBattlePassMetadata(battlepass).icon
            t11.ScaleType = "Fit"
            t11.BackgroundTransparency = 1

            local t12 = {}
            local v15 = #t12
            local t13 = {}
            local v16 = #t13
            local battlepass2 = BundleMeta[p4.props.Bundle].battlepass

            if battlepass2 ~= nil then
                battlepass2 = string.gsub(battlepass2.season, "season", "")
            end

            local t14 = {
                Text = "BP Season " .. tostring(battlepass2),
                Font = Enum.Font.SourceSansBold,
                TextSize = 16,
                Limits = Vector2.new(300, 60)
            }

            t13[v16 + 1] = src.createElement(AutoSizedText, t14)
            t12[v15 + 1] = src.createElement(TooltipContainer, {}, t13)
            v14 = src.createElement("ImageLabel", t11, t12)
        else
            v14 = src.createFragment()
        end
    else
        v14 = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.BED_COIN_ICON
        }, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Unlockable",
                    TextSize = 16,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    end

    t9[v13 + 2] = v14
    t4.KitCategoryIcons = src.createElement("Frame", t8, t9)

    if v2 then
        local t15 = {
            BackgroundTransparency = 0.55,
            Size = UDim2.fromScale(1, 0.16),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t16 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            })
        }
        local v17 = #t16
        local t17 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8)
        }
        local kitShopBundle = v2.kitShopBundle

        if kitShopBundle ~= nil then
            kitShopBundle = kitShopBundle.name
        end

        t17.Text = tostring(kitShopBundle)
        t17.TextScaled = true
        t17.TextColor3 = ColorUtil.WHITE
        t17.TextXAlignment = "Center"
        t17.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        t17.BackgroundTransparency = 1
        t16[v17 + 1] = src.createElement("TextLabel", t17)
        v2 = src.createFragment({
            KitNameTag = src.createElement("Frame", t15, t16)
        })
    end

    t4[v12 + 1] = v2

    return src.createElement("ImageButton", t1, t4)
end

return {
    KitShopBundleCard = KitShopBundleCard
}
