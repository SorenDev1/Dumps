-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, RandomUtil, AudioCategory, AudioManager = out.ColorUtil, out.RandomUtil, out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, Linear = v1.InOutQuad, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, RunService, Workspace = services.Lighting, services.Players, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local PingType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ping", "ping-type").PingType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinterEventEnvironment = RuntimeLib.import(script, script.Parent, "winter-event-environment").WinterEventEnvironment
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "WinterEventController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 55
    -- upvalues: Maid (copy), make (copy), src (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.WINTER_EVENT })
    p1.Name = "WinterEventController"
    p1.winterEffectStrength = make("NumberValue", {
        Name = "WinterStormStrength",
        Value = 0.05
    })
    p1.winterMixVolume = 0.35
    p1.currMaxHeightPerc = 0
    p1.actionBarTextLabel = src.createRef()
    p1.climbActive = false
    p1.winterEffectStrengthLocked = false
    p1.atmosphereHidden = false
    p1.footstepModifierMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 73
    p3:setup()
end

function self.setup(p4) -- line: 76
    -- upvalues: Flamework (copy), RandomUtil (copy), AudioCategory (copy), AudioManager (copy), InOutQuad (copy), Linear (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), RunService (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy), PingType (copy), default2 (copy), SceneKey (copy), GameSound (copy)
    p4.winterEffectStrength.Parent = Workspace
    p4:setClimbAudioVolume(0.35)
    p4.blurEffect = make("BlurEffect", {
        Parent = Lighting
    })

    if not RunService:IsStudio() then
        p4:forceFirstPersonMode()
    end

    p4:setupWinterEffects()
    ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 86
        -- upvalues: p4 (copy), MatchState (copy)
        if p5.matchState == MatchState.RUNNING then
            p4:playIntroMusicPiece()
        end
    end)
    ClientStore.changed:connect(function(p6, p7) -- line: 91
        -- upvalues: p4 (copy)
        if p6.Game.spectatingPlayer ~= p7.Game.spectatingPlayer then
            task.spawn(function() -- line: 93
                -- upvalues: p4 (copy)
                p4:enableThirdPersonMode()
            end)
        end
    end)
    default2.Client:Get("WinterEventStatusUpdate"):Connect(function(p8) -- line: 98
        -- upvalues: p4 (copy), Flamework (copy), RandomUtil (copy), AudioCategory (copy), AudioManager (copy), InOutQuad (copy), Linear (copy), Maid (copy), Players (copy), Workspace (copy), default (copy), PingType (copy), SceneKey (copy), GameSound (copy)
        if p8.gameStarted then
            local n1 = 0
            local v4 = false

            while true do
                if v4 then
                    n1 += 1
                else
                    v4 = true
                end

                if n1 < 3 then
                    local v5 = RandomUtil.fromList(unpack(p8.gameStarted.icePositions))
                    local icePositions2 = p8.gameStarted.icePositions
                    local v6 = (table.find(p8.gameStarted.icePositions, v5) or 0) - 1

                    table.remove(icePositions2, v6 + 1)
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.ICICLE_IMPACT_1, GameSound.ICICLE_IMPACT_2), {
                        position = v5,
                        category = AudioCategory.GAMEPLAY
                    })
                    continue
                end

                break
            end

            task.delay(4.5, function() -- line: 124
                -- upvalues: AudioManager (copy), InOutQuad (copy), Linear (copy), Maid (copy), default (copy), SceneKey (copy), GameSound (copy)
                local v7 = game.Workspace:WaitForChild(SceneKey.WINTER_MINIGAME_MOUNTAIN, 5)

                if not v7 then
                    return nil
                end

                local v8 = v7:WaitForChild("Effect", 3)

                if not v8 or not v8:WaitForChild("LightBeam", 3) then
                    return nil
                end

                local LightBeam = v7.Effect.LightBeam

                LightBeam.Transparency = 0

                local LightBeamPosition = LightBeam.Position

                AudioManager:playAudio(GameSound.WINTER_EVENT_LIGHT_SHINE, {
                    volumeMultiplier = 1.3,
                    rollOffMinDistance = 10000,
                    rollOffMaxDistance = 11000,
                    position = LightBeam.Position
                })

                local v9 = Maid.new()

                v9:GiveTask(function() -- line: 149
                    -- upvalues: LightBeam (copy)
                    return LightBeam:Destroy()
                end)
                default(4, InOutQuad, function(p9) -- line: 153
                    -- upvalues: LightBeam (copy), LightBeamPosition (copy)
                    local Size = LightBeam.Size

                    LightBeam.Size = Vector3.new(p9 * 400, Size.Y, Size.Z)
                    LightBeam.Position = LightBeamPosition + Vector3.new(0, p9 * 400 / 2, 0)
                end)
                task.delay(6, function() -- line: 168
                    -- upvalues: LightBeam (copy), LightBeamPosition (copy), v9 (copy), Linear (copy), default (copy)
                    default(3, Linear, function(p10) -- line: 170
                        -- upvalues: LightBeam (copy), LightBeamPosition (copy)
                        local Size = LightBeam.Size

                        LightBeam.Size = Vector3.new((1 - p10) * 400, Size.Y, Size.Z)
                        LightBeam.Position = LightBeamPosition + Vector3.new(0, (1 - p10) * 400 / 2, 0)
                        LightBeam.Transparency = p10
                    end)
                    task.delay(4, function() -- line: 177
                        -- upvalues: v9 (copy)
                        v9:DoCleaning()
                    end)
                end)
            end)
        end

        if p8.minigameStarted then
            p4.climbActive = false

            if p4.destinationIndicator then
                p4.destinationIndicator:destroy()
                p4.destinationIndicator = nil
            end

            p4.gameStartTime = nil
        end

        if p8.nextGameStartTime ~= nil or p8.climbStarted then
            if p8.nextGameStartTime ~= nil then
                p4.gameStartTime = p8.nextGameStartTime
            end

            if not p4.climbActive then
                p4.climbActive = true

                if p8.platformPosition then
                    p4.destinationIndicator = Flamework.resolveDependency("client/controllers/game/ping/ping-controller@PingController"):createIndicator(p8.platformPosition + Vector3.new(0, 6, 0), PingType.GENERIC, nil, {
                        hidePlayerIcon = true,
                        indicatorLifetime = 180
                    })
                end

                while true do
                    local v17 = task.wait(0.1)

                    if v17 ~= 0 and v17 == v17 and v17 then
                        local gameStartTime = p4.gameStartTime
                        local v18 = if gameStartTime ~= 0 and gameStartTime == gameStartTime and gameStartTime then p4.gameStartTime - Workspace:GetServerTimeNow() else nil
                        local v19, v20

                        if v18 ~= nil then
                            if v18 <= 0 then
                                v20 = true
                            elseif p4.climbActive then
                                v19 = if v18 ~= nil then " (" .. tostring((math.floor(v18))) .. "s)" else ""
                                v20 = false
                            else
                                v20 = true
                            end
                        elseif p4.climbActive then
                            v19 = if v18 ~= nil then " (" .. tostring((math.floor(v18))) .. "s)" else ""
                            v20 = false
                        else
                            v20 = true
                        end

                        if v20 then
                            break
                        end

                        local ArrivedAtGame = Players.LocalPlayer:GetAttribute("ArrivedAtGame")

                        if ArrivedAtGame ~= 0 and ArrivedAtGame == ArrivedAtGame and ArrivedAtGame ~= "" and ArrivedAtGame then
                            p4:updateActionBar("Waiting for other climbers.." .. v19, Color3.fromRGB(116, 255, 102))
                        else
                            p4:updateActionBar("Get to the next challenge!" .. v19)
                        end

                        continue
                    end

                    return
                end

                p4:updateActionBar("Good luck!", Color3.fromRGB(116, 255, 102))
                p4.climbActive = false
                p4.gameStartTime = nil
            end
        end
    end)
    default2.Client:Get("MinigamePlayerEliminated"):Connect(function(p11) -- line: 236
        -- upvalues: p4 (copy), Players (copy)
        if p11 == Players.LocalPlayer.UserId then
            p4:hideActionBar()
        end
    end)
    task.spawn(function() -- line: 241
        -- upvalues: p4 (copy), Linear (copy), Workspace (copy), default (copy)
        while true do
            local v23 = task.wait(1)

            if v23 == 0 or v23 ~= v23 or not v23 then
                break
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame.Position
            end

            if CurrentCamera then
                local v25 = math.clamp((CurrentCamera.Y - 238) / 436, 0, 1)

                if p4.currMaxHeightPerc < v25 then
                    p4.currMaxHeightPerc = v25

                    local Value = p4.winterEffectStrength.Value
                    local v26 = v25 * 0.95 + 0.05

                    default(1, Linear, function(p12) -- line: 260
                        -- upvalues: Value (copy), v26 (copy), p4 (copy)
                        if p4.winterEffectStrengthLocked then
                            return nil
                        end

                        p4.winterEffectStrength.Value = Value * (1 - p12) + v26 * p12
                    end)
                end
            end
        end
    end)
