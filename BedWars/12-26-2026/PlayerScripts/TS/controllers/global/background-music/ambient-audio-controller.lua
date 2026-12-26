-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "AmbientAudioController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AmbientAudioController"
    p1.activeAudioPlaybacks = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    local v3 = GameSound.WIND_AMBIENCE

    if PlaceUtil.isLobbyServer() then
        v3 = GameSound.FOREST_AMBIENCE
    end

    if PlaceUtil.isAfkServer() then
        v3 = nil
    end

    task.spawn(function() -- line: 39
        -- upvalues: p2 (copy), v3 (ref)
        if v3 ~= "" and v3 then
            p2:startAmbience(v3)
        end
    end)
end

function self.startAmbience(p3, p4) -- line: 45
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy)
    p3:stopAmbience(p4)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = { p4 }
    })

    local v5 = AudioManager:playAudio(p4, {
        fadeInTime = 2,
        looped = true,
        category = AudioCategory.AMBIENCE
    })

    p3.activeAudioPlaybacks[p4] = v5

    local v6 = v5:getAudioPlayer()

    if v6 then
        v6.Name = "AmbientAudioController"
    end

    local v7 = Maid.new()

    v7:GiveTask(function() -- line: 64
        -- upvalues: p3 (copy), p4 (copy), v5 (copy)
        if p3.activeAudioPlaybacks[p4] == v5 then
            p3:stopAmbience(p4)
        end
    end)

    return v7
end

function self.stopAmbience(p5, p6, p7) -- line: 73
    -- upvalues: AudioManager (copy)
    local v8 = if p7 == nil then 2 else p7

    if p6 ~= nil then
        local v11 = p5.activeAudioPlaybacks[p6]

        if v11 then
            p5.activeAudioPlaybacks[p6] = nil

            if v8 > 0 then
                AudioManager:tweenAudioVolume(v11, 0, v8)
            end

            task.delay(v8, function() -- line: 89
                -- upvalues: v11 (copy)
                v11:Stop()
                v11:Destroy()
            end)
        end
    else
        for v9, v10 in p5.activeAudioPlaybacks do
            p5.activeAudioPlaybacks[v9] = nil

            if v8 > 0 then
                AudioManager:tweenAudioVolume(v10, 0, v8)
            end

            task.delay(v8, function() -- line: 101
                -- upvalues: v10 (copy)
                v10:Stop()
                v10:Destroy()
            end)
        end
    end
end

KnitClient.CreateController(self.new())

return nil
