-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AutoCanvasScrollingFrame, DeviceUtil = out.AudioManager, out.AutoCanvasScrollingFrame, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, TweenService, Workspace = services.GuiService, services.TweenService, services.Workspace
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local getHalloweenKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kit-meta").getHalloweenKitMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HalloweenAbilityCharacterPanel = RuntimeLib.import(script, script.Parent, "halloween-ability-character-panel").HalloweenAbilityCharacterPanel
local v1 = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants")
local ClassSelectionAnimation, ClassSelectionColors, CLASS_CARD_HEIGHT, CLASS_CARD_HEIGHT_COMPACT = v1.ClassSelectionAnimation, v1.ClassSelectionColors, v1.CLASS_CARD_HEIGHT, v1.CLASS_CARD_HEIGHT_COMPACT
local CLASS_CHOICES, CLASS_SELECTION_COMPACT_WIDTH = v1.CLASS_CHOICES, v1.CLASS_SELECTION_COMPACT_WIDTH
local HalloweenClassConfirmButton = RuntimeLib.import(script, script.Parent, "halloween-class-confirm-button").HalloweenClassConfirmButton
local HalloweenClassInfoPanel = RuntimeLib.import(script, script.Parent, "halloween-class-info", "halloween-class-info-panel").HalloweenClassInfoPanel

