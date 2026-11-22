-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    Color3.fromRGB(255, 171, 0),
    Color3.fromRGB(245, 163, 38),
    Color3.fromRGB(224, 171, 46),
    Color3.fromRGB(237, 186, 71)
}
local t2 = {
    ColorUtil.hexColor(65280),
    ColorUtil.hexColor(59391),
    ColorUtil.hexColor(65313),
    ColorUtil.hexColor(9573)
}
local t3 = {
    ColorUtil.hexColor(14021119),
    ColorUtil.hexColor(2498925),
    ColorUtil.hexColor(11206655),
    ColorUtil.hexColor(2502500)
}
local v1 = ColorUtil.hexColor(45122)
local v2 = ColorUtil.hexColor(7704721)
local t4 = {
    0, 0.442, 0.692, 1
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "PoisonFogEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PoisonFogEffectController"
    p1.maid = Maid.new()
    p1.poisonCountdownMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: AudioManager (copy), KnitController (copy), default2 (copy), GameSound (copy), t1 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("HalloweenPoisonWarning"):Connect(function() -- line: 41
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy), t1 (copy)
        AudioManager:playAudio(GameSound.COUNTDOWN_GAMESTART, {
            volumeMultiplier = 1
        })
        p2:changeColors({
            layer1 = t1,
            layer3 = Color3.fromRGB(227, 145, 26)
        }, {
            layer1 = t1,
            layer3 = Color3.fromRGB(227, 145, 26)
        })
    end)
    default2.Client:Get("SetHalloweenPoisonEnabled"):Connect(function(p3) -- line: 53
        -- upvalues: p2 (copy)
        if p3 then
            p2:enablePoison()
        else
            p2:disablePoisonEffect()
        end
    end)
end

function self.enablePoisonCountdownSound(p4, p5) -- line: 61
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v5 = p5

    if p5 == nil then
        v5 = 1
    end

    p4.poisonCountdownMaid:DoCleaning()

    local v6 = true

    p4.poisonCountdownMaid:GiveTask(function() -- line: 67
        -- upvalues: v6 (ref)
        v6 = false
    end)
    task.spawn(function() -- line: 70
        -- upvalues: v5 (ref), v6 (ref), AudioManager (copy), GameSound (copy)
        repeat
            AudioManager:playAudio(GameSound.COUNTDOWN_TICK)

            local v7 = task.wait(v5)

            if v7 ~= 0 and v7 == v7 then
                v7 = v7 and v6
            end
        until v7 == 0 or v7 ~= v7 or not v7
    end)
end

function self.enablePoison(p6) -- line: 82
    -- upvalues: AudioManager (copy), GameSound (copy), t2 (copy), v1 (copy)
    p6.poisonCountdownMaid:DoCleaning()
    AudioManager:playAudio(GameSound.LUNAR_VENOM_INFECTION)
    p6.poisonAudioPlayback = AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_FOG_LOOP, {
        looped = true
    })
    p6:changeColors({
        layer1 = t2,
        layer3 = v1
    }, {
        layer1 = t2,
        layer3 = v1
    })
end

function self.disablePoisonEffect(p7) -- line: 96
    -- upvalues: AudioManager (copy), t2 (copy), t3 (copy), v1 (copy), v2 (copy)
    local poisonAudioPlayback = p7.poisonAudioPlayback

    if poisonAudioPlayback then
        AudioManager:tweenAudioVolume(poisonAudioPlayback, 0, 0.5)
        task.delay(0.5, function() -- line: 101
            -- upvalues: p7 (copy), poisonAudioPlayback (copy)
            if p7.poisonAudioPlayback ~= poisonAudioPlayback then
                return nil
            end

            local poisonAudioPlayback2 = p7.poisonAudioPlayback

            if poisonAudioPlayback2 ~= nil then
                poisonAudioPlayback2:Stop()
            end

            local poisonAudioPlayback3 = p7.poisonAudioPlayback

            if poisonAudioPlayback3 ~= nil then
                poisonAudioPlayback3:Destroy()
            end

            p7.poisonAudioPlayback = nil
        end)
    end

    p7:changeColors({
        layer1 = t2,
        layer3 = v1
    }, {
        layer1 = t3,
        layer3 = v2
    })
end

function self.changeColors(p8, p9, p10) -- line: 124
    -- upvalues: Linear (copy), default (copy), t4 (copy)
    local v8 = game.Workspace:FindFirstChild("skeleton_boss") or game.Workspace:FindFirstChild("halloween_boss")

    if v8 ~= nil then
        v8 = v8:FindFirstChild("Assets")

        if v8 ~= nil then
            v8 = v8:FindFirstChild("Scenery")

            if v8 ~= nil then
                v8 = v8:FindFirstChild("BossMist")
            end
        end
    end

    if not v8 then
        warn("Couldn't find mist.")

        return nil
    end

    p8.maid:DoCleaning()

    local MistLayer1 = v8:FindFirstChild("MistLayer1")

    if MistLayer1 ~= nil then
        MistLayer1 = MistLayer1:FindFirstChild("Mist1")

        if MistLayer1 ~= nil then
            MistLayer1 = MistLayer1:FindFirstChild("Beam")
        end
    end

    local MistLayer3 = v8:FindFirstChild("MistLayer3")

    if MistLayer3 ~= nil then
        MistLayer3 = MistLayer3:FindFirstChild("Mist1")

        if MistLayer3 ~= nil then
            MistLayer3 = MistLayer3:FindFirstChild("Beam")
        end
    end

    local v9 = default(0.5, Linear, function(p11) -- line: 157
        -- upvalues: p9 (copy), p10 (copy), MistLayer1 (ref), MistLayer3 (ref), t4 (copy)
        local v10 = MistLayer1

        if MistLayer1 ~= nil then
            v10 = MistLayer1.Parent
        end

        if v10 then
            local layer1 = p9.layer1
            local v11 = table.create(#layer1)

            for v12, v13 in layer1 do
                local v14 = v12 - 1

                v11[v12] = ColorSequenceKeypoint.new(t4[v14 + 1], v13:Lerp(p10.layer1[v14 + 1], p11))
            end

            MistLayer1.Color = ColorSequence.new(v11)
        end

        local v15 = MistLayer3

        if MistLayer3 ~= nil then
            v15 = MistLayer3.Parent
        end

        if v15 then
            MistLayer3.Color = ColorSequence.new(p9.layer3:Lerp(p10.layer3, p11))
        end
    end)

    p8.maid:GiveTask(function() -- line: 183
        -- upvalues: v9 (copy)
        return v9:Cancel()
    end)
end

KnitClient.CreateController(self.new())

return nil
