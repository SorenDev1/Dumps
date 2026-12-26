-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, GameQueryUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, ReplicatedStorage = services.CollectionService, services.ContextActionService, services.Players, services.ReplicatedStorage
local RunService, UserInputService, Workspace = services.RunService, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BuildRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").BuildRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local VoidDragonBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-dragon-balance").VoidDragonBalance
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local VoidDragonActions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "void-dragon", "void-dragon-const").VoidDragonActions
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local VoidDragonUi = RuntimeLib.import(script, script.Parent, "ui", "void-dragon-ui").VoidDragonUi
local t1 = {
    GameSound.XUROT_FLAP_WING_1,
    GameSound.XUROT_FLAP_WING_2
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "VoidDragonController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 53
    -- upvalues: DeviceUtil (copy), Maid (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.VOID_DRAGON, {
        animations = {
            AnimationType.VOID_DRAGON_WINGS_FLAP,
            AnimationType.VOID_DRAGON_GLIDE,
            AnimationType.VOID_DRAGON_WING_TRANSFORM,
            AnimationType.VOID_DRAGON_BREATH,
            AnimationType.VOID_DRAGON_IDLE,
            AnimationType.VOID_DRAGON_RUNNING,
            AnimationType.VOID_DRAGON_FLYING,
            AnimationType.VOID_DRAGON_TRANSFORM
        },
        sounds = {
            GameSound.XUROT_BREATH,
            GameSound.XUROT_FLAP_WING_1,
            GameSound.XUROT_FLAP_WING_2,
            GameSound.XUROT_TRANSFORM
        }
    })
    p1.Name = "VoidDragonController"
    p1.jumpMaid = Maid.new()
    p1.inDragonForm = false
    p1.abilityMaid = Maid.new()
    p1.SpeedMaid = Maid.new()
    p1.YTargetOffset = DeviceUtil.isMobileControls() and 0.25 or 0.05
    p1.jumpReadyTime = -1
    p1.startHoldingTime = 0
    p1.targetingMaid = Maid.new()
    p1.isHolding = false
    p1.breathReadyTime = -1
end

function self.onKitLocalActivated(p2, p3) -- line: 70
    -- upvalues: RuntimeLib (copy), Flamework (copy), ContextActionService (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), BuildRoduxApp (copy), ClientStore (copy), default (copy), VoidDragonUi (copy)
    local function v3() -- line: 71
        -- upvalues: p2 (copy), Players (copy), default (copy)
        if default.Client:Get("VoidDragonActive"):CallServer() then
            p2:voidDragonActive(Players.LocalPlayer)
        end
    end

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(BuildRoduxApp(VoidDragonUi, {
        VoidDragonActive = v3
    }))

    ContextActionService:BindAction("Dragon Transform", function(_, p5, _) -- line: 80
        -- upvalues: p2 (copy), Players (copy), default (copy)
        if p5 ~= Enum.UserInputState.Begin then
            return nil
        end

        if default.Client:Get("VoidDragonActive"):CallServer() then
            p2:voidDragonActive(Players.LocalPlayer)
        end
    end, false, Enum.KeyCode.V)
    p3:GiveTask(v4)

    local n1 = -1

    p3:GiveTask((task.spawn(function() -- line: 91
        -- upvalues: p2 (copy), RuntimeLib (copy)
        while true do
            local v5 = task.wait(0.5)

            if v5 ~= 0 and v5 == v5 and v5 then
                RuntimeLib.Promise.defer(function() -- line: 97
                    -- upvalues: p2 (copy)
                    p2:antiGravityDecay()
                end)
                continue
            end

            break
        end
    end)))
    p3:GiveTask(UserInputService.InputBegan:Connect(function(p7, _) -- line: 103
        -- upvalues: p2 (copy), RunService (copy)
        if not (p2:validInput(p7) and p2.inDragonForm) then
            return
        end

        p2.startHoldingTime = time()
        p2.isHolding = true

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 108
            -- upvalues: connection (ref), p2 (copy)
            if not p2.isHolding then
                p2.targetingMaid:DoCleaning()
                connection:Disconnect()
            end

            if not (time() - p2.startHoldingTime >= 0.15) then
                return
            end

            p2:enablePredictor()
            connection:Disconnect()
        end)
    end))
    p3:GiveTask(UserInputService.InputEnded:Connect(function(p10, _) -- line: 120
        -- upvalues: p2 (copy), Players (copy), default (copy)
        if not (p2:validInput(p10) and p2.inDragonForm and p2.isHolding) then
            return
        end

        p2.isHolding = false
        p2.targetingMaid:DoCleaning()

        local v6 = if time() - p2.startHoldingTime > 0.15 then p2:fireAtMouse() else nil

        default.Client:Get("DragonBreath"):SendToServer({
            player = Players.LocalPlayer,
            targetPoint = v6
        })
    end))
    p3:GiveTask(UserInputService.TouchTapInWorld:Connect(function(_, p13) -- line: 136
        -- upvalues: p2 (copy), Players (copy), default (copy)
        if not p13 and p2.inDragonForm then
            local v7 = p2:fireAtMouse()

            default.Client:Get("DragonBreath"):SendToServer({
                player = Players.LocalPlayer,
                targetPoint = v7
            })
        end
    end))
    default.Client:OnEvent("VoidDragonEnergyIncrease", function(p14) -- line: 145
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "KitVoidDragonIncrementProgress",
            progress = p14.incrementProgress / 100
        })
    end):andThen(function(p15) -- line: 150
        -- upvalues: p3 (copy)
        p3:GiveTask(p15)
    end)
    p3:GiveTask((default.Client:Get("VoidDragonDeactive"):Connect(function() -- line: 153
        -- upvalues: p2 (copy)
        p2:deactivateDragonForm()
    end)))
    p3:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 157
        -- upvalues: p2 (copy), n1 (ref), Players (copy)
        if n1 < time() then
            n1 = time() + 0.15

            local Character = Players.LocalPlayer.Character

            if (Character.Humanoid:GetState() == Enum.HumanoidStateType.Jumping or Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall) and p2.inDragonForm then
                n1 = time() + 1
                p2:flapWings()
            end
        end
    end))
    p3:GiveTask(ClientSyncEvents.NewHandItem:connect(function(p16) -- line: 167
        -- upvalues: p2 (copy)
        if p2.inDragonForm then
            p16:setCancelled(true)
        end
    end))
    p3:GiveTask((default.Client:Get("VoidDragonLanded"):Connect(function() -- line: 172
        -- upvalues: p2 (copy)
        p2.jumpReadyTime = time() + 0.1
        p2:clearAllForce()
    end)))
