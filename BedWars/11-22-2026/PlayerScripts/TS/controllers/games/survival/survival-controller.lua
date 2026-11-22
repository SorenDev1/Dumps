-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag, WatchPlayer = out.AudioManager, out.WatchCollectionTag, out.WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, Linear = v1.InOutQuad, v1.Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local SoundService, Workspace = services.SoundService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta")
local getQueueMeta, QueueMeta = v2.getQueueMeta, v2.QueueMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SurvivalConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-constants").SurvivalConstants
local SurvivalUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-util").SurvivalUtil
local SurvivalWaveDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-wave-definitions").SurvivalWaveDefinitions
local SurvivalEndedModal = RuntimeLib.import(script, script.Parent, "ended", "survival-ended-modal").SurvivalEndedModal
local SurvivalUi = RuntimeLib.import(script, script.Parent, "ui", "bar", "survival-ui").SurvivalUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "SurvivalController"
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
    -- upvalues: AudioManager (copy), GameKnitController (copy), GameType (copy), BedWarsAudioBuses (copy), GameSound (copy), SurvivalConstants (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "SurvivalController"
    p1.blockConnections = {}
    p1.health = SurvivalConstants.BASE_BED_HEALTH
    p1.maxHealth = SurvivalConstants.BASE_BED_HEALTH
    p1.wave = 0
    p1.state = 1
    p1.endTime = time() + 30
    p1.lastBedTookDamage = 1e999
    p1.bedAlarmTrack = AudioManager:createAudioPlayer(GameSound.BED_ALARM)
    p1.waveTrack = AudioManager:createAudioPlayer(GameSound.PENGUIN_SURVIVAL_WAVE_TRACK, {
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })
    p1.bossTrack = AudioManager:createAudioPlayer(GameSound.PENGUIN_SURVIVAL_BOSS_TRACK, {
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })
    p1.intermissionTrack = AudioManager:createAudioPlayer(GameSound.PENGUIN_SURVIVAL_INTERMISSION_TRACK, {
        bus = BedWarsAudioBuses.MATCH_MUSIC
    })
    p1.bedHealthHooked = false
    p1.count = 0
    p1.finishedClientSetup = false
end

function self.onGameInit(p2) -- line: 79
    -- upvalues: Flamework (copy), BlockEngine (copy), AudioManager (copy), WatchPlayer (copy), KnitClient (copy), InOutQuad (copy), make (copy), src (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), SoundService (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), EntityUtil (copy), ExplosionType (copy), GameType (copy), QueueMeta (copy), MatchState (copy), default2 (copy), BedWarsAudioBuses (copy), GameSound (copy), SurvivalUtil (copy), SurvivalWaveDefinitions (copy), SurvivalEndedModal (copy), SurvivalUi (copy)
    if p2.bedAlarmTrack then
        p2.bedAlarmTrack.Parent = SoundService
        p2.bedAlarmTrack.Looping = false
    end

    if p2.waveTrack then
        p2.waveTrack.Parent = SoundService
        p2.waveTrack.Looping = true
    end

    if p2.intermissionTrack then
        p2.intermissionTrack.Parent = SoundService
        p2.intermissionTrack.Looping = false
    end

    if p2.bossTrack then
        p2.bossTrack.Parent = SoundService
        p2.bossTrack.Looping = true
    end

    KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 98
        -- upvalues: KnitClient (copy), GameType (copy), QueueMeta (copy), GameSound (copy)
        if QueueMeta[p3].game ~= GameType.SURVIVAL then
            return nil
        end

        KnitClient.Controllers.PreloadController:runPreload({
            sounds = {
                GameSound.PENGUIN_SURVIVAL_INTERMISSION_TRACK,
                GameSound.PENGUIN_SURVIVAL_WAVE_TRACK,
                GameSound.PENGUIN_SURVIVAL_BOSS_TRACK,
                GameSound.PENGUIN_SURVIVAL_VICTORY_TRACK,
                GameSound.CLASSIC_ROBLOX_VICTORY_SOUND
            }
        })
    end)
    RunService.Heartbeat:Connect(function() -- line: 108
        -- upvalues: p2 (copy), BlockEngine (copy), src (copy), SurvivalUtil (copy), SurvivalUi (copy)
        if time() - p2.lastBedTookDamage < 3 and time() - p2.lastBedTookDamage > 0 and p2.bedAlarmTrack and not p2.bedAlarmTrack.IsPlaying then
            p2.bedAlarmTrack:Play()
        end

        if not p2.bedHealthHooked then
            local v5 = SurvivalUtil.getBed()

            if v5 then
                local v6 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(v5.Position))

                if v6 then
                    p2.bedHealthHooked = true
                    p2:hookBedHealth(v6)
                end
            end
        end

        if p2.tree then
            p2.tree = src.update(p2.tree, src.createElement("ScreenGui", {
                ResetOnSpawn = false,
                IgnoreGuiInset = false
            }, {
                src.createElement(SurvivalUi, {
                    health = p2.health,
                    maxHealth = p2.maxHealth,
                    waveCount = p2.wave,
                    state = p2.state,
                    endTime = p2.endTime
                })
            }))
        end
    end)
    default2.Client:Get("SurvivalStateChange"):Connect(function(p4) -- line: 140
        -- upvalues: p2 (copy), Flamework (copy), AudioManager (copy), InOutQuad (copy), make (copy), CollectionService (copy), default (copy), BedWarsAudioBuses (copy), GameSound (copy), SurvivalWaveDefinitions (copy), SurvivalEndedModal (copy)
        if p4.wave ~= p2.wave then
            AudioManager:playAudio(GameSound.WAVE_UPDATE)
        end

        p2.wave = p4.wave
        p2.state = p4.state
        p2.endTime = p4.endTime

        local wave = p4.wave
        local n1 = 0

        for _ in SurvivalWaveDefinitions do
            n1 += 1
        end

        if wave == n1 and p4.state == 0 then
            local waveTrack = p2.waveTrack

            if waveTrack ~= nil then
                waveTrack:Stop()
            end

            local bossTrack = p2.bossTrack

            if bossTrack ~= nil then
                bossTrack:Stop()
            end

            local intermissionTrack = p2.intermissionTrack

            if intermissionTrack ~= nil then
                intermissionTrack:Stop()
            end

            AudioManager:playAudio(GameSound.CLASSIC_ROBLOX_VICTORY_SOUND)
            AudioManager:playAudio(GameSound.PENGUIN_SURVIVAL_VICTORY_TRACK, {
                bus = BedWarsAudioBuses.MATCH_MUSIC
            })
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "SurvivalEndedModal",
                app = SurvivalEndedModal
            }, {})

            return nil
        end

        if p2.state == 2 then
            for _, v7 in CollectionService:GetTagged("Monster") do
                if not v7:FindFirstChildOfClass("Highlight") then
                    make("Highlight", {
                        FillTransparency = 0.6,
                        OutlineTransparency = 0.2,
                        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
                        Adornee = v7,
                        FillColor = Color3.fromRGB(255, 217, 0),
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        Parent = v7
                    })
                end
            end
        elseif p2.state == 0 then
            task.spawn(function() -- line: 196
                -- upvalues: p2 (copy), InOutQuad (copy), default (copy)
                local intermissionTrack = p2.intermissionTrack

                if intermissionTrack ~= nil then
                    intermissionTrack:Play()
                end

                default(1, InOutQuad, function(p5) -- line: 201
                    -- upvalues: p2 (copy)
                    if p2.intermissionTrack then
                        p2.intermissionTrack.Volume = 1 - p5
                    end

                    if p2.waveTrack then
                        p2.waveTrack.Volume = p5
                    end
                end, 1, 0):Wait()

                local waveTrack = p2.waveTrack

                if waveTrack ~= nil then
                    waveTrack:Stop()
                end
            end)
        elseif p2.state == 1 then
            local n2 = 0

            for _ in SurvivalWaveDefinitions do
                n2 += 1
            end

            local v8 = if not (n2 <= p2.wave) or p2.wave % n2 ~= 0 then p2.waveTrack else p2.bossTrack

            task.spawn(function() -- line: 223
                -- upvalues: v8 (copy), p2 (copy), InOutQuad (copy), default (copy)
                if v8 ~= nil then
                    v8:Play()
                end

                default(1, InOutQuad, function(p6) -- line: 228
                    -- upvalues: v8 (copy), p2 (copy)
                    if p2.intermissionTrack then
                        p2.intermissionTrack.Volume = p6
                    end

                    if v8 then
                        v8.Volume = 1 - p6
                    end
                end, 1, 0):Wait()

                local intermissionTrack = p2.intermissionTrack

                if intermissionTrack ~= nil then
                    intermissionTrack:Stop()
                end
            end)
        end
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p7) -- line: 243
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ExplosionType (copy), GameSound (copy)
        if p7.explosionType ~= ExplosionType.BOMBER_PENGUIN_EXPLOSION and p7.explosionType ~= ExplosionType.ULTRA_BOMBER_PENGUIN_EXPLOSION then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.GuidedMissileExplosion:Clone()

        clone.Position = p7.position
        clone.Parent = Workspace
        clone.Debris1:Emit(5)
        clone.Debris2:Emit(5)
        clone.ExplosionFlames:Emit(50)
        AudioManager:playAudio(GameSound.GUIDED_MISSILE_EXPLOSION, {
            rollOffMaxDistance = 160,
            position = p7.position
        })
        task.delay(5, function() -- line: 255
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    CollectionService:GetInstanceAddedSignal("SurvivalPenguin"):Connect(function(p8) -- line: 260
        -- upvalues: p2 (copy), EntityUtil (copy)
        if p8.PrimaryPart == nil then
            p8:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        if p8.PrimaryPart == nil then
            return nil
        end

        p2:createEntityHealthbar(p8, Color3.fromRGB(255, 0, 0))

        local v9 = EntityUtil:getEntity(p8)

        if v9 then
            local v10 = v9:getHumanoid()

            if v10 then
                v10.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
            end
        end
    end)
    WatchPlayer(function(p9, _) -- line: 277
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), MatchState (copy)
        if p9 ~= Players.LocalPlayer or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
            return nil
        end

        p2:setupClient()
    end)
    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p11, _, _) -- line: 286
        -- upvalues: p2 (copy), MatchState (copy)
        if p11 ~= MatchState.RUNNING then
            return nil
        end

        p2:setupClient()
    end)
