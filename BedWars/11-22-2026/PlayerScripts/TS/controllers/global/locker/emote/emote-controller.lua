-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, ExpireList, preloadImages, AudioManager = out.DeviceUtil, out.ExpireList, out.preloadImages, out.AudioManager
local WatchPlayer = out.WatchPlayer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players, RunService, UserInputService = services.ContentProvider, services.Players, services.RunService, services.UserInputService
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local EmoteDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-display-meta").EmoteDisplayMeta
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "EmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 53
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EmoteController"
    p1.emoteAudioMaids = {}
    p1.joinEmotePromptMaid = {}
    p1.joinEmotePromptMap = {}
    p1.emoteCooldowns = ExpireList.new(2)
    p1.emoteHandItemMaid = {}
    p1.emoteMaids = {}
    p1.emoteAudioPlayerMap = {}
    p1.emoteAllowed = true
end

function self.KnitStart(p2) -- line: 65
    -- upvalues: Flamework (copy), preloadImages (copy), WatchPlayer (copy), KnitClient (copy), v1 (copy), src2 (copy), Players (copy), v2 (copy), ClientStore (copy), GameAnimationUtil (copy), BedwarsImageId (copy), EmoteMeta (copy), EmoteType (copy), default (copy), EmoteShowcase (copy)
    WatchPlayer(function(p3) -- line: 66
        -- upvalues: p2 (copy), Players (copy), EmoteMeta (copy)
        if p3.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        for v5, player in (Players:GetPlayers()) do
            local _ = v5 - 1
            local v6 = p2:getPlayingEmote(player)

            if v6 and EmoteMeta[v6].joinable and player ~= Players.LocalPlayer then
                p2:setupEmoteJoinPrompt(player, v6)
            end
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "spray-keyboard",
        action = "Emote",
        boundFunction = function(_, p5, p6) -- boundFunction | line: 90
            -- upvalues: p2 (copy), KnitClient (copy), v1 (copy), src2 (copy), Players (copy), v2 (copy), EmoteMeta (copy), EmoteType (copy), EmoteShowcase (copy)
            if not p2:canEmote() then
                return nil
            end

            if p5 ~= Enum.UserInputState.Begin then
                return
            end

            local LocalPlayer = Players.LocalPlayer
            local t5 = {}

            for v8, v9 in LocalPlayer:GetAttributes() do
                if v2.startsWith(v8, "EmoteTypeSlot") and table.find(v1.values(EmoteType), v9) ~= nil then
                    t5[tonumber(v2.slice(v8, #v8 - 1))] = {
                        element = src2.createElement(EmoteShowcase, {
                            Emote = v9
                        }),
                        title = EmoteMeta[v9].name,
                        onSelect = function() -- onSelect | line: 114
                            -- upvalues: v9 (copy), p2 (copy), KnitClient (copy)
                            p2:emote(v9)
                            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                        end
                    }
                end
            end

            local n1 = 1
            local v12 = false

            while true do
                if v12 then
                    n1 += 1
                else
                    v12 = true
                end

                if not (n1 <= 8) then
                    break
                end

                if t5[n1] == nil then
                    t5[n1] = {
                        title = "",
                        element = src2.createElement(EmoteShowcase, {
                            Emote = EmoteType.NONE
                        }),
                        onSelect = function() -- onSelect | line: 141
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                        end
                    }
                end
            end

            local RadialWheelController = KnitClient.Controllers.RadialWheelController
            local v13 = v1.values(t5)
            local _UDim2 = UDim2
            local v14 = if p6 == nil then p6 else p6.Position.X
            local v15 = if p6 == nil then p6 else p6.Position.Y

            RadialWheelController:openRadialWheel(v13, 8, p6, true, _UDim2.fromOffset(v14, v15), nil)
        end
    })
    p2:preloadEmote()
    ClientStore.changed:connect(function(p7, p8) -- line: 166
        -- upvalues: p2 (copy), preloadImages (copy), v1 (copy), BedwarsImageId (copy), EmoteType (copy)
        if p7.Locker.selectedEmotes == p8.Locker.selectedEmotes then
            return
        end

        p2:preloadEmote()

        local v16 = v1.values(p7.Locker.selectedEmotes)
        local ROCK_PAPER_SCISSORS = EmoteType.ROCK_PAPER_SCISSORS

        if table.find(v16, ROCK_PAPER_SCISSORS) ~= nil then
            preloadImages({
                BedwarsImageId.HAND_FIST_ICON,
                BedwarsImageId.HAND_SCISSOR_ICON,
                BedwarsImageId.HAND_STOP_ICON
            })
        end

        local v17 = v1.values(p7.Locker.selectedEmotes)
        local COIN_TOSS = EmoteType.COIN_TOSS

        if table.find(v17, COIN_TOSS) ~= nil then
            preloadImages({
                BedwarsImageId.COIN_TOSS_SKULL,
                BedwarsImageId.COIN_TOSS_BONES
            })
        end
    end)
    default.Client:OnEvent("EmotePlaying", function(p9, p10, p11, p12) -- line: 181
        -- upvalues: p2 (copy), Players (copy), GameAnimationUtil (copy), EmoteMeta (copy)
        if Players.LocalPlayer == p9 or not p11 then
            p2:createEmoteBeginAudioPlayers(p10, p9, p12)
        end

        local v18 = EmoteMeta[p10]

        if v18.joinable then
            if p9 == Players.LocalPlayer then
                p2:disableSameEmotePrompts(p9, p10)
            else
                p2:setupEmoteJoinPrompt(p9, p10)
            end

            if p12 then
                local animation = v18.animation

                if animation ~= nil then
                    animation = animation.type
                end

                if animation == 0 or animation ~= animation or not animation then
                    return nil
                end

                local v19 = GameAnimationUtil:getAssetId(animation)
                local n2 = 0
                local v20 = false

                while true do
                    if v20 then
                        n2 += 1
                    else
                        v20 = true
                    end

                    if n2 < 5 then
                        if p2:syncAnimations(v19, p12, p9) then
                            break
                        end

                        task.wait(0.1)
                        continue
                    end

                    break
                end
            end
        end
    end)
    default.Client:OnEvent("EmoteEnding", function(p13, p14, p15) -- line: 226
        -- upvalues: p2 (copy), Players (copy)
        local v21 = p2.emoteAudioMaids[p13.UserId]

        if v21 ~= nil then
            v21:DoCleaning()
        end

        local v22 = p2.joinEmotePromptMaid[p13.UserId]

        if v22 ~= nil then
            v22:DoCleaning()
        end

        if p13 == Players.LocalPlayer then
            p2:cleanupLocalEmoteCamera()

            local joinEmotePromptMap = p2.joinEmotePromptMap

            local function v23(p16, _) -- line: 247
                p16.Enabled = true
            end

            for _, v24 in joinEmotePromptMap do
                v24.Enabled = true
            end
        end

        if not p15 then
            p2:createEmoteEndAudioPlayers(p14, p13)
        end
    end)
end

function self.syncAnimations(_, p19, p20, p21) -- line: 260
    local Character

    if p20 ~= nil then
        Character = p20.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")

            if Character ~= nil then
                Character = Character:FindFirstChildWhichIsA("Animator")
            end
        end
    else
        Character = p20
    end

    local v25

    if Character then
        for v26, v27 in (Character:GetPlayingAnimationTracks()) do
            local _ = v26 - 1
            local Animation = v27.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation == p19 == true then
                v25 = v27
                break
            end

            v25 = nil
        end
    end

    local Character2

    if p21 ~= nil then
        Character2 = p21.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChildWhichIsA("Humanoid")

            if Character2 ~= nil then
                Character2 = Character2:FindFirstChildWhichIsA("Animator")
            end
        end
    else
        Character2 = p21
    end

    local v28

    if Character2 then
        for v29, v30 in (Character2:GetPlayingAnimationTracks()) do
            local _ = v29 - 1
            local Animation = v30.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation == p19 == true then
                v28 = v30
                break
            end

            v28 = nil
        end
    end

    if not v25 or not v28 then
        return false
    end

    v28.TimePosition = v25.TimePosition

    return true
end

function self.emote(p22, p23, p24) -- line: 331
    -- upvalues: SyncEventPriority (copy), Maid (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), GameAnimationUtil (copy), EmoteDisplayMeta (copy), EmoteMeta (copy), EmoteType (copy), default (copy)
    if p23 == EmoteType.NONE or not p22:canEmote() then
        return nil
    end

    local v31 = Maid.new()
    local LocalPlayer = Players.LocalPlayer
    local v32 = EmoteMeta[p23]

    if not p22.emoteCooldowns:has(LocalPlayer.UserId) then
        p22.emoteCooldowns:add(LocalPlayer.UserId)

        local v33 = p22.emoteMaids[LocalPlayer.UserId]

        if v33 ~= nil then
            v33:DoCleaning()
        end

        if default.Client:Get("Emote"):CallServer({
            emoteType = p23,
            referencePlayer = p24
        }) then
            p22:setupLocalEmoteCamera(v31)

            local animation = v32.animation

            if v32.emoteDisplayType ~= nil then
                animation = animation or EmoteDisplayMeta[v32.emoteDisplayType].animation
            end

            if animation then
                local v34 = GameAnimationUtil:getAssetId(animation.type)
                local Character

                if p24 ~= nil then
                    Character = p24.Character

                    if Character ~= nil then
                        Character = Character:FindFirstChildWhichIsA("Humanoid")

                        if Character ~= nil then
                            Character = Character:FindFirstChildWhichIsA("Animator")
                        end
                    end
                else
                    Character = p24
                end

                local v35

                if Character then
                    for v36, v37 in (Character:GetPlayingAnimationTracks()) do
                        local _ = v36 - 1
                        local Animation = v37.Animation

                        if Animation ~= nil then
                            Animation = Animation.AnimationId
                        end

                        if Animation == v34 == true then
                            v35 = v37
                            break
                        end

                        v35 = nil
                    end
                end

                local Character2 = LocalPlayer.Character

                if Character2 then
                    v31:GiveTask((p22:playEmoteAnimation(LocalPlayer.UserId, Character2, animation, p23, if v35 == nil then v35 else v35.TimePosition)))
                    p22.emoteMaids[LocalPlayer.UserId] = v31
                    v31:GiveTask(function() -- line: 417
                        -- upvalues: p22 (copy), LocalPlayer (copy)
                        p22.emoteMaids[LocalPlayer.UserId] = nil
                    end)
                end
            end

            v31:GiveTask(function() -- line: 425
                -- upvalues: p23 (copy), ClientSyncEvents (copy), default (copy)
                ClientSyncEvents.CancelEmoteEvent:fire()
                default.Client:Get("EmoteCancelled"):CallServer({
                    emoteType = p23
                })
            end)

            local Character = LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            local v39 = if Character == nil then Character else Character.Position

            v31:GiveTask(RunService.Heartbeat:Connect(function() -- line: 441
                -- upvalues: v31 (copy), v32 (copy), Character (ref), v39 (copy)
                if v32.allowMovement then
                    return nil
                end

                local v40 = Character

                if Character ~= nil then
                    v40 = Character.Parent
                end

                if v40 then
                    if not v39 or (Character.Position - v39).Magnitude > 0.6 then
                        v31:DoCleaning()
                    end

                    return
                end

                v31:DoCleaning()

                return nil
            end))

            if v32.allowMovement then
                v31:GiveTask(ClientSyncEvents.SwordSwing:connect(function(_) -- line: 458
                    -- upvalues: v31 (copy)
                    v31:DoCleaning()
                end))
                v31:GiveTask(ClientSyncEvents.SwordChargedSwing:connect(function(_) -- line: 461
                    -- upvalues: v31 (copy)
                    v31:DoCleaning()
                end))
                v31:GiveTask(ClientSyncEvents.AbilityUsed:setPriority(SyncEventPriority.HIGHEST):connect(function(p27) -- line: 464
                    -- upvalues: v31 (copy), Players (copy)
                    if p27.userCharacter ~= Players.LocalPlayer.Character then
                        return nil
                    end

                    v31:DoCleaning()
                end))
                v31:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(_) -- line: 470
                    -- upvalues: v31 (copy)
                    v31:DoCleaning()
                end))
                v31:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 473
                    -- upvalues: v31 (copy)
                    v31:DoCleaning()
                end))
            end

            return
        end

        v31:DoCleaning()
    end

    return nil
