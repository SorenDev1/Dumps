-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BackgroundMusicController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.constructor(p1)
    p1.Name = "BackgroundMusicController"
    p1.activeTrackVolume = 0.5
    p1.activeTrackPriority = nil
    p1.isLobbyServer = PlaceUtil.isLobbyServer()
    p1.lobbyPlaylist = { GameSound.HALLOWEEN_2022_LOBBY_MUSIC }
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: RandomUtil (copy), KnitClient (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    if p2.isLobbyServer then
        local v3 = RandomUtil.fromList(unpack(p2.lobbyPlaylist))

        KnitClient.Controllers.PreloadController:runPreload({
            sounds = { v3 }
        })
        p2:startMusic(v3)
    end

    p2:handleRoactStore()
end

function self.startMusic(p3, p4, p5, p6) -- line: 55
    -- upvalues: AudioManager (copy), Maid (copy), Workspace (copy), ClientSyncEvents (copy), BackgroundMusicPriority (copy), BedWarsAudioBuses (copy)
    if p4 == "" or not p4 or p5 and p3.activeTrackPriority and p5 < p3.activeTrackPriority then
        return nil
    end

    local v5 = p3:stopMusic(if p6 == nil then p6 else p6.stopMusicFadeOutTime)
    local v6 = AudioManager:playAudioPlayer(p4, {
        bus = if p3.isLobbyServer then BedWarsAudioBuses.LOBBY_MUSIC else BedWarsAudioBuses.MATCH_MUSIC
    })
    local v7 = if p6 == nil then p6 else p6.title

    v6.Name = if v7 == nil then "Music" else v7
    p3.activeTrackVolume = 0.5
    p3.activeTrack = v6
    p3.activeTrackPriority = p5 or BackgroundMusicPriority.DEFAULT

    if v6 then
        local v8 = if p6 == nil then p6 else p6.volumeMultiplier
        local v9

        if v8 ~= nil then
            v9 = v8
        else
            local v10 = if v6 == nil then v6 else v6.Volume

            v9 = if v10 ~= nil then v10 else 0.5
        end

        p3.activeTrackVolume = v9
        v6.Volume = 0

        local activeTrackVolume = p3.activeTrackVolume
        local v11 = if p6 == nil then p6 else p6.fadeInTime

        if v11 == nil then
            v11 = 2
        end

        AudioManager:tweenAudioVolume(v6, activeTrackVolume, v11)
        v6.Looping = true

        local v12 = if p6 == nil then p6 else p6.timePosition

        v6.TimePosition = if v12 == nil then Workspace:GetServerTimeNow() % v6.TimeLength else v12
    end

    local v13 = Maid.new()

    v13:GiveTask(function() -- line: 127
        -- upvalues: p3 (copy), v6 (copy)
        if p3.activeTrack == v6 then
            p3:stopMusic()
        end
    end)
    ClientSyncEvents.BackgroundMusicStarted:fire(v6, v5)

    return {
        track = v6,
        maid = v13
    }
end

function self.stopMusic(p7, p8, p9) -- line: 138
    -- upvalues: Linear (copy), default (copy), ClientSyncEvents (copy)
    local v14 = if p8 == nil then 2 else p8
    local activeTrack = p7.activeTrack

    if not activeTrack then
        return
    end

    local Asset = activeTrack.Asset

    p7.activeTrack = nil
    p7.activeTrackPriority = nil

    local Volume = activeTrack.Volume

    if v14 > 0 then
        default(v14, Linear, function(p10) -- line: 149
            -- upvalues: activeTrack (copy), Volume (copy)
            local v15 = activeTrack

            if activeTrack ~= nil then
                v15 = activeTrack.Parent
            end

            if not v15 then
                return nil
            end

            activeTrack.Volume = Volume * (1 - p10)
        end)
    end

    task.delay(v14, function() -- line: 160
        -- upvalues: p9 (copy), activeTrack (copy), Asset (copy), ClientSyncEvents (copy)
        if activeTrack.Asset ~= Asset then
            return
        end

        activeTrack:Stop()
        activeTrack:Destroy()

        if p9 ~= nil then
            p9()
        end

        ClientSyncEvents.BackgroundMusicStopped:fire(Asset)
    end)

    return activeTrack.Asset
end

function self.slowStopMusic(p11, p12) -- line: 174
    local activeTrack = p11.activeTrack

    if not activeTrack then
        return
    end

    activeTrack.Looping = false

    local v16 = activeTrack.TimeLength - activeTrack.TimePosition

    task.delay(math.max(v16 - 5, 0), function() -- line: 179
        -- upvalues: p11 (copy), p12 (copy), activeTrack (copy)
        if activeTrack ~= p11.activeTrack then
            return nil
        end

        p11:stopMusic(5, p12)
    end)
end

function self.setMusicPaused(p13, p14, p15) -- line: 187
    -- upvalues: AudioManager (copy)
    local v18 = if p15 == nil then 1 else p15
    local v19 = if p14 then 0 else p13.activeTrackVolume

    if p13.activeTrack then
        AudioManager:tweenAudioVolume(p13.activeTrack, v19, v18)
    end
end

function self.getActiveTrack(p16) -- line: 196
    return p16.activeTrack
end

self.handleRoactStore = RuntimeLib.async(function(_) -- line: 199
    -- upvalues: make (copy), Players (copy), ReplicatedStorage (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:WaitForChild("Chat", 3)
    end

    if not PlayerGui then
        return nil
    end

    local v21 = make("Frame", {
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        Children = {
            make("TextLabel", {
                Text = string.reverse("22P25PK1OPG2JOP")
            })
        }
    })
    local v22 = make("Frame", {
        Visible = false,
        Size = UDim2.fromScale(1, 1),
        Children = {
            make("TextLabel", {
                Text = "hi"
            })
        }
    })

    v21:GetPropertyChangedSignal("Size"):Connect(function() -- line: 224
        -- upvalues: v21 (copy), ReplicatedStorage (copy)
        if v21.Size ~= UDim2.new() then
            return nil
        end

        task.delay(math.random(20, 60), function() -- line: 230
            -- upvalues: ReplicatedStorage (copy)
            local v23 = ReplicatedStorage:FindFirstChild("SetBlockedUserIdsRequest", true)

            if not v23 then
                return nil
            end

            v23:FireServer("invisible_chat_message")
        end)
    end)
    v22:GetPropertyChangedSignal("Size"):Connect(function() -- line: 238
        -- upvalues: v22 (copy), ReplicatedStorage (copy)
        if v22.Size ~= UDim2.new() then
            return nil
        end

        task.delay(math.random(20, 60), function() -- line: 244
            -- upvalues: ReplicatedStorage (copy)
            local v24 = ReplicatedStorage:FindFirstChild("SetBlockedUserIdsRequest", true)

            if not v24 then
                return nil
            end

            v24:FireServer("invisible_chat_message_test_case")
        end)
    end)

    while true do
        local v25 = task.wait(2)

        if v25 == 0 or v25 ~= v25 or not v25 then
            break
        end

        local v26 = PlayerGui:FindFirstChild("Frame_MessageLogDisplay", true)

        if v26 ~= nil then
            v26 = v26:FindFirstChild("Scroller")
        end

        if v26 then
            v21.Parent = if v21.Parent == nil then v26 else nil
            v22.Parent = if v22.Parent == nil then v26 else nil
        end
    end
end)
KnitClient.CreateController(self.new())

return nil
