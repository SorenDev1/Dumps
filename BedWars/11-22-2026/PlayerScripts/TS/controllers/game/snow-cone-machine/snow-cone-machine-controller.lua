-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, ExpireList, AudioManager = out.AudioCategory, out.DeviceUtil, out.ExpireList, out.AudioManager
local WatchCharacterAnimation, WatchCollectionTag = out.WatchCharacterAnimation, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local TimeToMakeSnowCone = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "snow-cone", "snow-cone-loot-table").TimeToMakeSnowCone
local SnowConeMachineState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "snow-cone", "snow-cone-machine-state").SnowConeMachineState
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local SnowConeQueueUI = RuntimeLib.import(script, script.Parent, "snow-cone-queue-ui").SnowConeQueueUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "SnowConeMachineController"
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
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SnowConeMachineController"
    p1.upgradeCooldowns = ExpireList.new(2)
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: Flamework (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), WatchCharacterAnimation (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), TimeToMakeSnowCone (copy), SnowConeMachineState (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("MakeSnowCone")

    local RepairSnowConeMachine = default.Client:Get("RepairSnowConeMachine")

    WatchCollectionTag("BrokenSnowConeMachine", function(p3) -- line: 59
        -- upvalues: p2 (copy), RepairSnowConeMachine (copy), Flamework (copy), DeviceUtil (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), InventoryUtil (copy), ItemType (copy)
        if not p2.isPreloaded then
            KnitClient.Controllers.PreloadController:runPreload({
                animations = { AnimationType.REPAIR_SNOW_CONE_MACHINE }
            })
            p2.isPreloaded = true
        end

        local v3 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ObjectText = "Repair Snow Cone Machine",
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            HoldDuration = 3.68,
            Parent = p3,
            ActionText = tostring(BalanceFile.RepairSnowConeMachinePrice) .. " Diamonds",
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        v3.PromptButtonHoldBegan:Connect(function(p4) -- line: 75
            -- upvalues: p3 (copy), v3 (copy), Flamework (copy), Maid (copy), Players (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), BalanceFile (copy), InventoryUtil (copy), ItemType (copy)
            local Team = p3:GetAttribute("Team")
            local myTeam = ClientStore:getState().Game.myTeam

            if myTeam ~= nil then
                myTeam = myTeam.id
            end

            if Team ~= myTeam then
                v3:InputHoldEnd()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You can only repair your team's Snow Cone Machine."
                })

                return nil
            end

            if InventoryUtil.hasEnough(p4, ItemType.DIAMOND, BalanceFile.RepairSnowConeMachinePrice) then
                local v4 = Maid.new()
                local v5 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.REPAIR_SNOW_CONE_MACHINE)

                v4:GiveTask(function() -- line: 97
                    -- upvalues: v5 (copy)
                    if v5 ~= nil then
                        v5:Stop()
                    end

                    if v5 ~= nil then
                        v5:Destroy()
                    end
                end)
                v3.PromptButtonHoldEnded:Connect(function() -- line: 107
                    -- upvalues: v4 (copy)
                    v4:DoCleaning()
                end)

                return
            end

            v3:InputHoldEnd()
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "You need " .. tostring(BalanceFile.RepairSnowConeMachinePrice) .. " diamonds to repair the Snow Cone Machine."
            })

            return nil
        end)
        v3.Triggered:Connect(function(_) -- line: 111
            -- upvalues: p3 (copy), RepairSnowConeMachine (copy)
            RepairSnowConeMachine:CallServer(p3)
        end)
    end)
    WatchCollectionTag("SnowConeMachine", function(p6) -- line: 115
        -- upvalues: p2 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), ClientStore (copy), TimeToMakeSnowCone (copy), SnowConeMachineState (copy), GameSound (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

        clone.Parent = p6
        clone.Position = p6.Position + Vector3.new(0, 2.75, 0)
        p2:hookSnowConeQueueBillboard(p6)
        task.spawn(function() -- line: 122
            -- upvalues: clone (copy), EffectUtil (copy)
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                destroyAfterSec = 3,
                sizeMultiplier = 2
            })
        end)

        local v7 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "1 Emerald",
            ObjectText = "Make Snow Cone",
            RequiresLineOfSight = false,
            MaxActivationDistance = 6,
            HoldDuration = 0.5,
            Parent = p6,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })
        local Team = p6:GetAttribute("Team")
        local myTeam = ClientStore:getState().Game.myTeam

        if myTeam ~= nil then
            myTeam = myTeam.id
        end

        if Team ~= myTeam then
            v7.Enabled = false
        end

        v7.Triggered:Connect(function(p7) -- line: 145
            -- upvalues: p6 (copy), p2 (copy), Players (copy)
            if p7 ~= Players.LocalPlayer then
                return nil
            end

            p2:makeSnowCone(p6)
        end)

        local v8 = Maid.new()

        p6:GetAttributeChangedSignal("SnowConeMachineState"):Connect(function() -- line: 152
            -- upvalues: p6 (copy), v8 (copy), AudioManager (copy), TimeToMakeSnowCone (copy), SnowConeMachineState (copy), GameSound (copy)
            local SnowConeMachineState2 = p6:GetAttribute("SnowConeMachineState")
            local Model = p6:FindFirstChild("Model")

            if Model ~= nil then
                Model = Model:FindFirstChild("Button")
            end

            if not Model then
                return nil
            end

            local v9 = TimeToMakeSnowCone / 10

            v8:DoCleaning()

            if SnowConeMachineState2 == SnowConeMachineState.GENERATING then
                task.spawn(function() -- line: 168
                    -- upvalues: p6 (copy), v8 (copy), AudioManager (copy), GameSound (copy)
                    local v10 = AudioManager:playAudio(GameSound.SNOW_CONE_MACHINE_MAKING, {
                        rollOffMaxDistance = 100,
                        looped = true,
                        position = p6.Position
                    })

                    v8:GiveTask(function() -- line: 174
                        -- upvalues: v10 (copy)
                        if v10 ~= nil then
                            v10:Stop()
                        end

                        if v10 ~= nil then
                            v10:Destroy()
                        end
                    end)

                    local SpiralTrailBW = p6:FindFirstChild("SpiralTrailBW")

                    if not SpiralTrailBW then
                        return
                    end

                    local v11 = require(SpiralTrailBW)

                    task.spawn(function() -- line: 187
                        -- upvalues: v11 (copy), p6 (copy)
                        v11:Init(p6, {
                            Size = 0.15,
                            Offset = 0.065,
                            Frequency = 1,
                            Color = Color3.fromRGB(135, 177, 255)
                        })
                    end)
                end)

                local v12 = true
                local n1 = 0
                local v13 = false

                while true do
                    if v13 then
                        n1 += 1
                    else
                        v13 = true
                    end

                    if not (n1 < 10) then
                        break
                    end

                    if v12 then
                        Model.Color = Color3.fromRGB(105, 237, 112)
                        Model.Material = Enum.Material.Neon
                        Model.Transparency = 0
                    else
                        Model.Color = Color3.fromRGB(255, 255, 255)
                        Model.Material = Enum.Material.Neon
                        Model.Transparency = 0.5
                    end

                    v12 = not v12
                    task.wait(v9)
                end
            else
                Model.Color = Color3.fromRGB(85, 159, 255)
                Model.Material = Enum.Material.SmoothPlastic
                Model.Transparency = 0.2
            end
        end)
    end)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.REPAIR_SNOW_CONE_MACHINE) }, function(p8, p9) -- line: 232
        -- upvalues: p2 (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local Character = p8.Character

        if not Character or p2.upgradeCooldowns:has(p8.UserId) and p8.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        p2.upgradeCooldowns:add(p8.UserId)

        local v14 = EntityUtil:getEntity(p8)

        if not v14 or not Character.PrimaryPart then
            return nil
        end

        local PrimaryPartPosition = Character.PrimaryPart.Position

        if not PrimaryPartPosition then
            return nil
        end

        local v15 = p2:getClosestBrokenSnowConeMachine(PrimaryPartPosition)

        if not v15 then
            return nil
        end

        local v16 = Maid.new()
        local v17 = v14:getItemInHandClient()

        if v17 then
            for _, descendant in v17:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local Transparency = descendant.Transparency

                    descendant.Transparency = 1
                    v16:GiveTask(function() -- line: 263
                        -- upvalues: descendant (copy), Transparency (copy)
                        descendant.Transparency = Transparency
                    end)
                end
            end
        end

        local v18 = Character == Players.LocalPlayer.Character
        local clone = ReplicatedStorage.Assets.Effects.RepairEnchantTableHammer:Clone()

        clone.Parent = Character
        WeldUtil:weldCharacterAccessories(Character)

        local connection

        connection = p9:GetMarkerReachedSignal("hammer_1"):Connect(function() -- line: 274
            -- upvalues: Character (copy), v15 (copy), connection (ref), v18 (copy), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            connection:Disconnect()
            EffectUtil:playEffects(v15.HammerEffect:GetChildren(), nil)

            local SNOW_CONE_MACHINE_REPAIR_HAMMER_1 = GameSound.SNOW_CONE_MACHINE_REPAIR_HAMMER_1
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            AudioManager:playAudio(SNOW_CONE_MACHINE_REPAIR_HAMMER_1, {
                position = PrimaryPart
            })
        end)

        local connection2

        connection2 = p9:GetMarkerReachedSignal("hammer_2"):Connect(function() -- line: 295
            -- upvalues: Character (copy), v15 (copy), v18 (copy), connection2 (ref), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            connection2:Disconnect()
            EffectUtil:playEffects(v15.HammerEffect:GetChildren(), nil)

            local SNOW_CONE_MACHINE_REPAIR_HAMMER_2 = GameSound.SNOW_CONE_MACHINE_REPAIR_HAMMER_2
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            AudioManager:playAudio(SNOW_CONE_MACHINE_REPAIR_HAMMER_2, {
                position = PrimaryPart
            })
        end)

        local connection3

        connection3 = p9:GetMarkerReachedSignal("hammer_3"):Connect(function() -- line: 316
            -- upvalues: Character (copy), v15 (copy), v18 (copy), connection3 (ref), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            connection3:Disconnect()
            EffectUtil:playEffects(v15.HammerEffect:GetChildren(), nil)

            local SNOW_CONE_MACHINE_REPAIR_HAMMER_3 = GameSound.SNOW_CONE_MACHINE_REPAIR_HAMMER_3
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            AudioManager:playAudio(SNOW_CONE_MACHINE_REPAIR_HAMMER_3, {
                position = PrimaryPart
            })
        end)

        local connection4

        connection4 = p9:GetMarkerReachedSignal("hammer_4"):Connect(function() -- line: 337
            -- upvalues: Character (copy), v15 (copy), v18 (copy), connection4 (ref), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            connection4:Disconnect()
            EffectUtil:playEffects(v15.HammerEffect:GetChildren(), nil)

            local SNOW_CONE_MACHINE_REPAIR_HAMMER_4 = GameSound.SNOW_CONE_MACHINE_REPAIR_HAMMER_4
            local PrimaryPart

            if not v18 then
                PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            end

            AudioManager:playAudio(SNOW_CONE_MACHINE_REPAIR_HAMMER_4, {
                position = PrimaryPart
            })
        end)
        p9.Stopped:Connect(function() -- line: 357
            -- upvalues: v16 (copy), clone (copy)
            clone:Destroy()
            v16:DoCleaning()
        end)
    end)
    default.Client:OnEvent("SnowConeMade", function(p10) -- line: 362
        -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
        task.spawn(function() -- line: 363
            -- upvalues: p10 (copy), ReplicatedStorage (copy), EffectUtil (copy)
            local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

            clone.Parent = p10.snowConeMachine
            clone.Position = p10.snowConeMachine.Position + Vector3.new(0, 2.75, 0)
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                destroyAfterSec = 3,
                sizeMultiplier = 1.25
            })
        end)
        AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
            position = p10.snowConeMachine.Position,
            category = AudioCategory.UI
        })
        AudioManager:playAudio(GameSound.SNOW_CONE_MACHINE_MAKING_FINISH, {
            position = p10.snowConeMachine.Position
        })
    end)