end

function self.getPlayingEmote(_, p30) -- line: 478
    local Character = p30.Character

    if Character then
        return Character:GetAttribute("PlayingEmote")
    end
end

function self.setupLocalEmoteCamera(p31, p32) -- line: 484
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy)
    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() ~= 0 then
        return nil
    end

    p31:cleanupLocalEmoteCamera()

    local LocalPlayer = Players.LocalPlayer
    local CameraMode, CameraMinZoomDistance, CameraMaxZoomDistance = LocalPlayer.CameraMode, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance
    local v42 = Maid.new()

    p31.localEmoteCameraMaid = v42
    LocalPlayer.CameraMode = Enum.CameraMode.Classic
    LocalPlayer.CameraMaxZoomDistance = math.max(8, CameraMaxZoomDistance)
    LocalPlayer.CameraMinZoomDistance = 8
    KnitClient.Controllers.CameraController:setZoom(8)
    v42:GiveTask(function() -- line: 499
        -- upvalues: p31 (copy), LocalPlayer (copy), CameraMode (copy), CameraMinZoomDistance (copy), CameraMaxZoomDistance (copy), v42 (copy), KnitClient (copy)
        LocalPlayer.CameraMinZoomDistance = 0
        LocalPlayer.CameraMaxZoomDistance = math.max(CameraMaxZoomDistance, CameraMinZoomDistance)
        LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
        LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
        LocalPlayer.CameraMode = CameraMode

        if CameraMode ~= Enum.CameraMode.LockFirstPerson then
            KnitClient.Controllers.CameraController:setZoom((math.min(CameraMinZoomDistance, 0.5)))
        end

        if p31.localEmoteCameraMaid == v42 then
            p31.localEmoteCameraMaid = nil
        end
    end)
    p32:GiveTask(v42)