local function v2(p1, p2) -- line: 36
    -- upvalues: Flamework (copy), AudioManager (copy), AutoCanvasScrollingFrame (copy), DeviceUtil (copy), KnitClient (copy), src (copy), GuiService (copy), TweenService (copy), Workspace (copy), getBedwarsClassMeta (copy), getHalloweenKitMeta (copy), default (copy), GameSound (copy), HalloweenAbilityCharacterPanel (copy), ClassSelectionAnimation (copy), ClassSelectionColors (copy), CLASS_CARD_HEIGHT (copy), CLASS_CARD_HEIGHT_COMPACT (copy), CLASS_CHOICES (copy), CLASS_SELECTION_COMPACT_WIDTH (copy), HalloweenClassConfirmButton (copy), HalloweenClassInfoPanel (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v3, v4 = useState(CLASS_CHOICES[1])
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize
    end

    if CurrentCamera == nil then
        CurrentCamera = Vector2.new(1280, 720)
    end

    local v5, v6 = useState(CurrentCamera)
    local v7, v8 = useState(GuiService.TopbarInset.Max.Y)
    local v9, v10 = useState({})
    local v11 = useMemo(function() -- line: 52
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v12 = useMemo(function() -- line: 55
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v13 = useMemo(function() -- line: 58
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v14 = useMemo(function() -- line: 61
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v15 = useMemo(function() -- line: 64
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v16 = useMemo(function() -- line: 67
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v17 = useMemo(function() -- line: 70
        return {
            sent = false
        }
    end, {})
    local v18 = v5.X < CLASS_SELECTION_COMPACT_WIDTH
    local v19 = getHalloweenKitMeta(v3.kit)
    local v20, v21 = useState(v19.renderImage)

    useEffect(function() -- line: 80
        -- upvalues: v6 (copy), v8 (copy), v11 (copy), KnitClient (copy), GuiService (copy), Workspace (copy)
        local CurrentCamera = Workspace.CurrentCamera
        local v22 = if CurrentCamera == nil then CurrentCamera else CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 84
            -- upvalues: CurrentCamera (copy), v6 (copy)
            v6(CurrentCamera.ViewportSize)
        end)
        local connection = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- line: 89
            -- upvalues: v8 (copy), GuiService (copy)
            v8(GuiService.TopbarInset.Max.Y)
        end)
        local v23 = v11:getValue()
        local v24 = if v23 then KnitClient.Controllers.Halloween2025EventController:hideScreensForClassSelection(v23) else nil

        return function() -- line: 94
            -- upvalues: v22 (copy), connection (copy), v24 (copy)
            if v22 ~= nil then
                v22:Disconnect()
            end

            connection:Disconnect()

            if v24 ~= nil then
                v24()
            end
        end
    end, {})
    useEffect(function() -- line: 107
        -- upvalues: v10 (copy), KnitClient (copy)
        return KnitClient.Controllers.Halloween2025EventController:observePlayerKits(v10)
    end, {})
    useEffect(function() -- line: 111
        -- upvalues: v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), AudioManager (copy), TweenService (copy), GameSound (copy), ClassSelectionAnimation (copy)
        local t1 = {}

        AudioManager:playAudio(GameSound.UI_OPEN_2)

        local v25 = v12:getValue()
        local v26 = TweenInfo.new(ClassSelectionAnimation.BACKDROP_FADE)
        local t2 = {
            BackgroundTransparency = 0.15
        }

        if v25 then
            local v27 = TweenService:Create(v25, v26, t2)

            v27:Play()
            table.insert(t1, v27)
        end

        local v28 = TweenInfo.new(ClassSelectionAnimation.PANEL_SLIDE, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, ClassSelectionAnimation.BACKDROP_FADE)

        for _, v29 in {
                {
                    v13:getValue(),
                    -1
                },
                {
                    v14:getValue(),
                    1
                }
            } do
            local v30 = v29[1]
            local v31 = v29[2]

            if v30 then
                local Position = v30.Position

                v30.Position = Position + UDim2.fromScale(v31 * 0.6, 0)

                local v32 = TweenService:Create(v30, v28, {
                    Position = Position
                })

                v32:Play()
                table.insert(t1, v32)
            end
        end

        local v33 = v15:getValue()
        local t4 = {
            ImageTransparency = 0
        }

        if v33 then
            local v34 = TweenService:Create(v33, v28, t4)

            v34:Play()
            table.insert(t1, v34)
        end

        local v35 = v16:getValue()
        local t5 = {
            TextTransparency = 0
        }

        if v35 then
            local v36 = TweenService:Create(v35, v28, t5)

            v36:Play()
            table.insert(t1, v36)
        end

        return function() -- line: 146
            -- upvalues: t1 (copy)
            local function v37(p3) -- line: 147
                return p3:Cancel()
            end

            for v38, v39 in t1 do
                local _ = v38 - 1

                v39:Cancel()
            end

            return nil
        end
    end, {})
    useEffect(function() -- line: 157
        -- upvalues: v15 (copy), v19 (copy), v20 (copy), v21 (copy), TweenService (copy), ClassSelectionAnimation (copy)
        local v40 = v15:getValue()

        if not v40 then
            return nil
        end

        local v41 = TweenInfo.new(ClassSelectionAnimation.PREVIEW_FADE)

        if v20 == v19.renderImage then
            local v42 = TweenService:Create(v40, v41, {
                ImageTransparency = 0
            })

            v42:Play()

            return function() -- line: 169
                -- upvalues: v42 (copy)
                return v42:Cancel()
            end
        end

        local v43
        local v44 = TweenService:Create(v40, v41, {
            ImageTransparency = 1
        })
        local connection = v44.Completed:Connect(function(p4) -- line: 177
            -- upvalues: v40 (copy), v41 (copy), v43 (ref), v19 (copy), v21 (copy), TweenService (copy)
            if p4 ~= Enum.PlaybackState.Completed then
                return nil
            end

            v21(v19.renderImage)
            v43 = TweenService:Create(v40, v41, {
                ImageTransparency = 0
            })
            v43:Play()
        end)

        v44:Play()

        return function() -- line: 188
            -- upvalues: v43 (ref), v44 (copy), connection (copy)
            connection:Disconnect()
            v44:Cancel()

            local v45 = v43

            if v45 ~= nil then
                v45:Cancel()
            end
        end
    end, { v3 })

    local function v46() -- line: 198
        -- upvalues: p1 (copy), v3 (copy), v17 (copy), Flamework (copy), default (copy)
        if v17.sent then
            return nil
        end

        v17.sent = true
        default.Client:GetNamespace("Halloween2025Remotes"):Get("PlayerSelectKit"):SendToServer({
            kitSelected = v3.kit
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    local t6 = {
        [src.Ref] = v11,
        DisplayOrder = 100,
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local t7 = {
        Backdrop = src.createElement("TextButton", {
            [src.Ref] = v12,
            ZIndex = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ClassSelectionColors.BACKDROP,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Modal = true
        })
    }
    local _ = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, v7 - 4),
        Size = UDim2.new(1, 0, 1, -v7 + 4)
    }
    local t9 = {
        Heading = src.createElement("TextLabel", {
            [src.Ref] = v16,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 8),
            Size = UDim2.new(0.4, 0, 0, 64),
            BackgroundTransparency = 1,
            Text = "CHOOSE YOUR CLASS",
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextTransparency = 1,
            TextScaled = true,
            Visible = not v18
        }),
        Preview = src.createElement("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.36, 0.8),
            Visible = not v18
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            Render = src.createElement("ImageLabel", {
                [src.Ref] = v15,
                ImageTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Image = v20,
                ScaleType = Enum.ScaleType.Fit
            })
        }),
        ["Info" .. v3.kit] = src.createElement(HalloweenClassInfoPanel, {
            Choice = v3,
            Compact = v18,
            ScrollingFrameRef = v13
        })
    }
    local _ = #t9
    local t12 = {
        [src.Ref] = v14,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(0.97, 0.5),
        Size = UDim2.fromScale(v18 and 0.44 or 0.26, 0.85),
        BackgroundTransparency = 1
    }
    local t13 = {}
    local v47 = #t13
    local t14 = {
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            Size = UDim2.new(1, 0, 1, DeviceUtil.isSmallScreen() and -62 or -70),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t16 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 14)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        Title = src.createElement("TextLabel", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.new(1, 0, 0, 26),
            Text = v18 and "CHOOSE YOUR CLASS" or "CLASSES",
            Font = Enum.Font.GothamBlack,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left
        })
    }
    local _ = #t16

    local function v48(p5, p6) -- line: 315
        -- upvalues: v3 (copy), v4 (copy), v9 (copy), src (copy), getBedwarsClassMeta (copy), getHalloweenKitMeta (copy), HalloweenAbilityCharacterPanel (copy), ClassSelectionAnimation (copy)
        local t18 = {
            Name = getHalloweenKitMeta(p5.kit).name,
            RenderImage = getHalloweenKitMeta(p5.kit).renderImage,
            Role = getBedwarsClassMeta(p5.role)
        }
        local v49 = v9[p5.kit]

        t18.Players = if v49 == nil then {} else v49
        t18.LayoutOrder = p6
        t18.Selected = v3 == p5

        t18.OnClick = function() -- line: 329
            -- upvalues: p5 (copy), v4 (copy)
            return v4(p5)
        end

        t18.EnterDelay = ClassSelectionAnimation.BACKDROP_FADE + ClassSelectionAnimation.CARD_DELAY + p6 * ClassSelectionAnimation.CARD_STAGGER

        return src.createFragment({
            [p5.kit] = src.createElement(HalloweenAbilityCharacterPanel, t18)
        })
    end

    local v51 = table.create(#CLASS_CHOICES)

    for v52, v53 in CLASS_CHOICES do
        v51[v52] = v48(v53, v52 - 1, CLASS_CHOICES)
    end

    local t19 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t21 = {
        src.createElement("UIGridLayout", {
            CellSize = UDim2.new(0.5, -6, 0, if v18 then CLASS_CARD_HEIGHT_COMPACT else CLASS_CARD_HEIGHT),
            CellPadding = UDim2.new(0, 12, 0, 12),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v54 = #t21

    for v55, v56 in v51 do
        t21[v54 + v55] = v56
    end

    t16.Grid = src.createElement("Frame", t19, t21)
    t13.Cards = src.createElement(AutoCanvasScrollingFrame, t14, t16)
    t13[v47 + 1] = src.createElement(HalloweenClassConfirmButton, {
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 50 or 58),
        Text = "PLAY AS " .. string.upper(v19.name),
        OnClick = v46
    })
    t9.ClassList = src.createElement("Frame", t12, t13)
    t7.SafeArea = src.createElement("Frame", t8, t9)

    return src.createElement("ScreenGui", t6, t7)
end

local v58 = src2.new(src)(v2)

return {
    HalloweenAbilityInitialSelectionApp = src3.connect(function(_, p8) -- line: 374
        local t23 = {}

        for v59, v60 in p8 do
            t23[v59] = v60
        end

        return t23
    end)(v58)
}
