-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, TweenService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "oasis", "oasis-constants")
local OasisBalance, OasisTargetIndicator, OasisVesselMode, OasisVesselScaling = v1.OasisBalance, v1.OasisTargetIndicator, v1.OasisVesselMode, v1.OasisVesselScaling
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent, "target-selector", "target-selector-util")
local TargetSelector, TargetType = v2.TargetSelector, v2.TargetType
local OasisVesselModeUi = RuntimeLib.import(script, script.Parent, "ui", "oasis-vessel-indicator-ui").OasisVesselModeUi
local t1 = {
    GameSound.OASIS_HEAL_PROJECTILE_1,
    GameSound.OASIS_HEAL_PROJECTILE_2,
    GameSound.OASIS_HEAL_PROJECTILE_3,
    GameSound.OASIS_HEAL_PROJECTILE_4
}
local t2 = {
    GameSound.OASIS_HEAL_PROJECTILE_1,
    GameSound.OASIS_HEAL_PROJECTILE_2,
    GameSound.OASIS_HEAL_PROJECTILE_3,
    GameSound.OASIS_HEAL_PROJECTILE_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "OasisVesselController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 55
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 59
    -- upvalues: Maid (copy), HandKnitController (copy), OasisVesselMode (copy), default3 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "OasisVesselController"
    p1.maid = Maid.new()
    p1.vesselMode = OasisVesselMode.HEAL
    p1.enabledAbility = nil
    p1.handItemModel = nil
    p1.viewmodelHandItemModel = nil
    p1.attemptFireProjectilesRemote = default3.Client:Get("AttemptFireOasisProjectiles")
    p1.projectilesFiredEvent = default3.Client:Get("OasisProjectileFired")
    p1.projectileLoopMaid = Maid.new()
    p1.modeTree = nil
    p1.settingUpStackTree = false
    p1.lastFire = 0
end

function self.KnitStart(p2) -- line: 74
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), OasisVesselMode (copy), TargetSelector (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 76
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), OasisVesselMode (copy)
        if p3:isCancelled() or p3.userCharacter ~= Players.LocalPlayer.Character or p3.ability ~= AbilityId.OASIS_SWAP_STAFF then
            return nil
        end

        p2:setState(if p2.vesselMode == OasisVesselMode.HEAL then OasisVesselMode.BUFF else OasisVesselMode.HEAL)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p4) -- line: 89
        -- upvalues: p2 (copy), Players (copy)
        if p4:isCancelled() or p4.userCharacter ~= Players.LocalPlayer.Character or not p2:isOrbAbility(p4.ability) then
            return nil
        end

        p2:attemptFireProjectile(false)
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 101
        -- upvalues: p2 (copy), Players (copy), TargetSelector (copy)
        if not p5:isCancelled() and p5.userCharacter == Players.LocalPlayer.Character and p2:isOrbAbility(p5.ability) then
            if TargetSelector:getTargetEntity() then
                return
            end

            p5:setCancelled(true)
        end

        return nil
    end)
    ClientSyncEvents.AbilityInputStateChanged:connect(function(p6) -- line: 116
        -- upvalues: p2 (copy)
        if not p2:isOrbAbility(p6.ability.abilityId) then
            return nil
        end

        local inputState = p6.inputState

        if inputState == Enum.UserInputState.Begin then
            p2:beginProjectileFireLoop()
        else
            if inputState ~= Enum.UserInputState.End and inputState ~= Enum.UserInputState.Cancel then
                return
            end

            p2:endProjectileFireLoop()
        end
    end)
    p2.projectilesFiredEvent:Connect(function(p7, p8, p9, p10) -- line: 138
        -- upvalues: p2 (copy), Players (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p7)
        local v6 = not PlayerByUserId

        if not v6 then
            v6 = not (if p8 == nil then p8 else p8.Parent)
        end

        if v6 then
            return nil
        end

        p2:createProjectilesEffect(PlayerByUserId, p8, p9, p10)
    end)
