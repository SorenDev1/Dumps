-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, Padding = out.ColorUtil, out.DeviceUtil, out.Empty, out.Padding
local ShineEffect, ShineEffectVariation, AudioManager = out.ShineEffect, out.ShineEffectVariation, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), ShineEffect (copy), ShineEffectVariation (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), TweenService (copy), BedwarsImageId (copy), GameSound (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4

    if DeviceUtil.isHoarceKat() then
        v4 = true
    else
        v4 = KnitClient.Controllers.LobbyTutorialController:isFirstTimePlayer()

        if v4 == nil then
            v4 = false
        end
    end

    useEffect(function() -- line: 35
        -- upvalues: v2 (copy), v3 (copy), TweenService (copy)
        local v5 = v2:getValue()

        if v5 then
            local v6 = TweenService:Create(v5, TweenInfo.new(5, Enum.EasingStyle.Linear), {
                Offset = Vector2.new(-1, 0)
            })

            v6:Play()
            v6.Completed:Connect(function() -- line: 42
                -- upvalues: v5 (copy), v6 (copy)
                if v5.Rotation == 180 then
                    v5.Rotation = 0
                else
                    v5.Rotation = 180
                end

                v5.Offset = Vector2.new(1, 0)
                v6:Play()
            end)
        end

        local v7 = v3:getValue()

        if v7 then
            TweenService:Create(v7, TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true, 1), {
                Position = UDim2.new(0.5, 0, 0.7, -4)
            }):Play()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.3, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v8, v9 in FrameProps do
            t1[v8] = v9
        end
    end

    local t2 = {}
    local v10 = #t2
    local v11 = v4 and src.createFragment({
        NewPlayerHint = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, -0.2),
            AnchorPoint = Vector2.new(0.5, 1)
        }, {
            HelperText = src.createElement("TextLabel", {
                Text = "Play your first match!",
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.35),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1
                })
            }),
            DownArrowImage = src.createElement("ImageLabel", {
                Position = UDim2.fromScale(0.5, 0.7),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = "RelativeYY",
                Image = BedwarsImageId.ARROW_DOWN_1,
                BackgroundTransparency = 1,
                [src.Ref] = v3,
                LayoutOrder = 2
            })
        })
    })

    if v11 then
        t2[v10 + 1] = v11
    end

    local v12 = #t2
    local t3 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local ButtonProps = p1.ButtonProps

    if ButtonProps then
        for v13, v14 in ButtonProps do
            t3[v13] = v14
        end
    end

    t3[src.Event.Activated] = function() -- line: 118
        -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        local ResolvingMatchDisconnect = Players.LocalPlayer:GetAttribute("ResolvingMatchDisconnect")

        if ResolvingMatchDisconnect ~= 0 and ResolvingMatchDisconnect == ResolvingMatchDisconnect and ResolvingMatchDisconnect ~= "" and ResolvingMatchDisconnect then
            return nil
        end

        KnitClient.Controllers.LobbyHudController:openLobbyPlayMenu()
        AudioManager:playAudio(GameSound.UI_CLICK_2)
    end

    local t4 = {
        src.createElement(ShineEffect, {
            Loop = false,
            OnHover = true,
            Color = ColorUtil.WHITE,
            Variation = ShineEffectVariation.solid
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(114, 255, 120)
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(35, 218, 53), Color3.fromRGB(54, 235, 94)),
            [src.Ref] = v2
        })
    }
    local _ = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center"
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            Text = "PLAY",
            TextSize = 26,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 1),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v15 = #t6
    local v16 = p1[src.Children]

    if v16 then
        for v17, v18 in v16 do
            if type(v17) == "number" then
                t6[v15 + v17] = v18
            else
                t6[v17] = v18
            end
        end
    end

    t4.Content = src.createElement(Empty, t5, t6)
    t2[v12 + 1] = src.createElement("ImageButton", t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    LobbyHudPlayButton = src2.new(src)(v1)
}
