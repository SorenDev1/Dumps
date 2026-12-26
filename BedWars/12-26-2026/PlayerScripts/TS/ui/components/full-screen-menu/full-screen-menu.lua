-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, EmptyButton = out.ColorUtil, out.DeviceUtil, out.Empty, out.EmptyButton
local ScaleComponent, AudioManager = out.ScaleComponent, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Lighting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Lighting
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local RoundTextButton = RuntimeLib.import(script, script.Parent.Parent, "buttons", "round-text-button").RoundTextButton

local function v1(p1, p2) -- line: 21
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), ScaleComponent (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), src (copy), Lighting (copy), BedwarsImageId (copy), GameSound (copy), PlaceUtil (copy), RoundTextButton (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4, v5 = useState(true)
    local v6 = p1.ContainerSize or UDim2.fromOffset(900, 520)
    local v7 = if DeviceUtil.isSmallScreen() then Vector2.new(75, 37.5) else Vector2.new(150, 75)
    local v8 = if p1.DisableScaleComponent then Enum.AutomaticSize.None else Enum.AutomaticSize.X
    local v9 = if p1.DisableScaleComponent then UDim2.fromOffset(v7.X, v7.Y) else UDim2.fromScale(0.1, 0.85)

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), make (copy), Lighting (copy)
        local v10 = Maid.new()

        if not p1.Background.Blur then
            return nil
        end

        local v11 = make("BlurEffect", {
            Parent = Lighting
        })

        v11.Size = p1.Background.Blur and 12 or 0
        v10:GiveTask(v11)

        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.FovController:playUIOpenFOVTween()
        end

        return function() -- line: 44
            -- upvalues: v10 (copy), DeviceUtil (copy), KnitClient (copy)
            v10:DoCleaning()

            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.FovController:playUICloseFOVTween()
            end
        end
    end, {})
    useEffect(function() -- line: 52
        -- upvalues: DeviceUtil (copy), KnitClient (copy), PlaceUtil (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.HotbarController:hideHotbar("full-screen-menu")

            if PlaceUtil.isLobbyServer() then
                KnitClient.Controllers.LobbyHudController:hideLobbyHud("full-screen-menu")
            end
        end

        return function() -- line: 59
            -- upvalues: DeviceUtil (copy), KnitClient (copy), PlaceUtil (copy)
            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.HotbarController:unhideHotbar("full-screen-menu")

                if PlaceUtil.isLobbyServer() then
                    KnitClient.Controllers.LobbyHudController:unhideLobbyHud("full-screen-menu")
                end
            end
        end
    end, {})
    useEffect(function() -- line: 68
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)
    end, {})

    local function v12() -- line: 71
        -- upvalues: p1 (copy), v3 (copy)
        local BackButton = p1.BackButton

        if BackButton ~= nil then
            BackButton = BackButton.ShouldShow
        end

        if BackButton == nil then
            BackButton = true
        end

        v3(BackButton)
    end

    local BackButton = p1.BackButton

    if BackButton ~= nil then
        BackButton = BackButton.ShouldShow
    end

    useEffect(v12, { BackButton })

    local function v13() -- line: 87
        -- upvalues: p1 (copy), v5 (copy)
        local ExitButton = p1.ExitButton

        if ExitButton ~= nil then
            ExitButton = ExitButton.ShouldShow
        end

        if ExitButton == nil then
            ExitButton = true
        end

        v5(ExitButton)
    end

    local ExitButton = p1.ExitButton

    if ExitButton ~= nil then
        ExitButton = ExitButton.ShouldShow
    end

    useEffect(v13, { ExitButton })

    local function v14() -- line: 103
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v8 (copy), v9 (copy), src (copy), BedwarsImageId (copy), RoundTextButton (copy)
        local t1 = {}
        local v15 = #t1
        local v16 = v2 and p1.BackButton and src.createElement(RoundTextButton, {
            Selectable = true,
            ZIndex = 91,
            Text = {
                Text = "BACK",
                Bold = true
            },
            Image = BedwarsImageId.ARROW_LEFT,
            OnClick = function() -- OnClick | line: 113
                -- upvalues: p1 (copy)
                local BackButton = p1.BackButton

                if BackButton ~= nil then
                    BackButton.OnClick()
                end
            end,
            AutomaticSize = v8,
            Size = v9,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(150, 75),
                MinSize = Vector2.new(75, 37.5)
            })
        })

        if v16 then
            t1[v15 + 1] = v16
        end

        local v17 = #t1
        local v18 = v4 and p1.ExitButton

        if v18 then
            local t2 = {
                Selectable = true,
                Text = {
                    Text = "EXIT",
                    Bold = true
                },
                Image = BedwarsImageId.X
            }
            local ExitButton = p1.ExitButton

            t2.OnClick = if ExitButton ~= nil then ExitButton.OnClick else ExitButton
            t2.AutomaticSize = v8
            t2.Size = v9
            t2.AnchorPoint = Vector2.new(0.5, 0.5)
            t2.Position = UDim2.fromScale(0.5, 0.5)
            t2.ZIndex = 91
            v18 = src.createElement(RoundTextButton, t2, {
                src.createElement("UISizeConstraint", {
                    MaxSize = Vector2.new(150, 75),
                    MinSize = Vector2.new(75, 37.5)
                })
            })
        end

        if v18 then
            t1[v17 + 1] = v18
        end

        return src.createFragment(t1)
    end

    local function v19() -- line: 166
        -- upvalues: p1 (copy), v14 (copy), v6 (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), ScaleComponent (copy), src (copy)
        local t3 = {}
        local BackgroundImageProps = p1.Background.BackgroundImageProps

        if BackgroundImageProps then
            for v20, v21 in BackgroundImageProps do
                t3[v20] = v21
            end
        end

        t3.Size = UDim2.fromScale(1, 1)
        t3.Position = UDim2.fromScale(0.5, 0.5)
        t3.AnchorPoint = Vector2.new(0.5, 0.5)
        t3.ZIndex = -2

        local v22 = src.createFragment({
            Background = src.createElement("ImageLabel", t3)
        })
        local t4 = {
            Active = true,
            Size = v6,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local ContentProps = p1.ContentProps

        if ContentProps then
            for v23, v24 in ContentProps do
                t4[v23] = v24
            end
        end

        local t5 = {}
        local v25 = #t5
        local v26 = not p1.DisableScaleComponent and src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.8,
            MaximumSize = Vector2.new(v6.X.Offset * 2.25, v6.Y.Offset * 2.25)
        })

        if v26 then
            t5[v25 + 1] = v26
        end

        local v27 = #t5
        local v28 = p1[src.Children]

        if v28 then
            for v29, v30 in v28 do
                if type(v29) == "number" then
                    t5[v27 + v29] = v30
                else
                    t5[v29] = v30
                end
            end
        end

        local _ = #t5
        local t6 = {
            Size = UDim2.fromScale(1, 0.1),
            Position = UDim2.fromScale(0, 0.9)
        }
        local t7 = {}
        local v31 = #t7
        local v32 = p1.DisableScaleComponent and src.createElement("UIPadding", {
            PaddingBottom = UDim.new(0, 12)
        })

        if v32 then
            t7[v31 + 1] = v32
        end

        local v33 = #t7 + 1

        if p1.EnableButtonBackgroundPanel then
            t7[v33] = src.createElement("Frame", {
                BackgroundTransparency = 0.3,
                ZIndex = 90,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIListLayout", {
                    HorizontalFlex = "SpaceAround",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10)
                }),
                src.createElement("UIPadding", {
                    PaddingRight = UDim.new(0.02, DeviceUtil.isSmallScreen() and 3 or 10),
                    PaddingLeft = UDim.new(0.02, DeviceUtil.isSmallScreen() and 3 or 10),
                    PaddingTop = UDim.new(0.01, DeviceUtil.isSmallScreen() and 3 or 6),
                    PaddingBottom = UDim.new(0.01, DeviceUtil.isSmallScreen() and 3 or 6)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                v14()
            })
        else
            t7[v33] = src.createFragment({
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10)
                }),
                v14()
            })
        end

        t5.Footer = src.createElement(Empty, t6, t7)

        local v35 = src.createFragment({
            Content = src.createElement(Empty, t4, t5)
        })
        local createFragment = src.createFragment

        if p1.Background.OnClick then
            v22 = src.createFragment({
                BackgroundButton = src.createElement(EmptyButton, {
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ZIndex = -1,
                    Modal = true,
                    [src.Event.MouseButton1Down] = p1.Background.OnClick
                }, { v22 })
            })
        end

        return createFragment({
            v22,
            v35
        })
    end

    local t11 = {
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local ScreenGuiProps = p1.ScreenGuiProps

    if ScreenGuiProps then
        for v36, v37 in ScreenGuiProps do
            t11[v36] = v37
        end
    end

    local t12 = {}
    local v38 = #t12
    local v39 = p1.UseFrame and src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }, { v19() })

    if v39 then
        t12[v38 + 1] = v39
    end

    local v40 = #t12
    local v41 = not p1.UseFrame and v19()

    if v41 then
        t12[v40 + 1] = v41
    end

    return src.createElement("ScreenGui", t11, t12)
end

return {
    FullScreenMenu = src2.new(src)(v1)
}
