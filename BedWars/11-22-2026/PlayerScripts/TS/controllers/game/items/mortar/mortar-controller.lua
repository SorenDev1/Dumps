-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager = out.AnimationUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.default = 0
t1[0] = "default"
self.settingUpMortar = 1
t1[1] = "settingUpMortar"
self.aiming = 2
t1[2] = "aiming"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "MortarController"
    end,
    __index = HandKnitController
})

self2.__index = self2

function self2.new(...) -- line: 51
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 55
    -- upvalues: Maid (copy), HandKnitController (copy), self (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MortarController"
    p1.mainMaid = Maid.new()
    p1.aimingMaid = Maid.new()
    p1.abilityMaid = Maid.new()
    p1.firingMaid = Maid.new()
    p1.mortarState = self.default
end

function self2.onEnable(p2, _, _) -- line: 64
    -- upvalues: Flamework (copy), DeviceUtil (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), BedwarsImageId (copy), InventoryUtil (copy), ItemType (copy), self (copy)
    p2.mortarState = self.default

    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "start-aiming-mortar",
        boundFunction = function(_, p6, _) -- boundFunction | line: 70
            -- upvalues: p2 (copy)
            if p6 == Enum.UserInputState.Begin then
                p2:usedActionButton()
            end
        end
    })

    p2.mainMaid:GiveTask(v5)

    if DeviceUtil.isMobileControls() then
        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MORTAR, {
            abilityType = "ItemPrimary",
            clickToTrigger = true,
            abilityButton = {
                icon = BedwarsImageId.ANVIL_ART
            },
            inputStateToActivateAbilityOverride = Enum.UserInputState.Begin
        }):expect()

        p2.mainMaid:GiveTask(function() -- line: 87
            -- upvalues: v6 (copy)
            v6.Destroy()
        end)
    end

    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 91
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy)
        if p8.ability ~= AbilityId.MORTAR or p8.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        local v7 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v7 ~= nil then
            v7 = v7.itemType
        end

        if v7 ~= ItemType.DRAGON_MORTAR then
            return nil
        end

        p2:usedActionButton()
    end)
end

function self2.usedActionButton(p9) -- line: 108
    -- upvalues: Players (copy), InventoryUtil (copy), ItemType (copy), self (copy)
    local v8 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v8 ~= nil then
        v8 = v8.itemType
    end

    if v8 ~= ItemType.DRAGON_MORTAR then
        return nil
    end

    local mortarState = p9.mortarState

    if mortarState == self.default then
        p9:initiateAiming(Players.LocalPlayer)
    elseif mortarState ~= self.settingUpMortar and mortarState == self.aiming then
        if p9.targetIndicator then
            p9:launchMortar(Players.LocalPlayer, p9.targetIndicator.Position)
        else
            p9:launchMortar(Players.LocalPlayer, Players.LocalPlayer:GetMouse().Hit.Position)
        end
    end
end

function self2.onDisable(p10) -- line: 136
    -- upvalues: self (copy)
    p10.mortarState = self.default
    p10.mainMaid:DoCleaning()
    p10.aimingMaid:DoCleaning()
    p10.abilityMaid:DoCleaning()
    p10.firingMaid:DoCleaning()
end

function self2.isRelevantItem(_, p12) -- line: 143
    -- upvalues: ItemType (copy)
    return p12.itemType == ItemType.DRAGON_MORTAR
end

function self2.KnitStart(p13) -- line: 146
    -- upvalues: KnitClient (copy), Players (copy), HandKnitController (copy), AnimationType (copy), ItemType (copy), default (copy)
    HandKnitController.KnitStart(p13)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.DRAGON_MORTAR, {
        animations = {
            AnimationType.DRAGON_MORTAR_SETUP,
            AnimationType.DRAGON_MORTAR_FIRE,
            AnimationType.DRAGON_MORTAR_GET_UP
        }
    })
    default.Client:Get("MortarLaunchedFromServer"):Connect(function(p14) -- line: 155
        -- upvalues: p13 (copy), Players (copy)
        if Players.LocalPlayer == p14.player then
            return nil
        end

        p13:launchMortar_otherClients(p14.originPosition)
    end)
    default.Client:Get("MortarHit"):Connect(function(p15) -- line: 163
        -- upvalues: p13 (copy)
        p13:mortarHit(p15.targetPosition)
    end)
