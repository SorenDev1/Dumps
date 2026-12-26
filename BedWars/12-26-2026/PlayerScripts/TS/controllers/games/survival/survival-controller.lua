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
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, ReplicatedStorage = services.CollectionService, services.HttpService, services.Players, services.ReplicatedStorage
local RunService, SoundService, Workspace = services.RunService, services.SoundService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta")
local getQueueMeta, QueueMeta = v2.getQueueMeta, v2.QueueMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local GameMusicConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-music").GameMusicConfig
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local INTERMISSION_VOTE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "intermission-vote").INTERMISSION_VOTE
local SurvivalConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-constants").SurvivalConstants
local SurvivalUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-util").SurvivalUtil
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-wave-definitions")
local getSurvivalWaveDefinition, SurvivalWaveDefinitions = v3.getSurvivalWaveDefinition, v3.SurvivalWaveDefinitions
local SurvivalEndedModal = RuntimeLib.import(script, script.Parent, "ended", "survival-ended-modal").SurvivalEndedModal
local SurvivalUi = RuntimeLib.import(script, script.Parent, "ui", "bar", "survival-ui").SurvivalUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 52
        return "SurvivalController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 62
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
    p1.finishedClientSetup = false
end

function self.onGameInit(p2) -- line: 85
    -- upvalues: Flamework (copy), BlockEngine (copy), AudioManager (copy), WatchPlayer (copy), KnitClient (copy), InOutQuad (copy), make (copy), src (copy), CollectionService (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), SoundService (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), EntityUtil (copy), ExplosionType (copy), GameType (copy), QueueMeta (copy), MatchState (copy), default2 (copy), BedWarsAudioBuses (copy), GameSound (copy), INTERMISSION_VOTE (copy), SurvivalUtil (copy), getSurvivalWaveDefinition (copy), SurvivalWaveDefinitions (copy), SurvivalEndedModal (copy), SurvivalUi (copy)
    local v6 = false

    local function v7() -- line: 87
        -- upvalues: p2 (copy), v6 (ref), HttpService (copy), Players (copy), Workspace (copy), INTERMISSION_VOTE (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(INTERMISSION_VOTE)

        p2.skipVote = if type(Attribute) == "string" then HttpService:JSONDecode(Attribute) else nil

        if not v6 and p2.skipVote and p2.skipVote.endTime > Workspace:GetServerTimeNow() then
            p2.state = 0
            p2.wave = p2.skipVote.wave
            p2.endTime = p2.skipVote.endTime
        end
    end

    Players.LocalPlayer:GetAttributeChangedSignal(INTERMISSION_VOTE):Connect(v7)
    v7()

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

    p2:suppressGenericMatchMusic()
    KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 118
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
    RunService.Heartbeat:Connect(function() -- line: 128
        -- upvalues: p2 (copy), BlockEngine (copy), src (copy), Players (copy), SurvivalUtil (copy), SurvivalUi (copy)
        if time() - p2.lastBedTookDamage < 3 and time() - p2.lastBedTookDamage > 0 and p2.bedAlarmTrack and not p2.bedAlarmTrack.IsPlaying then
            p2.bedAlarmTrack:Play()
        end

        if not p2.bedHealthHooked then
            local v9 = SurvivalUtil.getBed()

            if v9 then
                local v10 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(v9.Position))

                if v10 then
                    p2.bedHealthHooked = true
                    p2:hookBedHealth(v10)
                end
            end
        end

        if p2.finishedClientSetup and (p2.tree or p2.bedHealthHooked or p2.skipVote) then
            if not p2.tree and not SurvivalUtil.getBed() and p2.wave > 0 then
                p2.health = 0
            end

            local v11 = src.createElement("ScreenGui", {
                ResetOnSpawn = false,
                IgnoreGuiInset = false
            }, {
                src.createElement(SurvivalUi, {
                    health = p2.health,
                    maxHealth = p2.maxHealth,
                    waveCount = p2.wave,
                    state = p2.state,
                    endTime = p2.endTime,
                    skipVote = p2.skipVote
                })
            })

            p2.tree = if p2.tree then src.update(p2.tree, v11) else src.mount(v11, Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))
        end
    end)
    default2.Client:Get("SurvivalStateChange"):Connect(function(p4) -- line: 166
        -- upvalues: p2 (copy), v6 (ref), Flamework (copy), AudioManager (copy), InOutQuad (copy), make (copy), CollectionService (copy), default (copy), BedWarsAudioBuses (copy), GameSound (copy), getSurvivalWaveDefinition (copy), SurvivalWaveDefinitions (copy), SurvivalEndedModal (copy)
        v6 = true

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
            for _, v13 in CollectionService:GetTagged("Monster") do
                if not v13:FindFirstChildOfClass("Highlight") then
                    make("Highlight", {
                        FillTransparency = 0.6,
                        OutlineTransparency = 0.2,
                        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
                        Adornee = v13,
                        FillColor = Color3.fromRGB(255, 217, 0),
                        OutlineColor = Color3.fromRGB(255, 255, 255),
                        Parent = v13
                    })
                end
            end
        elseif p2.state == 0 then
            task.spawn(function() -- line: 223
                -- upvalues: p2 (copy), InOutQuad (copy), default (copy)
                local intermissionTrack = p2.intermissionTrack

                if intermissionTrack ~= nil then
                    intermissionTrack:Play()
                end

                local waveTrack = p2.waveTrack

                if waveTrack ~= nil then
                    waveTrack = waveTrack.IsPlaying
                end

                local v14 = if waveTrack then p2.waveTrack.Volume else 0
                local bossTrack = p2.bossTrack

                if bossTrack ~= nil then
                    bossTrack = bossTrack.IsPlaying
                end

                local v15 = if bossTrack then p2.bossTrack.Volume else 0

                default(1, InOutQuad, function(p5) -- line: 239
                    -- upvalues: v15 (copy), v14 (copy), p2 (copy)
                    if p2.intermissionTrack then
                        p2.intermissionTrack.Volume = 1 - p5
                    end

                    if p2.waveTrack then
                        p2.waveTrack.Volume = v14 * p5
                    end

                    if p2.bossTrack then
                        p2.bossTrack.Volume = v15 * p5
                    end
                end, 1, 0):Wait()

                if p2.state ~= 0 then
                    return nil
                end

                local waveTrack2 = p2.waveTrack

                if waveTrack2 ~= nil then
                    waveTrack2:Stop()
                end

                local bossTrack2 = p2.bossTrack

                if bossTrack2 ~= nil then
                    bossTrack2:Stop()
                end
            end)
        elseif p2.state == 1 then
            local v16 = if getSurvivalWaveDefinition(p2.wave).boss == "king-penguin" then p2.bossTrack else p2.waveTrack

            task.spawn(function() -- line: 265
                -- upvalues: v16 (copy), p2 (copy), InOutQuad (copy), default (copy)
                if v16 ~= nil then
                    v16:Play()
                end

                default(1, InOutQuad, function(p6) -- line: 270
                    -- upvalues: v16 (copy), p2 (copy)
                    if p2.intermissionTrack then
                        p2.intermissionTrack.Volume = p6
                    end

                    if v16 then
                        v16.Volume = 1 - p6
                    end
                end, 1, 0):Wait()

                if p2.state == 0 then
                    return nil
                end

                local intermissionTrack = p2.intermissionTrack

                if intermissionTrack ~= nil then
                    intermissionTrack:Stop()
                end
            end)
        end
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p7) -- line: 288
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
        task.delay(5, function() -- line: 300
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    CollectionService:GetInstanceAddedSignal("SurvivalPenguin"):Connect(function(p8) -- line: 305
        -- upvalues: p2 (copy), EntityUtil (copy)
        if p8.PrimaryPart == nil then
            p8:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        if p8.PrimaryPart == nil then
            return nil
        end

        p2:createEntityHealthbar(p8, Color3.fromRGB(255, 0, 0))

        local v17 = EntityUtil:getEntity(p8)

        if v17 then
            local v18 = v17:getHumanoid()

            if v18 then
                v18.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
            end
        end
    end)
    WatchPlayer(function(p9, _) -- line: 322
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), MatchState (copy)
        if p9 ~= Players.LocalPlayer or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING then
            return nil
        end

        p2:setupClient()
    end)
    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p11, _, _) -- line: 331
        -- upvalues: p2 (copy), MatchState (copy)
        if p11 ~= MatchState.RUNNING then
            return nil
        end

        p2:setupClient()
    end)
