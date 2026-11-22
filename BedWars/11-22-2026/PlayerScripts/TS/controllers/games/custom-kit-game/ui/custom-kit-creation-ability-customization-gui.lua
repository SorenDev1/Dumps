-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Button, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.Button, out.ColorUtil, out.DeviceUtil
local Empty, SliderComponent, TextInputComponent = out.Empty, out.SliderComponent, out.TextInputComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-constants").CustomKitConstants
local CustomKitTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-types").CustomKitTypes
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CustomKitCreation_AbilityPropertyDropdownGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-ability-property-dropdown-gui").CustomKitCreation_AbilityPropertyDropdownGUI
local CustomKitCreation_AbilityPropertyLevelGUI = RuntimeLib.import(script, script.Parent, "custom-kit-creation-ability-property-level-gui").CustomKitCreation_AbilityPropertyLevelGUI
local CustomKitCreation_PropertyLabel = RuntimeLib.import(script, script.Parent, "custom-kit-creation-property-label").CustomKitCreation_PropertyLabel

local function v2(p1, p2) -- line: 24
    -- upvalues: RuntimeLib (copy), Flamework (copy), AutoCanvasScrollingFrame (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), SliderComponent (copy), TextInputComponent (copy), KnitClient (copy), v1 (copy), src (copy), CustomKitConstants (copy), CustomKitTypes (copy), CustomKitUtil (copy), getItemMeta (copy), Theme (copy), CustomKitCreation_AbilityPropertyDropdownGUI (copy), CustomKitCreation_AbilityPropertyLevelGUI (copy), CustomKitCreation_PropertyLabel (copy)
    local useState, _ = p2.useState, p2.useEffect

    local function v3(p3) -- line: 27
        return Color3.fromRGB(p3.r, p3.g, p3.b)
    end

    local Ability = p1.Ability
    local v4, v5 = useState(v3(Ability.color))
    local v6 = Ability.targetType ~= CustomKitTypes.TargetType.SELF and Ability.targetType ~= CustomKitTypes.TargetType.PROJECTILE
    local v7 = Ability.targetType == CustomKitTypes.TargetType.PROJECTILE

    local function v8() -- line: 34
        -- upvalues: p1 (copy)
        p1.UpdateCurrentAbility(p1.Ability)
        p1.OnPointsChanged(p1.CustomKit)
        p1.OnChangesMade()
    end

    local function v9(p4, p5) -- line: 49
        -- upvalues: p1 (copy), v3 (copy), Ability (copy), v4 (copy), v5 (copy), ColorUtil (copy), Empty (copy), SliderComponent (copy), src (copy)
        local v10 = if p4 == "r" then Ability.color.r elseif p4 == "g" then Ability.color.g else Ability.color.b
        local v11 = if p4 == "r" then Color3.fromRGB(255, 70, 70) elseif p4 == "g" then Color3.fromRGB(70, 255, 70) else Color3.fromRGB(70, 70, 255)
        local v12 = if p4 == "r" then v4.R elseif p4 == "g" then v4.G else v4.B

        return src.createElement(Empty, {
            LayoutOrder = p5,
            Size = UDim2.new(1, 0, 0, 30)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(Empty, {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.8, 1)
            }, {
                src.createElement(SliderComponent, {
                    Min = 0,
                    Max = 255,
                    StepSize = 1,
                    Size = UDim2.fromScale(0.85, 0.5),
                    Position = UDim2.fromScale(0.97, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    InitialValue = v10,
                    ThemeColor = v11,
                    BarColor = Color3.fromRGB(125, 125, 125),
                    OnChange = function(p6) -- OnChange | line: 77
                        -- upvalues: p4 (copy), p1 (copy), v3 (copy), Ability (copy), v5 (copy)
                        if p4 == "r" then
                            Ability.color.r = p6
                        elseif p4 == "g" then
                            Ability.color.g = p6
                        elseif p4 == "b" then
                            Ability.color.b = p6
                        end

                        v5(v3(Ability.color))
                        p1.OnChangesMade()
                    end
                })
            }),
            src.createElement("TextLabel", {
                TextSize = 24,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.2, 1),
                TextColor3 = ColorUtil.WHITE,
                TextYAlignment = Enum.TextYAlignment.Center,
                Font = Enum.Font.Roboto,
                Text = tostring((math.floor(255 * v12)))
            })
        })
    end

    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {}
    local v17 = #t6
    local t7 = {
        WaitForAbsoluteSize = true,
        AdditionalSpace = 150,
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t13 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(CustomKitCreation_PropertyLabel, {
            Text = "NAME",
            LayoutOrder = 10
        }),
        src.createElement(Empty, {
            LayoutOrder = 11,
            Size = UDim2.new(1, 0, 0, 50)
        }, {
            CustomKitCreation_AbilityCustomization_NameInput = src.createElement(TextInputComponent, {
                MaxCharacters = 20,
                TextBox = {
                    PlaceholderText = "Ability Name",
                    ClearTextOnFocus = false,
                    Size = UDim2.new(1, 0, 0, 50),
                    Text = p1.Ability.name,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = DeviceUtil.isSmallScreen() and 24 or 28
                },
                OnFocusLost = function(p7) -- OnFocusLost | line: 145
                    -- upvalues: p1 (copy)
                    p1.Ability.name = p7
                    p1.OnPointsChanged(p1.CustomKit)
                    p1.OnChangesMade()
                end
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.02, 0),
                    PaddingBottom = UDim.new(0.02, 0),
                    PaddingLeft = UDim.new(0.02, 0),
                    PaddingRight = UDim.new(0.02, 0)
                })
            })
        }),
        src.createElement(CustomKitCreation_AbilityPropertyDropdownGUI, {
            Label = "Ability Type",
            LayoutOrder = 21,
            CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.TARGET_TYPE,
            CommonProps = {
                Ability = Ability,
                Kit = p1.CustomKit,
                RefreshFunction = v8
            },
            DefaultValue = Ability.targetType,
            OnItemChanged = function(p8) -- OnItemChanged | line: 166
                -- upvalues: p1 (copy), Ability (copy), Flamework (copy), v1 (copy), CustomKitConstants (copy), CustomKitTypes (copy), CustomKitUtil (copy)
                local v22 = v1.deepCopy(Ability)

                v22.targetType = p8

                local v23 = CustomKitUtil.getTotalAbilityCost(v22)

                if CustomKitUtil.getTotalKitStatCost(p1.CustomKit) + v23 > CustomKitConstants.MaxKitPoints then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "You don't have enough points to change this ability type."
                    })
                    p1.UpdateCurrentAbility(p1.Ability)
                    p1.OnPointsChanged(p1.CustomKit)
                    p1.OnChangesMade()

                    return nil
                end

                if p8 == CustomKitTypes.TargetType.SELF then
                    Ability.targetTeam = CustomKitTypes.TargetTeam.ALLY
                end

                Ability.targetType = p8
                p1.UpdateCurrentAbility(p1.Ability)
                p1.OnPointsChanged(p1.CustomKit)
                p1.OnChangesMade()
            end
        })
    }
    local v24 = #t13
    local v25 = Ability.targetType ~= CustomKitTypes.TargetType.SELF and src.createElement(CustomKitCreation_AbilityPropertyDropdownGUI, {
        Label = "Target Team",
        LayoutOrder = 31,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.TARGET_TEAM,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        },
        DefaultValue = Ability.targetTeam,
        OnItemChanged = function(p9) -- OnItemChanged | line: 195
            -- upvalues: p1 (copy), Ability (copy)
            if Ability.targetTeam ~= p9 then
                Ability.statusEffect = nil
            end

            Ability.targetTeam = p9
            p1.UpdateCurrentAbility(p1.Ability)
            p1.OnPointsChanged(p1.CustomKit)
            p1.OnChangesMade()
        end
    })

    if v25 then
        t13[v24 + 1] = v25
    end

    local v26 = #t13

    t13[v26 + 1] = src.createElement(CustomKitCreation_AbilityPropertyDropdownGUI, {
        Label = "Status Effect",
        LayoutOrder = 41,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        },
        DefaultValue = Ability.statusEffect,
        OnItemChanged = function(p10) -- OnItemChanged | line: 214
            -- upvalues: p1 (copy), Ability (copy), CustomKitConstants (copy), CustomKitTypes (copy), CustomKitUtil (copy)
            if Ability.statusEffect == CustomKitTypes.StatusEffectType.NONE and p10 ~= CustomKitTypes.StatusEffectType.NONE then
                local v28 = CustomKitUtil.getRemainingKitPoints(p1.CustomKit)

                if v28 <= 0 or v28 < CustomKitConstants.StatusEffectCost then
                    p1.UpdateCurrentAbility(p1.Ability)
                    p1.OnPointsChanged(p1.CustomKit)
                    p1.OnChangesMade()

                    return nil
                end

                CustomKitUtil.setAbilityPropertyLevel(Ability, CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION, 1)
            end

            Ability.statusEffect = p10
            p1.UpdateCurrentAbility(p1.Ability)
            p1.OnPointsChanged(p1.CustomKit)
            p1.OnChangesMade()
        end
    })

    local v29 = Ability.statusEffect ~= nil and Ability.statusEffect ~= CustomKitTypes.StatusEffectType.NONE and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 42,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.STATUS_EFFECT_DURATION,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v29 then
        t13[v26 + 2] = v29
    end

    local v30 = #t13
    local v31 = Ability.targetType == CustomKitTypes.TargetType.PROJECTILE and src.createElement(CustomKitCreation_PropertyLabel, {
        Text = "PROJECTILE",
        LayoutOrder = 50
    })

    if v31 then
        t13[v30 + 1] = v31
    end

    local v32 = #t13
    local v33 = Ability.targetType == CustomKitTypes.TargetType.PROJECTILE and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 51,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.PROJECTILE_SPEED,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v33 then
        t13[v32 + 1] = v33
    end

    local v34 = #t13
    local v35 = v7 and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 52,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v35 then
        t13[v34 + 1] = v35
    end

    local v36 = #t13

    v7 = v7 and src.createFragment({
        ["Projectile Button"] = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            LayoutOrder = 53,
            Size = UDim2.new(1, 0, 0, 50),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            ProjectileModel = src.createElement(Button, {
                Text = "<b>Projectile Model</b>",
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.5, 1),
                BackgroundColor3 = Theme.backgroundPrimary,
                OnClick = RuntimeLib.async(function() -- line: 289
                    -- upvalues: p1 (copy), Ability (copy), KnitClient (copy), CustomKitUtil (copy), getItemMeta (copy)
                    KnitClient.Controllers.AutoCompleteDropdownController:openAutoCompleteDropdownMenu(CustomKitUtil.SUPPORTED_PROJECTILE_MODEL, function(p11) -- line: 290
                        -- upvalues: getItemMeta (copy)
                        local v37 = getItemMeta(p11)

                        return {
                            actionDescription = "select",
                            displayName = v37.displayName,
                            aliases = { v37.displayName },
                            image = v37.image
                        }
                    end, function(p12) -- line: 298
                        -- upvalues: p1 (copy), Ability (copy)
                        if p12 == "" or not p12 then
                            return nil
                        end

                        Ability.projectileModel = p12
                        p1.UpdateCurrentAbility(p1.Ability)
                        p1.OnPointsChanged(p1.CustomKit)
                        p1.OnChangesMade()
                    end)
                end)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                TextSize = 16,
                Text = " " .. (p1.Ability.projectileModel or "Arrow"),
                Size = UDim2.fromScale(0.5, 1),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })

    if v7 then
        t13[v36 + 1] = v7
    end

    local v39 = #t13
    local v40 = Ability.targetType == CustomKitTypes.TargetType.AOE and src.createElement(CustomKitCreation_PropertyLabel, {
        Text = "AOE",
        LayoutOrder = 60
    })

    if v40 then
        t13[v39 + 1] = v40
    end

    local v41 = #t13
    local v42 = Ability.targetType == CustomKitTypes.TargetType.AOE and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 61,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.AOE_RADIUS,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v42 then
        t13[v41 + 1] = v42
    end

    local v43 = #t13
    local v44 = Ability.targetType == CustomKitTypes.TargetType.AURA and src.createElement(CustomKitCreation_PropertyLabel, {
        Text = "AURA",
        LayoutOrder = 70
    })

    if v44 then
        t13[v43 + 1] = v44
    end

    local v45 = #t13
    local v46 = Ability.targetType == CustomKitTypes.TargetType.AURA and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 71,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.AURA_RADIUS,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v46 then
        t13[v45 + 1] = v46
    end

    local v47 = #t13
    local v48 = Ability.targetType == CustomKitTypes.TargetType.AURA and src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 72,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.AURA_DURATION,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    if v48 then
        t13[v47 + 1] = v48
    end

    local v49 = #t13

    t13[v49 + 1] = src.createElement(CustomKitCreation_PropertyLabel, {
        Text = "COMMON PROPERTIES",
        LayoutOrder = 80
    })
    t13[v49 + 2] = src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 81,
        CustomAbilityProperty = CustomKitTypes.AbilityPropertyKey.COOLDOWN,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })
    t13[v49 + 3] = src.createElement(CustomKitCreation_AbilityPropertyLevelGUI, {
        LayoutOrder = 82,
        CustomAbilityProperty = if Ability.targetTeam == CustomKitTypes.TargetTeam.ALLY then CustomKitTypes.AbilityPropertyKey.HEAL_POTENCY else CustomKitTypes.AbilityPropertyKey.DAMAGE_POTENCY,
        CommonProps = {
            Ability = Ability,
            Kit = p1.CustomKit,
            RefreshFunction = v8
        }
    })

    local v51 = v6 and src.createElement(CustomKitCreation_PropertyLabel, {
        Text = "EFFECTS COLOR",
        LayoutOrder = 100
    })

    if v51 then
        t13[v49 + 4] = v51
    end

    local v52 = #t13
    local v53 = v6 and src.createElement(Empty, {
        LayoutOrder = 101,
        Size = UDim2.new(1, 0, 0, 120)
    }, {
        CustomKitCreation_AbilityCustomization_ColorFrame = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(0.2, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            BackgroundColor3 = v4
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        SlidersWrapper = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 1),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            v9("r", 0),
            v9("g", 1),
            v9("b", 2)
        })
    })

    if v53 then
        t13[v52 + 1] = v53
    end

    t6[v17 + 1] = src.createElement(AutoCanvasScrollingFrame, t7, t13)

    return src.createFragment({
        CustomKitCreation_AbilityCustomization = src.createElement(Empty, t5, t6)
    })
end

return {
    CustomKitCreation_AbilityCustomizationGUI = src2.new(src)(v2)
}