end

function self.onKitLocalDeactivated(_) -- line: 178
end

function self.onKitReplicationActivated(p18, p19) -- line: 180
    -- upvalues: default (copy)
    p19:GiveTask((default.Client:Get("VoidDragonAction"):Connect(function(p20) -- line: 181
        -- upvalues: p18 (copy)
        p18:animationHandler(p20.player, p20.action, p20.breathTargetPoint)
    end)))
end

function self.onKitReplicationDeactivated(_) -- line: 186
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 188
end

function self.onAbilityUsed(_, p26, p27) -- line: 190
    -- upvalues: Players (copy), AbilityId (copy), default (copy)
    if p26 == Players.LocalPlayer.Character and p27.ability == AbilityId.END_DRAGON then
        default.Client:Get("VoidDragonExit"):CallServer()
    end
end

function self.clearAllForce(p28) -- line: 195
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChild("FlapWingForce")
    end

    if PrimaryPart ~= nil then
        PrimaryPart:Destroy()
    end

    p28.SpeedMaid:DoCleaning()
end

function self.voidDragonActive(p29, _) -- line: 211
    -- upvalues: Flamework (copy), ContextActionService (copy), Players (copy), ClientStore (copy), AbilityId (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), InventoryUtil (copy)
    ContextActionService:UnbindAction("Dragon Transform")
    p29.inDragonForm = true

    local v10

    task.delay(3, function() -- line: 215
        -- upvalues: p29 (copy), v10 (ref), Flamework (copy), AbilityId (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
        if p29.inDragonForm then
            local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local END_DRAGON = AbilityId.END_DRAGON
            local renderImage = getBedwarsKitMeta(BedwarsKit.VOID_DRAGON).renderImage

            if renderImage == nil then
                renderImage = ""
            end

            local t5 = {
                abilityButton = {
                    icon = renderImage
                }
            }

            t5.abilityType = "KitPrimary"
            v10 = v11:enableAbility(END_DRAGON, t5):expect()
        end
    end)
    p29.abilityMaid:GiveTask(function() -- line: 233
        -- upvalues: v10 (ref)
        local v12 = v10

        if v12 ~= nil then
            v12.Destroy()
        end
    end)
    ClientStore:dispatch({
        type = "UnequipItemInHand",
        equip = false
    })

    local v13 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v13 ~= nil then
        v13 = v13.itemType
    end

    if v13 then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            local v14 = Character:WaitForChild(v13, 3)

            if v14 ~= nil then
                v14:Destroy()
            end
        end
    end
end

function self.removeHandItem(_, p32) -- line: 258
    -- upvalues: InventoryUtil (copy)
    local v15 = InventoryUtil.getHandItem(p32)

    if v15 ~= nil then
        v15 = v15.itemType
    end

    if v15 then
        local Character = p32.Character

        if Character ~= nil then
            local v16 = Character:WaitForChild(v15, 3)

            if v16 ~= nil then
                v16:Destroy()
            end
        end
    end
end

function self.deactivateDragonForm(p33) -- line: 274
    -- upvalues: ContextActionService (copy), Players (copy), ClientStore (copy), default (copy)
    p33.inDragonForm = false
    p33:clearAllForce()
    p33.jumpMaid:DoCleaning()
    p33.targetingMaid:DoCleaning()
    p33.SpeedMaid:DoCleaning()
    p33.abilityMaid:DoCleaning()
    ClientStore:dispatch({
        type = "UnequipItemInHand",
        equip = true
    })
    ContextActionService:BindAction("Dragon Transform", function(_, p35, _) -- line: 285
        -- upvalues: p33 (copy), Players (copy), default (copy)
        if p35 ~= Enum.UserInputState.Begin then
            return nil
        end

        if default.Client:Get("VoidDragonActive"):CallServer() then
            p33:voidDragonActive(Players.LocalPlayer)
        end
    end, false, Enum.KeyCode.V)
end

function self.flapWings(p37) -- line: 295
    -- upvalues: KnitClient (copy), make (copy), Players (copy), Workspace (copy), default (copy)
    if p37.jumpReadyTime >= time() or not p37.inDragonForm or default.Client:Get("DragonFlap"):CallServer({
        player = Players.LocalPlayer
    }) == false then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    local AssemblyMass = Character.AssemblyMass
    local v17 = if Character == nil then Character else Character:FindFirstChild("FlapWingForce")

    if v17 then
        v17.Force = Vector3.new(0, Workspace.Gravity * AssemblyMass * 0.85, 0)
    else
        v17 = make("BodyForce", {
            Name = "FlapWingForce",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass * 0.75, 0),
            Parent = Character
        })
    end

    local v20 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        constantSpeedMultiplier = 1.7
    })

    p37.SpeedMaid:GiveTask(v20)
    KnitClient.Controllers.MobileShiftLockController:enable(false)

    local v21 = time()

    v17:SetAttribute("forceAddedTime", v21)

    local v22 = Character.AssemblyLinearVelocity.Y * AssemblyMass

    if Character2 ~= nil then
        Character2 = Character2:GetState()
    end

    if Character2 == Enum.HumanoidStateType.Landed then
        v22 = 0
    end

    if Character ~= nil then
        local v23 = AssemblyMass * 40 - v22

        Character:ApplyImpulse((Vector3.new(0, v23, 0)))
    end

    task.delay(3, function() -- line: 352
        -- upvalues: p37 (copy), Character (ref), v21 (copy), default (copy)
        local v24 = Character

        if Character ~= nil then
            v24 = Character:FindFirstChild("FlapWingForce")
        end

        if (if v24 == nil then v24 else v24:GetAttribute("forceAddedTime")) ~= v21 then
            return
        end

        p37.SpeedMaid:DoCleaning()
        default.Client:Get("VoidDragonEndFlying"):SendToServer()

        if v24 ~= nil then
            v24:Destroy()
        end
    end)
