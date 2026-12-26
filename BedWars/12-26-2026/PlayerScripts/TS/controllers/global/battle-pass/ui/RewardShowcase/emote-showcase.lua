-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, SpriteSheetPlayer = out.DeviceUtil, out.SpriteSheetPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "player-viewport").PlayerViewport
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta

local function v1(p1, p2) -- line: 13
    -- upvalues: DeviceUtil (copy), SpriteSheetPlayer (copy), KnitClient (copy), Maid (copy), src (copy), PlayerViewport (copy), GameAnimationUtil (copy), EmoteMeta (copy)
    local useEffect = p2.useEffect
    local v2 = p2.useState(src.createRef())
    local v3 = EmoteMeta[p1.Emote]

    if not v3 then
        return src.createFragment()
    end

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), DeviceUtil (copy), SpriteSheetPlayer (copy), KnitClient (copy), Maid (copy)
        if DeviceUtil.isHoarceKat() or not v3 or p1.PlaySound and v3.soundsOnBegin and false then
            return nil
        end

        local v4 = Maid.new()

        if v3.spritesheet then
            local v5 = v2:getValue()

            if v5 then
                local v6 = SpriteSheetPlayer.new(v5, v3.spritesheet)

                v6:play()
                v4:GiveTask(function() -- line: 33
                    -- upvalues: v6 (copy)
                    v6:stop()
                    v6:disconnect()
                end)
            end
        end

        return function() -- line: 39
            -- upvalues: v4 (copy), KnitClient (copy)
            KnitClient.Controllers.EmoteController:stopEmoteShowcase()
            v4:DoCleaning()
        end
    end, { p1.Emote })

    local image = v3.image
    local animatedImage, v7, v8

    if image == "" then
        animatedImage = v3.animatedImage or v3.spritesheet
        v8 = false
    elseif image then
        v7 = image
        v8 = true
    else
        animatedImage = v3.animatedImage or v3.spritesheet
        v8 = false
    end

    if not v8 then
        v7 = animatedImage
    end

    local createFragment, t1, createElement, t2, v9, v10

    if v7 == "" then
        v10 = true
    elseif v7 then
        createFragment = src.createFragment
        t1 = {}
        createElement = src.createElement
        t2 = {
            Image = v3.image,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        v9 = p1.Size or UDim2.fromScale(1, 1)
        v10 = false
    else
        v10 = true
    end

    local v11

    if v10 then
        if v3.animation then
            local t3 = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Animation = GameAnimationUtil:getAssetId(v3.animation.type),
                AnimationSpeed = v3.animation.speed,
                PreviewEmote = p1.Emote,
                Size = p1.Size,
                LayoutOrder = p1.LayoutOrder,
                PreviewItemTypes = v3.animation.previewItems,
                PreviewAssets = v3.animation.previewReplicatedStorageAssets,
                ZIndex = p1.ZIndex
            }
            local Transparency = p1.Transparency

            t3.ImageTransparency = if Transparency == nil then 0 else Transparency
            v11 = src.createFragment({
                RewardShowcase = src.createElement(PlayerViewport, t3)
            })
        else
            v11 = src.createFragment()
        end
    else
        t2.Size = v9
        t2.ScaleType = "Fit"
        t2.BackgroundTransparency = 1
        t2.ImageTransparency = p1.Transparency
        t2.LayoutOrder = p1.LayoutOrder
        t2.ZIndex = p1.ZIndex
        t2[src.Ref] = v2
        t1.RewardShowcase = createElement("ImageLabel", t2, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center
            })
        })
        v11 = createFragment(t1)
    end

    local t4 = {}

    t4[#t4 + 1] = v11

    return src.createFragment(t4)
end

return {
    EmoteShowcase = src2.new(src)(v1)
}