end

function self.beginProjectileFireLoop(p11) -- line: 155
    -- upvalues: Maid (copy), ClientSyncEvents (copy), OasisBalance (copy)
    p11.projectileLoopMaid:DoCleaning()

    local v7 = Maid.new()

    p11.projectileLoopMaid = v7

    local n1 = 0
    local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(OasisBalance.ProjectileCooldown).cooldown

    v7:GiveTask(task.spawn(function() -- line: 161
        -- upvalues: p11 (copy), n1 (ref), cooldown (copy)
        while true do
            n1 = os.clock()
            p11:attemptFireProjectile(true)
            task.wait(cooldown)
        end
    end))
end

function self.endProjectileFireLoop(p12) -- line: 169
    p12.projectileLoopMaid:DoCleaning()
end

function self.isOrbAbility(_, p14) -- line: 172
    -- upvalues: AbilityId (copy)
    if p14 == AbilityId.OASIS_HEAL_PROJECTILE then
        return true
    end

    return p14 == AbilityId.OASIS_BUFF_PROJECTILE
end

function self.setState(p15, p16) -- line: 175
    -- upvalues: OasisVesselMode (copy)
    p15.vesselMode = p16

    if p15.vesselMode == OasisVesselMode.HEAL then
        p15:enableHealAbility()
    else
        p15:enableBuffAbility()
    end

    p15:swapHandItemColorScheme()
    p15:swapTargetIndicator()
    p15:updateTree()
end

function self.swapTargetIndicator(p17) -- line: 190
    -- upvalues: OasisTargetIndicator (copy), TargetSelector (copy)
    local v8 = TargetSelector:getBillboard()

    if not v8 then
        return nil
    end

    local v9 = OasisTargetIndicator[p17.vesselMode]

    TargetSelector:setTargetIcon(v9.Icon)
    v8.ImageLabel.Size = v9.ImageSize

    local v10 = v8:WaitForChild("TextLabel", 3)

    if v10 then
        v10.Size = v9.TextLabelSize
    end
end

function self.swapHandItemColorScheme(p18) -- line: 205
    -- upvalues: TweenService (copy), OasisBalance (copy), OasisVesselMode (copy)
    local v11 = if p18.vesselMode == OasisVesselMode.HEAL then OasisBalance.HealingColor else OasisBalance.DamageBuffColor

    if p18.handItemModel then
        local Light = p18.handItemModel.Light

        task.spawn(function() -- line: 208
            -- upvalues: v11 (copy), Light (copy), TweenService (copy)
            TweenService:Create(Light, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {
                Color = v11
            }):Play()
        end)

        if p18.handItemModel.Beads then
            local Beads = p18.handItemModel.Beads

            task.spawn(function() -- line: 208
                -- upvalues: v11 (copy), Beads (copy), TweenService (copy)
                TweenService:Create(Beads, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {
                    Color = v11
                }):Play()
            end)
        end
    end

    if p18.viewmodelHandItemModel then
        local Light = p18.viewmodelHandItemModel.Light

        task.spawn(function() -- line: 208
            -- upvalues: v11 (copy), Light (copy), TweenService (copy)
            TweenService:Create(Light, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {
                Color = v11
            }):Play()
        end)

        if not p18.viewmodelHandItemModel.Beads then
            return
        end

        local Beads = p18.viewmodelHandItemModel.Beads

        task.spawn(function() -- line: 208
            -- upvalues: v11 (copy), Beads (copy), TweenService (copy)
            TweenService:Create(Beads, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {
                Color = v11
            }):Play()
        end)
    end
end

