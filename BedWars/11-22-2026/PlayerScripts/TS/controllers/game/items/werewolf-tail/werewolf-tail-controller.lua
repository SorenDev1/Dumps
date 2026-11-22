-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter = out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService = services.Players, services.ReplicatedStorage, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local WerewolfTailBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "werewolf-tail-balance").WerewolfTailBalance
local WerewolfTailAttributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "werewolf-tail", "werewolf-tail-attributes").WerewolfTailAttributes
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local GetAttributeChangedSignal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttributeChangedSignal
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "WerewolfAOEIndicatorData"
    end
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 39
    p1.player = p2
    p1.indicator = p3
    p1.chargingEffect = p4
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "WerewolfTailController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 55
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p5) -- line: 59
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p5)
    p5.Name = "WerewolfTailController"
    p5.aoeIndicators = {}
    p5.isChargingHowl = false
    p5.fearStatusEffectMaid = Maid.new()
    p5.chargingHowlMaid = Maid.new()
    p5.abilityMaid = Maid.new()
end

function self2.onDisable(p6) -- line: 68
    p6.isChargingHowl = false
end

function self2.becomeWerewolf(p7, p8) -- line: 71
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy)
    if p8.entityInstance ~= Players.LocalPlayer.Character then
        return nil
    end

    local v5 = true

    p7.abilityMaid:GiveTask(function() -- line: 77
        -- upvalues: v5 (ref)
        v5 = false

        return v5
    end)
    task.spawn(function() -- line: 81
        -- upvalues: p7 (copy), v5 (ref), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.WEREWOLF_HOWL, {
            abilityType = "MiscPrimary",
            abilityButton = {
                icon = BedwarsImageId.WEREWOLF_HOWL_ABILITY
            }
        }):expect()

        if v5 then
            p7.abilityMaid:GiveTask(v6)
        else
            v6.Destroy()
        end
    end)
end

function self2.removeWerewolf(p9, p10) -- line: 95
    -- upvalues: Players (copy)
    if p10.entityInstance ~= Players.LocalPlayer.Character then
        return nil
    end

    p9.abilityMaid:DoCleaning()
    p9.isChargingHowl = false
end

function self2.useHowlAbility(p11, p12) -- line: 102
    -- upvalues: Players (copy), AbilityId (copy), default (copy)
    if p12.ability == AbilityId.WEREWOLF_HOWL and p12.userCharacter == Players.LocalPlayer.Character then
        if not default.Client:Get("UseWerewolfHowlAbility"):CallServer({
            player = Players.LocalPlayer
        }) then
            return nil
        end

        p11.isChargingHowl = true
    end
end

function self2.playerStartedChargingHowl(p13, p14) -- line: 114
    -- upvalues: AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    p13:showAoeIndicator(p14)

    local WEREWOLF_CHARGE = GameSound.WEREWOLF_CHARGE
    local Character = p14.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    AudioManager:playAudio(WEREWOLF_CHARGE, {
        position = Character
    })

    if p14 ~= Players.LocalPlayer then
        return nil
    end

    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WEREWOLF_CHARGE)
end

function self2.showAoeIndicator(p15, p16) -- line: 134
    -- upvalues: Players (copy), ReplicatedStorage (copy), WerewolfTailBalance (copy), WeldUtil (copy), self (copy)
    local Character

    if p16 ~= nil then
        Character = p16.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end
    else
        Character = p16
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Misc.WerewolfAOEIndicator:Clone()
    local Position = p16.Character:GetPivot().Position

    clone.Position = Position
    clone.Parent = p16.Character
    WeldUtil:weldParts(clone, p16.Character.PrimaryPart)
    clone.Size = Vector3.new(WerewolfTailBalance.HOWL_RADIUS * 2, WerewolfTailBalance.HOWL_RADIUS * 2, WerewolfTailBalance.HOWL_RADIUS * 2)

    local clone2 = ReplicatedStorage.Assets.Effects.WerewolfCharging:Clone()

    clone2:PivotTo(CFrame.new(Position))
    clone2.Parent = p16.Character
    WeldUtil:weldParts(clone2.PrimaryPart, p16.Character.PrimaryPart)

    if p16 == Players.LocalPlayer then
        p15.myChargingParticleParent = clone2

        local Descendants = p15.myChargingParticleParent:GetDescendants()

        local function v10(p17) -- line: 166
            p17:SetAttribute("FirstPersonVisible", false)
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            v12:SetAttribute("FirstPersonVisible", false)
        end
    end

    if p15.aoeIndicators[p16.UserId] ~= nil then
        local v13 = p15.aoeIndicators[p16.UserId]

        if v13 ~= nil then
            local indicator = v13.indicator

            if indicator ~= nil then
                indicator:Destroy()
            end
        end

        local v14 = p15.aoeIndicators[p16.UserId]

        if v14 ~= nil then
            local chargingEffect = v14.chargingEffect

            if chargingEffect ~= nil then
                chargingEffect:Destroy()
            end
        end
    end

    p15.aoeIndicators[p16.UserId] = self.new(p16, clone, clone2)
