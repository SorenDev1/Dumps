-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ActionButton, GamepadAction, RandomUtil, AudioManager = out.ActionButton, out.GamepadAction, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "PlayerVacuumController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 43
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "PlayerVacuumController"
    p1.maid = Maid.new()
    p1.activeVacuumingEffects = {}
    p1.activeProximityPrompts = {}
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: Flamework (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), RunService (copy), Workspace (copy), HandKnitController (copy), CooldownId (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    RunService.Heartbeat:Connect(function() -- line: 53
        -- upvalues: p2 (copy), Workspace (copy)
        for v3, v4 in p2.activeVacuumingEffects do
            if Workspace:GetServerTimeNow() - v4.startTime > 1.5 then
                p2:cleanVacuumingEffect(v3)
            end
        end
    end)
    default.Client:OnEvent("PlayerReleasedFromVacuum", function(p3) -- line: 60
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient2 (copy), Workspace (copy), EntityUtil (copy), GameSound (copy)
        local v5 = EntityUtil:getEntity(p3.victimEntityInstance)
        local v6 = EntityUtil:getEntity(p3.attackerEntityInstance)

        AudioManager:playAudio(GameSound.GHOST_VACUUM_SHOOT, {
            position = if if v5 == nil then v5 else v5:isLocalPlayer() then nil else p3.victimEntityInstance:GetPrimaryPartCFrame().Position
        })

        if (if v5 == nil then v5 else v5:isLocalPlayer()) and Workspace.CurrentCamera then
            Workspace.CurrentCamera.CameraSubject = p3.victimEntityInstance.Humanoid
        end

        if if v6 == nil then v6 else v6:isLocalPlayer() then
            local PrimaryPartCFrame = v6:getInstance():GetPrimaryPartCFrame()

            KnitClient2.Controllers.ScreenShakeController:shake(PrimaryPartCFrame.Position, PrimaryPartCFrame * Vector3.new(-0.25, 0, -1) - PrimaryPartCFrame.Position, {
                magnitude = 0.15,
                duration = 0.15,
                cycles = 2
            })
        end

        if v5 ~= nil then
            v5 = v5:isLocalPlayer()
        end

        if v5 or (if v6 == nil then v6 else v6:isLocalPlayer()) then
            local cooldownbarMaid = p2.cooldownbarMaid

            if cooldownbarMaid ~= nil then
                cooldownbarMaid:DoCleaning()
            end
        end
    end)
    default.Client:OnEvent("PlayerVacuumed", function(p4) -- line: 120
        -- upvalues: p2 (copy), Flamework (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Workspace (copy), CooldownId (copy), EntityUtil (copy), GameSound (copy)
        local v7 = EntityUtil:getEntity(p4.victimEntityInstance)
        local v8 = EntityUtil:getEntity(p4.attackerEntityInstance)
        local v9 = if v8 == nil then v8 else v8:isLocalPlayer()
        local v10 = if v7 == nil then v7 else v7:isLocalPlayer()

        AudioManager:playAudio(GameSound.VACUUM_CATCH, {
            position = if (if v8 == nil then v8 else v8:isLocalPlayer()) or (if v7 == nil then v7 else v7:isLocalPlayer()) then nil else p4.victimEntityInstance:GetPrimaryPartCFrame().Position
        })

        if v9 then
            AudioManager:playAudio(RandomUtil.fromList(GameSound.DAMAGE_1, GameSound.DAMAGE_2, GameSound.DAMAGE_3))

            local v11 = if v8 == nil then v8 else v8:getInstance():GetPrimaryPartCFrame()

            if v11 then
                KnitClient2.Controllers.ScreenShakeController:shake(v11.Position, v11 * Vector3.new(-0.25, 0, -1) - v11.Position, {
                    magnitude = 0.15,
                    duration = 0.15,
                    cycles = 2
                })
            end
        end

        if v10 and Workspace.CurrentCamera then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                message = "You are stuck in " .. p4.attackerEntityInstance.Name .. "'s vacuum for the next few seconds!"
            })
            Workspace.CurrentCamera.CameraSubject = p4.attackerEntityInstance.Humanoid
        end

        if not (v9 or v10) then
            return
        end

        p2.cooldownbarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.PLAYER_VACUUM)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.PLAYER_VACUUM, p4.expirationTime - Workspace:GetServerTimeNow(), {
            cooldownBar = {
                color = Color3.fromRGB(54, 145, 224)
            }
        })

        local v12 = AudioManager:playAudio(GameSound.ACTIVE_VACUUM_LOOP, {
            looped = true,
            volumeMultiplier = 0.1
        })

        p2.cooldownbarMaid:GiveTask(function() -- line: 189
            -- upvalues: v12 (copy)
            if v12 then
                v12:Destroy()
            end
        end)
        task.delay(p4.expirationTime - Workspace:GetServerTimeNow(), function() -- line: 194
            -- upvalues: p2 (copy)
            local cooldownbarMaid = p2.cooldownbarMaid

            if cooldownbarMaid ~= nil then
                cooldownbarMaid:DoCleaning()
            end
        end)
    end)
    default.Client:OnEvent("PlayerVacuuming", function(p5) -- line: 202
        -- upvalues: p2 (copy), Players (copy), InventoryUtil (copy), ItemType (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.attacker)

        if PlayerFromCharacter == nil then
            return nil
        end

        local v13 = InventoryUtil.getHandItem(PlayerFromCharacter)

        if v13 == nil or v13.itemType ~= ItemType.PLAYER_VACUUM then
            return nil
        end

        if p5.action == "Start" then
            p2:cleanVacuumingEffect(PlayerFromCharacter)
            p2:createVacuumingEffect(PlayerFromCharacter, p5.attacker, p5.victim)
        elseif p5.action == "Stop" then
            p2:cleanVacuumingEffect(PlayerFromCharacter)
        end
    end)
