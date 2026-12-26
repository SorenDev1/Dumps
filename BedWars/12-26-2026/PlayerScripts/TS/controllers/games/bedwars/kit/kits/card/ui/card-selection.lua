-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ColorUtil, DarkBackground, DeviceUtil = out.AudioManager, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local SlideIn, UIUtil = out.SlideIn, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util")
local CardConstants, CardUpgrades = v1.CardConstants, v1.CardUpgrades
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local useCardUiTheme = RuntimeLib.import(script, script.Parent, "use-card-ui-theme").useCardUiTheme
local card_info_box, card_image_box = images.kits.card.card_info_box, images.kits.card.card_image_box

local function v2(p1, p2) -- line: 29
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), UIUtil (copy), KnitClient (copy), src (copy), Players (copy), TweenService (copy), BedwarsKitSkinMeta (copy), CardConstants (copy), CardUpgrades (copy), BedwarsImageId (copy), default (copy), GameSound (copy), useCardUiTheme (copy), card_info_box (copy), card_image_box (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v3 = useCardUiTheme(p2, p1.kitSkin)
    local v4 = if v3 == nil then v3 else v3.baseColor

    if v4 == nil then
        v4 = Color3.fromHex("F7F9F1")
    end

    local v5 = if v3 == nil then v3 else v3.primaryColor

    if v5 == nil then
        v5 = Color3.fromHex("A26318")
    end

    local v6 = if v3 == nil then v3 else v3.secondaryColor

    if v6 == nil then
        v6 = Color3.fromHex("45361A")
    end

    local v7, v8 = useState(nil)
    local v9, v10 = useState(nil)
    local v11, v12 = useState(nil)
    local v13 = useValue(false)
    local v14 = useValue(true)
    local v15 = useValue(0)
    local v16 = useValue({
        src.createRef(),
        src.createRef(),
        src.createRef()
    })
    local v17 = useValue({
        src.createRef(),
        src.createRef(),
        src.createRef()
    })
    local v18 = useValue({
        src.createRef(),
        src.createRef(),
        src.createRef()
    })
    local v19 = v7 == nil and p1.cardRerolls > 0 and p1.cardUpgradeChoiceTier ~= nil

    local function v20(p3, p4) -- line: 72
        -- upvalues: p1 (copy), v13 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), default (copy), GameSound (copy)
        if v13.value or p1.cardUpgradeChoiceTier == nil then
            return nil
        end

        default.Client:Get("CardSelectUpgrade"):SendToServer({
            choiceTier = p1.cardUpgradeChoiceTier,
            slot = p3,
            upgrade = p4
        })

        local card = BedwarsKitSkinMeta[KnitClient.Controllers.KitController:getKitSkin(Players.LocalPlayer)].card

        if card ~= nil then
            card = card.upgrade_select
        end

        if card == nil then
            card = GameSound.CARD_UPGRADE_SELECT
        end

        AudioManager:playAudio(card, {
            position = nil
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    local v22 = RuntimeLib.async(function(p5, p6) -- line: 97
        -- upvalues: p1 (copy), v8 (copy), v10 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v19 (copy), RuntimeLib (copy), AudioManager (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy), default (copy), GameSound (copy)
        if not v19 or v13.value or p1.cardUpgradeChoiceTier == nil then
            return nil
        end

        v13.value = true
        v8(p5)
        v12(nil)

        local v23, v24 = RuntimeLib.try(function() -- line: 104
            -- upvalues: p5 (copy), p6 (copy), p1 (copy), v10 (copy), v12 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), RuntimeLib (copy), AudioManager (copy), TweenService (copy), default (copy), GameSound (copy)
            local v25 = RuntimeLib.await(default.Client:Get("CardRerollUpgrade"):CallServerAsync({
                choiceTier = p1.cardUpgradeChoiceTier,
                slot = p5,
                expectedUpgrade = p6
            }))

            if v14.value then
                if if v25 == nil then v25 else v25.success then
                    task.wait()

                    if not v14.value then
                        return RuntimeLib.TRY_RETURN, {}
                    end

                    AudioManager:playAudio(GameSound.CARD_TURN, {
                        position = nil
                    })

                    local v26 = v16.value[p5 + 1]:getValue()
                    local v27 = v17.value[p5 + 1]:getValue()

                    if v26 and v27 then
                        v26.Rotation = -3
                        v27.Scale = 0.82
                        TweenService:Create(v26, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            Rotation = 0
                        }):Play()
                        TweenService:Create(v27, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            Scale = 1
                        }):Play()
                    end

                    v10(p5)
                    v15.value += 1

                    local value = v15.value

                    task.delay(0.4, function() -- line: 147
                        -- upvalues: value (copy), v10 (copy), v14 (copy), v15 (copy)
                        if v14.value and v15.value == value then
                            v10(nil)
                        end
                    end)

                    return
                end

                if v25 ~= nil then
                    v25 = v25.error
                end

                v12(v25)
            end

            return RuntimeLib.TRY_RETURN, {}
        end, function() -- line: 152
            -- upvalues: v12 (copy), v14 (copy)
            if v14.value then
                v12("Unable to reroll this card. Try again.")
            end
        end, function() -- line: 156
            -- upvalues: p5 (copy), v8 (copy), v13 (copy), v14 (copy), v16 (copy), DeviceUtil (copy), UIUtil (copy)
            v13.value = false

            if v14.value then
                v8(nil)

                if DeviceUtil.isGamepadControls() then
                    UIUtil:selectGui(v16.value[p5 + 1]:getValue())
                end
            end
        end)

        if v23 then
            return unpack(v24)
        end
    end)

    useEffect(function() -- line: 169
        -- upvalues: v14 (copy), v16 (copy), DeviceUtil (copy), UIUtil (copy)
        task.defer(function() -- line: 170
            -- upvalues: v14 (copy), v16 (copy), DeviceUtil (copy), UIUtil (copy)
            if v14.value and DeviceUtil.isGamepadControls() then
                UIUtil:selectGui(v16.value[1]:getValue())
            end
        end)

        return function() -- line: 175
            -- upvalues: v14 (copy)
            v14.value = false
        end
    end, {})
    useEffect(function() -- line: 179
        -- upvalues: p1 (copy), v16 (copy), v18 (copy), v19 (copy)
        local n1 = 0
        local v28 = false

        repeat
            if v28 then
                n1 += 1
            else
                v28 = true
            end

            local v29 = false
            local v30 = false
            local v31 = false
            local v32 = false

            if n1 < #p1.cardAvailableUpgrades then
                v29 = true
            else
                v32 = true
            end

            local v33, v34

            if v29 then
                v33 = v16.value[n1 + 1]:getValue()
                v34 = v18.value[n1 + 1]:getValue()

                if v33 then
                    v30 = true
                else
                    v32 = false
                end
            end

            v29 = false

            if v30 then
                if v34 then
                    v29 = true
                else
                    v32 = false
                end
            end

            v30 = false

            local v35, v36

            if v29 then
                v35 = v16.value[math.max(0, n1 - 1) + 1]

                if v35 ~= nil then
                    v30 = true
                else
                    v36 = v35
                    v31 = true
                end
            end

            v29 = false

            if v30 then
                v36 = v35:getValue()
                v31 = true
            end

            v30 = false

            local v38, v39

            if v31 then
                v33.NextSelectionLeft = v36
                v38 = v16.value[math.min(#p1.cardAvailableUpgrades - 1, n1 + 1) + 1]

                if v38 ~= nil then
                    v30 = true
                else
                    v39 = v38
                    v29 = true
                end
            end

            v31 = false

            if v30 then
                v39 = v38:getValue()
                v29 = true
            end

            v30 = false

            if v29 then
                v33.NextSelectionRight = v39

                if v19 then
                    v31 = true
                else
                    v30 = true
                end
            end

            v29 = false

            if v30 then
                v29 = true
            end

            v30 = false

            local v42

            if v31 then
                v42 = v34
                v29 = true
            end

            v31 = false

            local v43, v44

            if v29 then
                v33.NextSelectionDown = v42
                v34.NextSelectionUp = v33
                v43 = v18.value[math.max(0, n1 - 1) + 1]

                if v43 ~= nil then
                    v31 = true
                else
                    v44 = v43
                    v30 = true
                end
            end

            v29 = false

            if v31 then
                v44 = v43:getValue()
                v30 = true
            end

            v31 = false

            local v46, v47

            if v30 then
                v34.NextSelectionLeft = v44
                v46 = v18.value[math.min(#p1.cardAvailableUpgrades - 1, n1 + 1) + 1]

                if v46 ~= nil then
                    v31 = true
                else
                    v47 = v46
                    v29 = true
                end
            end

            if v31 then
                v47 = v46:getValue()
                v29 = true
            end

            if v29 then
                v32 = false
                v34.NextSelectionRight = v47
            end
        until v32
    end, {
        p1.cardAvailableUpgrades,
        p1.cardRerolls,
        p1.cardUpgradeChoiceTier,
        v7
    })

    local t1 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v50 = #t1
    local t2 = {}
    local v51 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.45),
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.94, 0.78) else UDim2.fromScale(0.7, 0.7)
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.9878640776699028
        })
    }
    local _ = #t4
    local t5 = {
        Text = "<b>Pick a card, any card!</b>",
        RichText = true,
        Size = UDim2.fromScale(0.58, 0.08),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.35, 0),
        Font = Enum.Font.Roboto
    }
    local v52 = if v3 == nil then v3 else v3.baseColor

    t5.TextColor3 = if v52 == nil then ColorUtil.WHITE else v52
    t5.TextScaled = true
    t5.TextXAlignment = Enum.TextXAlignment.Center
    t5.TextYAlignment = Enum.TextYAlignment.Center
    t5.BackgroundTransparency = 1
    t4.CardPickText = src.createElement("TextLabel", t5)
    t4.RerollStatus = src.createElement("Frame", {
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.34, 0.11),
        Position = UDim2.fromScale(0.95, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = v6
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.14, 0.62),
            Position = UDim2.fromScale(0.04, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Image = BedwarsImageId.ROTATE_RIGHT_SOLID,
            ImageColor3 = v4,
            ScaleType = Enum.ScaleType.Fit
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            RichText = true,
            TextScaled = true,
            Size = UDim2.fromScale(0.75, 0.42),
            Position = UDim2.fromScale(0.21, 0.07),
            Text = "<b>Rerolls: " .. tostring(p1.cardRerolls) .. "</b>",
            Font = Enum.Font.Roboto,
            TextColor3 = v4,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 22
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.75, 0.42),
            Position = UDim2.fromScale(0.21, 0.51),
            Text = "Next reroll: " .. tostring((math.clamp(p1.cardRerollKillProgress, 0, CardConstants.REROLL_ELIMINATIONS_REQUIRED))) .. "/" .. tostring(CardConstants.REROLL_ELIMINATIONS_REQUIRED) .. " eliminations",
            Font = Enum.Font.Roboto,
            TextColor3 = v4,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    local t9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(0.9, 0, 1, -150),
        Position = UDim2.new(0.5, 0, 0, 55),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t10 = {}
    local v58 = #t10
    local t11 = {}
    local n2 = 0
    local v59 = false

    while true do
        local v60 = n2

        if v59 then
            n2 += 1
            v60 = n2
        else
            v59 = true
        end

        if not (n2 < #p1.cardAvailableUpgrades) then
            break
        end

        local v61 = CardUpgrades[p1.cardAvailableUpgrades[n2 + 1]]
        local t12 = {
            [src.Ref] = v16.value[n2 + 1],
            Size = UDim2.fromScale(0.3, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = v5,
            Transparency = 0,
            Active = v7 == nil,
            Selectable = v7 == nil,
            AutoButtonColor = v7 == nil,
            [src.Event.Activated] = function() -- line: 355
                -- upvalues: p1 (copy), v20 (copy), v60 (ref)
                return v20(v60, p1.cardAvailableUpgrades[v60 + 1])
            end,
            Modal = true
        }
        local t13 = {
            src.createElement("UIScale", {
                [src.Ref] = v17.value[v60 + 1],
                Scale = 1
            })
        }
        local v62 = #t13
        local v63 = if v3 == nil then v3 else v3.accentColor

        if v63 == nil then
            v63 = Color3.fromRGB(255, 196, 66)
        end

        local t14 = {
            Color = v63,
            Thickness = 4,
            Transparency = v9 == v60 and 0 or 1
        }

        t13[v62 + 1] = src.createElement("UIStroke", t14)

        local t15 = {
            BorderSizePixel = 0,
            Transparency = 0,
            Size = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = v4
        }
        local t16 = {}
        local _ = #t16
        local t17 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.3),
            Image = card_image_box
        }
        local v64 = if v3 == nil then v3 else v3.artTint

        t17.ImageColor3 = if v64 == nil then ColorUtil.WHITE else v64
        t17.ScaleType = Enum.ScaleType.Fit
        t16["CardImageContainer" .. tostring(v60)] = src.createElement("ImageLabel", t17, {
            ["CardImage" .. tostring(v60)] = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = v61.image,
                ImageColor3 = v61.color or v5,
                ScaleType = Enum.ScaleType.Fit
            })
        })

        local t19 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.95, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.78),
            Image = card_info_box
        }
        local v66 = if v3 == nil then v3 else v3.artTint

        t19.ImageColor3 = if v66 == nil then ColorUtil.WHITE else v66

        local t20 = {}
        local _ = #t20
        local t21 = {
            Size = UDim2.fromScale(0.9, 0.25),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.2),
            BackgroundColor3 = v5
        }
        local t22 = {}
        local v67 = #t22
        local t23 = {
            RichText = true,
            Size = UDim2.fromScale(0.9, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "<b>" .. v61.title .. "</b>",
            Font = Enum.Font.Roboto
        }
        local v68 = if v3 == nil then v3 else v3.baseColor

        t23.TextColor3 = if v68 == nil then ColorUtil.WHITE else v68
        t23.TextScaled = true
        t23.TextXAlignment = Enum.TextXAlignment.Center
        t23.TextYAlignment = Enum.TextYAlignment.Center
        t23.BackgroundTransparency = 1
        t22[v67 + 1] = src.createElement("TextLabel", t23)
        t22[v67 + 2] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
        t20["CardTitle" .. tostring(v60)] = src.createElement("Frame", t21, t22)
        t20["CardDescription" .. tostring(v60)] = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.9, 0.55),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.65),
            Text = "<b>" .. v61.description .. "</b>",
            Font = Enum.Font.Roboto,
            TextColor3 = v6,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
        t16["CardInfo" .. tostring(v60)] = src.createElement("ImageLabel", t19, t20)
        t13["CardBase" .. tostring(v60)] = src.createElement("Frame", t15, t16)
        t13[v62 + 2] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
        table.insert(t11, (src.createFragment({
            ["Card" .. tostring(v60)] = src.createElement("ImageButton", t12, t13)
        })))
        n2 = v60
    end

    for v70, v71 in t11 do
        t10[v58 + v70] = v71
    end

    t10[#t10 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0.05)
    })
    t4.CardContainer = src.createElement("Frame", t9, t10)

    local cardAvailableUpgrades = p1.cardAvailableUpgrades

    local function v72(p7, p8) -- line: 507
        -- upvalues: v4 (ref), v5 (ref), v7 (copy), v18 (copy), v19 (copy), v22 (copy), src (copy), BedwarsImageId (copy)
        local v73 = v7 == p8

        return src.createFragment({
            ["Reroll" .. tostring(p8)] = src.createElement("ImageButton", {
                [src.Ref] = v18.value[p8 + 1],
                Size = UDim2.fromScale(0.3, 1),
                BackgroundColor3 = v5,
                BackgroundTransparency = v19 and 0.05 or 0.55,
                BorderSizePixel = 0,
                Active = v19,
                Selectable = v19,
                AutoButtonColor = v19,
                [src.Event.Activated] = function() -- line: 519
                    -- upvalues: p7 (copy), p8 (copy), v22 (copy)
                    return v22(p8, p7)
                end
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.2, 0.62),
                    Position = UDim2.fromScale(0.18, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = BedwarsImageId.ROTATE_RIGHT_SOLID,
                    ImageColor3 = v4,
                    ImageTransparency = (v19 or v73) and 0 or 0.5,
                    ScaleType = Enum.ScaleType.Fit
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    RichText = true,
                    TextScaled = true,
                    Size = UDim2.fromScale(0.68, 1),
                    Position = UDim2.fromScale(0.3, 0),
                    Text = v73 and "<b>REROLLING...</b>" or "<b>REROLL</b>",
                    Font = Enum.Font.Roboto,
                    TextColor3 = v4,
                    TextTransparency = (v19 or v73) and 0 or 0.5,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                })
            })
        })
    end

    local v78 = table.create(#cardAvailableUpgrades)

    for v79, v80 in cardAvailableUpgrades do
        v78[v79] = v72(v80, v79 - 1, cardAvailableUpgrades)
    end

    local t29 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.9, 0, 0, 48),
        Position = UDim2.new(0.5, 0, 1, -66),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t30 = {}
    local v81 = #t30

    for v82, v83 in v78 do
        t30[v81 + v82] = v83
    end

    t30[#t30 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0.05)
    })
    t4.RerollContainer = src.createElement("Frame", t29, t30)

    local t31 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.9, 0, 0, 24),
        Position = UDim2.new(0.5, 0, 1, -14),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }

    t31.Text = if v11 == nil then "Spend 1 reroll to replace a single card." else v11
    t31.Font = Enum.Font.Roboto

    local baseColor, v84

    if v11 == "" then
        baseColor = if v3 ~= nil then v3.baseColor else v3
        v84 = false
    elseif v11 then
        v84 = true
    else
        baseColor = if v3 ~= nil then v3.baseColor else v3
        v84 = false
    end

    if v84 then
        baseColor = Color3.fromRGB(255, 100, 100)
    elseif baseColor == nil then
        baseColor = Color3.fromRGB(220, 220, 220)
    end

    t31.TextColor3 = baseColor
    t31.TextScaled = true
    t31.TextXAlignment = Enum.TextXAlignment.Center
    t31.TextYAlignment = Enum.TextYAlignment.Center
    t4.RerollError = src.createElement("TextLabel", t31, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 20
        })
    })
    t2[v51 + 1] = src.createElement("Frame", t3, t4)
    t1[v50 + 1] = src.createElement(SlideIn, {}, t2)

    return src.createFragment({
        CardSelection = src.createElement("ScreenGui", {}, t1)
    })
end

local v85 = src2.new(src)(v2)

return {
    CardSelectionApp = src3.connect(function(p9, p10) -- line: 627
        local t32 = {}

        for v86, v87 in p10 do
            t32[v86] = v87
        end

        t32.cardAvailableUpgrades = p9.Kit.cardAvailableUpgrades
        t32.cardUpgradeChoiceTier = p9.Kit.cardUpgradeChoiceTier
        t32.cardRerolls = p9.Kit.cardRerolls
        t32.cardRerollKillProgress = p9.Kit.cardRerollKillProgress

        return t32
    end)(v85)
}