end

function self2.initiateAiming(p16, p17) -- line: 167
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), AnimationUtil (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), self (copy)
    if p17 ~= Players.LocalPlayer then
        return nil
    end

    local Character = p17.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p16.aimingMaid:DoCleaning()
    p16.firingMaid:DoCleaning()
    p16.mortarState = self.settingUpMortar

    local v9 = RuntimeLib.Promise.defer(function() -- line: 185
        -- upvalues: p16 (copy), p17 (copy), Character (ref), RuntimeLib (copy), BlockEngine (copy), AnimationUtil (copy), KnitClient2 (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), self (copy)
        local v10 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 0,
            blockSprint = true
        })

        p16.mainMaid:GiveTask(v10)
        p16.aimingMaid:GiveTask(v10)

        if Character then
            local v11 = RuntimeLib.Promise.defer(function() -- line: 195
                -- upvalues: p16 (copy), Character (ref), RunService (copy)
                local CharacterPosition = Character.Position
                local connection = RunService.Heartbeat:Connect(function() -- line: 197
                    -- upvalues: CharacterPosition (copy), p16 (copy), Character (ref)
                    if (Character.Position - CharacterPosition).Magnitude > 0.01 then
                        p16:cancelMortarAiming()
                    end
                end)

                p16.mainMaid:GiveTask(connection)
                p16.aimingMaid:GiveTask(connection)
            end)

            p16.mainMaid:GiveTask(function() -- line: 207
                -- upvalues: v11 (copy)
                return v11:cancel()
            end)
            p16.aimingMaid:GiveTask(function() -- line: 210
                -- upvalues: v11 (copy)
                return v11:cancel()
            end)
        end

        local Character2 = p17.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("Humanoid")

            if Character2 ~= nil then
                Character2 = Character2:FindFirstChild("Animator")
            end
        end

        if Character2 then
            local v12 = AnimationUtil:playAnimation(Character2, GameAnimationUtil:getAssetId(AnimationType.DRAGON_MORTAR_SETUP), {
                looped = false
            })

            if v12 then
                p16.mainMaid:GiveTask(v12)
                p16.aimingMaid:GiveTask(v12)

                local v13 = task.delay(0.8, function() -- line: 233
                    -- upvalues: v12 (copy)
                    v12:AdjustSpeed(0)
                end)

                p16.mainMaid:GiveTask(v13)
                p16.mainMaid:GiveTask(function() -- line: 238
                    -- upvalues: v12 (copy)
                    v12:AdjustSpeed(1)
                end)
                p16.aimingMaid:GiveTask(v13)
                p16.aimingMaid:GiveTask(function() -- line: 242
                    -- upvalues: v12 (copy)
                    v12:AdjustSpeed(1)
                end)
            end
        end

        local v14 = task.delay(0.8, function() -- line: 248
            -- upvalues: v10 (copy), p16 (copy), p17 (copy), Character (ref), BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), self (copy)
            p16.mortarState = self.aiming
            v10.Destroy()
            p16.targetIndicator = ReplicatedStorage.Assets.Misc.MortarTargetIndicator:Clone()
            p16.targetIndicator.Parent = Workspace
            p16.targetIndicator.Anchored = true
            p16.targetIndicator.CFrame = CFrame.new(Character.Position)
            p16.mainMaid:GiveTask(p16.targetIndicator)
            p16.aimingMaid:GiveTask(p16.targetIndicator)

            local Mouse = p17:GetMouse()
            local connection = Mouse.Move:Connect(function() -- line: 262
                -- upvalues: Mouse (copy), p16 (copy), Character (ref), BlockEngine (copy)
                if not p16.targetIndicator then
                    return nil
                end

                local HitPosition = Mouse.Hit.Position
                local v15 = Vector3.new(Character.Position.X, 0, Character.Position.Z)
                local v16 = Vector3.new(HitPosition.X, 0, HitPosition.Z)

                if (v15 - v16).Magnitude > 100 then
                    HitPosition = v15 + (v16 - v15).Unit * 100
                end

                local v17 = BlockEngine:getBlockPosition(HitPosition)
                local v18 = false
                local n1 = 0

                while true do
                    if v18 then
                        n1 += 1
                    else
                        v18 = true
                    end

                    if n1 < 20 then
                        local v21 = BlockEngine:getStore():getBlockAt((Vector3.new(v17.X, v17.Y - n1 + 1, v17.Z)))

                        if v21 then
                            local v23 = BlockEngine:getWorldPosition((Vector3.new(v17.X, v17.Y - n1 + 1, v17.Z))).Y + v21.Size.Y / 2

                            HitPosition = Vector3.new(HitPosition.X, v23, HitPosition.Z)
                            break
                        end

                        continue
                    end

                    break
                end

                p16.targetIndicator.CFrame = CFrame.new(HitPosition)
            end)

            p16.mainMaid:GiveTask(connection)
            p16.aimingMaid:GiveTask(connection)
        end)

        p16.aimingMaid:GiveTask(v14)
    end)

    p16.mainMaid:GiveTask(function() -- line: 312
        -- upvalues: v9 (copy)
        return v9:cancel()
    end)
    p16.aimingMaid:GiveTask(function() -- line: 315
        -- upvalues: v9 (copy)
        return v9:cancel()
    end)
