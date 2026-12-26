-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityDisabled, AudioCategory, AudioManager, ClickHold = out.AbilityDisabled, out.AudioCategory, out.AudioManager, out.ClickHold
local MobileButton = out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local ConsumeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "consume-util").ConsumeUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "ConsumeController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ConsumeController"
    p1.maid = Maid.new()
    p1.lastDisabledNotification = 0
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: SyncEventPriority (copy), ClientSyncEvents (copy), HandKnitController (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.StartConsuming:setPriority(SyncEventPriority.HIGHEST + 1):connect(function(p3) -- line: 53
        -- upvalues: p2 (copy)
        if p3:isCancelled() then
            return nil
        end

        if p2:isConsumeDisabled(p3.itemType, true) then
            p3:setCancelled(true)
        end
    end)
end

function self.isConsumeDisabled(p4, p5, p6) -- line: 62
    -- upvalues: Flamework (copy), AbilityDisabled (copy), Maid (copy), src (copy), EntityUtil (copy), getItemMeta (copy), StatusEffectUtil (copy)
    local v3 = EntityUtil:getLocalPlayerEntity()
    local v4 = getItemMeta(p5)

    if v4 ~= nil then
        v4 = v4.consumable

        if v4 ~= nil then
            v4 = v4.blockingStatusEffects
        end
    end

    if v3 and v4 and StatusEffectUtil:hasAnyActive(v3:getInstance(), v4) then
        if p6 and not p4.disabledActionBarMaid then
            local v5 = time()

            p4.lastDisabledNotification = v5
            p4.disabledActionBarMaid = Maid.new()
            p4.disabledActionBarMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(AbilityDisabled)))
            p4.disabledActionBarMaid:GiveTask(function() -- line: 78
                -- upvalues: p4 (copy)
                p4.disabledActionBarMaid = nil
            end)
            task.delay(1.5, function() -- line: 81
                -- upvalues: p4 (copy), v5 (copy)
                if p4.lastDisabledNotification ~= v5 then
                    return nil
                end

                local disabledActionBarMaid = p4.disabledActionBarMaid

                if disabledActionBarMaid ~= nil then
                    disabledActionBarMaid:DoCleaning()
                end
            end)
        end

        return true
    end
end

function self.isRelevantItem(_, p8) -- line: 94
    -- upvalues: ConsumeUtil (copy)
    return ConsumeUtil:isConsumable(p8.itemType)
end

