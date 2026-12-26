-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager, TimedProgressBar = out.AudioCategory, out.GameQueryUtil, out.AudioManager, out.TimedProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local InElastic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InElastic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WormholeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "wormhole", "wormhole-util").WormholeUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "WormholeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WormholeController"
    p1.wormholeChannelMaid = {}
    p1.buttonMaid = Maid.new()
    p1.assetsPreloaded = false
    p1.recallingDisabled = false
    p1.wormholeItemEnabled = false
    p1.shouldEnableWormholeAbility = false
    p1.enablingWormholeAbility = false
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: KnitClient2 (copy), SyncEventPriority (copy), ClientSyncEvents (copy), KnitController (copy), getQueueMeta (copy), default2 (copy)
    KnitController.KnitStart(p2)

    local v3, v4 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

    if v3 then
        local v5 = getQueueMeta(v4)

        p2.recallingDisabled = not not (if v5 == nil then v5 else v5.disableRecalling)

        if v5 ~= nil then
            v5 = v5.enableWormholeItem
        end

        p2.wormholeItemEnabled = not not v5
    end

    local v7 = KnitClient2.Controllers.MatchController:getCustomMatchConfig() == nil

    if p2.recallingDisabled and v7 and not p2.wormholeItemEnabled then
        return nil
    end

    p2:setupRemotes()
    p2:setupWormholeAbility()
    ClientSyncEvents.OwlNewTarget:setPriority(SyncEventPriority.HIGHEST):connect(function(p3) -- line: 83
        -- upvalues: p2 (copy)
        if p3.target then
            p2:disableWormHoleAbility()
        else
            p2:enableWormholeAbility()
        end
    end)
    default2.Client:OnEvent("MatchEndEvent", function(_) -- line: 90
        -- upvalues: p2 (copy)
        p2:disableWormHoleAbility()
    end)
end

function self.playWormholeEffect(_, p6, p7) -- line: 94
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.WormholeTeleport:Clone()

    clone.CFrame = p6
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, p7, {
        destroyAfterSec = 1
    })
end

function self.enableWormholeAbility(p8) -- line: 102
    -- upvalues: RuntimeLib (copy), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    if p8:isBaseRecallingDisabled() then
        p8:disableWormHoleAbility()

        return nil
    end

    p8.recallingDisabled = false

    if p8.wormholeItemEnabled then
        return nil
    end

    p8.shouldEnableWormholeAbility = true

    local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")

    if p8.enablingWormholeAbility or v8:getEnabledAbility(AbilityId.RECALL) then
        return nil
    end

    p8.enablingWormholeAbility = true
    p8.buttonMaid:DoCleaning()

    local v9 = false
    local v10, v11 = RuntimeLib.try(function() -- line: 119
        -- upvalues: p8 (copy), v8 (copy), v9 (ref), RuntimeLib (copy), AbilityId (copy), BedwarsImageId (copy)
        local v12 = v8:enableAbility(AbilityId.RECALL, {
            abilityType = "Recall",
            abilityButton = {
                layoutOrder = -10000,
                icon = BedwarsImageId.HOME
            }
        }):expect()

        if not p8.shouldEnableWormholeAbility or p8:isBaseRecallingDisabled() then
            v12.Destroy()
        else
            if v8:getEnabledAbility(AbilityId.RECALL) then
                p8.buttonMaid:GiveTask(v12)

                return
            end

            v9 = true
        end

        return RuntimeLib.TRY_RETURN, {}
    end, nil, function() -- line: 136
        -- upvalues: p8 (copy), v9 (ref)
        p8.enablingWormholeAbility = false

        if v9 then
            p8:enableWormholeAbility()
        end
    end)

    if v10 then
        return unpack(v11)
    end
end

function self.disableWormHoleAbility(p9) -- line: 146
    -- upvalues: Flamework (copy), AbilityId (copy)
    p9.shouldEnableWormholeAbility = false
    p9.buttonMaid:DoCleaning()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.RECALL)
    p9.recallingDisabled = true
end

function self.isBaseRecallingDisabled(_) -- line: 152
    -- upvalues: Workspace (copy)
    return Workspace:GetAttribute("RecallingDisabled") == true
end