end

function self.getClosestBrokenSnowConeMachine(_, p12) -- line: 383
    -- upvalues: CollectionService (copy)
    local BrokenSnowConeMachine = CollectionService:GetTagged("BrokenSnowConeMachine")

    local function v19(p13, p14) -- line: 385
        -- upvalues: p12 (copy)
        return (p13.Position - p12).Magnitude < (p14.Position - p12).Magnitude
    end

    table.sort(BrokenSnowConeMachine, v19)

    local function v20(_) -- line: 394
        return true
    end

    local v21

    for v22, v23 in BrokenSnowConeMachine do
        local _ = v22 - 1

        v21 = v23
        break
    end

    return v21
end

function self.getClosestSnowConeMachine(_, p17) -- line: 409
    -- upvalues: CollectionService (copy)
    local SnowConeMachine = CollectionService:GetTagged("SnowConeMachine")

    local function v24(p18, p19) -- line: 411
        -- upvalues: p17 (copy)
        return (p18.Position - p17).Magnitude < (p19.Position - p17).Magnitude
    end

    table.sort(SnowConeMachine, v24)

    local function v25(_) -- line: 420
        return true
    end

    local v26

    for v27, v28 in SnowConeMachine do
        local _ = v27 - 1

        v26 = v28
        break
    end

    return v26
end

function self.makeSnowCone(_, p22) -- line: 435
    -- upvalues: Players (copy), default (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    default.Client:Get("MakeSnowCone"):CallServer({
        snowConeMachine = p22
    })
end

function self.hookSnowConeQueueBillboard(_, p24) -- line: 451
    -- upvalues: src2 (copy), SnowConeQueueUI (copy)
    src2.mount(src2.createElement("BillboardGui", {
        StudsOffsetWorldSpace = Vector3.new(0, 3, 1),
        ResetOnSpawn = false,
        MaxDistance = 30,
        AlwaysOnTop = true,
        Adornee = p24,
        Size = UDim2.fromScale(3, 3)
    }, {
        src2.createElement(SnowConeQueueUI, {
            SnowConeMachine = p24
        })
    }), p24, "SnowConeQueueBillboard")
end

KnitClient.CreateController(self.new())

return nil
