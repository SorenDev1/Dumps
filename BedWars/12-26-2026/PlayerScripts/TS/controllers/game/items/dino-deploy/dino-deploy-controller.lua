-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, TimedProgressBar = out.AudioManager, out.TimedProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local DinoTamerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").DinoTamerBalance
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "DinoDeployController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DinoDeployController"
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), TimedProgressBar (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), DinoTamerBalance (copy), PlayerEntity (copy), EntityUtil (copy), MountType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.GenericMountMounted:connect(function(p3) -- line: 47
        -- upvalues: p2 (copy), Flamework (copy), KnitClient2 (copy), Maid (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), MountType (copy)
        if p3.mountType ~= MountType.DINO or p3.player ~= Players.LocalPlayer then
            return
        end

        p2.dinoMaid = Maid.new()

        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local DINO_CHARGE = AbilityId.DINO_CHARGE
        local t4 = {}

        for v4, v5 in AbilityMeta[AbilityId.DINO_CHARGE].triggerConfig do
            t4[v4] = v5
        end

        local v6 = v3:enableAbility(DINO_CHARGE, t4):expect()
        local v7 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 1.2
        })

        p2.dinoMaid:GiveTask(v7)
        p2.dinoMaid:GiveTask(function() -- line: 61
            -- upvalues: v6 (copy)
            v6.Destroy()
        end)
    end)
    ClientSyncEvents.GenericMountDismounted:connect(function(p4) -- line: 66
        -- upvalues: p2 (copy), Players (copy), MountType (copy)
        if p4.mountType == MountType.DINO and p4.player == Players.LocalPlayer then
            local dinoMaid = p2.dinoMaid

            if dinoMaid ~= nil then
                dinoMaid:DoCleaning()
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 74
        -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), TimedProgressBar (copy), KnitClient2 (copy), Maid (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), DinoTamerBalance (copy), PlayerEntity (copy), EntityUtil (copy), default (copy), GameSound (copy)
        local v8 = EntityUtil:getEntity(p5.userCharacter)

        if v8 == nil or not RuntimeLib.instanceof(v8, PlayerEntity) then
            return nil
        end

        local v9 = v8:getPlayer()
        local Humanoid = p5.userCharacter:FindFirstChildOfClass("Humanoid")

        if Humanoid == nil then
            return nil
        end

        if p5.ability ~= AbilityId.DINO_CHARGE then
            return
        end

        local v10 = Maid.new()

        AudioManager:playAudio(GameSound.DINO_CHARGE_START, {
            rollOffMaxDistance = 150,
            position = if v9 == Players.LocalPlayer then nil else v8:getInstance():GetPivot().Position
        })

        local v11 = AudioManager:playAudio(GameSound.DINO_CHARGE_LOOP, {
            rollOffMaxDistance = 150,
            volumeMultiplier = 1.5,
            looped = true,
            position = if v9 == Players.LocalPlayer then nil else v8:getInstance():GetPivot().Position,
            parent = v8:getInstance().HumanoidRootPart
        })

        v10:GiveTask(function() -- line: 97
            -- upvalues: v11 (copy)
            if v11 ~= nil then
                v11:Destroy()
            end
        end)
        v10:GiveTask(function() -- line: 103
            -- upvalues: v8 (copy), v9 (copy), AudioManager (copy), Players (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.DINO_CHARGE_STOP, {
                rollOffMaxDistance = 150,
                position = if v9 == Players.LocalPlayer then nil else v8:getInstance():GetPivot().Position
            })
        end)

        local v12 = KnitClient2.Controllers.MountController:getActiveMounts()[v9]

        if v12 ~= nil then
            v12 = v12.model
        end

        if v12 then
            local v13 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v12, AnimationType.DINO_CHARGING)

            if v13 then
                v13.Priority = Enum.AnimationPriority.Action
                v10:GiveTask(function() -- line: 118
                    -- upvalues: v13 (copy)
                    v13:Stop()
                    v13:Destroy()
                end)
            end

            local v14 = v12

            v10:GiveTask(function() -- line: 123
                -- upvalues: v14 (copy), KnitClient2 (copy), AnimationType (copy)
                local v15 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v14, AnimationType.DINO_HIT)

                if v15 then
                    v15.Priority = Enum.AnimationPriority.Action
                    v15.Looped = false
                end
            end)
        end

        if v9 == Players.LocalPlayer then
            v10:GiveTask((KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 3
            })))
            v10:GiveTask(RunService.Heartbeat:Connect(function() -- line: 137
                -- upvalues: Humanoid (copy)
                Humanoid:Move(Vector3.new(0, 0, -1), true)
            end))
            v10:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(TimedProgressBar, {
                Size = UDim2.fromScale(1, 0.05),
                ProgressBarConfig = {
                    BarGradient = ColorSequence.new(Color3.fromRGB(230, 255, 168), Color3.fromRGB(64, 255, 94)),
                    Title = {
                        text = "MAX CHARGE"
                    }
                },
                StartTime = Workspace:GetServerTimeNow(),
                EndTime = Workspace:GetServerTimeNow() + DinoTamerBalance.TIME_TO_GET_DINO_CHARGE_II
            })))
            v10:GiveTask(ClientSyncEvents.BeforeSwordSwing:connect(function(p6) -- line: 151
                p6:setCancelled(true)
            end))
            v10:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p7) -- line: 154
                p7:setCancelled(true)
            end))
        end

        v10:GiveTask(default.Client:Get("StopDinoCharging"):Connect(function(p8) -- line: 158
            -- upvalues: v9 (copy), v10 (copy)
            if p8.player == v9 then
                v10:DoCleaning()
            end
        end))
        task.delay(DinoTamerBalance.DINO_CHARGE_DURATION, function() -- line: 163
            -- upvalues: v10 (copy)
            v10:DoCleaning()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