end

function self.hookBedHealth(p14, p15) -- line: 338
    -- upvalues: SurvivalConstants (copy), SurvivalUtil (copy)
    p15:GetAttributeChangedSignal("Health"):Connect(function() -- line: 352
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

function self.suppressGenericMatchMusic(_) -- line: 357
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), GameMusicConfig (copy)
    local t4 = {}
    local t5 = {}
    local v19 = #t5
    local EARLY_GAME_PLAYLIST = GameMusicConfig.EARLY_GAME_PLAYLIST
    local v20 = #EARLY_GAME_PLAYLIST

    table.move(EARLY_GAME_PLAYLIST, 1, v20, v19 + 1, t5)

    local v21 = v19 + v20
    local LATE_GAME_PLAYLIST = GameMusicConfig.LATE_GAME_PLAYLIST

    table.move(LATE_GAME_PLAYLIST, 1, #LATE_GAME_PLAYLIST, v21 + 1, t5)

    for _, v22 in t5 do
        t4[v22.soundId] = true
    end

    local function v23() -- line: 371
        -- upvalues: t4 (copy), KnitClient (copy)
        local v24 = KnitClient.Controllers.BackgroundMusicController:getActiveTrack()

        v24 = v24 and t4[v24.Asset] ~= nil

        if v24 then
            KnitClient.Controllers.BackgroundMusicController:stopMusic(1)
        end
    end

    KnitClient.Controllers.GameMusicController:disableAutoplayer()

    local v25 = KnitClient.Controllers.BackgroundMusicController:getActiveTrack()

    if v25 and t4[v25.Asset] ~= nil then
        KnitClient.Controllers.BackgroundMusicController:stopMusic(1)
    end

    ClientSyncEvents.BackgroundMusicStarted:connect(function(p17) -- line: 385
        -- upvalues: t4 (copy), v23 (copy)
        if t4[p17.newTrack.Asset] ~= nil then
            task.defer(v23)
        end
    end)
end

function self.createEntityHealthbar(_, p19, p20) -- line: 392
    -- upvalues: src (copy), StoreProvider (copy), Workspace (copy), StatefulEntityHpBarBillboard (copy), ClientStore (copy)
    local v26 = src.mount(src.createElement(StoreProvider, {
        store = ClientStore
    }, {
        src.createElement(StatefulEntityHpBarBillboard, {
            AppId = "StatefulEntityHpBarBillboard_Penguin",
            hpBarOffset = Vector3.new(0, 2, 0),
            maxDistance = 100,
            gameEntity = p19,
            serverInstance = p19,
            barColor = p20
        })
    }), p19)
    local connection

    connection = p19.AncestryChanged:Connect(function() -- line: 406
        -- upvalues: p19 (copy), v26 (copy), connection (ref), src (copy), Workspace (copy)
        if p19:IsDescendantOf(Workspace) then
            return nil
        end

        connection:Disconnect()
        task.defer(function() -- line: 411
            -- upvalues: v26 (copy), src (copy)
            return src.unmount(v26)
        end)
    end)
end

function self.setupClient(p21) -- line: 416
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Linear (copy), CollectionService (copy), EntityUtil (copy), getQueueMeta (copy), GameSound (copy)
    if p21.finishedClientSetup then
        return nil
    end

    p21.finishedClientSetup = true

    local v27 = EntityUtil:getLocalPlayerEntity()

    if v27 ~= nil then
        v27 = v27:getHumanoid()
    end

    if v27 then
        v27.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOn
        v27.NameDisplayDistance = 100
        v27.HealthDisplayDistance = 100
        v27.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
    end

    local v28 = KnitClient.Controllers.MatchController:getQueueType()

    if v28 and getQueueMeta(v28).classicTexture then
        WatchCollectionTag("block", function(p22) -- line: 435
            -- upvalues: p21 (copy), Linear (copy)
            if p22:GetAttribute("PlacedByUserId") == 0 then
                return
            end

            local t7

            p21.blockConnections[p22] = p22:GetAttributeChangedSignal("Health"):Connect(function() -- line: 440
                -- upvalues: p22 (copy), t7 (ref), Linear (copy)
                local MaxHealth = p22:GetAttribute("MaxHealth")
                local Health = p22:GetAttribute("Health")

                if t7 == nil then
                    local Children = p22:GetChildren()

                    local function v29(p23) -- line: 445
                        return p23:IsA("Texture")
                    end

                    local t8 = {}
                    local n2 = 0

                    for v30, v31 in Children do
                        local _ = v30 - 1

                        if v31:IsA("Texture") == true then
                            n2 += 1
                            t8[n2] = v31
                        end
                    end

                    t7 = t8
                end

                for _, v32 in t7 do
                    v32.Color3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 0, 0), Linear(MaxHealth - Health, 0, 1, MaxHealth))
                end
            end)
        end)
        CollectionService:GetInstanceRemovedSignal("block"):Connect(function(p24) -- line: 467
            -- upvalues: p21 (copy)
            if p21.blockConnections[p24] then
                p21.blockConnections[p24] = nil
            end
        end)
    end

    CollectionService:GetInstanceRemovedSignal("bed:1"):Connect(function(p25) -- line: 477
        -- upvalues: p21 (copy), AudioManager (copy), GameSound (copy)
        local MaxHealth = p25:GetAttribute("MaxHealth")

        p21.health = 0
        p21.maxHealth = MaxHealth
        AudioManager:playAudio(GameSound.BED_BREAK)
    end)
end

KnitClient.CreateController(self.new())

return nil
