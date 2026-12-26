-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, UserInputService, Workspace = services.Players, services.ReplicatedStorage, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BackpackEnergyComponent = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "items", "backpack", "ui", "backpack-energy-component").BackpackEnergyComponent
local t1 = {
    GameSound.XUROT_FLAP_WING_1,
    GameSound.XUROT_FLAP_WING_2
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "FlyingBackpackController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyingBackpackController"
    p1.equipped = false
    p1.jumpReadyTime = -1
    p1.lastJumpTime = -1
    p1.isFlying = false
    p1.uiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 51
    -- upvalues: Players (copy), ReplicatedStorage (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), default2 (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)

    local n1 = -1

    ClientSyncEvents.ItemAdded:connect(function(p3) -- line: 54
        -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy), ItemType (copy), EffectUtil (copy)
        if p3.item.Name ~= ItemType.FLYING_BACKPACK then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.FlyingBackpackEffect:Clone()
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

        clone.Position = Character
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })
    end)
    ClientSyncEvents.BackpackEquipEvent:connect(function(p4) -- line: 75
        -- upvalues: p2 (copy), Players (copy), ItemType (copy)
        if p4.player == Players.LocalPlayer then
            if p4.item == ItemType.FLYING_BACKPACK then
                p2:equip(p4.backpack)
            else
                p2:unequip()
            end
        end
    end)
    UserInputService.JumpRequest:Connect(function() -- line: 84
        -- upvalues: p2 (copy), n1 (ref), Players (copy)
        if n1 < time() then
            n1 = time() + 0.15

            local Character = Players.LocalPlayer.Character

            if (Character.Humanoid:GetState() == Enum.HumanoidStateType.Jumping or Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall) and p2.equipped and p2:flapWings() then
                n1 = time() + 1
            end
        end
    end)
    default2.Client:Get("flyingBackpackFlap"):Connect(function(p5) -- line: 95
        -- upvalues: p2 (copy), Players (copy)
        if p5.player ~= Players.LocalPlayer then
            p2:flapAnimation(p5.player)
        end
    end)
end

function self.equip(p6, p7) -- line: 101
    -- upvalues: Flamework (copy), src (copy), ItemType (copy), BackpackEnergyComponent (copy)
    p6.uiMaid:DoCleaning()

    if not p7 or p7.itemType ~= ItemType.FLYING_BACKPACK then
        return nil
    end

    p6.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(BackpackEnergyComponent, {
        backpack = p7.tool
    }))
    p6.uiMaid:GiveTask(function() -- line: 109
        -- upvalues: p6 (copy)
        p6.uiMaid:DoCleaning()
    end)
    p6.equipped = true
end

function self.unequip(p8) -- line: 114
    p8.uiMaid:DoCleaning()
    p8.equipped = false
end

function self.flapWings(p9) -- line: 118
    -- upvalues: make (copy), Players (copy), Workspace (copy), default2 (copy)
    if not default2.Client:Get("FlyingBackpackFlap"):CallServer() then
        return nil
    end

    p9:flapAnimation(Players.LocalPlayer)

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    local AssemblyMass = Character.AssemblyMass
    local v5 = Character.AssemblyLinearVelocity.Y * AssemblyMass

    if Character2 ~= nil then
        Character2 = Character2:GetState()
    end

    if Character2 == Enum.HumanoidStateType.Landed then
        v5 = 0
    end

    if Character ~= nil then
        Character:ApplyImpulse((Vector3.new(0, AssemblyMass * 40 - v5, 0)))
    end

    if not p9.liftBodyForce then
        p9.liftBodyForce = make("BodyForce", {
            Name = "FlapWingForce",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass * 0.75, 0),
            Parent = Character
        })
    end

    local ServerTimeNow = Workspace:GetServerTimeNow()

    p9.lastJumpTime = ServerTimeNow
    task.delay(1.1, function() -- line: 162
        -- upvalues: p9 (copy), ServerTimeNow (copy)
        if ServerTimeNow ~= p9.lastJumpTime then
            return
        end

        local liftBodyForce = p9.liftBodyForce

        if liftBodyForce ~= nil then
            liftBodyForce:Destroy()
        end

        p9.liftBodyForce = nil
    end)

    return true
end

function self.flapAnimation(_, p11) -- line: 173
    -- upvalues: default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), t1 (copy)
    local Character = p11.Character
    local flying_backpack

    if Character ~= nil then
        flying_backpack = Character:FindFirstChild("flying_backpack")

        if flying_backpack ~= nil then
            flying_backpack = flying_backpack:WaitForChild("AnimationController", 3)

            if flying_backpack ~= nil then
                flying_backpack = flying_backpack:WaitForChild("Animator", 3)
            end
        end
    else
        flying_backpack = Character
    end

    if not (if flying_backpack == nil then flying_backpack else flying_backpack:IsA("Animator")) then
        if not Character or p11.Character ~= Character or not Character:IsDescendantOf(Workspace) then
            return nil
        end

        default.Warn("[FlyingBackpackController] Animator was unavailable for " .. p11.Name .. ".")

        return nil
    end

    GameAnimationUtil:playAnimation(flying_backpack, AnimationType.FLYING_BACKPACK_FLAP)

    local Character2 = p11.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    if not Character2 then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        position = Character2,
        category = AudioCategory.COSMETICS
    })
end

KnitClient.CreateController(self.new())

return nil
