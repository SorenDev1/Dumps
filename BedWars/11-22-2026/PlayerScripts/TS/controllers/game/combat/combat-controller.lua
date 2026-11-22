-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, RandomUtil = out.AudioCategory, out.AudioManager, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network")
local EntityDamageEventZap, EntityDeathEventZap = network.EntityDamageEventZap, network.EntityDeathEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MultiKillConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "multi-kill-constants").MultiKillConstants
local getAssetIdFromEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "audio-asset-encoding").getAssetIdFromEncoding
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "CombatController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "CombatController"
    p1.killSounds = {
        GameSound.PLAYER_KILL_1,
        GameSound.PLAYER_KILL_2,
        GameSound.PLAYER_KILL_3,
        GameSound.PLAYER_KILL_4,
        GameSound.PLAYER_KILL_5,
        GameSound.PLAYER_KILL_6
    }
    p1.multiKillLoops = {
        GameSound.PLAYER_MULTIKILL_LOOP_2,
        GameSound.PLAYER_MULTIKILL_LOOP_3,
        GameSound.PLAYER_MULTIKILL_LOOP_4,
        GameSound.PLAYER_MULTIKILL_LOOP_5,
        GameSound.PLAYER_MULTIKILL_LOOP_6
    }
    p1.attackIndicatorSounds = {
        GameSound.ATTACK_INDICATOR_1,
        GameSound.ATTACK_INDICATOR_2,
        GameSound.ATTACK_INDICATOR_3
    }
    p1.damageSounds = {
        GameSound.DAMAGE_1,
        GameSound.DAMAGE_2,
        GameSound.DAMAGE_3
    }
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), make (copy), Players (copy), Workspace (copy), EntityDamageEventZap (copy), ClientStore (copy), MultiKillConstants (copy), getAssetIdFromEncoding (copy), EntityUtil (copy), QueueMeta (copy), GameSound (copy)
    EntityDamageEventZap.On(function(p3, _, _, _, _, _, _, _, _, _, _, _, p15, _) -- line: 47
        -- upvalues: make (copy), Workspace (copy), ClientStore (copy), EntityUtil (copy), QueueMeta (copy)
        local queueType = ClientStore:getState().Game.queueType

        if queueType and QueueMeta[queueType].disableDamageHighlight or p15 then
            return nil
        end

        debug.profilebegin("damage-highlight")

        local v3 = EntityUtil:getEntity(p3)
        local _DamageHighlight_, t4

        if v3 then
            local v4 = v3:getInstance()

            if v4.PrimaryPart and (v4:GetPrimaryPartCFrame().Position - Workspace.CurrentCamera.CFrame.Position).Magnitude <= 200 then
                _DamageHighlight_ = v4:FindFirstChild("_DamageHighlight_")
                t4 = {}
                t4[1] = _DamageHighlight_

                if not _DamageHighlight_ then
                    _DamageHighlight_ = make("Highlight", {
                        Name = "_DamageHighlight_",
                        OutlineTransparency = 1,
                        FillTransparency = 0.4,
                        Parent = v4,
                        FillColor = Color3.fromRGB(255, 0, 0),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    })
                    t4[1] = _DamageHighlight_
                end

                _DamageHighlight_.Enabled = true
                task.delay(0.2, ((function(p17)
                    return function() -- line: 76
                        -- upvalues: p17 (copy)
                        local v5 = p17[1]

                        if v5 ~= nil then
                            v5 = v5.Parent
                        end

                        if v5 then
                            p17[1].Enabled = false
                        end
                    end
                end)(t4)))
            end
        end

        debug.profileend()
    end)
    EntityDamageEventZap.On(function(p18, _, _, _, p22, _, _, p25, _, p27, p28, _, _, _) -- line: 90
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), getAssetIdFromEncoding (copy), GameSound (copy)
        if p22 == Players.LocalPlayer.Character then
            AudioManager:playAudio(RandomUtil.fromList(unpack(p2.attackIndicatorSounds)))
        end

        local v7 = p18 == Players.LocalPlayer.Character

        if not (p18.PrimaryPart or v7) then
            return nil
        end

        local v8

        if p27 ~= 0 and p27 == p27 and p27 then
            local v9 = getAssetIdFromEncoding(p27)

            v8 = v9 ~= "" and v9 or nil
        else
            v8 = RandomUtil.fromList(unpack(p2.damageSounds))
        end

        local v10 = if p25 == nil then p25 else p25.swingTimeRatio

        if v10 ~= nil and v10 >= 0.9 then
            v8 = GameSound.DAMAGE_HIT_HARD
        end

        local v11

        if p28 ~= nil then
            local function v12(p32) -- line: 117
                -- upvalues: getAssetIdFromEncoding (copy)
                return getAssetIdFromEncoding(p32)
            end

            v11 = {}

            local n1 = 0

            for v13, v14 in p28 do
                local _ = v13 - 1
                local v15 = getAssetIdFromEncoding(v14)

                if v15 ~= nil then
                    n1 += 1
                    v11[n1] = v15
                end
            end
        else
            v11 = p28
        end

        if v11 == nil then
            v11 = {}
        end

        local t5 = {
            v8
        }
        local v16 = #t5

        table.move(v11, 1, #v11, v16 + 1, t5)

        for _, v17 in t5 do
            if v17 ~= "" and v17 then
                local PrimaryPart

                if not v7 then
                    PrimaryPart = p18.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                end

                local t6 = {
                    position = PrimaryPart
                }

                t6.category = AudioCategory.GAMEPLAY
                AudioManager:playAudio(v17, t6)
            end
        end
    end)
    p2:onEntityDeath(function(p33) -- line: 162
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), MultiKillConstants (copy)
        if p2.killSounds and not p33.noKillSound then
            if p33.fromEntity and p33.fromEntity == Players.LocalPlayer.Character then
                local multiKillCount = p33.multiKillCount

                if multiKillCount == nil then
                    multiKillCount = 1
                end

                local v20 = math.min(multiKillCount - 1, #p2.killSounds - 1)

                AudioManager:playAudio(p2.killSounds[v20 + 1])

                local v23 = math.min(multiKillCount - 2, #p2.multiKillLoops - 1)

                if v23 >= 0 then
                    local v24 = AudioManager:playAudio(p2.multiKillLoops[v23 + 1], {
                        looped = true
                    })

                    if p2.activeMultiKillLoopAudioPlayback then
                        p2.activeMultiKillLoopAudioPlayback:Stop()
                        p2.activeMultiKillLoopAudioPlayback:Destroy()
                    end

                    p2.activeMultiKillLoopAudioPlayback = v24
                    task.delay(MultiKillConstants.MULTI_KILL_EXPIRATION_TIME_SEC, function() -- line: 184
                        -- upvalues: v24 (copy), p2 (copy), AudioManager (copy)
                        if not v24 then
                            return nil
                        end

                        if p2.activeMultiKillLoopAudioPlayback ~= v24 then
                            return
                        end

                        AudioManager:tweenAudioVolume(v24, 0, 1)
                        task.delay(1.5, function() -- line: 190
                            -- upvalues: v24 (copy)
                            v24:Stop()
                            v24:Destroy()
                        end)
                        p2.activeMultiKillLoopAudioPlayback = nil
                    end)
                end
            end

            return
        end

        return nil
    end)
end

function self.onEntityDeath(_, p35) -- line: 201
    -- upvalues: EntityDeathEventZap (copy)
    return EntityDeathEventZap.On(function(p36) -- line: 202
        -- upvalues: p35 (copy)
        return p35(p36)
    end)
end

function self.setKillSounds(p37, p38) -- line: 206
    p37.killSounds = p38
end

return {
    CombatController = KnitClient.CreateController(self.new())
}
