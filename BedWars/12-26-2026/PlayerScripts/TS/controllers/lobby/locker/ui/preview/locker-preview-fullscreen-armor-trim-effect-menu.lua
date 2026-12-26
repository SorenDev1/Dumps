-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, AudioManager = out.AutoSizedText, out.ColorUtil, out.Empty, out.AudioManager
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorTrimSwitchArmorTypeButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "armor-trim", "ui", "armor-trim-switch-armor-type-button").ArmorTrimSwitchArmorTypeButton
local ArmorTrimEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-meta").ArmorTrimEffectMeta
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRankMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 18
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), TooltipContainer (copy), src (copy), ArmorTrimSwitchArmorTypeButton (copy), ArmorTrimEffectMeta (copy), ArmorTrimMeta (copy), ArmorTrimEffectRankMeta (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy)
    local v2 = ArmorTrimEffectRankMeta[p1.previewEffectRank]
    local effects = ArmorTrimMeta[p1.armorTrimType].effects

    if effects ~= nil then
        effects = effects.tierOverrides
    end

    local v3 = effects ~= nil

    if v3 then
        local previewEffectRank = p1.previewEffectRank

        v3 = table.find(effects, previewEffectRank) ~= nil
    end

    local t1 = {}
    local _ = #t1
    local t2 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        ZIndex = 5,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.new(0, 236, 0.42, 0),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
    }
    local _ = #t3
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12),
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        ArmorTrimEffectMenuTitle = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Armor Trim Effect",
            TextSize = 17,
            LayoutOrder = 0,
            ZIndex = 6,
            Size = UDim2.new(1, 0, 0, 22),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local _ = #t5
    local selectableTypes = p1.selectableTypes

    local function v4(p2, p3) -- line: 82
        -- upvalues: p1 (copy), ColorUtil (copy), AudioManager (copy), src (copy), ArmorTrimEffectMeta (copy), BedwarsImageId (copy), GameSound (copy)
        local v5 = p2 == p1.selectedEffectType
        local isLockedEffectType = p1.isLockedEffectType

        if isLockedEffectType ~= nil then
            isLockedEffectType = isLockedEffectType(p2)
        end

        if isLockedEffectType == nil then
            isLockedEffectType = false
        end

        local v6 = p2 == p1.equippedEffectType
        local t6 = {
            Size = UDim2.new(1, -2, 0, 42),
            AutoButtonColor = false,
            Active = true,
            BackgroundColor3 = if v5 then Color3.fromRGB(45, 61, 85) else Color3.fromRGB(20, 20, 20),
            BackgroundTransparency = v5 and 0.25 or 0.4,
            BorderSizePixel = 1,
            BorderColor3 = if isLockedEffectType then Color3.fromRGB(145, 145, 145) else ColorUtil.WHITE,
            Text = ArmorTrimEffectMeta[p2].name,
            TextColor3 = if isLockedEffectType then Color3.fromRGB(194, 194, 194) else ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = Enum.Font.GothamMedium,
            TextSize = 15,
            LayoutOrder = p3,
            [src.Event.MouseButton1Click] = function() -- line: 108
                -- upvalues: p2 (copy), p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                p1.onSelectEffectType(p2)
            end,
            ZIndex = 6
        }
        local t7 = {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        }
        local v7 = #t7
        local v8 = v6 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(125, 255, 178),
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        })

        if v8 then
            t7[v7 + 1] = v8
        end

        local v9 = #t7
        local v10 = isLockedEffectType and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 7,
            Size = UDim2.fromOffset(18, 18),
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Image = BedwarsImageId.LOCK_SOLID,
            ImageColor3 = Color3.fromRGB(255, 214, 124)
        })

        if v10 then
            t7[v9 + 1] = v10
        end

        return src.createFragment({
            ["ArmorTrimEffectRow_" .. p2] = src.createElement("TextButton", t6, t7)
        })
    end

    local v12 = table.create(#selectableTypes)

    for v13, v14 in selectableTypes do
        v12[v13] = v4(v14, v13 - 1, selectableTypes)
    end

    local t8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 5,
        LayoutOrder = 1,
        ZIndex = 6,
        Size = UDim2.new(1, 0, 1, -82),
        ScrollBarImageColor3 = ColorUtil.WHITE,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 1),
            PaddingRight = UDim.new(0, 3)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v15 = #t9

    for v16, v17 in v12 do
        t9[v15 + v16] = v17
    end

    t5.ArmorTrimEffectMenuScroll = src.createElement("ScrollingFrame", t8, t9)
    t5.ArmorTrimEffectMenuEquipButton = src.createElement("TextButton", {
        Size = UDim2.new(1, 0, 0, 42),
        AutoButtonColor = false,
        BackgroundColor3 = if p1.isSelectedEffectEquipped then Color3.fromRGB(45, 61, 85) elseif p1.canEquipSelectedEffect then Color3.fromRGB(43, 156, 78) else Color3.fromRGB(59, 59, 59),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 1,
        BorderColor3 = ColorUtil.WHITE,
        Text = if p1.isSelectedEffectEquipped then "Equipped" elseif p1.canEquipSelectedEffect then "Equip" else "Locked",
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 16,
        LayoutOrder = 2,
        [src.Event.MouseButton1Click] = function() -- line: 198
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            if not p1.canEquipSelectedEffect then
                AudioManager:playAudio(GameSound.UI_ERROR)

                return nil
            end

            if p1.isSelectedEffectEquipped then
                AudioManager:playAudio(GameSound.UI_CLICK)

                return nil
            end

            AudioManager:playAudio(GameSound.UI_CLICK)

            local onEquipSelectedEffect = p1.onEquipSelectedEffect

            if onEquipSelectedEffect ~= nil then
                onEquipSelectedEffect()
            end
        end,
        ZIndex = 6
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
    })
    t3.ArmorTrimEffectMenuInner = src.createElement("Frame", t4, t5)
    t1.ArmorTrimEffectMenu = src.createFragment({
        ArmorTrimEffectMenu = src.createElement("Frame", t2, t3)
    })

    local t11 = {
        BackgroundTransparency = 0.5,
        ZIndex = 4,
        Position = UDim2.new(0.5, 0, 1, -88),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(128, 64),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t12 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.22, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t12
    local t13 = {
        Size = UDim2.fromOffset(52, 52),
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        Selectable = true,
        Active = true,
        [src.Event.MouseButton1Click] = function() -- line: 251
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            local onCyclePreviewEffectRank = p1.onCyclePreviewEffectRank

            if onCyclePreviewEffectRank ~= nil then
                onCyclePreviewEffectRank()
            end
        end,
        ZIndex = 5
    }
    local t14 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v18 = #t14
    local t15 = {
        BackgroundTransparency = 0.75,
        TextScaled = true,
        Active = false,
        Selectable = false,
        ZIndex = 6,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Text = v2.text,
        BackgroundColor3 = ColorUtil.darken(v2.color, 0.65),
        TextColor3 = ColorUtil.brighten(v2.color, 0.65),
        Font = Enum.Font.SourceSansBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Bottom
    }
    local t16 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.22, 0)
        })
    }
    local v19 = #t16
    local v20 = v3 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("ImageLabel", {
            ZIndex = 7,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.28, 0.28),
            Position = UDim2.fromScale(0.96, 0.88),
            AnchorPoint = Vector2.new(1, 1),
            Image = BedwarsImageId.STAR_SOLID
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Special Effect",
                TextSize = 26,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    if v20 then
        t16[v19 + 1] = v20
    end

    t14[v18 + 1] = src.createElement("TextLabel", t15, t16)
    t14[v18 + 2] = src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            Text = "Preview tier",
            TextSize = 16,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })
    t12.ArmorTrimPreviewTierCycleButton = src.createElement("TextButton", t13, t14)
    t12.SwitchArmorSetButton = src.createElement(ArmorTrimSwitchArmorTypeButton, {
        BackgroundTransparency = 1,
        Selectable = true,
        ZIndex = 5,
        Size = UDim2.fromOffset(52, 52),
        CurrentArmorSet = p1.currentArmorSet,
        OnSwitchArmorSet = function(p4) -- OnSwitchArmorSet | line: 328
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            local onSwitchArmorSet = p1.onSwitchArmorSet

            if onSwitchArmorSet ~= nil then
                onSwitchArmorSet(p4)
            end
        end
    })
    t1.ArmorTrimPreviewTierCycleButtonContainer = src.createFragment({
        ArmorTrimPreviewTierCycleButtonContainer = src.createElement("Frame", t11, t12)
    })

    return src.createFragment(t1)
end

return {
    LockerPreviewFullscreenArmorTrimEffectMenu = src2.new(src)(v1)
}