end

function self.isRelevantItem(_, p7) -- line: 219
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.PLAYER_VACUUM
end

function self.onEnable(p8, _, _) -- line: 222
    -- upvalues: Flamework (copy), ActionButton (copy), GamepadAction (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default (copy)
    p8.maid = Maid.new()

    local v14 = EntityUtil:getLocalPlayerEntity()

    if v14 ~= nil then
        v14 = v14:getInstance()
    end

    if v14 then
        local maid = p8.maid
        local PlayerStoredInVacuum = v14:GetAttributeChangedSignal("PlayerStoredInVacuum")
        local v15 = v14

        maid:GiveTask(PlayerStoredInVacuum:Connect(function() -- line: 230
            -- upvalues: p8 (copy), v15 (copy), Flamework (copy), ActionButton (copy), GamepadAction (copy), src2 (copy), default (copy)
            if v15:GetAttribute("PlayerStoredInVacuum") == true then
                for v16 in p8.activeProximityPrompts do
                    v16.Enabled = false
                end

                p8.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(ActionButton, {
                    actionName = "vacuum-release",
                    text = "Release Player Early",
                    priority = 50,
                    onActivated = function() -- onActivated | line: 237
                        -- upvalues: default (copy)
                        default.Client:Get("UseVacuum"):SendToServer({
                            action = "Release"
                        })
                    end,
                    interactionKey = Enum.KeyCode.X,
                    gamepadInteractionKey = GamepadAction.CloseMenu
                }))
            else
                for v17 in p8.activeProximityPrompts do
                    v17.Enabled = true
                end

                if p8.uiMaid then
                    p8.uiMaid:DoCleaning()
                    p8.uiMaid = nil
                end
            end
        end))
    end

    for _, v18 in EntityUtil:getAliveEntityInstances() do
        if v18:GetAttribute("Team") ~= Players.LocalPlayer:GetAttribute("Team") and v18.PrimaryPart then
            local v19 = Maid.new()

            p8.activeProximityPrompts[KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                Name = "VacuumProximityPrompt",
                ActionText = "Vacuum",
                Enabled = true,
                HoldDuration = 1.5,
                MaxActivationDistance = 16,
                RequiresLineOfSight = false,
                ObjectText = v18.Name,
                PromptButtonHoldBegan = function() -- PromptButtonHoldBegan | line: 269
                    -- upvalues: v18 (copy), v19 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
                    local v20 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PLAYER_VACUUM_SUCK, {
                        looped = true
                    })

                    if v20 then
                        v19:GiveTask(function() -- line: 274
                            -- upvalues: v20 (copy)
                            return v20:Stop()
                        end)
                    end

                    default.Client:Get("UseVacuum"):SendToServer({
                        action = "BeginCharging",
                        entityInstance = v18
                    })
                end,
                PromptButtonHoldEnded = function() -- PromptButtonHoldEnded | line: 283
                    -- upvalues: v18 (copy), v19 (copy), default (copy)
                    v19:DoCleaning()
                    default.Client:Get("UseVacuum"):SendToServer({
                        action = "StopCharging",
                        entityInstance = v18
                    })
                end,
                Triggered = function() -- Triggered | line: 290
                    -- upvalues: v18 (copy), default (copy)
                    default.Client:Get("UseVacuum"):SendToServer({
                        action = "Suck",
                        entityInstance = v18
                    })
                end,
                Parent = v18.PrimaryPart
            })] = true
        end
    end