end

function self.cleanupLocalEmoteCamera(p33) -- line: 514
    local localEmoteCameraMaid = p33.localEmoteCameraMaid

    if localEmoteCameraMaid ~= nil then
        localEmoteCameraMaid:DoCleaning()
    end

    p33.localEmoteCameraMaid = nil
end

function self.disableSameEmotePrompts(p34, _, p36) -- line: 521
    -- upvalues: Players (copy)
    for v43, v44 in p34.joinEmotePromptMap do
        local PlayerByUserId = Players:GetPlayerByUserId(v43)

        if PlayerByUserId and p34:getPlayingEmote(PlayerByUserId) == p36 then
            v44.Enabled = false
        end
    end
end

function self.setupEmoteJoinPrompt(p37, p38, p39) -- line: 537
    -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), KeybindDefaults (copy), EmoteMeta (copy)
    local UserId = if p38 then p38.UserId else Players.LocalPlayer.UserId
    local v45 = p37.joinEmotePromptMaid[UserId] or Maid.new()

    v45:DoCleaning()

    local v46 = EmoteMeta[p39]
    local v47 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v47 ~= nil then
        keyboard = v47.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Emote
        end
    else
        keyboard = v47
    end

    local v48 = keyboard or KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.Interact

    if v47 ~= nil then
        v47 = v47.gamepad

        if v47 ~= nil then
            v47 = v47.controlActions.Emote
        end
    end

    local v49 = v47 or KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.Emote
    local v50 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        ObjectText = "Join!",
        RequiresLineOfSight = false,
        MaxActivationDistance = 10,
        HoldDuration = 0.2,
        Parent = p38.Character,
        ActionText = v46.name,
        ClickablePrompt = DeviceUtil.isMobileControls(),
        KeyboardKeyCode = v48,
        GamepadKeyCode = v49
    })

    v45:GiveTask(v50)
    p37.joinEmotePromptMap[UserId] = v50
    v45:GiveTask(function() -- line: 580
        -- upvalues: p37 (copy), UserId (copy)
        p37.joinEmotePromptMap[UserId] = nil
    end)

    local connection = v50.Triggered:Connect(function(_) -- line: 583
        -- upvalues: p37 (copy), p38 (copy), p39 (copy)
        p37:emote(p39, p38)
    end)

    if p37:getPlayingEmote(Players.LocalPlayer) == p39 then
        v50.Enabled = false
    end

    v45:GiveTask(connection)
    p37.joinEmotePromptMaid[UserId] = v45
