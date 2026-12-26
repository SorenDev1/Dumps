-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GuardsSpearController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GuardsSpearController"
    p1.animationMaid = Maid.new()
    p1.nextAttack = -1
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SwordChargedSwing:connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
        if p3.weapon.Name ~= ItemType.GUARDS_SPEAR then
            return nil
        end

        local chargedAttack = p3.chargedAttack

        if chargedAttack ~= nil then
            chargedAttack = chargedAttack.chargeTime
        end

        if chargedAttack ~= 0 and chargedAttack == chargedAttack and chargedAttack then
            if p3.chargedAttack.chargeTime < 0.2 then
                if not (p2.nextAttack > Workspace:GetServerTimeNow()) then
                    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.TWIRLBLADE_ATTACK_2)
                    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_TWIRLBLADE_ATTACK_2)
                    p2.nextAttack = Workspace:GetServerTimeNow() + 0.45
                    AudioManager:playAudio(GameSound.SPEAR_STAB_2)
                end

                return nil
            end

            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_STAB_1)
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SPEAR_STAB)
            p2.nextAttack = Workspace:GetServerTimeNow() + 0.2
            AudioManager:playAudio(GameSound.SPEAR_STAB_3)

            return
        end

        if not (p2.nextAttack > Workspace:GetServerTimeNow()) then
            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.TWIRLBLADE_ATTACK_2)
            KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_TWIRLBLADE_ATTACK_2)
            AudioManager:playAudio(GameSound.SPEAR_STAB_1)
            p2.nextAttack = Workspace:GetServerTimeNow() + 0.45
        end

        return nil
    end)

    local track, v3

    ClientSyncEvents.SwordCharge:connect(function(p4) -- line: 75
        -- upvalues: p2 (copy), track (ref), v3 (ref), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy), ItemType (copy)
        if p4.itemType ~= ItemType.GUARDS_SPEAR or Workspace:GetServerTimeNow() < p2.nextAttack then
            return nil
        end

        task.spawn(function() -- line: 82
            -- upvalues: p4 (copy), p2 (copy), track (ref), v3 (ref), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), getItemMeta (copy)
            if p4.chargeState == ChargeState.Charging then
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

                local sword = getItemMeta(p4.itemType).sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if not sword then
                    return nil
                end

                p2:playAudio()
                task.wait(0.1)

                local IsCharging = Players.LocalPlayer:GetAttribute("IsCharging")

                if IsCharging == 0 or IsCharging ~= IsCharging or IsCharging == "" or not IsCharging then
                    return nil
                end

                track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SPEAR_CHARGE_1))
                track:Play()
                track:GetMarkerReachedSignal("end"):Connect(function() -- line: 114
                    -- upvalues: track (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:AdjustSpeed(0)
                    end
                end)
                v3 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SPEAR_CHARGE)

                if v3 then
                    v3:GetMarkerReachedSignal("end"):Connect(function() -- line: 124
                        -- upvalues: v3 (ref)
                        local v4 = v3

                        if v4 ~= nil then
                            v4:AdjustSpeed(0)
                        end
                    end)
                end

                p2.animationMaid:GiveTask(function() -- line: 131
                    -- upvalues: track (ref), v3 (ref)
                    local track2 = track

                    if track2 ~= nil then
                        track2:Stop()
                    end

                    local track3 = track

                    if track3 ~= nil then
                        track3:Destroy()
                    end

                    local v5 = v3

                    if v5 ~= nil then
                        v5:Stop()
                    end

                    local v6 = v3

                    if v6 ~= nil then
                        v6:Destroy()
                    end
                end)
            elseif p4.chargeState == ChargeState.Charged then
            end

            if p4.chargeState ~= ChargeState.Idle then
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

            local v7 = v3

            if v7 ~= nil then
                v7:Stop()
            end

            local v8 = v3

            if v8 ~= nil then
                v8:Destroy()
            end

            p2.animationMaid:DoCleaning()
        end)
    end)
end

function self.playAudio(p5) -- line: 174
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v9 = AudioManager:playAudio(GameSound.SPEAR_CHARGE)

    if v9 then
        p5.animationMaid:GiveTask(function() -- line: 177
            -- upvalues: v9 (copy)
            v9:Stop()
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