end

function self.hookBedHealth(p14, p15) -- line: 293
    -- upvalues: SurvivalConstants (copy), SurvivalUtil (copy)
    p15:GetAttributeChangedSignal("Health"):Connect(function() -- line: 307
        -- upvalues: p14 (copy), p15 (copy), SurvivalConstants (copy), SurvivalUtil (copy)
        local Health = p15:GetAttribute("Health")
        local MaxHealth = SurvivalUtil.getBed():GetAttribute("MaxHealth")

        if MaxHealth == nil then
            MaxHealth = SurvivalConstants.BASE_BED_HEALTH
        end

        if Health < p14.health then
            p14.lastBedTookDamage = time()
        end

        p14.health = Health
        p14.maxHealth = MaxHealth
    end)

    local Health = p15:GetAttribute("Health")
    local MaxHealth = SurvivalUtil.getBed():GetAttribute("MaxHealth")

    if MaxHealth == nil then
        MaxHealth = SurvivalConstants.BASE_BED_HEALTH
    end

    if Health < p14.health then
        p14.lastBedTookDamage = time()
    end

    p14.health = Health
    p14.maxHealth = MaxHealth
end

function self.createEntityHealthbar(p16, p17, p18) -- line: 312
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
    local t4 = {
        app = StatefulEntityHpBarBillboard
    }
    local count = p16.count

    p16.count += 1
    t4.appId = "StatefulEntityHpBarBillboard_Penguin" .. tostring(count)
    v11:openApp(t4, {
        hpBarOffset = Vector3.new(0, 2, 0),
        maxDistance = 100,
        gameEntity = p17,
        serverInstance = p17,
        barColor = p18
    }, nil, p17)