function self.createProjectilesEffect(_, p20, p21, p22, p23) -- line: 227
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), OasisBalance (copy), OasisVesselMode (copy), OasisVesselScaling (copy), t1 (copy), t2 (copy)
    local Character = p20.Character

    if Character ~= nil then
        Character = Character:GetPivot()
    end

    if not Character then
        return nil
    end

    AnimationUtil:playAnimation(p20, GameAnimationUtil:getAssetId(AnimationType.PUNCH))

    if p20 == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
    end

    local numberOrbs = OasisVesselScaling[p23].numberOrbs
    local n2 = 0
    local v12 = false

    while true do
        local v13 = n2

        if v12 then
            n2 += 1
            v13 = n2
        else
            v12 = true
        end

        if not (n2 < numberOrbs) then
            break
        end

        local clone = if p22 == OasisVesselMode.HEAL then ReplicatedStorage.Assets.Effects.OasisHealProjectile:Clone() else ReplicatedStorage.Assets.Effects.OasisBuffProjectile:Clone()

        clone.Parent = Workspace
        clone:PivotTo(Character)

        local function v14() -- line: 257
            -- upvalues: clone (copy)
            if clone.Parent then
                clone:Destroy()
            end
        end

        local v17 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
        local spawn = task.spawn
        local Character2 = Character

        spawn(function() -- line: 263
            -- upvalues: p21 (copy), p22 (copy), v13 (ref), clone (copy), v14 (copy), v17 (copy), Character2 (copy), AudioManager (copy), OutQuad (copy), default2 (copy), OasisBalance (copy), OasisVesselMode (copy), t1 (copy), t2 (copy)
            task.wait(v13 * OasisBalance.ProjectileInterval)

            if p21.Parent then
                default2(OasisBalance.ProjectileTravelTime, OutQuad, function(p24) -- line: 269
                    -- upvalues: p21 (copy), clone (copy), v17 (copy), Character2 (copy)
                    if not (p21.Parent and clone.Parent) then
                        return nil
                    end

                    local Pivot = p21:GetPivot()
                    local v19 = math.sin(p24 * 3.141592653589793)

                    clone:PivotTo((Character2:Lerp(Pivot, p24) + v17 * Vector3.new(v19, v19, v19)) * CFrame.Angles(6.283185307179586 * (p24 % 2), 6.283185307179586 * (p24 % 3), 6.283185307179586 * (p24 % 1.5)))
                end, 0, 1):Wait()

                if p21.Parent and clone.Parent then
                    local v24

                    if p22 == OasisVesselMode.HEAL then
                        local v25 = v13

                        v24 = t1[math.min(v25, #t1 - 1) + 1]
                    else
                        local v27 = v13

                        v24 = t2[math.min(v27, #t2 - 1) + 1]
                    end

                    AudioManager:playAudio(v24, {
                        position = p21:GetPivot().Position
                    })

                    local Descendants = clone:GetDescendants()

                    local function v29(p25) -- line: 293
                        if p25:IsA("BasePart") then
                            p25.Transparency = 1
                        elseif p25:IsA("ParticleEmitter") then
                            p25.Enabled = false
                        end
                    end

                    for v30, v31 in Descendants do
                        local _ = v30 - 1

                        if v31:IsA("BasePart") then
                            v31.Transparency = 1
                        elseif v31:IsA("ParticleEmitter") then
                            v31.Enabled = false
                        end
                    end

                    task.delay(2, v14)

                    return
                end
            end

            if clone.Parent then
                clone:Destroy()
            end

            return nil
        end)
        n2 = v13
    end
end

function self.attemptFireProjectile(p26, p27) -- line: 309
    -- upvalues: AudioManager (copy), ClientSyncEvents (copy), OasisBalance (copy), GameSound (copy), TargetSelector (copy)
    local v32 = TargetSelector:getTargetEntity()

    if not v32 then
        return nil
    end

    local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(OasisBalance.ProjectileCooldown).cooldown

    if os.clock() - p26.lastFire <= cooldown * 0.99 then
        return nil
    end

    p26.lastFire = os.clock()
    p26.attemptFireProjectilesRemote:CallServerAsync(v32:getInstance(), p26.vesselMode):andThen(function(p28) -- line: 320
        -- upvalues: p27 (copy), AudioManager (copy), GameSound (copy)
        if not p28 and not p27 then
            AudioManager:playAudio(GameSound.OASIS_CANNOT_TARGET)
        end
    end)
end

function self.isRelevantItem(_, p30) -- line: 328
    -- upvalues: OasisBalance (copy)
    local VesselItems = OasisBalance.VesselItems
    local itemType = p30.itemType

    return table.find(VesselItems, itemType) ~= nil
end

function self.onEnable(p31, p32, p33) -- line: 333
    -- upvalues: Flamework (copy), ReplicatedStorage (copy), AbilityId (copy), EntityUtil (copy), BedwarsImageId (copy), OasisBalance (copy), OasisVesselMode (copy), StatusEffectType (copy), StatusEffectUtil (copy), TargetSelector (copy), TargetType (copy)
    TargetSelector:enableTargetSelector(TargetType.ALL, {
        requireSight = true,
        positionDistanceOnly = true,
        overrideOriginDistance = 70,
        distance = OasisBalance.ProjectileRange,
        callback = function(p34) -- callback | line: 339
            -- upvalues: p31 (copy), EntityUtil (copy), OasisBalance (copy), OasisVesselMode (copy), StatusEffectType (copy), StatusEffectUtil (copy), TargetSelector (copy)
            local v33 = EntityUtil:getLocalPlayerEntity()
            local v34

            if not v33 or v33:canAttack(p34) then
                return false
            else
                v34 = if p31.vesselMode == OasisVesselMode.HEAL then not EntityUtil:entityReceivesHealingAsPlayer(p34) else not EntityUtil:entityDealsDamageAsPlayer(p34)
            end

            if v34 then
                return false
            end

            local v36 = if p31.vesselMode == OasisVesselMode.HEAL then p34:getHealthPercent() ~= 1 else StatusEffectUtil:getStacks(p34:getInstance(), StatusEffectType.OASIS_BUFF_CHARGE) < OasisBalance.MaxBuffStacks

            if v36 and p31.vesselMode == OasisVesselMode.BUFF then
                local v38 = tostring(StatusEffectUtil:getStacks(p34:getInstance(), StatusEffectType.OASIS_BUFF_CHARGE))
                local v39 = TargetSelector:getBillboard()

                if v39 ~= nil then
                    v39 = v39:WaitForChild("TextLabel", 3)
                end

                if v39 then
                    v39.Text = v38
                end
            end

            return v36
        end
    })
    TargetSelector:setCustomBillboard((ReplicatedStorage.Assets.Misc.TargetSelectorBillboard_Oasis:Clone()))
    p31.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OASIS_SWAP_STAFF, {
        abilityType = "ItemSecondary",
        abilityButton = {
            icon = BedwarsImageId.OASIS_SWAP
        }
    }):expect())
    p31:setState(p31.vesselMode)
    p31.maid:GiveTask(function() -- line: 373
        -- upvalues: p31 (copy)
        if p31.enabledAbility then
            p31.enabledAbility.Destroy()
        end
    end)
    task.delay(0.5, function() -- line: 379
        -- upvalues: p31 (copy), p32 (copy), p33 (copy)
        if not p33() then
            return nil
        end

        p31:storeHandItem(p32.itemType)
    end)
    p31:setUpTree()
end

function self.setUpTree(p35) -- line: 388
    -- upvalues: KnitClient (copy), src2 (copy), OasisVesselModeUi (copy)
    if not p35.modeTree and not p35.settingUpStackTree then
        p35.settingUpStackTree = true
        p35.modeTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src2.createElement(OasisVesselModeUi, {
            mode = p35.vesselMode
        }))
    end
end

function self.updateTree(p36) -- line: 396
    -- upvalues: src2 (copy), OasisVesselModeUi (copy)
    if p36.modeTree then
        src2.update(p36.modeTree, src2.createElement(OasisVesselModeUi, {
            mode = p36.vesselMode
        }))
    end
end

function self.storeHandItem(p37, p38) -- line: 403
    -- upvalues: default (copy), KnitClient2 (copy), Players (copy), EntityUtil (copy), ItemType (copy)
    task.spawn(function() -- line: 404
        -- upvalues: p37 (copy), default (copy), Players (copy), EntityUtil (copy), ItemType (copy)
        local v40 = EntityUtil:getEntity(Players.LocalPlayer)

        if v40 ~= nil then
            v40 = v40:getHandItemInstanceFromCharacter()
        end

        if v40 then
            local v41 = v40:WaitForChild("Handle", 3)

            if v41 then
                local v42 = v41:WaitForChild("Light", 3)

                if v42 then
                    local v43 = if v40.Name == ItemType.OASIS_VESSEL_3 then v41:WaitForChild("Beads", 1) else nil

                    if v40.Name ~= ItemType.OASIS_VESSEL_3 or v43 then
                        p37.handItemModel = {
                            Light = v42,
                            Beads = v43
                        }
                        p37:swapHandItemColorScheme()

                        return
                    end

                    default.Warn("OasisVesselController: \"Beads\" did not appear under " .. v41:GetFullName())
                else
                    default.Warn("OasisVesselController: \"Light\" did not appear under " .. v41:GetFullName())
                end
            end
        end

        return nil
    end)
    task.spawn(function() -- line: 433
        -- upvalues: p37 (copy), p38 (copy), default (copy), KnitClient2 (copy), ItemType (copy)
        local v44 = KnitClient2.Controllers.ViewmodelController:getViewModel()

        if v44 ~= nil then
            v44 = v44:FindFirstChild(p38)
        end

        if v44 then
            local v45 = v44:WaitForChild("Handle", 3)

            if v45 then
                local v46 = v45:WaitForChild("Light", 3)

                if v46 then
                    local v47 = if v44.Name == ItemType.OASIS_VESSEL_3 then v45:WaitForChild("Beads", 1) else nil

                    if v44.Name ~= ItemType.OASIS_VESSEL_3 or v47 then
                        p37.viewmodelHandItemModel = {
                            Light = v46,
                            Beads = v47
                        }
                        p37:swapHandItemColorScheme()

                        return
                    end

                    default.Warn("OasisVesselController: \"Beads\" did not appear under " .. v45:GetFullName())
                else
                    default.Warn("OasisVesselController: \"Light\" did not appear under " .. v45:GetFullName())
                end
            end
        end

        return nil
    end)
end

function self.enableHealAbility(p39) -- line: 463
    -- upvalues: Flamework (copy), AudioManager (copy), AbilityId (copy), GameSound (copy)
    local enabledAbility = p39.enabledAbility

    if enabledAbility ~= nil then
        enabledAbility.Destroy()
    end

    p39.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OASIS_HEAL_PROJECTILE, {
        clickToTrigger = true,
        abilityType = "ItemPrimary"
    }):expect()
    AudioManager:playAudio(GameSound.OASIS_SWAP_HEAL, {
        position = nil
    })
end

function self.enableBuffAbility(p40) -- line: 476
    -- upvalues: Flamework (copy), AudioManager (copy), AbilityId (copy), GameSound (copy)
    local enabledAbility = p40.enabledAbility

    if enabledAbility ~= nil then
        enabledAbility.Destroy()
    end

    p40.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.OASIS_BUFF_PROJECTILE, {
        clickToTrigger = true,
        abilityType = "ItemPrimary"
    }):expect()
    AudioManager:playAudio(GameSound.OASIS_SWAP_BUFF, {
        position = nil
    })
end

function self.onDisable(p41) -- line: 489
    -- upvalues: ContextActionService (copy), TargetSelector (copy)
    p41:endProjectileFireLoop()
    TargetSelector:disableTargetSelector()
    p41.maid:DoCleaning()
    ContextActionService:UnbindAction("OASIS-VESSEL")
end

KnitClient.CreateController(self.new())

return nil
