-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, TooltipContainer = out.Padding, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank")
local ArmorTrimEffectRank, ArmorTrimEffectRankMeta = v1.ArmorTrimEffectRank, v1.ArmorTrimEffectRankMeta
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "kit-shop", "ui", "misc", "player-viewport").PlayerViewport
local ArmorTrimSwitchArmorTypeButton = RuntimeLib.import(script, script.Parent, "armor-trim-switch-armor-type-button").ArmorTrimSwitchArmorTypeButton
local t1 = {
    armorSet = "LEATHER",
    displayMode = "KIT",
    armorTrimColor = ColorUtil.WHITE
}

local function v2(p1, p2) -- line: 32
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), TooltipContainer (copy), Maid (copy), src (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimEffectRankMeta (copy), ArmorTrimUtil (copy), BedwarsArmorSet (copy), BedwarsImageId (copy), Theme (copy), PlayerViewport (copy), ArmorTrimSwitchArmorTypeButton (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local StartingSelection = p1.StartingSelection

    if StartingSelection ~= nil then
        StartingSelection = StartingSelection.displayMode
    end

    if StartingSelection == nil then
        StartingSelection = t1.displayMode
    end

    local v3 = useState(StartingSelection)
    local v4, v5 = useState(false)
    local StartingSelection2 = p1.StartingSelection

    if StartingSelection2 ~= nil then
        StartingSelection2 = StartingSelection2.armorSet
    end

    if StartingSelection2 == nil then
        StartingSelection2 = "LEATHER"
    end

    local v6, v7 = useState(StartingSelection2)
    local StartingSelection3 = p1.StartingSelection

    if StartingSelection3 ~= nil then
        StartingSelection3 = StartingSelection3.armorTrimColor
    end

    if StartingSelection3 == nil then
        StartingSelection3 = t1.armorTrimColor
    end

    local v8, v9 = useState(StartingSelection3)
    local v10, v11 = useState({})
    local ArmorTrimEffectRank2 = p1.ArmorTrimEffectRank

    if ArmorTrimEffectRank2 == nil then
        ArmorTrimEffectRank2 = ArmorTrimEffectRank.T1
    end

    local v12 = ArmorTrimEffectRankMeta[ArmorTrimEffectRank2]
    local v13 = DeviceUtil.isMobileControls()

    useEffect(function() -- line: 71
        -- upvalues: p1 (copy), v9 (copy), Maid (copy)
        if not p1.ColorSignal then
            return nil
        end

        local v14 = Maid.new()

        v14:GiveTask(p1.ColorSignal:Connect(function(p3) -- line: 76
            -- upvalues: v9 (copy)
            return v9(p3)
        end))

        return function() -- line: 79
            -- upvalues: v14 (copy)
            return v14:Destroy()
        end
    end, { p1.ColorSignal })
    useEffect(function() -- line: 83
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), v11 (copy), Maid (copy), ReplicatedStorage (copy), ArmorTrimEffectRank (copy), ArmorTrimUtil (copy), BedwarsArmorSet (copy)
        local t2 = {}
        local v15 = BedwarsArmorSet[v6]

        local function v16(p4) -- line: 86
            -- upvalues: ReplicatedStorage (copy)
            return ReplicatedStorage.Assets.Armor:WaitForChild(p4, 3)
        end

        local t3 = {}
        local n1 = 0

        for v17, v18 in v15 do
            local _ = v17 - 1
            local v19 = ReplicatedStorage.Assets.Armor:WaitForChild(v18, 3)

            if v19 ~= nil then
                n1 += 1
                t3[n1] = v19
            end
        end

        local function v20(p5) -- line: 101
            -- upvalues: t2 (copy)
            local Children = p5:GetChildren()

            local function v21(p6) -- line: 103
                return p6:IsA("Accessory")
            end

            local t4 = {}
            local n2 = 0

            for v22, v23 in Children do
                local _ = v22 - 1

                if v23:IsA("Accessory") == true then
                    n2 += 1
                    t4[n2] = v23
                end
            end

            for v24, v25 in t4 do
                local _ = v24 - 1

                table.insert(t2, v25)
            end
        end

        for v26, v27 in t3 do
            v20(v27, v26 - 1, t3)
        end

        local v28 = Maid.new()

        if p1.ArmorTrimType then
            local ArmorTrimType, ArmorTrimEffectRank2 = p1.ArmorTrimType, p1.ArmorTrimEffectRank

            if ArmorTrimEffectRank2 == nil then
                ArmorTrimEffectRank2 = ArmorTrimEffectRank.T1
            end

            for v29, v30 in (ArmorTrimUtil.createArmorTrims(ArmorTrimType, v8, ArmorTrimEffectRank2)) do
                local _ = v29 - 1

                v30:SetAttribute("ArmorTrimTintableAccessory", true)
                table.insert(t2, v30)
                v28:GiveTask(v30)
            end
        end

        v11(t2)

        return function() -- line: 147
            -- upvalues: v28 (copy)
            v28:Destroy()
        end
    end, {
        v6,
        p1.ArmorTrimType,
        p1.ArmorTrimEffectRank
    })

    local t5 = {}

    for v31, v32 in p1 do
        t5[v31] = v32
    end

    t5.SelectedKit = nil
    t5.ArmorTrimType = nil
    t5.ArmorTrimEffectRank = nil
    t5.ButtonMode = nil
    t5.StartingSelection = nil
    t5.OnSelectionChanged = nil
    t5.ViewportProps = nil
    t5.Rotate = nil
    t5.ColorSignal = nil
    t5.renderArmorTrimColorControl = nil
    t5[src.Children] = nil

    local t6 = {
        Size = t5.Size or UDim2.fromScale(1, 1),
        BackgroundColor3 = t5.BackgroundColor3 or Theme.backgroundPrimary
    }
    local BorderSizePixel = t5.BorderSizePixel

    t6.BorderSizePixel = if BorderSizePixel == nil then 0 else BorderSizePixel

    for v33, v34 in t5 do
        t6[v33] = v34
    end

    local t7 = {}
    local v35 = #t7
    local v36 = p1[src.Children]

    if v36 then
        for v37, v38 in v36 do
            if type(v37) == "number" then
                t7[v35 + v37] = v38
            else
                t7[v37] = v38
            end
        end
    end

    local v39 = #t7
    local t8 = {
        ClipsDescendants = true,
        Size = UDim2.fromScale(0.75, 0.75),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local ViewportProps = p1.ViewportProps

    if ViewportProps then
        for v40, v41 in ViewportProps do
            t8[v40] = v41
        end
    end

    t8.PreviewAccessories = v10
    t8.PreviewAccessoryTint = v8

    local Rotate = p1.Rotate

    t8.Rotate = Rotate == nil or Rotate
    t8.Mode = v3
    t8.Kit = p1.SelectedKit
    t8.Animation = GameAnimationUtil:getAssetId(AnimationType.ROBLOX_DEFAULT_IDLE)
    t8.AnimationSpeed = 1
    t7[v39 + 1] = src.createElement(PlayerViewport, t8, {
        src.createElement(Padding, {
            Padding = UDim.new(0, 5)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        })
    })

    local t9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 2,
        Size = UDim2.fromScale(0.75, 0.75),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t10 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        })
    }
    local v42 = #t10
    local v43 = (p1.ButtonMode == "ALWAYS_VISIBLE" or p1.ButtonMode == nil or v4) and p1.ButtonMode ~= "NONE"

    if v43 then
        local t11 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t12 = {}
        local v44 = #t12
        local t13 = {
            Position = UDim2.new(0, 6, 0, 6),
            Size = UDim2.fromScale(0.23, 0.23)
        }
        local t14 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }
        local v45 = #t14
        local v46 = p1.ArmorTrimType ~= nil and p1.ArmorTrimEffectRank ~= nil

        if v46 then
            local effects = ArmorTrimMeta[p1.ArmorTrimType].effects

            if effects ~= nil then
                effects = effects.tierOverrides
            end

            if effects == nil then
                effects = { -1 }
            end

            local ArmorTrimEffectRank = p1.ArmorTrimEffectRank

            v46 = table.find(effects, ArmorTrimEffectRank) ~= nil and src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("ImageLabel", {
                    ZIndex = 2,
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
        end

        local t15 = {
            BackgroundTransparency = 0.75,
            TextScaled = true,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Text = v12.text,
            BackgroundColor3 = ColorUtil.darken(v12.color, 0.65),
            TextColor3 = ColorUtil.brighten(v12.color, 0.65),
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Bottom
        }
        local t16 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.22, 0)
            })
        }
        local v47 = #t16

        if v46 then
            t16[v47 + 1] = v46
        end

        t14[v45 + 1] = src.createElement("TextLabel", t15, t16)
        t12[v44 + 1] = src.createElement(Empty, t13, t14)
        t12.SwitchArmorSetButton = src.createElement(ArmorTrimSwitchArmorTypeButton, {
            BackgroundTransparency = 1,
            Selectable = true,
            Position = UDim2.new(0, 6, 1, -16),
            AnchorPoint = Vector2.new(0, 1),
            Size = UDim2.fromScale(0.23, 0.23),
            CurrentArmorSet = v6,
            OnSwitchArmorSet = function(p7) -- OnSwitchArmorSet | line: 323
                -- upvalues: p1 (copy), v3 (copy), v7 (copy), v8 (copy)
                v7(p7)

                if p1.OnSelectionChanged then
                    p1.OnSelectionChanged({
                        armorSet = p7,
                        armorTrimColor = v8,
                        displayMode = v3
                    })
                end
            end
        })

        local v48 = p1.ArmorTrimType ~= nil and p1.ArmorTrimEffectRank ~= nil and p1.renderArmorTrimColorControl ~= nil

        if v48 then
            local t18 = {}
            local v49 = #t18
            local renderArmorTrimColorControl = p1.renderArmorTrimColorControl
            local t19 = {
                selectedKit = p1.SelectedKit,
                armorTrimType = p1.ArmorTrimType,
                armorTrimEffectRank = p1.ArmorTrimEffectRank,
                armorTrimColor = v8,
                onColorSelected = function(p8) -- onColorSelected | line: 343
                    -- upvalues: p1 (copy), v3 (copy), v6 (copy), v9 (copy), DeviceUtil (copy)
                    if DeviceUtil.isHoarceKat() then
                        return nil
                    end

                    v9(p8)

                    if p1.OnSelectionChanged then
                        p1.OnSelectionChanged({
                            armorSet = v6,
                            armorTrimColor = p8,
                            displayMode = v3
                        })
                    end
                end
            }

            for v50, v51 in renderArmorTrimColorControl(t19) do
                t18[v49 + v50] = v51
            end

            v48 = src.createFragment(t18)
        end

        if v48 then
            t12[v44 + 2] = v48
        end

        v43 = src.createElement(Empty, t11, t12)
    end

    local t20 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        [src.Event.MouseEnter] = function() -- line: 371
            -- upvalues: v5 (copy), v13 (copy)
            if v13 then
                return nil
            end

            v5(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 377
            -- upvalues: v5 (copy), v13 (copy)
            if v13 then
                return nil
            end

            v5(false)
        end,
        [src.Event.MouseButton1Click] = function() -- line: 383
            -- upvalues: v4 (copy), v5 (copy), v13 (copy)
            if not v13 then
                return nil
            end

            v5(not v4)
        end
    }
    local t21 = {}
    local v52 = #t21

    if v43 then
        t21[v52 + 1] = v43
    end

    t10[v42 + 1] = src.createElement("ImageButton", t20, t21)
    t7.ArmorTrimViewportOverlay = src.createElement("Frame", t9, t10)

    return src.createFragment({
        ArmorTrimPlayerViewport = src.createElement("Frame", t6, t7)
    })
end

return {
    DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = t1,
    ArmorTrimPlayerViewportBase = src2.new(src)(v2)
}