end

function self.tweenWinterEffectStrength(p13, p14, p15) -- line: 270
    -- upvalues: Linear (copy), default (copy)
    p13.winterEffectStrengthLocked = true

    local Value = p13.winterEffectStrength.Value

    default(p15, Linear, function(p16) -- line: 273
        -- upvalues: p13 (copy), p14 (copy), Value (copy)
        p13.winterEffectStrength.Value = (1 - p16) * Value + p16 * p14
    end)
end

function self.updateActionBar(p17, p18, p19) -- line: 277
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), Linear (copy), src (copy), default (copy)
    if KnitClient.Controllers.MinigameController:isEliminated() then
        return nil
    end

    if not p17.actionBarMaid then
        p17.actionBarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
            WinterEventHelperText = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextColor3 = p19 or ColorUtil.WHITE,
                Text = p18,
                [src.Ref] = p17.actionBarTextLabel,
                Size = UDim2.fromScale(1, 0.05),
                TextScaled = true,
                Font = "GothamBold"
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.4,
                    Color = ColorUtil.BLACK
                })
            })
        }))
    end

    local v28 = p17.actionBarTextLabel:getValue()

    if not v28 then
        return
    end

    local v29 = math.random()

    v28:SetAttribute("RefreshId", v29)
    v28.Text = p18
    v28.TextColor3 = p19 or ColorUtil.WHITE

    local TextTransparency = v28.TextTransparency

    if TextTransparency ~= 0 then
        local v31

        v31 = default(0.6, Linear, function(p20) -- line: 309
            -- upvalues: p17 (copy), v28 (copy), v29 (copy), TextTransparency (copy), v31 (ref)
            if v28:GetAttribute("RefreshId") ~= v29 then
                v31:Cancel()

                return nil
            end

            p17:setActionBarTransparency(v28, (1 - p20) * TextTransparency)
        end)
    end

    task.delay(5, function() -- line: 317
        -- upvalues: p17 (copy), v28 (copy), v29 (copy), Linear (copy), default (copy)
        if v28:GetAttribute("RefreshId") ~= v29 then
            return nil
        end

        local v32

        v32 = default(2, Linear, function(p21) -- line: 322
            -- upvalues: v32 (ref), p17 (copy), v28 (copy), v29 (copy)
            if v28:GetAttribute("RefreshId") ~= v29 then
                v32:Cancel()

                return nil
            end

            p17:setActionBarTransparency(v28, p21)
        end)
    end)
