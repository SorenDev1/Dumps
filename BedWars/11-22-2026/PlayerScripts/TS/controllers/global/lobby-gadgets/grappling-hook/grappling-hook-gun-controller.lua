-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent, "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "grappling-hook", "grappling-hook-util")
local GrapplingHookConst, GrapplingHookFunctions = v1.GrapplingHookConst, v1.GrapplingHookFunctions
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GrapplingHookGunHandler = RuntimeLib.import(script, script.Parent, "grappling-hook-gun-handler").GrapplingHookGunHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "GrapplingHookGunController"
    end,
    __index = GrapplingHookGunHandler
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: GrapplingHookGunHandler (copy)
    GrapplingHookGunHandler.constructor(p1)
    p1.Name = "GrapplingHookGunController"
    p1.hook = "grappling_hook_projectile"
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), CooldownId (copy), InventoryEntity (copy), EntityUtil (copy), GrapplingHookConst (copy), GrapplingHookFunctions (copy), ItemType (copy), default (copy), SharedSyncEvents (copy), GameSound (copy), GrapplingHookGunHandler (copy)
    GrapplingHookGunHandler.KnitStart(p2)
    default.Client:Get("GrapplingHookFunctions"):Connect(function(p3) -- line: 46
        -- upvalues: p2 (copy), Flamework (copy), Players (copy), CooldownId (copy), GrapplingHookConst (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
        if p3.shotId ~= p2.shotId then
            return nil
        end

        local v4 = p2:getHookState() == GrapplingHookFunctions.HOOK_FORWARD_TRANSIT
        local v5 = p2:getHookState() == GrapplingHookFunctions.HOOK_BACKWARD_TRANSIT
        local v6 = p2:getHookState() == GrapplingHookFunctions.PLAYER_IN_TRANSIT

        if p3.hitEntity then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.GRAPPLING_HOOK, GrapplingHookConst.GRAPPLING_HOOK_HIT_COOLDOWN)
            SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, p3.hookFunction)
            p2:transit(Players.LocalPlayer, p3.endGoal, p3.hitBasePart)

            return nil
        end

        if not (v4 or v5) then
            if v6 and p3.hookFunction == GrapplingHookFunctions.HOOK_CHAMBERED then
                SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, p3.hookFunction)
            end
        else
            SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, p3.hookFunction)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.GRAPPLING_HOOK, GrapplingHookConst.GRAPPLING_HOOK_HIT_COOLDOWN)
            p2:transit(Players.LocalPlayer, p3.endGoal, p3.hitBasePart)
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p4) -- line: 67
        -- upvalues: p2 (copy), GrapplingHookFunctions (copy), ItemType (copy)
        if p4.handItem.itemType == ItemType.GRAPPLING_HOOK then
            if p2:canUseGrapplingHook() and p2:getHookState() == GrapplingHookFunctions.HOOK_CHAMBERED then
                return
            end

            p4:setCancelled(true)
        end

        return nil
    end)
    ClientSyncEvents.StartLaunchProjectile:connect(function(p5) -- line: 80
        -- upvalues: p2 (copy), Players (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
        if p5:isCancelled() or p5.projectileType ~= p2.hook then
            return nil
        end

        if p2:canUseGrapplingHook() and p2:getHookState() == GrapplingHookFunctions.HOOK_CHAMBERED then
            p2:setHookState(GrapplingHookFunctions.HOOK_FORWARD_TRANSIT)
            SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_FORWARD_TRANSIT)

            return
        end

        p5:setCancelled(true)

        return nil
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p6) -- line: 98
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), InventoryEntity (copy), EntityUtil (copy), ItemType (copy), GameSound (copy)
        if p6:isCancelled() or p6.projectileType ~= "grappling_hook_projectile" or not p6.shooter then
            return nil
        end

        local v7 = EntityUtil:getEntity(p6.shooter)

        if not v7 then
            return nil
        end

        if not RuntimeLib.instanceof(v7, InventoryEntity) then
            return
        end

        local v8 = v7:getItemInstanceFromCharacter(ItemType.GRAPPLING_HOOK)

        if not v8 then
            return nil
        end

        local Handle = p6.projectile:FindFirstChild("Handle")

        if not Handle then
            return nil
        end

        local Handle2 = p6.projectile:FindFirstChild("Handle")

        if Handle2 ~= nil then
            Handle2 = Handle2:FindFirstChild("RopeBeam")
        end

        if not Handle2 then
            return nil
        end

        local Handle3 = v8:FindFirstChild("Handle")

        if Handle3 ~= nil then
            Handle3 = Handle3:FindFirstChild("RopeAttachment")
        end

        local Handle4, v9

        if Handle3 then
            Handle4 = p6.projectile:FindFirstChild("Handle")

            if Handle4 ~= nil then
                Handle4 = Handle4:FindFirstChild("RopeAttachment")
            end

            v9 = false
        else
            v9 = true
        end

        if v9 or not Handle4 then
            return nil
        end

        local v10 = Maid.new()

        Handle2.Attachment1 = Handle4
        p2:bindRope(Handle2, Handle3, v7:getInstance(), p6:isLocalShooter(), v10)

        local v11 = AudioManager:playAudio(GameSound.GRAPPLING_HOOK_EXTEND_LOOP, {
            rollOffMaxDistance = 150,
            looped = true,
            position = Handle.Position,
            parent = Handle,
            category = AudioCategory.COSMETICS
        })

        v10:GiveTask(function() -- line: 155
            -- upvalues: v11 (copy)
            if v11 ~= nil then
                v11:Stop()
            end

            if v11 ~= nil then
                v11:Destroy()
            end
        end)
    end)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p7) -- line: 167
        -- upvalues: p2 (copy), RuntimeLib (copy), Maid (copy), Players (copy), Workspace (copy), InventoryEntity (copy), EntityUtil (copy), ItemType (copy)
        if p7.projectile.Name ~= "grappling_hook_projectile" then
            return nil
        end

        local v12 = Maid.new()
        local clone = p7.projectile:Clone()

        clone.Parent = Workspace
        v12:GiveTask(function() -- line: 174
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        task.delay(1, function() -- line: 177
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end)

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
            end
        end

        local Handle = clone:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("RopeBeam")
        end

        if not Handle then
            return nil
        end

        local ProjectileShooter = p7.projectile:GetAttribute("ProjectileShooter")
        local v13 = if ProjectileShooter == nil then nil else Players:GetPlayerByUserId(ProjectileShooter)
        local v14 = v13 and EntityUtil:getEntity(v13)

        if not RuntimeLib.instanceof(v14, InventoryEntity) then
            return nil
        end

        local v15 = v14:getItemInstanceFromCharacter(ItemType.GRAPPLING_HOOK)

        if v15 ~= nil then
            v15 = v15:FindFirstChild("Handle")

            if v15 ~= nil then
                v15 = v15:FindFirstChild("RopeAttachment")
            end
        end

        local UpperTorso = v14:getInstance():FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
        end

        local v16 = v15 or UpperTorso

        if not (if v16 == nil then v16 else v16:IsA("Attachment")) then
            return
        end

        p2:bindRope(Handle, v16, v14:getInstance(), v13 == Players.LocalPlayer, v12)
    end)
