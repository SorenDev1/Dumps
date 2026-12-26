-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ColorUtil, DeviceUtil = out.AudioCategory, out.AudioManager, out.ColorUtil, out.DeviceUtil
local Empty, ExpireList, UIUtil = out.Empty, out.ExpireList, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, RunService, TweenService = services.ContextActionService, services.Players, services.RunService, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local FishermanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "fisherman", "fisherman-util").FishermanUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local FishermanMinigameCountdown = RuntimeLib.import(script, script.Parent, "fisherman-minigame-countdown").FishermanMinigameCountdown
local v1 = ExpireList.new(3)

local function v2(p1, p2) -- line: 30
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), UIUtil (copy), KnitClient (copy), Maid (copy), src (copy), ContextActionService (copy), Players (copy), RunService (copy), TweenService (copy), ClientSyncEvents (copy), images (copy), BedwarsKitSkinMeta (copy), FishermanUtil (copy), BedwarsImageId (copy), GameSound (copy), FishermanMinigameCountdown (copy), v1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5, v6 = useState(false)
    local v7, v8 = useState(25)
    local v9, v10, v11, v12, v13, v14

    useEffect(function() -- line: 37
        -- upvalues: v9 (ref), v10 (ref), v11 (ref), v12 (ref), v13 (ref), v14 (ref), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), ContextActionService (copy), Players (copy), RunService (copy), BedwarsKitSkinMeta (copy), FishermanUtil (copy), GameSound (copy), v1 (copy)
        local fisherman = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].fisherman
        local v16 = if fisherman == nil then fisherman else fisherman.mini_game_start_sound

        if v16 == nil then
            v16 = GameSound.FISHERMAN_GAME_START
        end

        local v17 = AudioManager:playAudio(v16)
        local v18 = false
        local v19 = Maid.new()

        ContextActionService:BindActionAtPriority("fishing-click", function(_, p4, _) -- line: 53
            -- upvalues: fisherman (copy), v18 (ref), v19 (copy), v9 (ref), v10 (ref), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), FishermanUtil (copy), GameSound (copy)
            if p4 == Enum.UserInputState.Begin then
                v19:DoCleaning()
                v18 = true
                v19:GiveTask(function() -- line: 57
                    -- upvalues: v18 (ref)
                    v18 = false
                end)

                local v20 = fisherman

                if fisherman ~= nil then
                    v20 = fisherman.minigame_pull_sound
                end

                if v20 == nil then
                    v20 = GameSound.FISHERMAN_GAME_PULLING_LOOP
                end

                local v21 = AudioManager:playAudio(v20, {
                    looped = true,
                    category = AudioCategory.UI
                })

                if v21 then
                    v19:GiveTask(v21)
                end

                local n1 = 0

                while v18 do
                    v9(FishermanUtil.startingMarkerIncrementSpeed - n1)
                    n1 += 0.01
                    RuntimeLib.Promise.delay(0.05):await()
                end
            elseif p4 == Enum.UserInputState.End or p4 == Enum.UserInputState.Cancel then
                v19:DoCleaning()
                v10()
            end
        end, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseButton1, Enum.KeyCode.ButtonR2, Enum.UserInputType.Touch)

        local v22
        local n2 = 0
        local connection = RunService.Heartbeat:Connect(function(p6) -- line: 90
            -- upvalues: fisherman (copy), v22 (ref), n2 (ref), v11 (ref), v12 (ref), v13 (ref), v14 (ref), AudioManager (copy), FishermanUtil (copy), GameSound (copy), v1 (copy)
            local v24 = math.round(n2 * 10) / 10

            if v24 ~= 0 and v24 % FishermanUtil.fishZoneMoveCooldown == 0 and not v1:has("moveFishZone") then
                v11()
                v1:add("moveFishZone")
            end

            if v12(p6) then
                if not v22 then
                    local v25 = fisherman

                    if fisherman ~= nil then
                        v25 = fisherman.minigame_progress_sound
                    end

                    if v25 == nil then
                        v25 = GameSound.FISHERMAN_GAME_PROGRESS_INCREASE
                    end

                    v22 = AudioManager:playAudio(v25, {
                        looped = true
                    })
                end
            else
                local v26 = v22

                if v26 ~= nil then
                    v26:Destroy()
                end

                v22 = nil
            end

            if v13() then
                v14()
            end

            n2 += p6
        end)
        local v27 = if fisherman == nil then fisherman else fisherman.minigame_progress_sound

        if v27 == nil then
            v27 = GameSound.FISHERMAN_GAME_LOOP
        end

        local v28 = AudioManager:playAudio(v27, {
            looped = true,
            category = AudioCategory.UI
        })

        return function() -- line: 139
            -- upvalues: v17 (copy), v19 (copy), v22 (ref), connection (copy), v28 (copy), ContextActionService (copy)
            if v17 ~= nil then
                v17:Destroy()
            end

            local v29 = v22

            if v29 ~= nil then
                v29:Destroy()
            end

            if v28 ~= nil then
                v28:Destroy()
            end

            v19:DoCleaning()
            ContextActionService:UnbindAction("fishing-click")

            if connection then
                connection:Disconnect()
            end
        end
    end, {})
    useEffect(function() -- line: 159
        -- upvalues: v3 (copy), v14 (ref), DeviceUtil (copy), KnitClient (copy)
        if not v3 then
            return nil
        end

        v14()

        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.FishingMinigameController:closeFishingMinigameApp()
        end
    end, { v3 })

    v14 = function() -- line: 168
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), ClientSyncEvents (copy)
        if not v3 then
            return nil
        end

        ClientSyncEvents.FishermanMinigameEnd:fire(v3, v5, v7)
    end

    local v30

    v9 = function(p7) -- line: 176
        -- upvalues: v3 (copy), v30 (ref), TweenService (copy), FishermanUtil (copy)
        local v31 = v30:getValue()

        if v3 or not v31 then
            return nil
        end

        TweenService:Create(v31, TweenInfo.new(math.max(p7, FishermanUtil.holdMinimumMarkerIncrementSpeed), Enum.EasingStyle.Linear), {
            Position = UDim2.new(math.min(v31.Position.X.Scale + FishermanUtil.markerIncrementAmount, 1 - v31.Size.X.Scale), 0, 0.5, 0)
        }):Play()
    end

    v10 = function() -- line: 188
        -- upvalues: v3 (copy), v30 (ref), TweenService (copy), FishermanUtil (copy)
        local v35 = v30:getValue()

        if v3 or not v35 then
            return nil
        end

        local v36 = FishermanUtil.totalDecaySpeedSec * (v35.Position.X.Scale + v35.Size.X.Scale)

        TweenService:Create(v35, TweenInfo.new(v36, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 2, 0.5, 0)
        }):Play()
    end

    local v38

    v11 = function() -- line: 202
        -- upvalues: v3 (copy), v38 (ref), AudioCategory (copy), AudioManager (copy), TweenService (copy), FishermanUtil (copy), GameSound (copy)
        local v39 = v38:getValue()

        if v3 or not v39 then
            return nil
        end

        AudioManager:playAudio(GameSound.FISHERMAN_GAME_FISH_MOVE, {
            category = AudioCategory.UI
        })

        local X = v39.Position.X
        local MinMoveDistance, MaxMoveDistance = FishermanUtil.MinMoveDistance, FishermanUtil.MaxMoveDistance
        local t3 = {
            math.max(X.Scale - MaxMoveDistance, 0 + MinMoveDistance),
            (math.min(X.Scale + MaxMoveDistance, 1 - MinMoveDistance))
        }
        local v45 = Random.new(os.time()):NextNumber(t3[1], t3[2]) + MinMoveDistance / 2
        local v47 = FishermanUtil.fishZoneSpeedMultiplier * math.abs(v39.Position.X.Scale - v45)

        TweenService:Create(v39, TweenInfo.new(v47, Enum.EasingStyle.Linear), {
            Position = UDim2.new(v45, 0, 0.5, 0)
        }):Play()
    end

    local v49

    v12 = function(p8) -- line: 225
        -- upvalues: v3 (copy), v30 (ref), v38 (ref), v49 (ref)
        local v50 = v30:getValue()

        if v3 or not v50 then
            return nil
        end

        local v51 = v38:getValue()
        local X = v51.AbsolutePosition.X
        local v52 = v51.AbsolutePosition.X + v51.AbsoluteSize.X
        local X2 = v50.AbsolutePosition.X
        local v53 = v50.AbsolutePosition.X + v50.AbsoluteSize.X

        if not (X2 <= X and v52 <= v53) then
            v49(false, p8)

            return false
        end

        v49(true, p8)

        return true
    end

    local v54

    v49 = function(p9, p10) -- line: 246
        -- upvalues: p1 (copy), v54 (ref), FishermanUtil (copy)
        local v55 = v54:getValue()
        local v56 = 60 * p10

        if p9 then
            v55.Size = UDim2.new(math.min(v55.Size.X.Scale + FishermanUtil.fillAmount * v56, 1), 0, 1, 0)
        else
            local decaySpeedMultiplier = p1.decaySpeedMultiplier

            if decaySpeedMultiplier == nil then
                decaySpeedMultiplier = 1
            end

            v55.Size = UDim2.new(math.max(v55.Size.X.Scale - FishermanUtil.drainAmount * decaySpeedMultiplier * v56, 0), 0, 1, 0)
        end
    end

    v13 = function() -- line: 262
        -- upvalues: v3 (copy), v4 (copy), v6 (copy), v54 (ref)
        local v59 = v54:getValue()

        if v3 or not v59 then
            return nil
        end

        if v59.Size.X.Scale ~= 1 then
            return false
        end

        v6(true)
        v4(true)

        return true
    end

    local function v60(p11) -- line: 276
        -- upvalues: v3 (copy), v4 (copy), v6 (copy), v8 (copy)
        if v3 then
            return nil
        end

        v8(p11)
        v6(false)
        v4(true)
    end

    v30 = src.createRef()
    v38 = src.createRef()
    v54 = src.createRef()

    local v61 = Color3.fromRGB(0, 255, 56)
    local fishType = p1.fishType

    if fishType == "fish_diamond" then
        v61 = Color3.fromRGB(2, 247, 247)
    elseif fishType == "fish_gold" then
        v61 = Color3.fromRGB(247, 181, 44)
    elseif fishType == "fish_iron" then
        v61 = Color3.fromRGB(145, 140, 146)
    elseif fishType == "fish_special" then
        v61 = Color3.fromRGB(220, 111, 127)
    elseif fishType == "shark" then
        v61 = Color3.fromRGB(250, 0, 255)
    end

    local size = p1.size

    if size == nil then
        size = DeviceUtil.isHoarceKat()
    end

    local t5 = {}

    t5.Size = if size then UDim2.fromScale(0.3, 0.3) else UDim2.fromScale(1, 1)
    t5.SizeConstraint = "RelativeXX"

    local position = p1.position

    if position == nil then
        position = DeviceUtil.isHoarceKat()
    end

    t5.Position = if position then UIUtil:getActionBarPosition() else nil
    t5.AnchorPoint = p1.anchorPoint or Vector2.new(0.5, 0.5)

    local t6 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 6.3
        })
    }
    local v62 = #t6
    local v63 = not v3

    v63 = v63 and src.createFragment({
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.2, 0)
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.6, 1)
            }, {
                Instructions = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0, 1),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    Text = (DeviceUtil.isMobileControls() and "Tap" or "Click") .. " & Hold"
                }, {
                    src.createElement("UIStroke", {
                        Transparency = 0.2,
                        Thickness = 1,
                        Color = ColorUtil.BLACK
                    })
                }),
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    Position = UDim2.fromScale(0, 0),
                    AnchorPoint = Vector2.new(0, 1),
                    Size = UDim2.fromScale(1, 0.8),
                    Image = if DeviceUtil.isMobileControls() then BedwarsImageId.MOUSE else BedwarsImageId.TOUCH
                })
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.4, 1.1),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(1, 0)
            }, {
                src.createElement(FishermanMinigameCountdown, {
                    HandleRanOutOfTime = v60,
                    GameOver = v3,
                    Duration = p1.duration
                })
            })
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.6)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0.3, 0)
            }),
            Minigame = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0.5)
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(87, 154, 253)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(155, 195, 255))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.3),
                        NumberSequenceKeypoint.new(1, 0.7)
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.3,
                    Color = ColorUtil.BLACK
                }),
                Marker = src.createElement("Frame", {
                    Size = UDim2.new(FishermanUtil.markerSize.X.Scale, -4, FishermanUtil.markerSize.Y.Scale, -4),
                    Position = UDim2.new(0, 2, 0.5, 0),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = FishermanUtil.markerColor,
                    [src.Ref] = v30,
                    ZIndex = 3
                }, {
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Transparency = 0.7,
                        Color = Color3.fromRGB(0, 0, 0)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 3)
                    })
                }),
                FishZone = src.createElement(Empty, {
                    Size = UDim2.new(FishermanUtil.fishZoneSize.X.Scale, -4, FishermanUtil.fishZoneSize.Y.Scale + 0.2, -4),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    [src.Ref] = v38,
                    ZIndex = 4
                }, {
                    src.createElement("ImageLabel", {
                        SizeConstraint = "RelativeYY",
                        Rotation = -20,
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        ZIndex = 4,
                        Position = UDim2.fromScale(0.5, -0.03),
                        AnchorPoint = Vector2.new(0.5, 1),
                        Size = UDim2.fromScale(1.5, 1),
                        Image = images.ui.common.diamond_icon
                    }),
                    FishZone = src.createElement("Frame", {
                        BorderSizePixel = 0,
                        ZIndex = 4,
                        Size = UDim2.new(1, 0, FishermanUtil.fishZoneSize.Y.Scale, -4),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundColor3 = v61
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.5, 0)
                        }),
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = ColorUtil.darken(v61, 0.7)
                        })
                    })
                })
            }),
            ProgressBar = src.createElement("Frame", {
                BackgroundTransparency = 0.2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.65, 0.2),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.3,
                    Color = Color3.fromRGB(0, 0, 0)
                }),
                src.createElement("Frame", {
                    Size = UDim2.fromScale(0, 0),
                    [src.Ref] = v54,
                    BackgroundColor3 = ColorUtil.WHITE,
                    BorderSizePixel = 0
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 90,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(47, 243, 86)),
                            ColorSequenceKeypoint.new(1, FishermanUtil.markerColor)
                        })
                    })
                })
            })
        })
    })

    if v63 then
        t6[v62 + 1] = v63
    end

    return src.createFragment({
        FishingMinigameApp = src.createElement(Empty, t5, t6)
    })
end

return {
    FishermanMinigameApp = src2.new(src)(v2)
}