function self.onEnable(p9, p10) -- line: 97
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), ClickHold (copy), MobileButton (copy), KnitClient (copy), default (copy), Maid (copy), src (copy), Players (copy), UserInputService (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), getItemMeta (copy), default2 (copy), GameSound (copy)
    p9.maid:DoCleaning()

    local v6 = getItemMeta(p10.itemType)

    if not v6.consumable then
        return nil
    end

    local v7 = Maid.new()
    local v8 = false
    local v9, v10
    local consumeTime = v6.consumable.consumeTime
    local consumeTime2 = ClientSyncEvents.ConsumableConsumeTimeModifierCheck:fire(consumeTime).consumeTime
    local v11 = ClickHold.new(consumeTime2, v6.consumable.closeOnComplete)
    local stopConsuming
    local v12 = nil

    v11:setOnComplete(function() -- line: 111
        -- upvalues: p9 (copy), p10 (copy), v7 (copy), v8 (ref), v9 (ref), v10 (ref), stopConsuming (ref), v12 (ref), ClientSyncEvents (copy), default2 (copy)
        v7:DoCleaning()

        if p9:isConsumeDisabled(p10.itemType, true) then
            stopConsuming()
            ClientSyncEvents.StopConsuming:fire(p10.itemType, false)

            return nil
        end

        ClientSyncEvents.StopConsuming:fire(p10.itemType, true)
        v8 = false

        local v13 = v9

        if v13 ~= nil then
            v13:Stop()
        end

        local v14 = v10

        if v14 ~= nil then
            v14:Stop()
        end

        v12 = -1
        default2.Client:Get("ConsumeItem"):CallServerAsync({
            item = p10.tool
        }):andThen(function() -- line: 133
        end):catch(function(p11) -- line: 134
            warn(p11)
        end)
    end)
    p9.maid:GiveTask(function() -- line: 138
        -- upvalues: v11 (copy)
        v11:disable()
    end)
    v12 = -1

    local function startConsuming() -- line: 142
        -- upvalues: p10 (copy), v6 (copy), v7 (copy), v8 (ref), v9 (ref), v10 (ref), v11 (copy), stopConsuming (ref), v12 (ref), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default2 (copy), GameSound (copy)
        local consumable = v6.consumable

        if consumable ~= nil then
            consumable = consumable.requiresMissingHealth
        end

        if consumable then
            local v15 = EntityUtil:getLocalPlayerEntity()

            if v15 and v15:getHealth() >= v15:getMaxHealth() then
                return nil
            end
        end

        local consumable2 = v6.consumable

        if consumable2 ~= nil then
            consumable2 = consumable2.disableJump
        end

        if consumable2 then
            local v16 = EntityUtil:getLocalPlayerEntity()

            if not v16 then
                return nil
            end

            local v17 = v16:getHumanoid()

            if v17 then
                local JumpHeight = v17.JumpHeight

                v7:GiveTask(function() -- line: 165
                    -- upvalues: v17 (copy), JumpHeight (copy)
                    v17.JumpHeight = JumpHeight
                end)
                v17.JumpHeight = 0
            end
        end

        local v18 = KnitClient.Controllers.SprintController:getMovementStatusModifier()
        local t4 = {
            blockSprint = true
        }
        local consumable3 = v6.consumable

        if consumable3 ~= nil then
            consumable3 = consumable3.walkSpeedMultiplier
        end

        t4.moveSpeedMultiplier = if consumable3 == nil then 0.5 else consumable3
        v7:GiveTask(v18:addModifier(t4))
        v8 = true

        local v19 = tick()

        v12 = v19

        if ClientSyncEvents.StartConsuming:fire(p10.itemType):isCancelled() then
            stopConsuming()

            return nil
        end

        RuntimeLib.Promise.defer(function() -- line: 195
            -- upvalues: v19 (copy), v6 (copy), v10 (ref), v12 (ref), AudioCategory (copy), AudioManager (copy), GameSound (copy)
            local consumable = v6.consumable

            if consumable ~= nil then
                consumable = consumable.soundOverride
            end

            if consumable ~= "None" then
                repeat
                    local consumable = v6.consumable

                    if consumable ~= nil then
                        consumable = consumable.soundOverride
                    end

                    if consumable == nil then
                        consumable = GameSound.EAT_FOOD_1
                    end

                    v10 = AudioManager:playAudio(consumable, {
                        category = AudioCategory.GAMEPLAY
                    })

                    local v20 = task.wait(0.23)
                    local v21
                    local v22 = v20

                    if v20 == 0 then
                    elseif v20 == v20 and v20 then
                        v21 = v12 == v19

                        if v21 then
                            local consumable = v6.consumable

                            if consumable ~= nil then
                                consumable = consumable.disableSoundRepeat
                            end

                            v22 = consumable ~= true
                        else
                            v22 = v21
                        end
                    end
                until v22 == 0 or v22 ~= v22 or not v22
            end
        end)
        RuntimeLib.Promise.defer(function() -- line: 230
            -- upvalues: v6 (copy), v8 (ref), v9 (ref), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            local consumable = v6.consumable

            if consumable ~= nil then
                consumable = consumable.disableAnimation
            end

            if consumable == true then
                return
            end

            local LocalPlayer = Players.LocalPlayer
            local consumable2 = v6.consumable

            if consumable2 ~= nil then
                consumable2 = consumable2.animationOverride
            end

            if consumable2 == nil then
                consumable2 = AnimationType.EAT
            end

            v9 = GameAnimationUtil:playAnimation(LocalPlayer, consumable2, {
                looped = true
            })

            if not v8 then
                local v23 = v9

                if v23 ~= nil then
                    v23:Stop()
                end
            end
        end)
        default2.Client:Get("StartConsume"):SendToServer({
            item = p10.tool
        })
        v11:startClick()
    end

    function stopConsuming() -- line: 262
        -- upvalues: v7 (copy), v8 (ref), v9 (ref), v10 (ref), v11 (copy), v12 (ref)
        v7:DoCleaning()
        v8 = false
        v12 = -1
        v11:endClick()

        local v24 = v9

        if v24 ~= nil then
            v24:Stop()
        end

        local v25 = v10

        if v25 ~= nil then
            v25:Stop()
        end
    end

    p9.maid:GiveTask(function() -- line: 276
        -- upvalues: stopConsuming (ref)
        stopConsuming()
    end)

    if v6.consumable.cancelOnDamage then
        task.spawn(function() -- line: 280
            -- upvalues: p9 (copy), p10 (copy), v11 (copy), stopConsuming (ref), Players (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy)
            local v26 = EntityDamageEventZap.On(function(p12, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 281
                -- upvalues: p10 (copy), v11 (copy), stopConsuming (ref), Players (copy), ClientSyncEvents (copy)
                if p12 ~= Players.LocalPlayer.Character then
                    return
                end

                ClientSyncEvents.StopConsuming:fire(p10.itemType, false)
                v11:cancelClick()
                stopConsuming()
            end)

            p9.maid:GiveTask(function() -- line: 288
                -- upvalues: v26 (copy)
                v26()
            end)
        end)
    end

    local v28 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "consume-item",
        boundFunction = function(_, p27, _) -- boundFunction | line: 298
            -- upvalues: p10 (copy), stopConsuming (ref), startConsuming (copy), ClientSyncEvents (copy)
            if p27 == Enum.UserInputState.Begin then
                startConsuming()
            elseif p27 == Enum.UserInputState.End or p27 == Enum.UserInputState.Cancel then
                stopConsuming()
                ClientSyncEvents.StopConsuming:fire(p10.itemType, false)
            end
        end
    })

    p9.maid:GiveTask(v28)

    if UserInputService.TouchEnabled then
        p9:setupYield(function() -- line: 310
            -- upvalues: p10 (copy), stopConsuming (ref), startConsuming (copy), Flamework (copy), MobileButton (copy), KnitClient (copy), default (copy), src (copy), Players (copy), ClientSyncEvents (copy), BedwarsImageId (copy)
            KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

            local v29 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v29 then
                local v30 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = BedwarsImageId.CONSUME_MOBILE,
                        Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("Consume"),
                        Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("Consume"),
                        OnPressDown = function() -- OnPressDown | line: 326
                            -- upvalues: startConsuming (copy)
                            startConsuming()
                        end,
                        OnPressUp = function() -- OnPressUp | line: 329
                            -- upvalues: p10 (copy), stopConsuming (ref), ClientSyncEvents (copy)
                            stopConsuming()
                            ClientSyncEvents.StopConsuming:fire(p10.itemType, false)
                        end
                    })
                }), v29)

                return function() -- line: 335
                    -- upvalues: v30 (copy), src (copy)
                    src.unmount(v30)
                end
            end

            default.Warn("[ConsumeController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 315
                return nil
            end
        end)
    end
end

function self.onDisable(p29) -- line: 341
    p29.maid:DoCleaning()
end

return {
    ConsumeController = KnitClient.CreateController(self.new())
}
