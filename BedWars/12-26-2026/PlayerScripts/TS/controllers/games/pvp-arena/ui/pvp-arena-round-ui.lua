-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ConfettiExplosion, Countdown, DeviceUtil = out.ColorUtil, out.ConfettiExplosion, out.Countdown, out.DeviceUtil
local Empty, AudioManager, TimedProgressBar = out.Empty, out.AudioManager, out.TimedProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PvPArenaConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-config").PvPArenaConfig
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaRoundIconList = RuntimeLib.import(script, script.Parent, "pvp-arena-round-icon-list").PvPArenaRoundIconList
local PvPArenaRoundMatchups = RuntimeLib.import(script, script.Parent, "pvp-arena-round-matchups").PvPArenaRoundMatchups
local PvPArenaRoundMatchupsSolo = RuntimeLib.import(script, script.Parent, "pvp-arena-round-matchups-solo").PvPArenaRoundMatchupsSolo

local function v1(_, p2) -- line: 29
    -- upvalues: ColorUtil (copy), ConfettiExplosion (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), TimedProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), Workspace (copy), QueueType (copy), PvPArenaConfig (copy), PvPArenaGameState (copy), default (copy), GameSound (copy), Theme (copy), PvPArenaRoundIconList (copy), PvPArenaRoundMatchups (copy), PvPArenaRoundMatchupsSolo (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(1)
    local v6, v7 = useState(not DeviceUtil.isHoarceKat())
    local v8, v9 = useState(false)
    local v10, v11 = useState(false)
    local v12, v13 = useState(Workspace:GetServerTimeNow() + PvPArenaConfig.getIntermissionRoundTime(PvPArenaConfig.isAugmentRound(v2)))
    local v14, v15 = useState(nil)
    local v16, v17 = useState(false)
    local v18 = src.createRef()
    local v19 = src.createRef()
    local v20 = KnitClient.Controllers.MatchController:getQueueType() == QueueType.PVP_ARENA_SOLO

    useEffect(function() -- line: 48
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (copy), DeviceUtil (copy), AudioManager (copy), Maid (copy), Players (copy), TweenService (copy), Workspace (copy), PvPArenaConfig (copy), PvPArenaGameState (copy), default (copy), GameSound (copy)
        local v21 = v18:getValue()

        if not v21 then
            return nil
        end

        local v22 = Maid.new()
        local v23 = Maid.new()
        local v24 = TweenService:Create(v21, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, 0)
        })
        local v25 = TweenService:Create(v21, TweenInfo.new(0.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, -0.5)
        })

        task.delay(0.2, function() -- line: 62
            -- upvalues: v24 (copy)
            v24:Play()
        end)
        v22:GiveTask(v23)

        if not DeviceUtil.isHoarceKat() then
            v22:GiveTask(default.Client:Get("PvPArenaMatchupCompleted"):Connect(function(p3) -- line: 67
                -- upvalues: v23 (copy), v11 (copy), v13 (copy), v15 (copy), v17 (copy), AudioManager (copy), Players (copy), Workspace (copy), PvPArenaConfig (copy), GameSound (copy)
                local winningTeamMembers = p3.winningTeamMembers
                local LocalPlayer = Players.LocalPlayer
                local v26 = table.find(winningTeamMembers, LocalPlayer) ~= nil

                if not v26 then
                    local losingTeamMembers = p3.losingTeamMembers
                    local LocalPlayer = Players.LocalPlayer

                    v26 = table.find(losingTeamMembers, LocalPlayer) ~= nil or p3.roundEnded
                end

                if not v26 then
                    return
                end

                local winningTeamMembers2 = p3.winningTeamMembers
                local LocalPlayer2 = Players.LocalPlayer
                local v27 = table.find(winningTeamMembers2, LocalPlayer2) ~= nil

                if v27 then
                    AudioManager:playAudio(GameSound.PVP_ARENA_ROUND_WIN_CHEER)
                end

                AudioManager:playAudio(GameSound.PVP_ARENA_ROUND_END)
                v17(v27)
                v15(true)
                v23:DoCleaning()
                v13(Workspace:GetServerTimeNow() + PvPArenaConfig.ROUND_END_DELAY)
                v11(false)
            end))
            v22:GiveTask(default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p4) -- line: 95
                -- upvalues: v23 (copy), v25 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v15 (copy), Workspace (copy), PvPArenaConfig (copy), PvPArenaGameState (copy)
                if p4.roundNumber ~= nil then
                    v3(p4.roundNumber)
                end

                if p4.stageNumber ~= nil then
                    v5(p4.stageNumber)

                    if (p4.stageNumber - 3) % 4 == 0 then
                        v9(true)
                    else
                        v9(false)
                    end
                end

                if p4.gameState == PvPArenaGameState.INTERMISSION then
                    v23:DoCleaning()
                    v7(true)

                    local ServerTimeNow = Workspace:GetServerTimeNow()
                    local roundNumber = p4.roundNumber

                    if roundNumber == nil then
                        roundNumber = 0
                    end

                    v13(ServerTimeNow + PvPArenaConfig.getIntermissionRoundTime(PvPArenaConfig.isAugmentRound(roundNumber)))
                    v11(false)
                    v15(nil)
                end

                if p4.gameState == PvPArenaGameState.IN_PROGRESS then
                    v7(false)
                    v13(Workspace:GetServerTimeNow() + PvPArenaConfig.GRACE_PERIOD_TIME)
                    v15(false)

                    local v28 = task.delay(PvPArenaConfig.GRACE_PERIOD_TIME, function() -- line: 125
                        -- upvalues: v13 (copy), Workspace (copy), PvPArenaConfig (copy)
                        v13(Workspace:GetServerTimeNow() + PvPArenaConfig.getMatchRoundTime())
                    end)

                    v23:GiveTask(function() -- line: 128
                        -- upvalues: v28 (copy)
                        if v28 then
                            task.cancel(v28)
                        end
                    end)

                    local v29 = task.delay(PvPArenaConfig.GRACE_PERIOD_TIME + PvPArenaConfig.getMatchRoundTime(), function() -- line: 133
                        -- upvalues: v11 (copy)
                        v11(true)
                    end)

                    v23:GiveTask(function() -- line: 136
                        -- upvalues: v29 (copy)
                        if v29 then
                            task.cancel(v29)
                        end
                    end)
                end

                if p4.gameState == PvPArenaGameState.POST then
                    v25:Play()
                end
            end))
        end

        return function() -- line: 147
            -- upvalues: v22 (copy)
            v22:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 151
        -- upvalues: v12 (copy), AudioManager (copy), Maid (copy), Workspace (copy), GameSound (copy)
        local v30 = v12 - Workspace:GetServerTimeNow()
        local v31 = Maid.new()
        local v32 = task.delay(v30 - 4, function() -- line: 154
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.PVP_ARENA_COUNTDOWN)
        end)

        v31:GiveTask(function() -- line: 157
            -- upvalues: v32 (copy)
            if v32 then
                task.cancel(v32)
            end
        end)

        return function() -- line: 162
            -- upvalues: v31 (copy)
            v31:DoCleaning()
        end
    end, { v12 })

    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 900,
        ScreenInsets = "None"
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        [src.Ref] = v18,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.2),
        Position = UDim2.fromScale(0.5, -0.5),
        BackgroundTransparency = 0,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t4 = {}
    local v33 = #t4
    local v34 = v14 and v16 and src.createElement(ConfettiExplosion, {
        Lifetime = 5,
        Size = UDim2.fromScale(2, 2),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    if v34 then
        t4[v33 + 1] = v34
    end

    local v35 = #t4

    t4[v35 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 2.6
    })
    t4[v35 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 12)
    })
    t4[v35 + 3] = src.createElement("UIStroke", {
        Thickness = 3,
        Transparency = 0.3,
        Color = Theme.backgroundSecondary
    })

    local v36 = v35 + 4

    if v20 then
        t4[v36] = src.createElement(PvPArenaRoundMatchupsSolo)
    else
        t4[v36] = src.createElement(PvPArenaRoundMatchups)
    end

    local v37 = #t4
    local v38 = v6 and v8 and src.createFragment({
        AugmentText = src.createElement("TextLabel", {
            Text = "Relic",
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.24, 0.24),
            Position = UDim2.fromScale(0.5, 0.62),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    })

    if v38 then
        t4[v37 + 1] = v38
    end

    local v39 = #t4
    local v40 = v6 and not v8 and src.createFragment({
        IntermissionText = src.createElement("TextLabel", {
            Text = "INTERMISSION",
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.3, 0.25),
            Position = UDim2.fromScale(0.5, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    })

    if v40 then
        t4[v39 + 1] = v40
    end

    local v41 = #t4
    local v42 = not v6 and src.createFragment({
        RoundNumber = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            Text = "Round " .. tostring(v2),
            Size = UDim2.fromScale(0.25, 0.25),
            Position = UDim2.fromScale(0.5, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    })

    if v42 then
        t4[v41 + 1] = v42
    end

    local v43 = #t4
    local v44 = v14 ~= true and src.createElement(Countdown, {
        EndTime = math.round(v12),
        TextLabel = {
            BackgroundTransparency = 1,
            RichText = false,
            ZIndex = 99,
            Size = UDim2.fromScale(0.25, 0.25),
            Position = UDim2.fromScale(0.5, 1.11),
            AnchorPoint = Vector2.new(0.5, 0.5),
            FontFace = Font.fromName("LuckiestGuy", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        },
        CountdownConfig = {
            minutes = false,
            hours = false,
            days = false
        }
    }, {
        src.createElement("UIStroke", {
            [src.Ref] = v19,
            Color = ColorUtil.BLACK,
            Thickness = 3,
            Transparency = 0.5
        })
    })

    if v44 then
        t4[v43 + 1] = v44
    end

    local v45 = #t4

    if v10 then
        v10 = v14 ~= true and src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "SUDDEN\nDEATH",
            TextScaled = true,
            RichText = false,
            ZIndex = 99,
            Size = UDim2.fromScale(0.25, 0.25),
            Position = UDim2.fromScale(0.5, 1.075),
            AnchorPoint = Vector2.new(0.5, 0.5),
            FontFace = Font.fromName("LuckiestGuy", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0.5,
                Color = ColorUtil.BLACK
            })
        })
    end

    if v10 then
        t4[v45 + 1] = v10
    end

    local v46 = #t4
    local createElement, t5, v47, v48

    if v14 == true then
        local v49 = not v6

        if v49 then
            createElement = src.createElement
            t5 = {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = false,
                ZIndex = 99,
                Size = UDim2.fromScale(0.25, 0.25),
                Position = UDim2.fromScale(0.5, 1.075),
                AnchorPoint = Vector2.new(0.5, 0.5),
                FontFace = Font.fromName("LuckiestGuy", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }
            v47 = if v16 then "WON" else "LOSS"
            t5.Text = "ROUND " .. v47
            v48 = createElement("TextLabel", t5, {
                src.createElement("UIStroke", {
                    Thickness = 3,
                    Transparency = 0.5,
                    Color = ColorUtil.BLACK
                })
            })
        else
            v48 = v49
        end
    else
        v48 = false
    end

    if v48 then
        t4[v46 + 1] = v48
    end

    local v50 = #t4

    t4[v50 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.8, 0.05),
        Position = UDim2.fromScale(0.5, 1.05),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement(TimedProgressBar, {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            EndTime = v12,
            ProgressBarConfig = {
                Flip = true,
                GradientRotation = 180,
                BarGradient = ColorSequence.new(Color3.fromHex("33B6FF"), Color3.fromHex("C8EBFF"))
            }
        }, {
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0.3,
                Color = Theme.backgroundSecondary
            })
        })
    })
    t4[v50 + 2] = src.createElement(PvPArenaRoundIconList, {
        stageNumber = v4,
        roundNumber = v2
    })
    t2.PvPArenaRoundUIBackground = src.createElement("Frame", t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

local v51 = src2.new(src)(v1)

return {
    PvPArenaRoundUI = src3.connect(function(_, p6) -- line: 376
        local t6 = {}

        for v52, v53 in p6 do
            t6[v52] = v53
        end

        return t6
    end)(v51)
}