end

function self2.addFearStatusEffect(p18, p19) -- line: 202
    -- upvalues: Players (copy), RunService (copy), WerewolfTailBalance (copy)
    if p19.entityInstance ~= Players.LocalPlayer.Character then
        return nil
    end

    RunService:BindToRenderStep("werewolf-fear-status", Enum.RenderPriority.Character.Value + 1, function(p20) -- line: 207
        -- upvalues: Players (copy), WerewolfTailBalance (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Humanoid")
        end

        if not Character then
            return nil
        end

        Character:Move(Character.RootPart.CFrame.LookVector * (p20 * WerewolfTailBalance.FEAR_WALK_SPEED))
    end)
    p18.fearStatusEffectMaid:GiveTask(function() -- line: 226
        -- upvalues: RunService (copy)
        return RunService:UnbindFromRenderStep("werewolf-fear-status")
    end)
end

function self2.removeFearStatusEffect(p21, p22) -- line: 230
    -- upvalues: Players (copy)
    if p22.entityInstance ~= Players.LocalPlayer.Character then
        return nil
    end

    p21.fearStatusEffectMaid:DoCleaning()
end

function self2.addFeralStatusEffect(_, p24) -- line: 236
    -- upvalues: Players (copy)
    if p24.entityInstance == Players.LocalPlayer.Character then
        return
    end

    return nil
end

function self2.werewolfSpeedBoostAttributeChanged(p25, _, _, p28) -- line: 241
    -- upvalues: KnitClient (copy)
    if p28 ~= nil then
        p25.speedBoostMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = false,
            moveSpeedMultiplier = p28
        })
    elseif p25.speedBoostMaid then
        p25.speedBoostMaid:Destroy()
        p25.speedBoostMaid = nil
    end
end

function self2.werewolfJumpBoostAttributeChanged(p29, _, _, p32) -- line: 254
    -- upvalues: KnitClient (copy)
    if p32 ~= nil then
        p29.jumpBoostMaid = KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier({
            jumpHeightMultiplier = p32
        })
    elseif p29.jumpBoostMaid then
        p29.jumpBoostMaid:Destroy()
        p29.jumpBoostMaid = nil
    end
end

