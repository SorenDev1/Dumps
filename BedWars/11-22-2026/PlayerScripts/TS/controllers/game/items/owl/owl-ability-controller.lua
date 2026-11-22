-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local getOwlTargetCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-target").getOwlTargetCharacter
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, RandomUtil = out.AbilityState, out.AnimationUtil, out.RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local CloudEnchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "cloud", "cloud-enchant-util").CloudEnchantUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local OwlStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-status").OwlStatus
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local OwlUtil = RuntimeLib.import(script, script.Parent, "owl-util").OwlUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "OwlAbilityController"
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
    p1.Name = "OwlAbilityController"
    p1.nextLiftReadyTime = -1
    p1.maid = Maid.new()
    p1.owlLiftAbilityEnabled = false
    p1.liftMaid = Maid.new()
    p1.lifting = false
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: Flamework (copy), getOwlTargetCharacter (copy), AbilityState (copy), SyncEventPriority (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), AbilityMeta (copy), CooldownId (copy), CloudEnchantUtil (copy), EntityUtil (copy), OwlStatus (copy), default (copy), OwlUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.OwlNewTarget:setPriority(SyncEventPriority.LOWEST):connect(function(p3) -- line: 60
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), AbilityId (copy), AbilityMeta (copy), CooldownId (copy)
        if p3.target then
            p2.target = p3.target
            task.wait(0.5)

            if p2.target ~= p3.target then
                return nil
            end

            p2.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OWL_HEAL, AbilityMeta[AbilityId.OWL_HEAL].triggerConfig):expect())

            if not p3.target:IsA("Player") then
                return nil
            end

            p2.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OWL_LIFT, AbilityMeta[AbilityId.OWL_LIFT].triggerConfig):expect())
            p2.owlLiftAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.OWL_LIFT)

            if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.OWL_LIFT) > 0.1 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.owlLiftAbility, AbilityState.ON_COOLDOWN)
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.owlLiftAbility, AbilityState.DISABLED)
        else
            p2.target = nil
            p2.owlLiftAbility = nil
            p2.owlLiftAbilityEnabled = false
            p2.maid:DoCleaning()
        end
    end)
    RunService.Heartbeat:Connect(function() -- line: 88
        -- upvalues: p2 (copy), Flamework (copy), getOwlTargetCharacter (copy), AbilityState (copy), Workspace (copy), CooldownId (copy), CloudEnchantUtil (copy), EntityUtil (copy)
        local target = p2.target

        if target ~= nil then
            target = target:IsA("Player")
        end

        if not target or not p2.owlLiftAbility then
            return nil
        end

        local v3 = getOwlTargetCharacter(p2.target)

        if v3 ~= nil then
            v3 = v3.PrimaryPart
        end

        local v4 = EntityUtil:getEntity(p2.target)

        if v4 ~= nil then
            v4 = v4:getInstance()
        end

        if not (v3 and v4) then
            return nil
        end

        if v3.AssemblyLinearVelocity.Y < -20 and Workspace:GetServerTimeNow() > p2.nextLiftReadyTime and CloudEnchantUtil:isAboveVoid(v4) and not p2.owlLiftAbilityEnabled then
            p2.owlLiftAbilityEnabled = true

            if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.OWL_LIFT) < 0.1 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.owlLiftAbility, AbilityState.READY)
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.owlLiftAbility, AbilityState.ON_COOLDOWN)
            end
        end

        if p2.owlLiftAbilityEnabled and not CloudEnchantUtil:isAboveVoid(v4) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p2.owlLiftAbility, AbilityState.DISABLED)
            p2.owlLiftAbilityEnabled = false
        end
    end)
    default.Client:Get("ToggleOwlLiftForce"):Connect(function(p4, p5, p6) -- line: 126
        -- upvalues: p2 (copy), Players (copy), OwlStatus (copy), OwlUtil (copy)
        if p6 then
            local v5 = OwlUtil:getOwlClientModelByUser(p4)

            if not v5 then
                return nil
            end

            v5:SetAttribute("Status", OwlStatus.LIFTING)
            p2:playHootSound(v5, p4)

            if p5 == Players.LocalPlayer then
                p2:applyLiftForce()
            end
        else
            local v6 = OwlUtil:getOwlClientModelByUser(p4)

            if p5 == Players.LocalPlayer then
                p2:removeLiftForce()
            end

            if not v6 then
                return nil
            end

            v6:SetAttribute("Status", OwlStatus.DEFAULT)
        end
    end)
    default.Client:Get("OwlHealEvent"):Connect(function(p7, p8) -- line: 148
        -- upvalues: p2 (copy), Players (copy), OwlUtil (copy)
        local v7 = OwlUtil:getOwlClientModelByUser(p7)

        if not v7 then
            return nil
        end

        p2:playHootSound(v7, p7)
        p2:healAnimation(p8, v7)

        if p8 == Players.LocalPlayer then
            p2:applySpeedBuff()
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 159
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), default (copy)
        if p9.userCharacter ~= Players.LocalPlayer.Character or not p2.target then
            return nil
        end

        if p9.ability ~= AbilityId.OWL_LIFT and p9.ability ~= AbilityId.OWL_HEAL then
            return
        end

        default.Client:Get("OwlActionAbilities"):SendToServer({
            target = p2.target,
            ability = p9.ability
        })
    end)
end

function self.isLifting(p10) -- line: 171
    return p10.lifting
end