end

function self.setActionBarTransparency(_, p23, p24) -- line: 332
    p23.TextTransparency = p24

    local UIStroke = p23:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = 0.4 + 0.6 * p24
    end
end

function self.hideActionBar(p25) -- line: 339
    local actionBarMaid = p25.actionBarMaid

    if actionBarMaid ~= nil then
        actionBarMaid:DoCleaning()
    end

    p25.actionBarMaid = nil

    local v33 = p25.actionBarTextLabel:getValue()

    if v33 ~= nil then
        v33 = v33.Text
    end

    if v33 ~= "" and v33 then
        p25.actionBarTextLabel:getValue().Text = ""
    end
end

function self.setupWinterEffects(p26) -- line: 353
    -- upvalues: AudioManager (copy), KnitClient (copy), Lighting (copy), BedWarsAudioBuses (copy), GameSound (copy), WinterEventEnvironment (copy)
    KnitClient.Controllers.SnowWeatherParticleController:enable(0.2)
    KnitClient.Controllers.EnvironmentController:setupEnvironment(WinterEventEnvironment)

    local v34 = AudioManager:playAudioPlayer(GameSound.AMBIENCE_SNOW, {
        looped = true,
        bus = BedWarsAudioBuses.WINTER_AMBIENCE
    })

    p26.backgroundMusicAudioPlayer = AudioManager:playAudioPlayer(GameSound.WINTER_EVENT_BACKGROUND_MUSIC, {
        looped = true,
        bus = BedWarsAudioBuses.WINTER_MUSIC
    })

    local function v35() -- line: 364
        -- upvalues: p26 (copy), v34 (copy), KnitClient (copy), Lighting (copy), WinterEventEnvironment (copy)
        local v36 = math.clamp(p26.winterEffectStrength.Value, 0, 1)

        if v34 then
            v34.Volume = v36 * 1.5
        end

        if p26.backgroundMusicAudioPlayer then
            local v38 = math.max(0.75 - v36, 0)
            local Silent = p26.backgroundMusicAudioPlayer:GetAttribute("Silent")

            if Silent ~= 0 and Silent == Silent and Silent ~= "" and Silent then
                p26.backgroundMusicAudioPlayer:SetAttribute("DesiredVolume", v38)
            else
                p26.backgroundMusicAudioPlayer.Volume = v38
            end
        end

        local v40 = math.clamp((v36 - 0.05) / 0.95, 0, 1)

        p26.atmosphere = Lighting:FindFirstChildWhichIsA("Atmosphere")

        if p26.atmosphere and not p26.atmosphereHidden then
            p26.atmosphere.Color = WinterEventEnvironment.Atmosphere.Color:Lerp(Color3.fromRGB(236, 255, 249), v40)
            p26.atmosphere.Density = WinterEventEnvironment.Atmosphere.Density * (1 - v40) + v40 * 0.7
            p26.atmosphere.Offset = WinterEventEnvironment.Atmosphere.Offset * (1 - v40) + v40 * 1
            p26.atmosphere.Haze = WinterEventEnvironment.Atmosphere.Haze * (1 - v40) + v40 * 4.5
        end

        local DepthOfFieldEffect = Lighting:FindFirstChildWhichIsA("DepthOfFieldEffect")

        if DepthOfFieldEffect then
            DepthOfFieldEffect.InFocusRadius = WinterEventEnvironment.DepthOfFieldEffect.InFocusRadius * (1 - v40) + v40 * 150
        end

        p26.blurEffect.Size = math.clamp((v36 - 0.7) / 0.30000000000000004, 0, 1) * 2.5
        KnitClient.Controllers.SnowWeatherParticleController:setIntensity(v36)
    end

    p26.winterEffectStrength.Changed:Connect(function() -- line: 395
        -- upvalues: v35 (copy)
        v35()
    end)
    v35()
