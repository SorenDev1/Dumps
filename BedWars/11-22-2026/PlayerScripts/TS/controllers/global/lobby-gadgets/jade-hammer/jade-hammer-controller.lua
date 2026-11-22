-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, StarterPlayer, Workspace = services.Players, services.StarterPlayer, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local JadeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "jade-balance").JadeBalance
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "JadeHammerController"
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
    p1.Name = "JadeHammerController"
    p1.maid = Maid.new()
    p1.slamMaid = Maid.new()
    p1.readyTime = -1
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), default2 (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 52
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        if p3:isCancelled() or p3.ability ~= AbilityId.JADE_HAMMER_JUMP or p3.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        p2:startJadeHammerLeap()
    end)
    default2.Client:Get("JadeHammerSlamEffect"):Connect(function(p4) -- line: 58
        -- upvalues: p2 (copy), Players (copy)
        if p4.player == Players.LocalPlayer then
            p2.slamMaid:DoCleaning()
        end
    end)
end

function self.useJadeHammer(p5) -- line: 64
    -- upvalues: Flamework (copy), Players (copy), Workspace (copy), AbilityId (copy), JadeBalance (copy), CooldownId (copy), EntityUtil (copy)
    local v3 = EntityUtil:getLocalPlayerEntity()

    if v3 ~= nil then
        v3 = v3:getItemTypeInHand()
    end

    local v4 = JadeBalance.getHammerDefinition(v3)
    local Character = Players.LocalPlayer.Character
    local v5 = if Character == nil then Character else Character.PrimaryPart
    local v6 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")

    if not (v4 and Character and v5 and v6) then
        return nil
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.JADE_HAMMER) then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.JADE_HAMMER) < 0.25 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.JADE_HAMMER, "buffer", function() -- line: 88
                -- upvalues: p5 (copy)
                if p5:isEnabled() then
                    p5:useJadeHammer()
                end
            end)
        end

        return nil
    end

    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.JADE_HAMMER_JUMP) or p5.readyTime > Workspace:GetServerTimeNow() then
        return nil
    end

    p5.readyTime = Workspace:GetServerTimeNow() + 1
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.JADE_HAMMER_JUMP)
end