function self.setupRemotes(p11) -- line: 155
    -- upvalues: Flamework (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), TimedProgressBar (copy), InElastic (copy), Maid (copy), src2 (copy), Players (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default2 (copy), GameSound (copy), EffectUtil (copy), WormholeUtil (copy)
    default2.Client:OnEvent("WormholeChannel", function(p12, p13) -- line: 156
        -- upvalues: p11 (copy), Flamework (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), TimedProgressBar (copy), InElastic (copy), Maid (copy), src2 (copy), Players (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy), WormholeUtil (copy)
        local Character = p12.Character

        if not Character then
            return nil
        end

        local v13 = Maid.new()

        if Character == Players.LocalPlayer.Character then
            v13:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(TimedProgressBar, {
                HideOnComplete = true,
                Size = UDim2.fromScale(1, 0.05),
                EndTime = p13,
                ProgressBarConfig = {
                    Flip = true,
                    GradientRotation = 0,
                    Title = {
                        text = "Teleporting back to base..."
                    },
                    BarGradient = ColorSequence.new(Color3.fromRGB(255, 184, 28), Color3.fromRGB(255, 209, 112))
                }
            })))
        end

        local v14 = EntityUtil:getEntity(p12)

        if v14 ~= nil then
            v14 = v14:getInstance()
        end

        if not v14 then
            return nil
        end

        local v15 = WormholeUtil.getWormholeLoopSound(v14)
        local v16 = v15 == GameSound.VOID_TITAN_RECALL_LOOP or v15 == GameSound.SPIRIT_TITAN_RECALL_LOOP
        local v17 = AudioManager:playAudio(v15, {
            looped = true,
            rollOffMaxDistance = 90,
            position = Character:GetPivot().Position,
            playbackSpeedMultiplier = v16 and 0.8 or 1,
            category = AudioCategory.EFFECTS
        })
        local v18 = GameAnimationUtil:playAnimation(p12, AnimationType.RIFT_REVIVE, {
            looped = true
        })
        local clone = WormholeUtil.getWormholeRecallEffect(v14):Clone()

        clone:PivotTo(Character:GetPivot() + Vector3.new(0, -2.8, 0))

        local Descendants = clone:GetDescendants()

        local function v19(p14) -- line: 206
            -- upvalues: GameQueryUtil (copy)
            if not p14:IsA("BasePart") then
                return
            end

            GameQueryUtil:setQueryIgnored(p14, true)
            p14.CanCollide = false
            p14.Anchored = true
        end

        for v20, v21 in Descendants do
            local _ = v20 - 1

            if v21:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v21, true)
                v21.CanCollide = false
                v21.Anchored = true
            end
        end

        clone.Parent = Workspace

        local Pulse = clone:FindFirstChild("Pulse")

        if Pulse ~= nil then
            Pulse = Pulse:FindFirstChild("Particle")
        end

        if Pulse ~= nil then
            Pulse = Pulse:FindFirstChild("PulseUp")
        end

        if not (if Pulse == nil then Pulse else Pulse:IsA("ParticleEmitter")) then
            Pulse = nil
        end

        local v22 = EntityUtil:getEntity(p12)

        if v22 ~= nil then
            v22 = v22:getInstance()
        end

        local v23 = WormholeUtil.getWormholeChannelTime(v22)
        local t5 = {
            clone
        }
        local v24 = EntityUtil:getEntity(p12)

        if v24 ~= nil then
            v24 = v24:getInstance()
        end

        EffectUtil:playEffects(t5, v24, {
            destroyAfterSec = v23
        })

        local n1 = 0
        local v25 = default(v23, InElastic, function(p15) -- line: 251
            -- upvalues: v17 (copy), Pulse (ref), n1 (ref)
            n1 += p15

            if not (n1 >= 0.1) then
                return
            end

            n1 = 0

            if v17 then
                local v26 = v17:getAudioPlayer()

                if v26 ~= nil then
                    v26 = v26.PlaybackSpeed
                end

                if v26 == nil then
                    v26 = 1
                end

                v17:setProperty("PlaybackSpeed", v26 + 0.04)
            end

            local v27 = Pulse

            if Pulse ~= nil then
                v27 = Pulse.Parent
            end

            if v27 then
                Pulse.Rate += 0.05
            end
        end)

        task.delay(v23 - 1, function() -- line: 276
        end)
        v13:GiveTask(function() -- line: 280
            -- upvalues: v17 (copy), v18 (copy), clone (copy), v25 (copy)
            if v17 ~= nil then
                v17:Stop()
            end

            if v17 ~= nil then
                v17:Destroy()
            end

            if v18 ~= nil then
                v18:Stop()
            end

            if v18 ~= nil then
                v18:Destroy()
            end

            clone:Destroy()
            v25:Cancel()
        end)
        task.delay(v23, function() -- line: 300
            -- upvalues: v17 (copy), v18 (copy), clone (copy), v25 (copy)
            if v17 ~= nil then
                v17:Stop()
            end

            if v17 ~= nil then
                v17:Destroy()
            end

            if v18 ~= nil then
                v18:Stop()
            end

            if v18 ~= nil then
                v18:Destroy()
            end

            clone:Destroy()
            v25:Cancel()
        end)
        p11.wormholeChannelMaid[p12.UserId] = v13
    end)
    default2.Client:OnEvent("WormholeChannelCancel", function(p16) -- line: 324
        -- upvalues: p11 (copy)
        local v28 = p11.wormholeChannelMaid[p16.UserId]

        if v28 ~= nil then
            v28:DoCleaning()
        end
    end)
    default2.Client:OnEvent("WormholeUse", function(p17, p18, p19) -- line: 333
        -- upvalues: p11 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), EntityUtil (copy), WormholeUtil (copy)
        local Character = p17.Character

        if not Character then
            return nil
        end

        local v29 = p11.wormholeChannelMaid[p17.UserId]

        if v29 ~= nil then
            v29:DoCleaning()
        end

        local v30 = EntityUtil:getEntity(p17)

        if v30 ~= nil then
            v30 = v30:getInstance()
        end

        if not v30 then
            return nil
        end

        if Character == Players.LocalPlayer.Character then
            AudioManager:playAudio(WormholeUtil.getWormholeSound(v30), {
                category = AudioCategory.EFFECTS
            })
        else
            local v32 = WormholeUtil.getWormholeSound(v30)

            AudioManager:playAudio(v32, {
                position = p18,
                category = AudioCategory.EFFECTS
            })
            AudioManager:playAudio(v32, {
                position = p19,
                category = AudioCategory.EFFECTS
            })
        end

        p11:playWormholeEffect(CFrame.new(p18), nil)

        local v33 = CFrame.new(p19)
        local v34 = EntityUtil:getEntity(p17)

        if v34 ~= nil then
            v34 = v34:getInstance()
        end

        p11:playWormholeEffect(v33, v34)
    end)