end

function self.playIntroMusicPiece(p27) -- line: 400
    -- upvalues: AudioManager (copy), BedWarsAudioBuses (copy), GameSound (copy)
    if not (AudioManager:playAudioPlayer(GameSound.WINTER_EVENT_INTRO_MUSIC, {
        fadeInTime = 1.2,
        bus = BedWarsAudioBuses.WINTER_MUSIC
    }) and p27.backgroundMusicAudioPlayer) then
        return
    end

    p27.backgroundMusicAudioPlayer:SetAttribute("DesiredVolume", p27.backgroundMusicAudioPlayer.Volume)
    p27.backgroundMusicAudioPlayer:SetAttribute("Silent", true)
    AudioManager:tweenAudioVolume(p27.backgroundMusicAudioPlayer, 0, 1)
    task.delay(17, function() -- line: 411
        -- upvalues: p27 (copy), AudioManager (copy)
        local backgroundMusicAudioPlayer = p27.backgroundMusicAudioPlayer

        if backgroundMusicAudioPlayer ~= nil then
            backgroundMusicAudioPlayer = backgroundMusicAudioPlayer.IsPlaying
        end

        if not backgroundMusicAudioPlayer then
            return nil
        end

        local backgroundMusicAudioPlayer2, backgroundMusicAudioPlayer3 = p27.backgroundMusicAudioPlayer, p27.backgroundMusicAudioPlayer

        if backgroundMusicAudioPlayer3 ~= nil then
            backgroundMusicAudioPlayer3 = backgroundMusicAudioPlayer3:GetAttribute("DesiredVolume")
        end

        AudioManager:tweenAudioVolume(backgroundMusicAudioPlayer2, backgroundMusicAudioPlayer3, 1)
        task.delay(1, function() -- line: 426
            -- upvalues: p27 (copy)
            if not p27.backgroundMusicAudioPlayer then
                return nil
            end

            p27.backgroundMusicAudioPlayer:SetAttribute("Silent", false)
        end)
    end)