end

function self.playEmoteAnimation(p41, p42, p43, p44, p45, p46) -- line: 594
    -- upvalues: Maid (copy), Players (copy), GameAnimationUtil (copy), default (copy)
    local v51 = Maid.new()
    local v52

    if not p44.noAutoPlayAnimation then
        local type, looped = p44.type, p44.looped

        if looped == nil then
            looped = false
        end

        local t7 = {
            looped = looped
        }
        local speed = p44.speed

        t7.speed = if speed == nil then 1 else speed

        local v53 = GameAnimationUtil:playAnimation(p43, type, t7)

        v52 = v53

        local v54 = v53 and p46

        if v54 ~= 0 and v54 == v54 and v54 then
            v53.TimePosition = p46
        end
    end

    if p44.hideItemInHand and p42 ~= -1 then
        local PlayerByUserId = Players:GetPlayerByUserId(p42)

        if PlayerByUserId then
            p41:hideItemInHand(PlayerByUserId)
        end
    end

    v51:GiveTask(function() -- line: 626
        -- upvalues: p41 (copy), p42 (copy), p45 (copy), v52 (ref), default (copy)
        local v55 = v52

        if v55 ~= nil then
            v55:Stop()
        end

        if v55 ~= nil then
            v55:Destroy()
        end

        local v56 = p41.emoteHandItemMaid[p42]

        if v56 ~= nil then
            v56:DoCleaning()
        end

        default.Client:Get("EmoteCancelled"):CallServer({
            emoteType = p45
        })

        local v57 = p41.emoteMaids[p42]

        if v57 ~= nil then
            v57:DoCleaning()
        end

        p41.emoteMaids[p42] = nil
    end)

    if v52 and not v52.Looped and not p44.disableCleanupOnAnimationEnd then
        v51:GiveTask(v52.Stopped:Connect(function() -- line: 656
            -- upvalues: v51 (copy)
            return v51:DoCleaning()
        end))
    end

    return v51