end

function self.dragonBreathEffect(_, p39, p40) -- line: 372
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local v25 = p40
    local Character = p39.Character

    if not (Character and Character.PrimaryPart) then
        return nil
    end

    local Head = Character:FindFirstChild("Head")

    if not Head then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.DragonBreath:Clone()
    local v26 = if p40 == nil then p40 else p40 - Head.Position
    local v27 = if p40 then p40 + v26.Unit * 10 else Head.Position + Character.PrimaryPart.CFrame.LookVector.Unit * 10

    v25 = v27
    clone:PivotTo(CFrame.lookAt(Head.Position, v27))
    clone.Parent = Workspace

    local connection = RunService.Heartbeat:Connect(function() -- line: 399
        -- upvalues: v25 (ref), Head (copy), clone (copy)
        clone:PivotTo(CFrame.lookAt(Head.Position, v25))
    end)

    task.delay(0.3, function() -- line: 402
        -- upvalues: clone (copy), connection (copy)
        clone:Destroy()
        connection:Disconnect()
    end)
end

function self.antiGravityDecay(_) -- line: 407
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character:FindFirstChild("FlapWingForce")
        end
    end

    if Character then
        Character.Force *= Vector3.new(0, 0.93, 0)
    end
end

function self.animationHandler(p42, p43, p44, p45) -- line: 422
    -- upvalues: VoidDragonActions (copy)
    if p44 == VoidDragonActions.DRAGON_BREATH then
        p42:breathAnimation(p43, p45)
    elseif p44 == VoidDragonActions.DRAGON_FLAP_WINGS then
        p42:flapAnimation(p43)
    elseif p44 == VoidDragonActions.TRANSFORM then
        p42:transformAnimation(p43)
    elseif p44 == VoidDragonActions.Dragon_DEACTIVE then
        p42:dragonDeactiveAnimation(p43)
    end