function self.startJadeHammerLeap(p6) -- line: 106
    -- upvalues: RuntimeLib (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), StarterPlayer (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), JadeBalance (copy), CharacterUtil (copy), EntityUtil (copy)
    local v7 = EntityUtil:getLocalPlayerEntity()

    if v7 ~= nil then
        v7 = v7:getItemTypeInHand()
    end

    local v8 = JadeBalance.getHammerDefinition(v7)
    local Character = Players.LocalPlayer.Character
    local v9 = if Character == nil then Character else Character.PrimaryPart
    local v10 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")

    if not (v8 and Character and v9 and v10) then
        return nil
    end

    p6.slamMaid:DoCleaning()

    local v11 = Maid.new()

    p6.slamMaid:GiveTask(v11)
    v11:GiveTask((KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = v8.moveSpeedMultiplier
    })))

    local v12 = false
    local connection

    connection = v10.Jumping:Connect(function(p7) -- line: 154
        -- upvalues: v8 (copy), v9 (copy), v12 (ref), connection (ref), KnitClient2 (copy), StarterPlayer (copy)
        if not p7 or v12 then
            return
        end

        v12 = true

        local connection2 = connection

        if connection2 ~= nil then
            connection2:Disconnect()
        end

        v9:ApplyImpulse(Vector3.new(0, v8.jumpForce, 0) * v9.AssemblyMass)
        KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    end)
    v11:GiveTask(connection)
    v11:GiveTask(function() -- line: 160
        -- upvalues: KnitClient2 (copy), StarterPlayer (copy)
        KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    end)
    v10.JumpHeight = 3

    if v10:GetState() == Enum.HumanoidStateType.Jumping then
        if not v12 then
            v12 = true

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            v9:ApplyImpulse(Vector3.new(0, v8.jumpForce, 0) * v9.AssemblyMass)
            KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
        end
    else
        v10:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)

    local v14 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.JADE_HAMMER_SLAM, {
        looped = false,
        restorePreviousTracks = true
    })

    if v14 then
        p6.slamMaid:GiveTask(v14:GetMarkerReachedSignal("pause"):Once(function() -- line: 175
            -- upvalues: v14 (copy)
            return v14:AdjustSpeed(0)
        end))
    end

    p6.slamMaid:GiveTask(function() -- line: 179
        -- upvalues: v14 (copy)
        if v14 ~= nil then
            v14:Stop()
        end
    end)

    local v15 = CharacterUtil.isAirborneState(v10:GetState())
    local v16 = v15

    if not v15 then
        v16 = v10.FloorMaterial == Enum.Material.Air
    end

    v11:GiveTask((v10.StateChanged:Connect(function(_, p9) -- line: 187
        -- upvalues: v16 (ref), v10 (copy), v11 (copy), CharacterUtil (copy)
        if CharacterUtil.isAirborneState(p9) then
            v16 = true
        elseif v16 and CharacterUtil.isGroundedState(p9) and v10.FloorMaterial ~= Enum.Material.Air then
            v11:DoCleaning()
        end
    end)))
    p6.slamMaid:GiveTask(v10.Died:Connect(function() -- line: 195
        -- upvalues: p6 (copy)
        return p6.slamMaid:DoCleaning()
    end))
    p6.slamMaid:GiveTask(Character.AncestryChanged:Connect(function() -- line: 198
        -- upvalues: p6 (copy), Character (copy), Workspace (copy)
        if not Character:IsDescendantOf(Workspace) then
            p6.slamMaid:DoCleaning()
        end
    end))

    local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(JadeBalance.HAMMER_COOLDOWN).cooldown
    local v17 = RuntimeLib.Promise.delay(JadeBalance.getMaximumSlamDuration(cooldown)):andThen(function() -- line: 204
        -- upvalues: p6 (copy)
        return p6.slamMaid:DoCleaning()
    end)

    p6.slamMaid:GiveTask(function() -- line: 207
        -- upvalues: v17 (copy)
        return v17:cancel()
    end)
end

function self.onEnable(p10, _, p12) -- line: 211
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy)
    p10:setupDestroyableYield(function() -- line: 212
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.JADE_HAMMER_JUMP, nil):expect()
    end)
    task.spawn(function() -- line: 215
        -- upvalues: p10 (copy), p12 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v18 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.JADE_HAMMER_IDLE, {
            looped = true
        })

        if p12() then
            p10.maid:GiveTask(function() -- line: 220
                -- upvalues: v18 (copy)
                if v18 ~= nil then
                    v18:Stop()
                end
            end)
        elseif v18 ~= nil then
            v18:Stop()
        end
    end)

    local v20 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-jade-hammer",
        boundFunction = function(_, p14, _) -- boundFunction | line: 237
            -- upvalues: p10 (copy)
            if p14 == Enum.UserInputState.Begin then
                p10:useJadeHammer()
            end
        end
    })

    p10.maid:GiveTask(v20)

    if DeviceUtil.isMobileControls() then
        p10:setupYield(function() -- line: 245
            -- upvalues: p10 (copy), default (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
            local v21 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v21 then
                local v22 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = BedwarsImageId.UP_MOBILE,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnPressDown = function() -- OnPressDown | line: 259
                            -- upvalues: p10 (copy)
                            p10:useJadeHammer()
                        end
                    })
                }), v21)

                return function() -- line: 264
                    -- upvalues: v22 (copy), src2 (copy)
                    src2.unmount(v22)
                end
            end

            default.Warn("[JadeHammerController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 249
                return nil
            end
        end)
    end
end

function self.onDisable(p16) -- line: 270
    p16.slamMaid:DoCleaning()
    p16.maid:DoCleaning()
end

function self.isRelevantItem(_, p18) -- line: 274
    -- upvalues: JadeBalance (copy)
    return JadeBalance.isJadeHammer(p18.itemType)
end

KnitClient.CreateController(self.new())

return nil
