-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, MobileTouchType = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.MobileTouchType
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, Workspace = services.ContextActionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.IMPULSE_GUN_FIRE_1,
    GameSound.IMPULSE_GUN_FIRE_2,
    GameSound.IMPULSE_GUN_FIRE_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "ImpulseGunController"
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
    p1.Name = "ImpulseGunController"
    p1.abilityMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 50
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.IMPULSE_GUN
end

function self.onEnable(p4, _, _) -- line: 53
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileTouchType (copy), AbilityId (copy), BedwarsImageId (copy)
    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Impulse Gun Fire",
        boundFunction = function(_, p8, _) -- boundFunction | line: 58
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p8 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.IMPULSE_GUN)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 66
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.IMPULSE_GUN)
            end
        }
    })

    p4.abilityMaid:GiveTask(v3)

    if not DeviceUtil.isMobileControls() then
        return
    end

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.IMPULSE_GUN, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.IMPULSE_GUN_RENDER
        }
    }):expect()

    p4.abilityMaid:GiveTask(function() -- line: 79
        -- upvalues: v4 (copy)
        v4.Destroy()
    end)
end

function self.onDisable(p10) -- line: 84
    -- upvalues: ContextActionService (copy)
    ContextActionService:UnbindAction("Impulse Gun Fire")
    p10.abilityMaid:DoCleaning()
end

function self.KnitStart(p11) -- line: 88
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), default2 (copy), t1 (copy)
    HandKnitController.KnitStart(p11)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.IMPULSE_GUN, {
        sounds = t1
    })
    ClientSyncEvents.AbilityUsed:connect(function(p12) -- line: 93
        -- upvalues: p11 (copy), Players (copy), AbilityId (copy)
        if p12.userCharacter == Players.LocalPlayer.Character and p12.ability == AbilityId.IMPULSE_GUN then
            p11:fire()
        end
    end)
    default2.Client:Get("ImpulseGunEffect"):Connect(function(p13) -- line: 98
        -- upvalues: p11 (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), t1 (copy)
        if p13.player == Players.LocalPlayer then
            return
        end

        AnimationUtil:playAnimation(p13.player, GameAnimationUtil:getAssetId(AnimationType.TORNADO_LAUNCHER_SHOOT), {
            looped = false
        })
        p11:playImpulseEffect(p13.player, p13.direction)

        local Character = p13.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
            position = Character,
            category = AudioCategory.COSMETICS
        })
    end)
end

function self.fire(p14) -- line: 123
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), KnockbackUtil (copy), default2 (copy), t1 (copy)
    local CurrentCamera = Workspace.CurrentCamera
    local v6 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.CFrame.LookVector.Unit

    if not v6 then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local AssemblyMass = Character.AssemblyMass

    if not default2.Client:Get("ImpulseGunFire"):CallServer({
        velocity = v6,
        lookVector = v6
    }) then
        return nil
    end

    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.TORNADO_LAUNCHER_SHOOT), {
        looped = false
    })
    p14:playImpulseEffect(Players.LocalPlayer, v6)
    AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        category = AudioCategory.COSMETICS
    })

    local CharacterPosition, CharacterPosition2 = Character.Position, Character.Position
    local LookVector = CurrentCamera.CFrame.LookVector

    Character.CFrame = CFrame.new(CharacterPosition, CharacterPosition2 + LookVector * Vector3.new(1, 0, 1))
    KnockbackUtil.applyKnockbackPlatformStand(Character)
    Character:ApplyImpulse(v6 * (AssemblyMass * 120 * -1))
end

function self.playImpulseEffect(_, p16, p17) -- line: 169
    -- upvalues: default (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy)
    if not EntityUtil:getEntity(p16) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.ImpulseGunEffect:Clone()

    clone.Parent = Workspace

    local Character = p16.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character then
        local v8 = p17.Unit * 10

        clone.CFrame = CFrame.new(Character, Character + v8)

        local v9 = clone:WaitForChild("particleAttachment", 3)

        if v9 then
            local Children = v9:GetChildren()

            local function v10(p18) -- line: 196
                if p18:IsA("ParticleEmitter") then
                    p18:Emit(15)
                end
            end

            for v11, v12 in Children do
                local _ = v11 - 1

                if v12:IsA("ParticleEmitter") then
                    v12:Emit(15)
                end
            end

            task.delay(1, function() -- line: 204
                -- upvalues: clone (copy)
                clone:Destroy()
            end)

            return
        end

        default.Warn("[ImpulseGunController] particleAttachment was not available after 3 seconds.")
        clone:Destroy()
    end

    return false
end

KnitClient.CreateController(self.new())

return nil
