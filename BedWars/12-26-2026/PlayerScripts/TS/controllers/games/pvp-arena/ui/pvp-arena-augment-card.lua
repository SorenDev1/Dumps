-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, Empty = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.Empty
local AudioManager, UIUtil = out.AudioManager, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getPvpArenaAugmentCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-category-meta").getPvpArenaAugmentCategoryMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-meta")
local getPvPArenaAugmentDescription, getPvPArenaAugmentMeta = v1.getPvPArenaAugmentDescription, v1.getPvPArenaAugmentMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaAugmentIcon = RuntimeLib.import(script, script.Parent, "pvp-arena-augment-icon").PvPArenaAugmentIcon
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")

local function v2(p1, p2) -- line: 26
    -- upvalues: AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), ClientStore (copy), getPvpArenaAugmentCategoryMeta (copy), getPvPArenaAugmentDescription (copy), getPvPArenaAugmentMeta (copy), GameSound (copy), Theme (copy), PvPArenaAugmentIcon (copy), sounds (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = getPvPArenaAugmentMeta(p1.Augment)
    local v4 = getPvpArenaAugmentCategoryMeta(v3.augmentCategory)
    local v5, v6 = useState(false)
    local v7 = string.upper(v3.displayName)
    local title = v4.title
    local v8 = src.createRef()
    local v9 = src.createRef()
    local v10 = src.createRef()

    useEffect(function() -- line: 37
        -- upvalues: p1 (copy), v10 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), UIUtil (copy), Maid (copy), sounds (copy)
        local v11 = Maid.new()
        local v12 = v10:getValue()

        if v12 then
            if DeviceUtil.isGamepadControls() then
                UIUtil:selectGui(v12)
            end

            local v13 = UIUtil:setContainerTransparency(v12, 1, {
                onCleanUpTweenInfo = TweenInfo.new(0.3)
            })
            local v14 = task.delay(p1.CardNumber * 0.33, function() -- line: 48
                -- upvalues: v13 (copy), p1 (copy), AudioCategory (copy), AudioManager (copy), sounds (copy)
                AudioManager:playAudio(sounds.kits.mage.whim_cast_base_2, {
                    playbackSpeedMultiplier = 1 + p1.CardNumber * 0.3,
                    category = AudioCategory.UI
                })
                v13:DoCleaning()
            end)

            v11:GiveTask(function() -- line: 55
                -- upvalues: v14 (copy)
                if v14 then
                    task.cancel(v14)
                end
            end)
        end

        return function() -- line: 61
            -- upvalues: v11 (copy)
            v11:Destroy()
        end
    end, {})
    useEffect(function() -- line: 65
        -- upvalues: p1 (copy), v5 (copy), v8 (copy), v9 (copy), TweenService (copy)
        local v15 = v8:getValue()
        local v16 = v9:getValue()

        if not v15 or not v16 or p1.Active or p1.SelectedAugment then
            return nil
        end

        if v5 then
            TweenService:Create(v16, TweenInfo.new(0.3), {
                Transparency = 0
            }):Play()
            TweenService:Create(v15, TweenInfo.new(0.3), {
                Offset = Vector2.new(0, 0)
            }):Play()
        else
            TweenService:Create(v16, TweenInfo.new(0.3), {
                Transparency = 1
            }):Play()
            TweenService:Create(v15, TweenInfo.new(0.3), {
                Offset = Vector2.new(-0.1, 0)
            }):Play()
        end
    end, { v5 })

    local t1 = {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = p1.Position,
        Size = UDim2.fromScale(1, 0.30158730158730157),
        BackgroundColor3 = Theme.Gray,
        BackgroundTransparency = 1,
        Active = true,
        [src.Event.MouseButton1Click] = function() -- line: 98
            -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), ClientStore (copy)
            if p1.SelectedAugment or not p1.OnClickEnabled then
                return nil
            end

            if DeviceUtil.isHoarceKat() then
                ClientStore:dispatch({
                    type = "BedwarsSetPvPArenaAugmentSelection",
                    userId = Players.LocalPlayer.UserId,
                    augment = p1.Augment
                })
            else
                KnitClient.Controllers.PvpArenaAugmentSelectionController:selectAugment(p1.Augment)
            end
        end,
        [src.Ref] = v10
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.939655172413793
        }),
        src.createElement(PvPArenaAugmentIcon, {
            Augment = p1.Augment,
            FrameProps = {
                Size = UDim2.fromScale(0.2844638949671772, 1)
            }
        })
    }
    local v17 = #t2
    local t3 = {
        Size = UDim2.fromScale(0.8743169398907104, 0.8836206896551724),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        BackgroundColor3 = ColorUtil.WHITE,
        BorderSizePixel = 0,
        [src.Event.MouseEnter] = function() -- line: 135
            -- upvalues: v6 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
            v6(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 139
            -- upvalues: v6 (copy)
            v6(false)
        end
    }
    local t6 = {
        src.createElement("UIStroke", {
            Transparency = p1.Active and 0 or 1,
            Thickness = 2,
            Color = ColorUtil.WHITE,
            [src.Ref] = v9
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v4.hexagonOutlineGradient.Keypoints[2].Value),
                ColorSequenceKeypoint.new(0.25, ColorUtil.hexColor(0)),
                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(0))
            }),
            Transparency = NumberSequence.new(0.2, 0.4),
            Rotation = -20,
            Offset = if p1.Active then Vector2.new(0, 0) else Vector2.new(-0.1, 0),
            [src.Ref] = v8
        })
    }
    local _ = #t6
    local v19 = title ~= nil

    if v19 then
        local t7 = {
            TextXAlignment = "Right",
            TextYAlignment = "Center",
            Size = UDim2.fromScale(0.27, 0.18),
            Position = UDim2.fromScale(0.9744, 0.03902439024390244),
            AnchorPoint = Vector2.new(1, 0),
            Text = "<b>" .. (if title == nil then title else string.upper(title.displayName)) .. "</b>",
            RichText = true,
            TextSize = 28
        }

        t7.Font = "SourceSansItalic"

        if title ~= nil then
            title = title.color
        end

        if title == nil then
            title = ColorUtil.WHITE
        end

        t7.TextColor3 = title
        t7.BackgroundTransparency = 1
        v19 = src.createElement("TextLabel", t7)
    end

    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.78125, 1),
        Position = UDim2.fromScale(0.20625, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local t9 = {
        src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            RichText = true,
            TextScaled = true,
            Font = "SourceSansBold",
            BackgroundTransparency = 1,
            TextTransparency = 0.1,
            Size = UDim2.fromScale(0.7, 0.25),
            Position = UDim2.fromScale(0, 0.05),
            Text = "<b>" .. v7 .. "</b>",
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v20 = #t9

    if v19 then
        t9[v20 + 1] = v19
    end

    t9[#t9 + 1] = src.createElement("TextLabel", {
        TextSize = 28,
        TextWrapped = true,
        TextXAlignment = "Left",
        TextYAlignment = "Top",
        RichText = true,
        TextTransparency = 0.1,
        Font = "SourceSans",
        LineHeight = 0.85,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.5),
        Position = UDim2.fromScale(0.0448, 0.4),
        Text = getPvPArenaAugmentDescription(p1.Augment),
        TextColor3 = Color3.fromRGB(232, 232, 232)
    })
    t9.VerticalDivider = src.createElement("Frame", {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.008, 0.5),
        Position = UDim2.fromScale(0, 0.4),
        BackgroundColor3 = ColorUtil.BLACK
    })
    t6.InfoFrame = src.createElement(Empty, t8, t9)
    t2[v17 + 1] = src.createElement("Frame", t3, t6)

    return src.createFragment({
        CardFrame = src.createElement("ImageButton", t1, t2)
    })
end

return {
    PvPArenaAugmentCard = src2.new(src)(v2)
}