end

function self.forceFirstPersonMode(p28) -- line: 436
    -- upvalues: KnitClient (copy), Players (copy), ViewmodelMode (copy)
    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(true)
    p28.footstepModifierMaid:GiveTask(KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
        localVolumeMultiplier = 5,
        localFootstepFrequency = 0.13513513513513511
    }))
    KnitClient.Controllers.ScreenWobbleController:enableScreenWobble()
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)
    Players.LocalPlayer.CameraMaxZoomDistance = 0
    Players.LocalPlayer.CameraMinZoomDistance = 0
end

function self.enableThirdPersonMode(p29, p30) -- line: 447
    -- upvalues: KnitClient (copy), Players (copy)
    local v42 = if p30 == nil then 14 else p30

    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(false)
    KnitClient.Controllers.ScreenWobbleController:disableScreenWobble()
    p29.footstepModifierMaid:DoCleaning()

    if v42 > 16 then
        v42 = 16
    end

    Players.LocalPlayer.CameraMaxZoomDistance = 16
    Players.LocalPlayer.CameraMinZoomDistance = v42
    task.delay(0.1, function() -- line: 460
        -- upvalues: Players (copy)
        Players.LocalPlayer.CameraMinZoomDistance = 0
    end)
end

function self.getClimbAudioVolume(p31) -- line: 464
    return p31.winterMixVolume
end

function self.setClimbAudioVolume(p32, p33) -- line: 467
    -- upvalues: AudioManager (copy), BedWarsAudioBuses (copy)
    p32.winterMixVolume = p33
    AudioManager:setBusVolume(BedWarsAudioBuses.WINTER_AMBIENCE, p33)
    AudioManager:setBusVolume(BedWarsAudioBuses.WINTER_MUSIC, p33)
end

function self.hideAtmosphere(p34) -- line: 472
    p34.atmosphereHidden = true

    if p34.atmosphere then
        p34.atmosphere.Density = 0
    end
end

function self.setStaticWinterEffectStrength(p35, p36) -- line: 478
    p35.winterEffectStrengthLocked = true
    p35.winterEffectStrength.Value = p36
end

function self.disableStaticWinterEffectStrength(p37) -- line: 482
    p37.winterEffectStrengthLocked = false
end

function self.showAtmosphere(p38) -- line: 485
    p38.atmosphereHidden = false
end

KnitClient.CreateController(self.new())

return nil
