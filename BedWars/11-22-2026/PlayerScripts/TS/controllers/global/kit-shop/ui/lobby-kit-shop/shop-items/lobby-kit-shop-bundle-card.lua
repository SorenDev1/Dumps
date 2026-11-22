-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local ImageId, AudioManager, TooltipContainer, UIUtil = out.ImageId, out.AudioManager, out.TooltipContainer, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local EmoteAssets = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").EmoteAssets
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitShopBundleCard = src.Component:extend("KitShopBundleCard")

function KitShopBundleCard.init(p1) -- line: 28
    -- upvalues: Maid (copy), src (copy)
    p1.hoverMaid = Maid.new()
    p1.ref = src.createRef()
    p1.maid = Maid.new()
end

function KitShopBundleCard.didMount(p2) -- line: 33
    -- upvalues: AudioManager (copy), UIUtil (copy), UserInputService (copy), GameSound (copy)
    if UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        local v1 = p2.ref:getValue()

        if v1 then
            p2.maid:GiveTask(v1.SelectionGained:Connect(function() -- line: 37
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

function KitShopBundleCard.willUnmount(p3) -- line: 47
    p3.maid:DoCleaning()
end

function KitShopBundleCard.render(p4) -- line: 50
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), AudioManager (copy), TooltipContainer (copy), KnitClient (copy), src (copy), TweenService (copy), getBattlePassMetadata (copy), BundleMeta (copy), EmoteAssets (copy), BedwarsKit (copy), BedwarsImageId (copy), EmoteType (copy), GameSound (copy)
    local t1 = {}
    local t2 = {}
    local v2 = BundleMeta[p4.props.Bundle]
    local rewards = v2.rewards

    local function v3(p5) -- line: 56
        return if p5.kit then p5.kit else nil
    end

    local t3 = {}
    local n1 = 0

    for v4, v5 in rewards do
        local _ = v4 - 1
        local kit = if v5.kit then v5.kit else nil

        if kit ~= nil then
            n1 += 1
            t3[n1] = kit
        end
    end

    local function v6(p6) -- line: 71
        -- upvalues: p4 (copy), t1 (copy), t2 (copy), DeviceUtil (copy), KnitClient (copy), BedwarsKit (copy)
        if p6 == BedwarsKit.NONE then
            table.insert(t1, p6)
        else
            local ownedKits = p4.props.store.Bedwars.ownedKits

            if table.find(ownedKits, p6) == nil and (DeviceUtil.isHoarceKat() or not KnitClient.Controllers.UnlockController.allKitsUnlocked) then
                table.insert(t2, p6)
            else
                table.insert(t1, p6)
            end
        end
    end

    for v7, v8 in t3 do
        v6(v8, v7 - 1, t3)
    end

    local v9 = t1 == t3
    local v10 = v2.limitedTimeEndTime ~= nil
    local battlepass = v2.battlepass

    if battlepass == nil then
        battlepass = false
    end

    local t4 = {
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
        [src.Event.MouseButton1Click] = function() -- line: 117
            -- upvalues: p4 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p4.props.OnClick()
        end,
        [src.Event.MouseEnter] = function(p7) -- line: 121
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v11 = TweenService:Create(p7, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.25
            })

            p4.hoverMaid:GiveTask(function() -- line: 127
                -- upvalues: v11 (copy)
                v11:Cancel()
            end)
            v11:Play()
        end,
        [src.Event.MouseLeave] = function(p8) -- line: 133
            -- upvalues: p4 (copy), TweenService (copy)
            p4.hoverMaid:DoCleaning()

            if p4.props.Selected then
                return
            end

            local v13 = TweenService:Create(p8, TweenInfo.new(0.12), {
                BackgroundTransparency = p4.props.Selected and 0.25 or 0.5
            })

            p4.hoverMaid:GiveTask(function() -- line: 139
                -- upvalues: v13 (copy)
                v13:Cancel()
            end)
            v13:Play()
        end
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.02, 0)
        }),
        src.createElement("UIStroke", {
            Color = ColorUtil.darken(ColorUtil.WHITE, p4.props.Selected and 1 or 0.5),
            Thickness = p4.props.Selected and 2 or 1
        })
    }
    local v15 = #t7
    local t8 = {
        Size = UDim2.fromScale(0.92, 0.92),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t9 = {}
    local v16 = #t9
    local kitShopBundle = v2.kitShopBundle

    if kitShopBundle ~= nil then
        kitShopBundle = kitShopBundle.image
    end

    local t10 = {
        Image = kitShopBundle,
        ScaleType = "Crop",
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }

    t9[v16 + 1] = src.createElement("ImageLabel", t10)
    t7[v15 + 1] = src.createElement(Empty, t8, t9)

    local v17 = v10 and src.createElement("ImageLabel", {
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

    if v17 then
        t7[v15 + 2] = v17
    end

    local v18 = #t7
    local t11 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.16),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.97, 0.03)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v19 = #t12
    local t13 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1)
    }

    t13.Image = EmoteAssets[EmoteType.LUCKY_GIFT]
    t13.ScaleType = "Fit"
    t13.BackgroundTransparency = 1
    t12[v19 + 1] = src.createElement("ImageLabel", t13, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Kit Bundle",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    local v20

    if v9 or battlepass then
        local battlepass = v2.battlepass

        if battlepass ~= nil then
            battlepass = battlepass.season
        end

        if battlepass then
            local t14 = {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(1, 1)
            }
            local battlepass = v2.battlepass

            if battlepass ~= nil then
                battlepass = battlepass.season
            end

            t14.Image = getBattlePassMetadata(battlepass).icon
            t14.ScaleType = "Fit"
            t14.BackgroundTransparency = 1

            local t15 = {}
            local v21 = #t15
            local t16 = {}
            local v22 = #t16
            local battlepass2 = BundleMeta[p4.props.Bundle].battlepass

            if battlepass2 ~= nil then
                battlepass2 = string.gsub(battlepass2.season, "season", "")
            end

            local t17 = {
                Text = "BP Season " .. tostring(battlepass2),
                Font = Enum.Font.SourceSansBold,
                TextSize = 16,
                Limits = Vector2.new(300, 60)
            }

            t16[v22 + 1] = src.createElement(AutoSizedText, t17)
            t15[v21 + 1] = src.createElement(TooltipContainer, {}, t16)
            v20 = src.createElement("ImageLabel", t14, t15)
        else
            v20 = src.createFragment()
        end
    else
        v20 = src.createElement("ImageLabel", {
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

    t12[v19 + 2] = v20
    t7.KitCategoryIcons = src.createElement("Frame", t11, t12)

    if v2 then
        local t18 = {
            BackgroundTransparency = 0.55,
            Size = UDim2.fromScale(1, 0.16),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t19 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.03, 0)
            })
        }
        local v23 = #t19
        local t20 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8)
        }
        local kitShopBundle = v2.kitShopBundle

        if kitShopBundle ~= nil then
            kitShopBundle = kitShopBundle.name
        end

        t20.Text = tostring(kitShopBundle)
        t20.TextScaled = true
        t20.TextColor3 = ColorUtil.WHITE
        t20.TextXAlignment = "Center"
        t20.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        t20.BackgroundTransparency = 1
        t19[v23 + 1] = src.createElement("TextLabel", t20)
        v2 = src.createFragment({
            KitNameTag = src.createElement("Frame", t18, t19)
        })
    end

    t7[v18 + 1] = v2

    return src.createElement("ImageButton", t4, t7)
end

return {
    KitShopBundleCard = KitShopBundleCard
}