end

function self.setupClient(p19) -- line: 330
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Linear (copy), src (copy), CollectionService (copy), Players (copy), EntityUtil (copy), getQueueMeta (copy), GameSound (copy), SurvivalConstants (copy), SurvivalUtil (copy), SurvivalUi (copy)
    if p19.finishedClientSetup then
        return nil
    end

    p19.finishedClientSetup = true

    local v12 = EntityUtil:getLocalPlayerEntity()

    if v12 ~= nil then
        v12 = v12:getHumanoid()
    end

    if v12 then
        v12.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOn
        v12.NameDisplayDistance = 100
        v12.HealthDisplayDistance = 100
        v12.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
    end

    local v13 = KnitClient.Controllers.MatchController:getQueueType()

    if v13 and getQueueMeta(v13).classicTexture then
        WatchCollectionTag("block", function(p20) -- line: 349
            -- upvalues: p19 (copy), Linear (copy)
            if p20:GetAttribute("PlacedByUserId") == 0 then
                return
            end

            local t5

            p19.blockConnections[p20] = p20:GetAttributeChangedSignal("Health"):Connect(function() -- line: 354
                -- upvalues: p20 (copy), t5 (ref), Linear (copy)
                local MaxHealth = p20:GetAttribute("MaxHealth")
                local Health = p20:GetAttribute("Health")

                if t5 == nil then
                    local Children = p20:GetChildren()

                    local function v14(p21) -- line: 359
                        return p21:IsA("Texture")
                    end

                    local t6 = {}
                    local n3 = 0

                    for v15, v16 in Children do
                        local _ = v15 - 1

                        if v16:IsA("Texture") == true then
                            n3 += 1
                            t6[n3] = v16
                        end
                    end

                    t5 = t6
                end

                for _, v17 in t5 do
                    v17.Color3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 0, 0), Linear(MaxHealth - Health, 0, 1, MaxHealth))
                end
            end)
        end)
        CollectionService:GetInstanceRemovedSignal("block"):Connect(function(p22) -- line: 381
            -- upvalues: p19 (copy)
            if p19.blockConnections[p22] then
                p19.blockConnections[p22] = nil
            end
        end)
    end

    local function v18(_) -- line: 391
        -- upvalues: p19 (copy), src (copy), Players (copy), SurvivalConstants (copy), SurvivalUi (copy)
        p19.tree = src.mount(src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(SurvivalUi, {
                health = SurvivalConstants.BASE_BED_HEALTH,
                maxHealth = SurvivalConstants.BASE_BED_HEALTH,
                waveCount = p19.wave,
                endTime = p19.endTime,
                state = p19.state
            })
        }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))
    end

    local v19 = SurvivalUtil.getBed()

    if v19 then
        v18(v19)
    else
        CollectionService:GetInstanceAddedSignal("bed:1"):Connect(function(p24) -- line: 408
            -- upvalues: v18 (copy)
            v18(p24)
        end)
    end

    CollectionService:GetInstanceRemovedSignal("bed:1"):Connect(function(p25) -- line: 412
        -- upvalues: p19 (copy), AudioManager (copy), GameSound (copy)
        local MaxHealth = p25:GetAttribute("MaxHealth")

        p19.health = 0
        p19.maxHealth = MaxHealth
        AudioManager:playAudio(GameSound.BED_BREAK)
    end)
end

KnitClient.CreateController(self.new())

return nil