function self.applyLiftForce(p11) -- line: 174
    -- upvalues: KnitClient2 (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), OwlBalance (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local AssemblyMass = Character.AssemblyMass
    local AssemblyMass2 = AssemblyMass
    local v8 = AssemblyMass * Character.AssemblyLinearVelocity.Y * -1

    Character:ApplyImpulse((Vector3.new(0, v8, 0)))

    local v10 = make("BodyForce", {
        Name = "OwlLiftForce",
        Force = Vector3.new(0, Workspace.Gravity * AssemblyMass * 1.05, 0),
        Parent = Character
    })

    p11.liftMaid:GiveTask(v10)

    local v11 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        constantSpeedMultiplier = 1
    })

    p11.liftMaid:GiveTask(v11)
    p11.lifting = true
    p11.liftMaid:GiveTask(function() -- line: 197
        -- upvalues: p11 (copy)
        p11.lifting = false
    end)
    p11.liftMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 200
        -- upvalues: Character (ref), AssemblyMass2 (ref), v10 (copy), Workspace (copy)
        AssemblyMass2 = Character.AssemblyMass

        if Character.AssemblyLinearVelocity.Y > 50 then
            v10.Force = Vector3.new(0, 0, 0)

            return nil
        end

        if Character.AssemblyLinearVelocity.Y > 30 then
            v10.Force = Vector3.new(0, Workspace.Gravity * AssemblyMass2 * 0.9, 0)

            return nil
        end

        if Character.AssemblyLinearVelocity.Y > 25 then
            v10.Force = Vector3.new(0, Workspace.Gravity * AssemblyMass2, 0)
        end

        if Character.AssemblyLinearVelocity.Y < 5 then
            v10.Force = Vector3.new(0, Workspace.Gravity * AssemblyMass2 * 1.05, 0)
        end
    end))
    task.delay(OwlBalance.MAX_OWL_LIFT_DURATION, function() -- line: 217
        -- upvalues: p11 (copy)
        p11.liftMaid:Destroy()
    end)
end

function self.removeLiftForce(p12) -- line: 221
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    p12.liftMaid:Destroy()

    if Character ~= nil then
        Character = Character:FindFirstChild("OwlLiftForce")
    end

    if Character ~= nil then
        Character:Destroy()
    end
end

function self.applySpeedBuff(_) -- line: 238
    -- upvalues: KnitClient2 (copy), OwlBalance (copy)
    local v15 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = OwlBalance.OWL_SPEED_BUFF_MULTIPLIER
    })

    task.delay(OwlBalance.OWL_SPEED_BUFF_DURATION, function() -- line: 242
        -- upvalues: v15 (copy)
        v15.Destroy()
    end)
end

function self.healAnimation(_, p15, p16) -- line: 246
    -- upvalues: getOwlTargetCharacter (copy), AnimationUtil (copy), Maid (copy), make (copy), ReplicatedStorage (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy)
    if not p16.PrimaryPart then
        return nil
    end

    local v16 = getOwlTargetCharacter(p15)

    if not v16 then
        return nil
    end

    local bulletOrigin = p16.PrimaryPart:FindFirstChild("bulletOrigin")
    local v17 = v16:WaitForChild("UpperTorso", 5)

    if v17 ~= nil then
        v17 = v17:WaitForChild("BodyFrontAttachment", 10)
    end

    if not (bulletOrigin and v17) then
        return nil
    end

    local v18 = AnimationUtil:playAnimation(p16, GameAnimationUtil:getAssetId(AnimationType.OWL_HEAL))

    if not v18 then
        return nil
    end

    local v19 = Maid.new()

    v18:AdjustSpeed(0.75)
    v19:GiveTask(v18)

    local v20 = make("Beam", {
        TextureSpeed = 2,
        Width0 = 1,
        Width1 = 0.5,
        FaceCamera = true,
        Attachment0 = bulletOrigin,
        Attachment1 = v17,
        Texture = BedwarsImageId.WHITE_BEAM_ARROW,
        Color = ColorSequence.new(Color3.fromRGB(3, 176, 201)),
        Parent = bulletOrigin
    })

    v19:GiveTask(v20)

    local v21 = TweenService:Create(v20, TweenInfo.new(2), {
        Width0 = 3,
        Width1 = 1.5
    })

    v19:GiveTask(v21)
    v21:Play()

    local clone = ReplicatedStorage.Assets.Effects.OwlHealEffect:Clone()

    clone.Position = v17.WorldPosition
    clone.Parent = v16
    v19:GiveTask(clone)

    local t6 = {
        Part0 = clone
    }

    t6.Part1 = if v16 == nil then v16 else v16.PrimaryPart
    t6.Parent = clone
    v19:GiveTask(make("WeldConstraint", t6))
    v19:GiveTask(v18.Stopped:Connect(function() -- line: 304
        -- upvalues: p16 (copy), v19 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        AnimationUtil:playAnimation(p16, GameAnimationUtil:getAssetId(AnimationType.OWL_FLY))
        v19:Destroy()
    end))
end

function self.playHootSound(_, p18, p19) -- line: 309
    -- upvalues: RandomUtil (copy), OwlUtil (copy)
    local v22 = RandomUtil.fromList(unpack(OwlUtil:getOwlHootSound(p19)))
    local PrimaryPart = p18.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    OwlUtil:playOwlVocalSound(v22, p19, PrimaryPart, 1.2)
end

KnitClient.CreateController(self.new())

return nil
