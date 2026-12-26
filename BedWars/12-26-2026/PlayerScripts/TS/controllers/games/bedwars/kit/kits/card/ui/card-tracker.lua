-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, UILayers = out.ColorUtil, out.DeviceUtil, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util")
local CardConstants, CardUpgrades, CardUtil = v1.CardConstants, v1.CardUpgrades, v1.CardUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CardSelectionApp = RuntimeLib.import(script, script.Parent, "card-selection").CardSelectionApp
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local CardSigil = RuntimeLib.import(script, script.Parent, "card-sigil").CardSigil
local useCardUiTheme = RuntimeLib.import(script, script.Parent, "use-card-ui-theme").useCardUiTheme
local card_base, card_flipped_base, card_icon = images.kits.card.card_base, images.kits.card.card_flipped_base, images.kits.card.card_icon
local ability_tracker_panel = images.ui.common.ability_tracker_panel
local glow_panel = images.ui.common.backgrounds.glow_panel
local bright_panel, bright_glow_panel = images.kits.card.bright_panel, images.kits.card.bright_glow_panel
local fcfbf8 = Color3.fromHex("fcfbf8")
local openCardMenu

local function v2(p1, p2) -- line: 34
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), TweenService (copy), CardConstants (copy), CardUpgrades (copy), CardUtil (copy), BedwarsImageId (copy), default (copy), CardSigil (copy), useCardUiTheme (copy), card_base (copy), card_flipped_base (copy), card_icon (copy), ability_tracker_panel (copy), glow_panel (copy), bright_panel (copy), bright_glow_panel (copy), fcfbf8 (copy), openCardMenu (ref)
    local v3, useEffect = p2.useState, p2.useEffect
    local v4 = useCardUiTheme(p2, p1.kitSkin)
    local v5 = src.createRef()
    local v6 = src.createRef()
    local v7 = (Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("KitSecondary") or {})[1]

    if v7 ~= nil then
        v7 = v7.Name
    end

    if v7 == nil then
        v7 = ""
    end

    local v8 = false
    local n1 = 0
    local t1 = {}
    local v9 = t1
    local n2 = 0
    local n3 = 0
    local v10, v11 = v3(false)
    local v12, v13 = v3(0)
    local v14, v15 = v3(t1)
    local v16, v17 = v3(0)
    local v18, v19 = v3(0)

    v3 = p1.cardProgress

    if v3 == nil then
        v3 = v12
    end

    local v20 = CardUtil.getProgressPercent(v3)

    v3 = p1.cardProgress

    if v3 ~= nil then
        v12 = v3
    end

    local v21 = CardUtil.getTierFromProgress(v12)
    local v22 = p1.cardUpgrades or v14

    v14 = #v22 >= CardConstants.MAX_TIER
    v3 = p1.cardRerolls

    if v3 ~= nil then
        v16 = v3
    end

    v3 = math

    local v23 = p1.cardRerollKillProgress

    if v23 ~= nil then
        v18 = v23
    end

    local v24 = CardConstants.REROLL_ELIMINATIONS_REQUIRED
    local v25 = v3.clamp(v18, 0, v24)

    useEffect(function() -- line: 88
        -- upvalues: v5 (copy), v6 (copy), v8 (ref), n1 (ref), v9 (ref), n2 (ref), n3 (ref), v11 (copy), v13 (copy), v15 (copy), v17 (copy), v19 (copy), DeviceUtil (copy), TweenService (copy), default (copy)
        local v26 = v5:getValue()

        if not v26 then
            return nil
        end

        local v27 = v6:getValue()

        if not v27 then
            return nil
        end

        local connection, connection2, connection3

        if not DeviceUtil.isHoarceKat() then
            connection = default.Client:WaitFor("CardUpgradeUpdate"):expect():Connect(function(p3) -- line: 102
                -- upvalues: v8 (ref), n2 (ref), n3 (ref), v11 (copy), v17 (copy), v19 (copy)
                v8 = p3.upgradeAvailable
                n2 = p3.rerolls
                n3 = p3.rerollKillProgress
                v11(v8)
                v17(n2)
                v19(n3)
            end)
            connection2 = default.Client:WaitFor("CardProgressUpdate"):expect():Connect(function(p4) -- line: 110
                -- upvalues: n1 (ref), v13 (copy)
                n1 = p4.progress
                v13(n1)
            end)
            connection3 = default.Client:WaitFor("CardUpgradeUpdate"):expect():Connect(function(p5) -- line: 114
                -- upvalues: v9 (ref), v15 (copy)
                v9 = p5.upgrades
                v15(v9)
            end)
        end

        local t2 = {}
        local Descendants = v26:GetDescendants()

        local function v28(p6) -- line: 122
            return p6.Name == "CardIcon"
        end

        local t3 = {}
        local n4 = 0

        for v29, v30 in Descendants do
            local _ = v29 - 1

            if v30.Name == "CardIcon" == true then
                n4 += 1
                t3[n4] = v30
            end
        end

        local function v31(p7) -- line: 136
            -- upvalues: t2 (copy), TweenService (copy)
            local v33 = TweenService:Create(p7, TweenInfo.new(10, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 360
            })

            table.insert(t2, v33)
            v33:Play()
        end

        for v34, v35 in t3 do
            v31(v35, v34 - 1, t3)
        end

        local v37 = TweenService:Create(v27, TweenInfo.new(8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Rotation = 360
        })

        table.insert(t2, v37)
        v37:Play()

        return function() -- line: 154
            -- upvalues: connection (ref), connection2 (ref), connection3 (ref), t2 (copy), DeviceUtil (copy)
            if not DeviceUtil.isHoarceKat() then
                connection2:Disconnect()
                connection:Disconnect()
                connection3:Disconnect()
            end

            local function v38(p8) -- line: 160
                return p8:Destroy()
            end

            for v39, v40 in t2 do
                local _ = v39 - 1

                v40:Destroy()
            end
        end
    end, {})
    v23 = {
        ResetOnSpawn = false
    }

    local t4 = {}

    v3 = #t4

    local t5 = {
        Transparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.2, 0.34),
        Position = UDim2.fromScale(0.025, DeviceUtil.isMobileControls() and 0.25 or 0.3)
    }
    local t6 = {}
    local v41 = #t6

    v24 = {
        Size = UDim2.fromScale(0.4444444444444444, 0.13),
        Position = UDim2.fromScale(0, -0.15)
    }

    local v42 = if v4 == nil then v4 else v4.backgroundColor

    if v42 == nil then
        v42 = Color3.fromRGB(33, 33, 33)
    end

    v24.BackgroundColor3 = v42
    v24.BackgroundTransparency = 0.2
    v24.BorderSizePixel = 0

    local v43 = {
        src.createElement("UISizeConstraint", {
            MinSize = Vector2.new(110, 32)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
    }

    v42 = #v43

    local v44 = {
        Thickness = 1
    }
    local v45 = if v4 == nil then v4 else v4.accentColor

    if v45 == nil then
        v45 = Color3.fromRGB(255, 217, 115)
    end

    v44.Color = v45
    v44.Transparency = 0.5
    v43[v42 + 1] = src.createElement("UIStroke", v44)

    local v46 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.16, 0.68),
        Position = UDim2.fromScale(0.03, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }

    if v14 then
        v46.Image = BedwarsImageId.CHECK_SOLID
    else
        v46.Image = BedwarsImageId.ROTATE_RIGHT_SOLID
    end

    v45 = if v4 ~= nil then v4.baseColor else v4

    if v45 == nil then
        v45 = Color3.fromRGB(255, 217, 115)
    end

    v46.ImageColor3 = v45
    v46.ScaleType = Enum.ScaleType.Fit
    v43[v42 + 2] = src.createElement("ImageLabel", v46, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    v46 = {
        BackgroundTransparency = 1,
        RichText = true
    }
    v46.Size = UDim2.fromScale(v14 and 0.72 or 0.2, 1)
    v46.Position = UDim2.fromScale(v14 and 0.24 or 0.2, 0)

    if v14 then
        v46.Text = "<b>MAX TIER</b>"
    else
        v46.Text = "<b>x" .. tostring(v16) .. "</b>"
    end

    v46.Font = Enum.Font.Roboto
    v45 = if v4 ~= nil then v4.baseColor else v4

    if v45 == nil then
        v45 = ColorUtil.WHITE
    end

    v46.TextColor3 = v45
    v46.TextScaled = true
    v46.TextXAlignment = Enum.TextXAlignment.Left
    v43[v42 + 3] = src.createElement("TextLabel", v46, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 22
        })
    })
    v46 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 0.24),
        Position = UDim2.fromScale(0.45, 0.2),
        Visible = not v14
    }

    local v47 = {}

    v44 = #v47

    local t7 = {}

    v16 = 0

    local v48 = false
    local v49, v50, v51

    while true do
        if v48 then
            v16 += 1
        else
            v48 = true
        end

        if not (v16 < CardConstants.REROLL_ELIMINATIONS_REQUIRED) then
            break
        end

        v49 = {
            Size = UDim2.fromScale(1 / CardConstants.REROLL_ELIMINATIONS_REQUIRED - 0.05, 1)
        }
        v50 = v4

        if v16 < v25 then
            if v4 ~= nil then
                v50 = v4.accentColor
            end

            if v50 == nil then
                v50 = Color3.fromRGB(255, 170, 45)
            end
        else
            if v4 ~= nil then
                v50 = v4.primaryColor
            end

            if v50 == nil then
                v50 = Color3.fromRGB(85, 85, 85)
            end
        end

        v49.BackgroundColor3 = v50
        v49.BorderSizePixel = 0
        v51 = src.createFragment({
            ["RerollProgressPip" .. tostring(v16)] = src.createElement("Frame", v49, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 2)
                })
            })
        })
        table.insert(t7, v51)
    end

    for v52, v53 in t7 do
        v47[v44 + v52] = v53
    end

    v47[#v47 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        Padding = UDim.new(0.05)
    })
    v43.RerollProgressPips = src.createElement("Frame", v46, v47)
    v46 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 0.42),
        Position = UDim2.fromScale(0.45, 0.48)
    }
    v46.Text = tostring(v25) .. "/" .. tostring(CardConstants.REROLL_ELIMINATIONS_REQUIRED)
    v46.Font = Enum.Font.Roboto
    v47 = if v4 ~= nil then v4.baseColor:Lerp(v4.primaryColor, 0.25) else v4

    if v47 == nil then
        v47 = Color3.fromRGB(210, 210, 210)
    end

    v46.TextColor3 = v47
    v46.TextScaled = true
    v46.TextXAlignment = Enum.TextXAlignment.Left
    v46.Visible = not v14
    v43[v42 + 4] = src.createElement("TextLabel", v46, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 14
        })
    })
    t6.RerollTracker = src.createElement("Frame", v24, v43)
    t6.ContainerGlow = src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        ImageTransparency = 0.7,
        BackgroundTransparency = 1,
        Visible = v4 == nil,
        Image = glow_panel,
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(-0.025, -0.04)
    }, {
        src.createElement("UIScale", {
            Scale = 1.05
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.3541666666666667
        })
    })
    v46 = {
        BorderSizePixel = 0,
        ImageTransparency = 0.7
    }

    if v4 then
        v46.Image = ""
    else
        v46.Image = ability_tracker_panel
    end

    v46.Size = UDim2.fromScale(0.4444444444444444, 1)

    if v4 ~= nil then
        v46.BackgroundColor3 = v4.backgroundColor
    else
        v46.BackgroundColor3 = v4
    end

    v46.BackgroundTransparency = v4 and 0.15 or 1
    v47 = {}
    v44 = #v47
    v43 = {
        [src.Ref] = v5,
        Size = UDim2.fromScale(0.5, 0.9),
        Position = UDim2.fromScale(0.37, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }

    local v55 = {}

    v24 = #v55

    local v56 = {}

    v14 = 1
    v48 = false

    local v57

    while true do
        if v48 then
            v14 += 1
        else
            v48 = true
        end

        if not (v14 <= CardConstants.MAX_TIER) then
            break
        end

        v49 = v22[v14 - 1 + 1]
        v57 = if v49 ~= nil then CardUpgrades[v49] else nil
        v49 = {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.75, 0.19)
        }
        v50 = if v4 ~= nil then v4.backgroundColor else v4

        if v50 == nil then
            v50 = Color3.fromRGB(33, 33, 33)
        end

        v49.BackgroundColor3 = v50

        local t8 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        }

        v50 = #t8
        v50 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }

        local t9 = {}
        local v58 = #t9
        local t10 = {
            BorderSizePixel = 0,
            ImageColor3 = if v57 then fcfbf8 else ColorUtil.WHITE,
            Image = if v4 then "" elseif v57 then card_flipped_base else card_base,
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9),
            BackgroundColor3 = if not v57 and v4 ~= nil then v4.secondaryColor elseif v4 == nil then v4 else v4.baseColor
        }

        t10.BackgroundTransparency = v4 and 0 or 1
        t10.Visible = v14 <= v21

        local t11 = {}
        local v59 = #t11
        local t12 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            ZIndex = 10,
            Image = if v4 then "" else card_icon,
            ImageTransparency = v57 and 1 or 0,
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9)
        }
        local t13 = {}
        local v60 = #t13
        local v61 = v4 and not v57 and src.createElement(CardSigil, {
            Color = v4.baseColor,
            GemColor = v4.accentColor
        })

        if v61 then
            t13[v60 + 1] = v61
        end

        t11.CardIcon = src.createElement("ImageLabel", t12, t13)
        v61 = v57 ~= nil

        if v61 then
            local image = v57.image

            if image == nil then
                image = ""
            end

            local t14 = {
                Image = image,
                ImageColor3 = v57.color or ColorUtil.WHITE,
                ScaleType = Enum.ScaleType.Fit,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.9, 0.9),
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ZIndex = 11
            }

            v61 = src.createFragment({
                CardImage = src.createElement("ImageLabel", t14)
            })
        end

        if v61 then
            t11[v59 + 1] = v61
        end

        v59 = #t11
        v61 = v4 and src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 0.3,
            Color = v4.accentColor
        })

        if v61 then
            t11[v59 + 1] = v61
        end

        v59 = #t11
        v61 = v4 and src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })

        if v61 then
            t11[v59 + 1] = v61
        end

        t9.CardBackground = src.createElement("ImageLabel", t10, t11)
        t9[v58 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
        t8["ActiveCardSlot" .. tostring(CardConstants.MAX_TIER - v14)] = src.createElement("Frame", v50, t9)
        v61 = src.createFragment({
            ["InactiveCardSlot" .. tostring(CardConstants.MAX_TIER - v14)] = src.createElement("Frame", v49, t8)
        })
        table.insert(v56, v61)
    end

    for v64, v65 in v56 do
        v55[v24 + v64] = v65
    end

    v55[#v55 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0.01)
    })
    v47.CardContainer = src.createElement("Frame", v43, v55)
    v43 = {
        Size = UDim2.fromScale(0.175, 0.875),
        Position = UDim2.fromScale(0.8, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    v55 = if v4 ~= nil then v4.secondaryColor else v4

    if v55 == nil then
        v55 = Color3.fromRGB(33, 33, 33)
    end

    v43.BackgroundColor3 = v55
    v43.Transparency = 0.2
    v43.BorderSizePixel = 0
    v55 = {}
    v24 = #v55
    v56 = {}

    local v54 = UDim2.fromScale

    if CardConstants.MAX_TIER <= v21 then
        v20 = 1
    end

    v56.Size = v54(0.5, 0.97 * v20)
    v56.Position = UDim2.fromScale(0.25, 0.985)
    v56.AnchorPoint = Vector2.new(0, 1)
    v20 = if v4 ~= nil then v4.accentColor else v4

    if v20 == nil then
        v20 = Color3.fromRGB(255, 122, 0)
    end

    v56.BackgroundColor3 = v20
    v56.Transparency = 0.1
    v56.BorderSizePixel = 0
    v55.InnerProgressBar = src.createElement("Frame", v56)
    v55[v24 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    v47.OuterProgressBar = src.createElement("Frame", v43, v55)
    v47[v44 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.3333333333333333
    })
    v54 = {
        Thickness = 1
    }
    v56 = if v4 ~= nil then v4.accentColor else v4

    if v56 == nil then
        v56 = Color3.fromRGB(255, 255, 0)
    end

    v54.Color = v56
    v54.Transparency = 0.5
    v47[v44 + 2] = src.createElement("UIStroke", v54)
    v47[v44 + 3] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    t6.OuterContainer = src.createElement("ImageLabel", v46, v47)

    local v66 = v41 + 1

    v48 = src.createElement
    v57 = {}

    if v4 then
        v57.Image = ""
    else
        v57.Image = bright_glow_panel
    end

    v57.Size = UDim2.fromScale(1, 0.25)
    v57.Position = UDim2.fromScale(-0.04, 1.0250000000000001)
    v57.BorderSizePixel = 0
    v57.BackgroundTransparency = 1

    v57[src.Event.Activated] = function() -- line: 621
        -- upvalues: openCardMenu (ref)
        openCardMenu()
    end

    v57.Visible = v10
    t6[v66] = v48("ImageButton", v57, {
        src.createElement("UIScale", {
            Scale = 1.05
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4.8
        })
    })
    v54 = {
        BorderSizePixel = 0
    }

    if v4 then
        v54.Image = ""
    else
        v54.Image = bright_panel
    end

    v54.Size = UDim2.fromScale(1, 0.25)
    v54.Position = UDim2.fromScale(0, 1.05)

    if v4 ~= nil then
        v54.BackgroundColor3 = v4.primaryColor
    else
        v54.BackgroundColor3 = v4
    end

    v54.BackgroundTransparency = v4 and 0.1 or 1
    v54.Visible = v10
    v56 = {}
    v46 = #v56
    v47 = {}
    v47[src.Ref] = v6

    if v4 then
        v47.Image = ""
    else
        v47.Image = card_icon
    end

    v47.Size = UDim2.fromScale(0.1, 0.5)
    v47.Position = UDim2.fromScale(0.12, 0.49)
    v47.AnchorPoint = Vector2.new(0.5, 0.5)
    v47.ScaleType = Enum.ScaleType.Fit
    v47.BorderSizePixel = 0
    v47.BackgroundTransparency = 1
    v47.ZIndex = 10
    v44 = {
        src.createElement("UIScale", {
            Scale = 4
        })
    }
    v43 = #v44
    v55 = v4 and src.createElement(CardSigil, {
        Color = v4.baseColor,
        GemColor = v4.accentColor
    })

    if v55 then
        v44[v43 + 1] = v55
    end

    v56.CardIcon = src.createElement("ImageLabel", v47, v44)
    v47 = {
        Font = "Roboto",
        RichText = true,
        TextScaled = true,
        Size = UDim2.fromScale(0.1, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.12, 0.49),
        Text = "<b>" .. v7 .. "</b>"
    }
    v44 = if v4 ~= nil then v4.baseColor else v4

    if v44 == nil then
        v44 = Color3.fromRGB(255, 217, 115)
    end

    v47.TextColor3 = v44
    v47.TextXAlignment = Enum.TextXAlignment.Center
    v47.TextYAlignment = Enum.TextYAlignment.Center
    v44 = if v4 ~= nil then v4.secondaryColor else v4

    if v44 == nil then
        v44 = Color3.fromRGB(0, 0, 0)
    end

    v47.BackgroundColor3 = v44
    v47.BackgroundTransparency = 0.3
    v47.BorderSizePixel = 0
    v47.ZIndex = 11
    v56[v46 + 1] = src.createElement("TextLabel", v47, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 20)
        })
    })
    v47 = {
        Text = "<b>CHOOSE UPGRADE</b>"
    }
    v47.Size = UDim2.fromScale(0.8, DeviceUtil.isMobileControls() and 0.5 or 0.4)
    v47.Position = UDim2.fromScale(0.2, 0.35)

    if v4 ~= nil then
        v47.TextColor3 = v4.baseColor
    else
        v47.TextColor3 = v4
    end

    v47.Font = "Roboto"
    v47.RichText = true
    v47.TextScaled = true
    v47.TextXAlignment = Enum.TextXAlignment.Center
    v47.TextYAlignment = Enum.TextYAlignment.Center
    v47.TextTransparency = 0.1
    v47.BackgroundTransparency = 1
    v47.BorderSizePixel = 2
    v47.ZIndex = 11
    v56[v46 + 2] = src.createElement("TextLabel", v47)
    v47 = {
        Thickness = 1
    }

    if v4 ~= nil then
        v4 = v4.accentColor
    end

    if v4 == nil then
        v4 = Color3.fromRGB(255, 255, 0)
    end

    v47.Color = v4
    v47.Transparency = 0.5
    v56[v46 + 3] = src.createElement("UIStroke", v47)
    v56[v46 + 4] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    v56[v46 + 5] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 4.8
    })
    t6[v41 + 2] = src.createElement("ImageLabel", v54, v56)
    t6[v41 + 3] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.75
    })
    t4[v3 + 1] = src.createElement("Frame", t5, t6)

    return src.createFragment({
        CardScreenGUI = src.createElement("ScreenGui", v23, t4)
    })
end

function openCardMenu() -- line: 762
    -- upvalues: Flamework (copy), UILayers (copy), CardSelectionApp (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "CardSelection",
        app = CardSelectionApp,
        layer = UILayers.MAIN
    }, {
        AppId = "CardSelection"
    })
end

local v67 = src2.new(src)(v2)

return {
    openCardMenu = openCardMenu,
    CardKit = v67
}