end

function self.flapAnimation(_, p47) -- line: 442
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), t1 (copy)
    local Character = p47.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("wings")
    end

    if not Character then
        return nil
    end

    local v29 = Character:WaitForChild("AnimationController", 3)

    if v29 ~= nil then
        v29 = v29:WaitForChild("Animator", 3)
    end

    if not v29 then
        return nil
    end

    GameAnimationUtil:playAnimation(v29, AnimationType.VOID_DRAGON_WINGS_FLAP)

    local Character2 = p47.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        position = Character2,
        category = AudioCategory.EFFECTS
    })
end

function self.transformAnimation(p48, p49) -- line: 475
    -- upvalues: AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy)
    p48:removeHandItem(p49)

    local Character = p49.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("wings")
    end

    local Character2 = p49.Character
    local v30 = if Character2 == nil then Character2 else Character2.PrimaryPart

    if not (Character2 and v30) then
        return nil
    end

    local Position = v30.Position

    if Character then
        local v31 = Character:FindFirstChild("Plane.001")
        local v32 = Character:FindFirstChild("Plane.013")

        if v31 then
            v31.Transparency = 0
        end

        if v32 then
            v32.Transparency = 0
        end
    end

    AudioManager:playAudio(GameSound.XUROT_TRANSFORM, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        position = Position
    })

    local clone = ReplicatedStorage.Assets.Effects.VoidDragonTransform:Clone()

    clone.Position = Position
    clone.Parent = p49.Character

    local v33 = WeldUtil:weldParts(v30, clone)

    task.delay(1, function() -- line: 511
        -- upvalues: clone (copy), v33 (copy)
        v33:Destroy()
        clone:Destroy()
    end)

    local Descendants = clone:GetDescendants()

    local function v34(p50) -- line: 516
        if p50:IsA("ParticleEmitter") then
            p50:Emit(30)
        end
    end

    for v35, v36 in Descendants do
        local _ = v35 - 1

        if v36:IsA("ParticleEmitter") then
            v36:Emit(30)
        end
    end

    AnimationUtil:playAnimation(p49, GameAnimationUtil:getAssetId(AnimationType.VOID_DRAGON_TRANSFORM))

    if Character then
        AnimationUtil:playAnimation(Character, GameAnimationUtil:getAssetId(AnimationType.VOID_DRAGON_WING_TRANSFORM), {
            looped = false
        })
    end

    p48:changeWingSize(p49.Character, true)
end

function self.dragonDeactiveAnimation(p51, p52) -- line: 532
    p51:changeWingSize(p52.Character, false)
end

function self.breathAnimation(p53, p54, p55) -- line: 535
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    AnimationUtil:playAnimation(p54, GameAnimationUtil:getAssetId(AnimationType.VOID_DRAGON_BREATH_FIRE))
    task.delay(0.1, function() -- line: 537
        -- upvalues: p53 (copy), p54 (copy), p55 (copy)
        p53:dragonBreathEffect(p54, p55)
    end)

    local Character = p54.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    AudioManager:playAudio(GameSound.XUROT_BREATH, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        position = Character
    })
end