end

function self.onDisable(p11) -- line: 303
    -- upvalues: Players (copy)
    p11.maid:DoCleaning()

    local uiMaid = p11.uiMaid

    if uiMaid ~= nil then
        uiMaid:DoCleaning()
    end

    p11:cleanVacuumingEffect(Players.LocalPlayer)

    for v21 in p11.activeProximityPrompts do
        v21:Destroy()
    end
end

function self.cleanVacuumingEffect(p12, p13) -- line: 314
    local v22 = p12.activeVacuumingEffects[p13]

    if v22 then
        p12.activeVacuumingEffects[p13] = nil
        v22.maid:DoCleaning()
    end
end

function self.createVacuumingEffect(p14, p15, p16, p17) -- line: 325
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), bindFirstPersonAttachment (copy), EntityUtil (copy), ItemType (copy), GameSound (copy)
    local v23 = EntityUtil:getEntity(p15)

    if v23 ~= nil then
        v23 = v23:getHandItemInstanceFromCharacter()
    end

    if (if v23 == nil then v23 else v23.Name) ~= ItemType.PLAYER_VACUUM then
        return nil
    end

    local Handle = v23:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("BeamAttachment")
    end

    if not (if Handle == nil then Handle else Handle:IsA("Attachment")) then
        return nil
    end

    local v24 = p15 == Players.LocalPlayer
    local GHOST_VACUUM_SUCKING_LOOP = GameSound.GHOST_VACUUM_SUCKING_LOOP
    local t7 = {}

    if v24 then
        t7.position = nil
        t7.parent = nil
    else
        t7.position = p16:GetPrimaryPartCFrame().Position
        t7.parent = p16.PrimaryPart
    end

    local v25 = AudioManager:playAudio(GHOST_VACUUM_SUCKING_LOOP, t7)

    if v25 == nil then
        return nil
    end

    local v26 = Maid.new()

    v26:GiveTask(function() -- line: 359
        -- upvalues: v25 (copy)
        return v25:Destroy()
    end)

    local v27

    if v24 == true then
        local PrimaryPartCFrame = p17:GetPrimaryPartCFrame()

        v27 = KnitClient2.Controllers.ScreenShakeController:shake(PrimaryPartCFrame.Position, PrimaryPartCFrame * Vector3.new(-0.25, 0, -1) - PrimaryPartCFrame.Position, {
            magnitude = 0.2,
            duration = 1.5,
            cycles = 40
        })
    end

    if v27 then
        v26:GiveTask(v27)
    end

    local clone = ReplicatedStorage.Assets.Effects.VacuumBeam:Clone()

    clone.Name = "PlayerVacuumBeam"
    clone.Attachment0 = Handle
    clone.Attachment1 = p17.HumanoidRootPart.RootRigAttachment
    clone.Parent = if v24 then Workspace else p16
    v26:GiveTask(clone)

    if v24 then
        v26:GiveTask(bindFirstPersonAttachment(Handle, function(p18) -- line: 386
            -- upvalues: ItemType (copy)
            if p18.Name ~= ItemType.PLAYER_VACUUM then
                return nil
            end

            local Handle = p18:FindFirstChild("Handle")

            if Handle ~= nil then
                Handle = Handle:FindFirstChild("BeamAttachment")
            end

            return if if Handle == nil then Handle else Handle:IsA("Attachment") then Handle else nil
        end, function(p19) -- line: 400
            -- upvalues: clone (copy)
            clone.Attachment0 = p19

            return clone.Attachment0
        end))
    end

    for _, v30 in { p16, p17 } do
        v26:GiveTask(v30.AncestryChanged:Connect(function() -- line: 406
            -- upvalues: p14 (copy), p15 (copy), v30 (copy), Workspace (copy)
            if v30:IsDescendantOf(Workspace) then
                return
            end

            p14:cleanVacuumingEffect(p15)
        end))
    end

    v26:GiveTask(v23.AncestryChanged:Connect(function() -- line: 412
        -- upvalues: p14 (copy), p15 (copy), p16 (copy), v23 (ref)
        if not v23:IsDescendantOf(p16) then
            p14:cleanVacuumingEffect(p15)
        end
    end))
    p14.activeVacuumingEffects[p15] = {
        startTime = Workspace:GetServerTimeNow(),
        maid = v26
    }
end

KnitClient.CreateController(self.new())

return nil