end

function self.setupWormholeAbility(p20) -- line: 380
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), ClientStore (copy), MatchState (copy), GameSound (copy)
    local RecallingDisabled = game.Workspace:GetAttribute("RecallingDisabled")

    if RecallingDisabled ~= 0 and RecallingDisabled == RecallingDisabled and RecallingDisabled ~= "" and RecallingDisabled then
        p20:disableWormHoleAbility()
    else
        if not p20.assetsPreloaded then
            KnitClient.Controllers.PreloadController:runPreload({
                sounds = {
                    GameSound.WORMHOLE_TELEPORT,
                    GameSound.SPIRIT_TITAN_RECALL,
                    GameSound.VOID_TITAN_RECALL,
                    GameSound.WORMHOLE_USE
                }
            })
            p20.assetsPreloaded = true
        end

        if ClientStore:getState().Game.matchState == MatchState.RUNNING then
            p20:enableWormholeAbility()
        else
            local v35

            v35 = ClientSyncEvents.MatchStateChange:connect(function(p21) -- line: 396
                -- upvalues: p20 (copy), v35 (ref), MatchState (copy)
                if p21.matchState ~= MatchState.RUNNING then
                    return nil
                end

                p20:enableWormholeAbility()
                v35:Destroy()
            end)
        end
    end

    game.Workspace:GetAttributeChangedSignal("RecallingDisabled"):Connect(function() -- line: 406
        -- upvalues: p20 (copy)
        local RecallingDisabled = game.Workspace:GetAttribute("RecallingDisabled")

        if RecallingDisabled ~= 0 and RecallingDisabled == RecallingDisabled and RecallingDisabled ~= "" and RecallingDisabled then
            p20:disableWormHoleAbility()
        else
            p20:enableWormholeAbility()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