end

function self.bindRope(_, p9, p10, p11, p12, p13) -- line: 222
    -- upvalues: bindFirstPersonAttachment (copy), ItemType (copy)
    p9.Attachment0 = p10
    p13:GiveTask(p9.Destroying:Connect(function() -- line: 224
        -- upvalues: p13 (copy)
        return p13:DoCleaning()
    end))

    local v19 = if p12 then bindFirstPersonAttachment(p10, function(p14) -- line: 227
        -- upvalues: ItemType (copy)
        if p14.Name ~= ItemType.GRAPPLING_HOOK then
            return nil
        end

        local Handle = p14:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("RopeAttachment")
        end

        return if if Handle == nil then Handle else Handle:IsA("Attachment") then Handle else nil
    end, function(p15) -- line: 241
        -- upvalues: p9 (copy)
        p9.Attachment0 = p15

        return p9.Attachment0
    end) else nil

    if v19 then
        p13:GiveTask(v19)
    end

    local UpperTorso = p11:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    p13:GiveTask(p10.Destroying:Connect(function() -- line: 253
        -- upvalues: p9 (copy), v19 (copy), UpperTorso (ref)
        if v19 ~= nil then
            v19:DoCleaning()
        end

        local v21 = UpperTorso

        if UpperTorso ~= nil then
            v21 = UpperTorso:IsA("Attachment")
        end

        if v21 and p9.Parent then
            p9.Attachment0 = UpperTorso
        end
    end))
end

function self.canUseGrapplingHook(_) -- line: 271
    -- upvalues: Flamework (copy), CooldownId (copy)
    return not Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.GRAPPLING_HOOK)
end

KnitClient.CreateController(self.new())

return nil
