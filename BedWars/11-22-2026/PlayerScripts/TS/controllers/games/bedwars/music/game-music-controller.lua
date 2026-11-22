-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BackgroundMusicPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "background-music-priority").BackgroundMusicPriority
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-music")
local GameMusicAction, GameMusicConfig = v1.GameMusicAction, v1.GameMusicConfig
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "GameMusicController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy), GameMusicConfig (copy)
    KnitController.constructor(p1)
    p1.Name = "GameMusicController"
    p1.isPlaying = false
    p1.musicPlaylist = GameMusicConfig.EARLY_GAME_PLAYLIST
    p1.autoPlayer = true
    p1.pendingAction = nil
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), BackgroundMusicPriority (copy), GameMusicAction (copy), GameMusicConfig (copy)
    KnitController.KnitStart(p2)
    p2:startMusic()
    default.Client:OnEvent("BedwarsSuddenDeath", function(_) -- line: 37
        -- upvalues: p2 (copy), KnitClient (copy), BackgroundMusicPriority (copy), GameMusicConfig (copy)
        KnitClient.Controllers.BackgroundMusicController:startMusic(GameMusicConfig.LATE_GAME_PLAYLIST[1].soundId, BackgroundMusicPriority.CUSTOM)
        p2:setPlaylist(GameMusicConfig.LATE_GAME_PLAYLIST)
    end)
    default.Client:OnEvent("PlayGameMusic", function(p4) -- line: 43
        -- upvalues: KnitClient (copy), BackgroundMusicPriority (copy)
        if p4.waitForActiveTrackToEnd then
            KnitClient.Controllers.BackgroundMusicController:slowStopMusic(function() -- line: 45
                -- upvalues: p4 (copy), KnitClient (copy), BackgroundMusicPriority (copy)
                KnitClient.Controllers.BackgroundMusicController:startMusic(p4.soundId, p4.priority or BackgroundMusicPriority.CUSTOM)
            end)
        else
            KnitClient.Controllers.BackgroundMusicController:startMusic(p4.soundId, p4.priority or BackgroundMusicPriority.CUSTOM)
        end
    end)
    ClientSyncEvents.BackgroundMusicStopped:connect(function(p5) -- line: 52
        -- upvalues: p2 (copy), KnitClient (copy), GameMusicAction (copy)
        local oldSoundId = p5.oldSoundId
        local v4 = if oldSoundId == "" or not oldSoundId then oldSoundId else p2:isPlaylistMusic(oldSoundId)

        if v4 ~= "" and v4 then
            local v6 = KnitClient.Controllers.BackgroundMusicController:getActiveTrack()
            local v5 = false

            if v6 then
                if v6 ~= nil then
                    v6 = v6.Asset
                end

                v5 = p2:isPlaylistMusic(v6)
            end

            if not v5 then
                p2.isPlaying = false
            end

            if p2.pendingAction == GameMusicAction.SWITCHING_TRACKS then
                local t4 = if oldSoundId ~= "" and oldSoundId then { oldSoundId } else nil

                p2:startMusic(t4)
            end

            if p2.pendingAction then
                p2.pendingAction = nil
            end

            return nil
        end

        task.delay(2, function() -- line: 84
            -- upvalues: p2 (copy), KnitClient (copy)
            if not KnitClient.Controllers.BackgroundMusicController:getActiveTrack() then
                p2:startMusic(nil, {
                    fadeInTime = 5
                })
            end
        end)
    end)

    local n1 = 0

    task.spawn(function() -- line: 103
        -- upvalues: p2 (copy), n1 (ref), KnitClient (copy), GameMusicAction (copy)
        repeat
            local v7 = p2.autoPlayer and task.wait(50 + math.random() * 10)
            local v8 = false
            local v9 = false
            local v10 = false
            local v11 = false
            local v12 = false
            local v13 = false

            if v7 == 0 then
                v13 = true
            else
                v8 = true
            end

            if v8 then
                if v7 == v7 then
                    v9 = true
                else
                    v13 = true
                end
            end

            v8 = false

            if v9 then
                if v7 then
                    v8 = true
                else
                    v13 = true
                end
            end

            v9 = false

            if v8 then
                if p2.pendingAction then
                    v13 = false
                else
                    v9 = true
                end
            end

            v8 = false

            local v14, v15

            if v9 then
                v14 = KnitClient.Controllers.BackgroundMusicController:getActiveTrack()

                if v14 then
                    v8 = true
                else
                    v15 = v14
                    v10 = true
                end
            end

            v9 = false

            local v16, v17

            if v8 then
                v16 = p2

                if v14 ~= nil then
                    v9 = true
                else
                    v17 = v14
                    v11 = true
                end
            end

            v8 = false

            if v9 then
                v17 = v14.Asset
                v11 = true
            end

            v9 = false

            if v11 then
                v15 = not v16:isPlaylistMusic(v17)
                v10 = true
            end

            v11 = false

            if v10 then
                if v15 then
                    v13 = false
                else
                    v11 = true
                end
            end

            v10 = false

            local v18, v19

            if v11 then
                v18 = math.random()
                v19 = n1 * 0.1 + 0.35

                if v18 < 0.2 then
                    v9 = true
                else
                    v10 = true
                end
            end

            v11 = false

            if v10 then
                if v18 < v19 + 0.2 then
                    v8 = true
                else
                    v11 = true
                end
            end

            v10 = false

            if v11 then
                n1 += 1
                v13 = false
            end

            v11 = false

            if v8 then
                if p2.isPlaying then
                    v11 = true
                else
                    v10 = true
                end
            end

            v8 = false

            if v11 then
                if #p2.musicPlaylist > 1 then
                    v8 = true
                else
                    v10 = true
                end
            end

            v11 = false

            if v10 then
                if p2.isPlaying then
                    v12 = true
                else
                    v11 = true
                end
            end

            if v11 then
                p2:setAction(GameMusicAction.SWITCHING_TRACKS)
                v12 = true
                p2:startMusic()
            end

            v11 = false

            if v8 then
                p2:setAction(GameMusicAction.SWITCHING_TRACKS)
                v12 = true
                KnitClient.Controllers.BackgroundMusicController:slowStopMusic()
            end

            if v12 then
                n1 = 0
                v13 = false
            end

            v12 = false

            if v9 then
                if p2.isPlaying then
                    v12 = true
                else
                    v11 = true
                end
            end

            if v12 then
                p2:setAction(GameMusicAction.GOING_TO_SILENCE)
                v11 = true
                KnitClient.Controllers.BackgroundMusicController:slowStopMusic()
            end

            if v11 then
                n1 = 3
                v13 = false
            end
        until v13
    end)
