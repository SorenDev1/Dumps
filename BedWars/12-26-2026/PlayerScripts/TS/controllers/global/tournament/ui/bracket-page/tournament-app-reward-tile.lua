-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "player-viewport").PlayerViewport
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), PlayerViewport (copy), GameAnimationUtil (copy), BedwarsImageId (copy), EmoteMeta (copy), TitleMeta (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = Color3.fromRGB(255, 255, 255)
    local bedCoins = p1.reward.bedCoins
    local BED_COIN_ICON, v3

    if bedCoins == 0 then
        v3 = ""
    elseif bedCoins == bedCoins and bedCoins then
        BED_COIN_ICON = BedwarsImageId.BED_COIN_ICON
        v3 = tostring(p1.reward.bedCoins) .. " Bed Coins"
    else
        v3 = ""
    end

    local v4, v5, v6, v7, v8

    if p1.reward.emote then
        local image = EmoteMeta[p1.reward.emote].image

        v4 = EmoteMeta[p1.reward.emote]

        local v10 = not not EmoteMeta[p1.reward.emote].animation

        v7 = not not EmoteMeta[p1.reward.emote].limited
        v8 = EmoteMeta[p1.reward.emote].name .. " Emote"
        v6 = image
        v5 = v10
    else
        v8 = v3
        v6 = BED_COIN_ICON
        v5 = false
        v7 = false
    end

    local v11, v12, v13, v14, v15

    if p1.reward.title then
        local text = TitleMeta[p1.reward.title].text

        v13 = TitleMeta[p1.reward.title].color

        local v16 = if TitleMeta[p1.reward.title].limited then true else v7

        v15 = "Tournament Title"
        v14 = v16
        v11 = true
        v12 = text
    else
        v13 = v2
        v15 = v8
        v14 = v7
        v11 = false
        v12 = ""
    end

    local t1 = {
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = if p1.rewardTier == 3 then UDim2.fromScale(0.325, 0.65) else UDim2.fromScale(0.35, 0.7),
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.LayoutOrder,
        BackgroundTransparency = p1.unWinnable and 0.7 or 0
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v17 = #t2
    local t3 = {
        Rotation = 90
    }

    if v11 then
        t3.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#4075ff")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#5ec5ff"))
        })
    else
        local bedCoins = p1.reward.bedCoins

        t3.Color = if bedCoins ~= 0 and bedCoins == bedCoins and bedCoins then ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#d55eff")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#a259ff"))
        }) else ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#ffa438")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#ffe600"))
        })
    end

    t2[v17 + 1] = src.createElement("UIGradient", t3)

    local v18 = not v5
    local createFragment, t4, createElement, t5, v19, v20

    if v18 then
        local v21 = not v11

        if v21 then
            createFragment = src.createFragment
            t4 = {}
            createElement = src.createElement
            t5 = {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                ZIndex = 5,
                LayoutOrder = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 0.6),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = v6
            }
            v19 = if p1.unWinnable then 0.7 else 0
            t5.ImageTransparency = v19
            t4.RewardImage = createElement("ImageLabel", t5)
            v20 = createFragment(t4)
        else
            v20 = v21
        end
    else
        v20 = v18
    end

    if v20 then
        t2[v17 + 2] = v20
    end

    local v22 = #t2
    local v23 = v11 and src.createFragment({
        RewardImage = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 5,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "<b>" .. v12 .. "</b>",
            TextColor3 = v13,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTransparency = p1.unWinnable and 0.7 or 0
        })
    })

    if v23 then
        t2[v22 + 1] = v23
    end

    local v24 = #t2

    v4 = v5 and v4 and v4.animation and src.createFragment({
        RewardEmote = src.createElement(PlayerViewport, {
            LayoutOrder = 2,
            ImageTransparency = 0,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Animation = GameAnimationUtil:getAssetId(v4.animation.type),
            AnimationSpeed = v4.animation.speed,
            PreviewEmote = p1.reward.emote,
            Size = UDim2.fromScale(0.8, 0.6),
            Position = UDim2.fromScale(0.5, 0.5),
            PreviewItemTypes = v4.animation.previewItems,
            PreviewAssets = v4.animation.previewReplicatedStorageAssets
        })
    })

    if v4 then
        t2[v24 + 1] = v4
    end

    local v25 = #t2
    local v26 = v14 and src.createFragment({
        RewardAmountTitle = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            Text = "<b>LIMITED</b>",
            Font = "Roboto",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 0.2),
            Position = UDim2.fromScale(0, -0.2),
            TextColor3 = Color3.fromHex("#FFF48E"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTransparency = p1.unWinnable and 0.7 or 0
        })
    })

    if v26 then
        t2[v25 + 1] = v26
    end

    local v27 = #t2
    local v28 = not v11 and v14 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Exclusive Emote",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromHex("#ffe600"),
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                Text = "This emote expires two weeks after the tournament ends.",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v28 then
        t2[v27 + 1] = v28
    end

    local v29 = #t2
    local v30 = v11 and v14 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Exclusive Title",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromHex("#5ec5ff"),
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                Text = "This Title expires two weeks after the tournament ends.",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v30 then
        t2[v29 + 1] = v30
    end

    local _ = #t2

    t2.RewardNameContainer = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 4,
        Size = UDim2.fromScale(1, 0.25),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = p1.unWinnable and 0.7 or 0
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 4,
            Size = UDim2.fromScale(0.95, 0.9),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = v15,
            TextColor3 = Color3.fromRGB(39, 39, 39),
            Font = Enum.Font.GothamBold,
            TextTransparency = p1.unWinnable and 0.7 or 0
        })
    })

    return src.createFragment({
        RewardFrame = src.createElement("Frame", t1, t2)
    })
end

return {
    TournamentAppRewardTile = src2.new(src)(v1)
}