end

function self2.launchMortar(p18, p19, p20) -- line: 319
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy), self (copy)
    local Character = p19.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character then
        AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
            position = Character
        })
        AudioManager:playAudio(GameSound.GUIDED_MISSILE_FIRE, {
            position = Character
        })
    end

    default.Client:Get("MortarLaunchedFromClient"):SendToServer({
        targetPosition = p20
    })
    p18.aimingMaid:DoCleaning()
    p18.mortarState = self.default

    local Character2 = p19.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("Animator")
        end
    end

    if Character2 then
        local v24 = AnimationUtil:playAnimation(Character2, GameAnimationUtil:getAssetId(AnimationType.DRAGON_MORTAR_FIRE), {
            looped = false
        })

        if v24 then
            p18.firingMaid:GiveTask(v24)

            if v24 ~= nil then
                local Stopped = v24.Stopped
                local Character = Character2

                Stopped:Connect(function() -- line: 362
                    -- upvalues: p18 (copy), Character (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                    local v25 = AnimationUtil:playAnimation(Character, GameAnimationUtil:getAssetId(AnimationType.DRAGON_MORTAR_GET_UP), {
                        looped = false
                    })

                    if v25 then
                        p18.firingMaid:GiveTask(v25)
                    end
                end)
            end
        end
    end

    p18:resetMortar()
end

function self2.launchMortar_otherClients(_, p22) -- line: 376
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
        position = p22
    })
    AudioManager:playAudio(GameSound.GUIDED_MISSILE_FIRE, {
        position = p22
    })
end

function self2.mortarHit(_, p24) -- line: 384
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.GUIDED_MISSILE_EXPLOSION, {
        position = p24
    })
end

function self2.cancelMortarAiming(p25) -- line: 389
    -- upvalues: self (copy)
    p25.aimingMaid:DoCleaning()
    p25.firingMaid:DoCleaning()
    p25.mortarState = self.default
end

function self2.resetMortar(_) -- line: 396
end

KnitClient.CreateController(self2.new())

return nil