function self2.KnitStart(p33) -- line: 266
    -- upvalues: AudioManager (copy), WatchCharacter (copy), SyncEventPriority (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), WerewolfTailAttributes (copy), default (copy), GameSound (copy), StatusEffectType (copy), GetAttributeChangedSignal (copy), WeldUtil (copy)
    KnitController.KnitStart(p33)
    ClientSyncEvents.AbilityUsed:connect(function(p34) -- line: 273
        -- upvalues: p33 (copy)
        return p33:useHowlAbility(p34)
    end)
    default.Client:WaitFor("WerewolfStartChargingHowl"):andThen(function(p35) -- line: 278
        -- upvalues: p33 (copy)
        p35:Connect(function(p36) -- line: 279
            -- upvalues: p33 (copy)
            return p33:playerStartedChargingHowl(p36.player)
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p37) -- line: 285
        -- upvalues: p33 (copy), StatusEffectType (copy)
        if p37.statusEffect == StatusEffectType.WEREWOLF then
            p33:becomeWerewolf(p37)
        end

        if p37.statusEffect == StatusEffectType.WEREWOLF_FEAR then
            p33:addFearStatusEffect(p37)
        end

        if p37.statusEffect == StatusEffectType.WEREWOLF_FERAL then
            p33:addFeralStatusEffect(p37)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p38) -- line: 297
        -- upvalues: p33 (copy), StatusEffectType (copy)
        if p38.statusEffect == StatusEffectType.WEREWOLF then
            p33:removeWerewolf(p38)
        end

        if p38.statusEffect == StatusEffectType.WEREWOLF_FEAR then
            p33:removeFearStatusEffect(p38)
        end
    end)
    WatchCharacter(function(p39, p40, p41) -- line: 306
        -- upvalues: p33 (copy), Players (copy), WerewolfTailAttributes (copy), GetAttributeChangedSignal (copy)
        if p39 ~= Players.LocalPlayer then
            return nil
        end

        p41:GiveTask(GetAttributeChangedSignal(p40, WerewolfTailAttributes.WerewolfSpeedBoostAttr, function(p42) -- line: 310
            -- upvalues: p39 (copy), p40 (copy), p33 (copy)
            p33:werewolfSpeedBoostAttributeChanged(p39, p40, p42)
        end))
        p41:GiveTask(GetAttributeChangedSignal(p40, WerewolfTailAttributes.WerewolfJumpBoostAttr, function(p43) -- line: 313
            -- upvalues: p39 (copy), p40 (copy), p33 (copy)
            p33:werewolfJumpBoostAttributeChanged(p39, p40, p43)
        end))
    end)
    default.Client:WaitFor("WerewolfDestroyIndicator"):andThen(function(p44) -- line: 344
        -- upvalues: p33 (copy)
        p44:Connect(function(p45) -- line: 345
            -- upvalues: p33 (copy)
            if p33.aoeIndicators[p45.playerID] == nil then
                return
            end

            local v15 = p33.aoeIndicators[p45.playerID]

            if v15 ~= nil then
                local indicator = v15.indicator

                if indicator ~= nil then
                    indicator:Destroy()
                end
            end

            local v16 = p33.aoeIndicators[p45.playerID]

            if v16 ~= nil then
                local chargingEffect = v16.chargingEffect

                if chargingEffect ~= nil then
                    chargingEffect:Destroy()
                end
            end

            p33.aoeIndicators[p45.playerID] = nil
        end)
    end)
    default.Client:WaitFor("WerewolfHowl"):andThen(function(p46) -- line: 376
        -- upvalues: p33 (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
        p46:Connect(function(p47) -- line: 377
            -- upvalues: p33 (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
            local WEREWOLF_HOWL = GameSound.WEREWOLF_HOWL
            local Character = p47.player.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            AudioManager:playAudio(WEREWOLF_HOWL, {
                position = Character
            })

            local clone = ReplicatedStorage.Assets.Effects.WerewolfHowl:Clone()

            clone.Position = p47.player.Character:GetPivot().Position
            clone.Parent = p47.player.Character
            WeldUtil:weldParts(clone, p47.player.Character.PrimaryPart)

            if p47.player == Players.LocalPlayer then
                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WEREWOLF_HOWL)
                p33.myChargingParticleParent = nil
            end

            task.delay(2, function() -- line: 401
                -- upvalues: clone (copy)
                return clone:Destroy()
            end)

            if p47.player ~= Players.LocalPlayer then
                return nil
            end

            p33.chargingHowlMaid:DoCleaning()
            p33.isChargingHowl = false
        end)
    end)
    ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p48) -- line: 414
        -- upvalues: p33 (copy)
        if p33.isChargingHowl then
            p48:setCancelled(true)
        end
    end)
    ClientSyncEvents.AbilityUsed:setPriority(SyncEventPriority.HIGHEST):connect(function(p49) -- line: 419
        -- upvalues: p33 (copy)
        if p33.isChargingHowl then
            p49:setCancelled(true)
        end
    end)
    ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.HIGHEST):connect(function(p50) -- line: 424
        -- upvalues: p33 (copy)
        if p33.isChargingHowl then
            p50:setCancelled(true)
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGHEST):connect(function(p51) -- line: 429
        -- upvalues: p33 (copy)
        if p33.isChargingHowl then
            p51:setCancelled(true)
        end
    end)
    ClientSyncEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p52) -- line: 434
        -- upvalues: p33 (copy)
        if p33.isChargingHowl then
            p52:setCancelled(true)
        end
    end)
end

KnitClient.CreateController(self2.new())

return nil