end

function self.createEmoteBeginAudioPlayers(p47, p48, p49, p50) -- line: 662
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), EmoteDisplayMeta (copy), EmoteMeta (copy), BedWarsAudioBuses (copy)
    local v58 = EmoteMeta[p48]
    local v59 = if p49 == nil then p49 else p49.Character

    if p49 then
        local v60 = p47.emoteAudioMaids[p49.UserId]

        if v60 ~= nil then
            v60:DoCleaning()
        end
    end

    local v61 = v58.soundsOnBegin or {}

    if v58.emoteDisplayType ~= nil then
        local soundsOnBegin = EmoteDisplayMeta[v58.emoteDisplayType].soundsOnBegin

        if soundsOnBegin then
            local t8 = {}
            local v62 = #t8
            local v63 = #v61

            table.move(v61, 1, v63, v62 + 1, t8)
            v61 = t8

            local v64 = v62 + v63

            table.move(soundsOnBegin, 1, #soundsOnBegin, v64 + 1, t8)
        end
    end

    local function v65(p51) -- line: 692
        -- upvalues: p47 (copy), p49 (copy), p50 (copy), v59 (copy), AudioManager (copy), BedWarsAudioBuses (copy)
        local sound = p51.sound
        local t9 = {
            rollOffMaxDistance = 30,
            position = if v59 then v59:GetPivot().Position else nil,
            parent = if v59 then v59.PrimaryPart else nil
        }
        local config = p51.config

        if type(config) == "table" then
            for v66, v67 in config do
                t9[v66] = v67
            end
        end

        local config2 = p51.config

        if config2 ~= nil then
            config2 = config2.volumeMultiplier
        end

        t9.volumeMultiplier = if config2 == nil then 0.5 else config2
        t9.bus = BedWarsAudioBuses.EMOTE_MUSIC

        local v68 = AudioManager:playAudioPlayer(sound, t9)

        if p49 then
            p47.emoteAudioPlayerMap[p49] = v68

            local v69

            if p50 then
                v69 = p47.emoteAudioPlayerMap[p50]

                if v69 ~= nil then
                    v69 = v69.TimePosition
                end

                if v69 ~= 0 and v69 == v69 and v69 then
                    v68.TimePosition = v69
                end
            end
        end

        return v68
    end

    local t10 = {}
    local n3 = 0

    for v70, v71 in v61 do
        local v72 = v65(v71, v70 - 1, v61)

        if v72 ~= nil then
            n3 += 1
            t10[n3] = v72
        end
    end

    if t10 then
        local UserId = if p49 then p49.UserId else Players.LocalPlayer.UserId
        local v73 = Maid.new()

        v73:GiveTask(function() -- line: 752
            -- upvalues: t10 (copy)
            local function v74(p52) -- line: 753
                p52:Stop()
                p52:Destroy()
            end

            for v75, v76 in t10 do
                local _ = v75 - 1

                v76:Stop()
                v76:Destroy()
            end
        end)
        p47.emoteAudioMaids[UserId] = v73
    end

    return t10
end

function self.createEmoteEndAudioPlayers(_, p54, p55) -- line: 765
    -- upvalues: AudioManager (copy), EmoteDisplayMeta (copy), EmoteMeta (copy), BedWarsAudioBuses (copy)
    local v77 = EmoteMeta[p54]
    local Character = p55.Character

    if not Character then
        return nil
    end

    local v78 = v77.soundsOnEnd or {}

    if v77.emoteDisplayType ~= nil then
        local soundsOnEnd = EmoteDisplayMeta[v77.emoteDisplayType].soundsOnEnd

        if soundsOnEnd then
            local t11 = {}
            local v79 = #t11
            local v80 = #v78

            table.move(v78, 1, v80, v79 + 1, t11)
            v78 = t11

            local v81 = v79 + v80

            table.move(soundsOnEnd, 1, #soundsOnEnd, v81 + 1, t11)
        end
    end

    local function v82(p56) -- line: 786
        -- upvalues: Character (copy), AudioManager (copy), BedWarsAudioBuses (copy)
        return if p56.sound ~= "" then AudioManager:playAudioPlayer(p56.sound, {
            rollOffMaxDistance = 30,
            volumeMultiplier = 0.5,
            position = Character:GetPivot().Position,
            parent = Character.PrimaryPart,
            bus = BedWarsAudioBuses.EMOTE_MUSIC
        }) else nil
    end

    local t12 = {}
    local n4 = 0

    for v83, v84 in v78 do
        local v85 = v82(v84, v83 - 1, v78)

        if v85 ~= nil then
            n4 += 1
            t12[n4] = v85
        end
    end

    return t12
end

function self.preloadEmote(_) -- line: 812
    -- upvalues: preloadImages (copy), v1 (copy), ContentProvider (copy), ClientStore (copy), GameAnimationUtil (copy), EmoteMeta (copy)
    local selectedEmotes = ClientStore:getState().Locker.selectedEmotes
    local v86 = v1.values(selectedEmotes)

    local function v87(p58) -- line: 815
        -- upvalues: preloadImages (copy), ContentProvider (copy), GameAnimationUtil (copy), EmoteMeta (copy)
        local v88 = EmoteMeta[p58]

        if not v88 then
            return nil
        end

        if v88.image ~= nil then
            preloadImages({ v88.image })
        end

        task.spawn(function() -- line: 823
            -- upvalues: v88 (copy), ContentProvider (copy), GameAnimationUtil (copy)
            if v88.animation then
                ContentProvider:PreloadAsync({ GameAnimationUtil:getAnimation(v88.animation.type) })
            end
        end)
    end

    for v89, v90 in v86 do
        v87(v90, v89 - 1, v86)
    end
end

function self.playEmoteShowcase(p59, p60) -- line: 833
    p59.activeEmoteShowcaseAudioPlayers = p59:createEmoteBeginAudioPlayers(p60)
end

function self.stopEmoteShowcase(p61) -- line: 836
    local activeEmoteShowcaseAudioPlayers = p61.activeEmoteShowcaseAudioPlayers

    if not activeEmoteShowcaseAudioPlayers then
        return
    end

    local function v91(p62) -- line: 839
        p62:Stop()
        p62:Destroy()
    end

    for v92, v93 in activeEmoteShowcaseAudioPlayers do
        local _ = v92 - 1

        v93:Stop()
        v93:Destroy()
    end

    p61.activeEmoteShowcaseAudioPlayers = nil
end

function self.hideItemInHand(p63, p64) -- line: 849
    -- upvalues: Maid (copy), EntityUtil (copy)
    local v94 = Maid.new()
    local v95 = EntityUtil:getEntity(p64)

    if v95 ~= nil then
        v95 = v95:getHandItemInstanceFromCharacter()
    end

    local t13 = {}
    local n5 = 0

    for _ in t13 do
        n5 += 1
    end

    if n5 == 0 and v95 ~= nil then
        for v96, descendant in (v95:GetDescendants()) do
            local _ = v96 - 1

            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                t13[descendant] = descendant.Transparency
                descendant.Transparency = 1
            end
        end
    end

    v94:GiveTask(function() -- line: 881
        -- upvalues: v95 (ref), t13 (copy)
        if v95 ~= nil then
            for v97, descendant in (v95:GetDescendants()) do
                local _ = v97 - 1

                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    local v98 = t13[descendant]

                    if v98 ~= nil then
                        descendant.Transparency = v98
                    end
                end
            end
        end

        table.clear(t13)
    end)
    p63.emoteHandItemMaid[p64.UserId] = v94
end

function self.canEmote(p65) -- line: 904
    -- upvalues: KnitClient (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        return p65.emoteAllowed
    end

    local MatchController = KnitClient.Controllers.MatchController

    if not MatchController then
        return false
    end

    local v99 = MatchController:getQueueMeta()

    if v99 and v99.disableEmotes == true then
        return false
    end

    return p65.emoteAllowed
end

function self.setCanEmote(p66, p67) -- line: 919
    p66.emoteAllowed = p67
end

KnitClient.CreateController(self.new())

return nil