function self.enablePredictor(p56) -- line: 557
    -- upvalues: GameQueryUtil (copy), make (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy)
    local t8 = {
        Transparency = 1,
        CanCollide = false,
        Anchored = true,
        Parent = Workspace
    }
    local v37 = make("Part", t8)
    local v38 = make("Part", t8)

    GameQueryUtil:setQueryIgnored(v37, true)
    GameQueryUtil:setQueryIgnored(v38, true)
    p56.targetingMaid:GiveTask(v37)
    p56.targetingMaid:GiveTask(v38)

    local t9 = {
        FaceCamera = true,
        Segments = 300,
        Width0 = 0.08,
        Attachment0 = make("Attachment", {
            Parent = v37
        }),
        Attachment1 = make("Attachment", {
            Parent = v38
        }),
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
        Transparency = NumberSequence.new(0.2),
        Width1 = 0.08 + 2.22 * ((v37.Position - v38.Position).Magnitude / 100)
    }

    t9.Parent = Workspace

    local v39 = make("Beam", t9)

    CollectionService:AddTag(v39, "dragon-breath-preview-beam")
    p56.targetingMaid:GiveTask(v39)
    p56.targetingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 593
        -- upvalues: p56 (copy), v37 (copy), v38 (copy), v39 (copy), Players (copy), Workspace (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character then
            v37.Position = Character

            local CFrame = Workspace.CurrentCamera.CFrame
            local Mouse = Players.LocalPlayer:GetMouse()
            local v40 = Vector2.new(Mouse.X, Mouse.Y)
            local Unit = (Workspace.CurrentCamera:ScreenPointToRay(v40.X, v40.Y).Unit.Direction + Vector3.new(0, p56.YTargetOffset, 0)).Unit

            v38.Position = Character + (CFrame.Position + Unit * ((CFrame.Position - Character).Magnitude * 10) - Character).Unit * 10
            v39.Width1 = 0.08 + 0.08 * ((v37.Position - v38.Position).Magnitude / 100)

            if p56.isHolding then
                return
            end
        end

        v38:Destroy()
        v37:Destroy()
        v39:Destroy()

        return nil
    end))
end

function self.validInput(_, p58) -- line: 639
    -- upvalues: KnitClient (copy)
    local v42 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v42 ~= nil then
        keyboard = v42.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v42
    end

    local v43 = keyboard or Enum.UserInputType.MouseButton1

    if v42 ~= nil then
        v42 = v42.gamepad

        if v42 ~= nil then
            v42 = v42.controlActions.Attack
        end
    end

    local v44 = v42 or Enum.KeyCode.ButtonR2

    return p58.UserInputType == v43 or p58.KeyCode == v43 or p58.UserInputType == Enum.UserInputType.Touch or p58.KeyCode == v44
end

function self.fireAtMouse(p59, p60) -- line: 683
    -- upvalues: Players (copy), Workspace (copy), VoidDragonBalance (copy)
    if p59.breathReadyTime > time() then
        return nil
    end

    p59.breathReadyTime = time() + VoidDragonBalance.BREATH_COOLDOWN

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

    local Mouse = Players.LocalPlayer:GetMouse()
    local v45 = Vector2.new(Mouse.X, Mouse.Y)

    p60 = p60 or v45

    local _CFrame = Workspace.CurrentCamera.CFrame
    local Unit = (Workspace.CurrentCamera:ScreenPointToRay(p60.X, p60.Y).Unit.Direction + Vector3.new(0, p59.YTargetOffset, 0)).Unit
    local v47 = _CFrame.Position + Unit * ((_CFrame.Position - Character).Magnitude * 10)
    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2:PivotTo(CFrame.lookAt(Character, v47))
    end

    return v47
end

function self.changeWingSize(_, p62, p63) -- line: 723
    local v48 = p62:WaitForChild("wings", 5)

    if not v48 then
        return nil
    end

    local v49 = p62:WaitForChild("small_wings", 5)

    if not v49 then
        return nil
    end

    local v50 = if p63 then 0 else 1
    local v51 = v49:WaitForChild("SmallWingsRootPart", 3)
    local v52 = v48:WaitForChild("RootPart", 3)

    if not v51 or not v52 then
        return nil
    end

    local v53 = v48:WaitForChild("Plane.001", 5)

    if not v53 then
        return nil
    end

    v53.Transparency = v50

    local v54 = v48:WaitForChild("Plane.013", 5)

    if not v54 then
        return nil
    end

    v54.Transparency = v50

    local v55 = v49:WaitForChild("SmallPlane.001", 5)

    if not v55 then
        return nil
    end

    v55.Transparency = 1 - v50

    local v56 = v49:WaitForChild("SmallPlane.013", 5)

    if not v56 then
        return nil
    end

    v56.Transparency = 1 - v50
end

KnitClient.CreateController(self.new())

return nil
