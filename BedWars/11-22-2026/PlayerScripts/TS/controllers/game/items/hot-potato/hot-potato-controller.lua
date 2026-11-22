-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "HotPotatoController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 36
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "HotPotatoController"
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: KnitClient (copy), KnitClient2 (copy), scalePart (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy), default (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("HotPotatoExplode", function(p3) -- line: 44
        -- upvalues: scalePart (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

        scalePart(clone, 3.5)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        clone.CFrame = CFrame.new(p3.position)
        task.delay(2, function() -- line: 50
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p4) -- line: 54
        -- upvalues: p2 (copy), KnitClient2 (copy), getItemMeta (copy), ItemType (copy)
        local v3 = getItemMeta(ItemType.HOT_POTATO)

        if v3 and p4.weapon.Name == ItemType.HOT_POTATO then
            local chargedAttack = p4.chargedAttack

            if chargedAttack ~= nil then
                chargedAttack = chargedAttack.chargeTime
            end

            if chargedAttack ~= 0 and chargedAttack == chargedAttack and chargedAttack then
                if p4.chargedAttack.chargeTime < v3.sword.chargedAttack.minChargeTimeSec then
                    KnitClient2.Controllers.DefaultProjectileSourceController:clearProjectileHandler()

                    return nil
                end

                if p4.chargedAttack.chargeTime >= v3.sword.chargedAttack.maxChargeTimeSec then
                    p2:fire(p4.fromPlayer, p4.weapon, p4.chargedAttack.chargeTime)
                end

                return
            end
        end

        return nil
    end)

    local track, v4

    ClientSyncEvents.SwordCharge:connect(function(p5) -- line: 79
        -- upvalues: p2 (copy), track (ref), v4 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy)
        if p5.itemType ~= ItemType.HOT_POTATO then
            return nil
        end

        task.spawn(function() -- line: 83
            -- upvalues: p5 (copy), p2 (copy), track (ref), v4 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy)
            if p5.chargeState == ChargeState.Charging then
                Players.LocalPlayer:SetAttribute("IsCharging", true)

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:FindFirstChild("Humanoid")

                    if Character ~= nil then
                        Character = Character:FindFirstChild("Animator")
                    end
                end

                if not Character then
                    return nil
                end

                local v5 = getItemMeta(p5.itemType)
                local sword = v5.sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if not sword then
                    return nil
                end

                local sword2 = v5.sword

                if sword2 ~= nil then
                    sword2 = sword2.chargedAttack.walkSpeedModifier

                    if sword2 ~= nil then
                        sword2 = sword2.delay
                    end
                end

                if sword2 == nil then
                    sword2 = 0
                end

                task.wait(sword2)

                local IsCharging = Players.LocalPlayer:GetAttribute("IsCharging")

                if IsCharging == 0 or IsCharging ~= IsCharging or IsCharging == "" or not IsCharging then
                    return nil
                end

                track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.HEAVENLY_SWORD_CHARGE))
                track:Play()
                track:AdjustSpeed(0.683)
                track:GetMarkerReachedSignal("end"):Connect(function() -- line: 127
                    -- upvalues: track (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:AdjustSpeed(0)
                    end
                end)
                v4 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_HEAVENLY_SWORD_CHARGE)

                if v4 then
                    v4:GetMarkerReachedSignal("end"):Connect(function() -- line: 136
                        -- upvalues: v4 (ref)
                        local v6 = v4

                        if v6 ~= nil then
                            v6:AdjustSpeed(0)
                        end
                    end)
                end

                p2.animationMaid:GiveTask(function() -- line: 143
                    -- upvalues: track (ref), v4 (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:Stop()
                    end

                    local track3 = track

                    if track3 ~= nil then
                        track3:Destroy()
                    end

                    local v7 = v4

                    if v7 ~= nil then
                        v7:Stop()
                    end

                    local v8 = v4

                    if v8 ~= nil then
                        v8:Destroy()
                    end
                end)
            elseif p5.chargeState == ChargeState.Charged then
            end

            if p5.chargeState ~= ChargeState.Idle then
                return
            end

            Players.LocalPlayer:SetAttribute("IsCharging", false)

            local track2 = track

            if track2 ~= nil then
                track2:Stop()
            end

            local track3 = track

            if track3 ~= nil then
                track3:Destroy()
            end

            local v9 = v4

            if v9 ~= nil then
                v9:Stop()
            end

            local v10 = v4

            if v10 ~= nil then
                v10:Destroy()
            end

            p2.animationMaid:DoCleaning()
        end)
    end)
end

function self.fire(_, _, p8, p9) -- line: 186
    -- upvalues: KnitClient2 (copy), ProjectileHandler (copy), getItemMeta (copy), ItemType (copy)
    local v11 = getItemMeta(ItemType.HOT_POTATO)

    if not v11 then
        return nil
    end

    local v12 = KnitClient2.Controllers.DefaultProjectileSourceController:getProjectileHandler() or ProjectileHandler.new(1, 1, "hot_potato", nil, nil, Vector3.new(0, 2, 0), 0, nil)

    KnitClient2.Controllers.DefaultProjectileSourceController:clearProjectileHandler()

    local HOT_POTATO = if v11.sword.chargedAttack.maxChargeTimeSec - (v11.sword.chargedAttack.maxChargeTimeSec - v11.sword.chargedAttack.minChargeTimeSec) / 2.5 <= p9 then ItemType.HOT_POTATO else nil

    KnitClient2.Controllers.ProjectileController:launchProjectile(ItemType.HOT_POTATO, HOT_POTATO, v12, p8, v11.projectileSource)
end

KnitClient.CreateController(self.new())

return nil