end

function self.startMusic(p6, p7, p8) -- line: 154
    -- upvalues: RandomUtil (copy), KnitClient (copy), BackgroundMusicPriority (copy)
    local musicPlaylist = p6.musicPlaylist
    local t5 = {}
    local n2 = 0

    for v20, v21 in musicPlaylist do
        local _ = v20 - 1
        local v22

        if p7 ~= nil then
            local soundId = v21.soundId

            v22 = table.find(p7, soundId) ~= nil
        else
            v22 = p7
        end

        if not v22 == true then
            n2 += 1
            t5[n2] = v21
        end
    end

    local v23 = RandomUtil.fromList(unpack(RandomUtil.shuffleArray(t5)))
    local BackgroundMusicController = KnitClient.Controllers.BackgroundMusicController
    local soundId = v23.soundId
    local DEFAULT = BackgroundMusicPriority.DEFAULT
    local t6 = {
        stopMusicFadeOutTime = 0,
        volumeMultiplier = v23.volumeMultiplier
    }

    t6.fadeInTime = if p8 == nil then p8 else p8.fadeInTime

    local v24 = BackgroundMusicController:startMusic(soundId, DEFAULT, t6)

    p6.isPlaying = true
    p6.pendingAction = nil

    return v24
end

function self.stopMusic(_) -- line: 194
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.BackgroundMusicController:stopMusic()
end

function self.setPlaylist(p10, p11) -- line: 197
    p10.musicPlaylist = p11
end

function self.addToPlaylist(p12, p13) -- line: 200
    local t7 = {}
    local v25 = #t7
    local musicPlaylist = p12.musicPlaylist
    local v26 = #musicPlaylist

    table.move(musicPlaylist, 1, v26, v25 + 1, t7)

    local v27 = v25 + v26

    table.move(p13, 1, #p13, v27 + 1, t7)
    p12.musicPlaylist = t7
end

function self.enableAutoplayer(p14) -- line: 210
    p14.autoPlayer = true
end

function self.disableAutoplayer(p15) -- line: 213
    p15.autoPlayer = false
end

function self.setAction(p16, p17) -- line: 216
    p16.pendingAction = p17
end

function self.isPlaylistMusic(p18, p19) -- line: 219
    local v28

    for v29, v30 in p18.musicPlaylist do
        local _ = v29 - 1

        if v30.soundId == p19 == true then
            v28 = v30
            break
        end

        v28 = nil
    end

    return v28 ~= nil
end

KnitClient.CreateController(self.new())

return nil
