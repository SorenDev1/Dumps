-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "JuggDashAbilityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggDashAbilityController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), default (copy), GameSound (copy)
    default.Client:Get("NewJuggernaut"):Connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), Players (copy)
        if p3.player == Players.LocalPlayer then
            p2:mountAbility()
        else
            local Juggernaut = Players.LocalPlayer:GetAttribute("Juggernaut")

            if Juggernaut == 0 or Juggernaut ~= Juggernaut or Juggernaut == "" or not Juggernaut then
                p2:unmountAbility()
            end
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 53
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p4.entityInstance) == Players.LocalPlayer then
            p2:unmountAbility()
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 59
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), AbilityId (copy), default (copy), GameSound (copy)
        if p5.ability == AbilityId.JUGGERNAUT_DASH and p5.userCharacter == Players.LocalPlayer.Character and default.Client:Get("JuggernautDash"):CallServer() then
            p2:jump()
            AudioManager:playAudio(GameSound.JUGGERNAUT_LEAP, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 1.2,
                position = p5.userCharacter:GetPrimaryPartCFrame().Position
            })
        end
    end)
    default.Client:Get("JuggernautLeapEvent"):Connect(function(p6) -- line: 72
        -- upvalues: p2 (copy)
        p2:playAnimation(p6.player)
    end)
    default.Client:Get("JuggernautLandedEvent"):Connect(function(p7) -- line: 75
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        p2:playParticleEffect(p7.player)

        local STOMPER_HIT = GameSound.STOMPER_HIT
        local Character = p7.player.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame().Position
        end

        local t4 = {
            position = Character,
            rollOffMaxDistance = 45
        }

        t4.volumeMultiplier = 0.7
        AudioManager:playAudio(STOMPER_HIT, t4)
    end)
end

function self.mountAbility(p8) -- line: 91
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.JUGGERNAUT_DASH, {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.JUGG_BARB_LEAP
        }
    }):expect()

    p8.maid:GiveTask(function() -- line: 98
        -- upvalues: v3 (copy)
        v3.Destroy()
    end)
end

function self.unmountAbility(p9) -- line: 102
    p9.maid:DoCleaning()
end

function self.jump(_) -- line: 105
    -- upvalues: Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local AssemblyLinearVelocity = Character.AssemblyLinearVelocity
    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    local AssemblyMass = Character.AssemblyMass
    local v4 = AssemblyLinearVelocity.Y * AssemblyMass * 0.5
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = (CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
    end

    local Character3 = Players.LocalPlayer.Character

    if Character3 ~= nil then
        Character3 = Character3:GetPrimaryPartCFrame()
    end

    if Character3 ~= nil then
        Character3 = Character3.Position
    end

    if Character3 and CurrentCamera then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character:PivotTo(CFrame.lookAt(Character3, Character3 + CurrentCamera))
        end
    end

    local Character4 = Players.LocalPlayer.Character

    if Character4 ~= nil then
        Character4 = Character4:GetPrimaryPartCFrame().LookVector * 100
    end

    if (if Character2 == nil then Character2 else Character2:GetState()) == Enum.HumanoidStateType.Landed then
        v4 = 0
    end

    if Character ~= nil then
        Character:ApplyImpulse((Vector3.new(Character4.X * AssemblyMass * 0.75, AssemblyMass * 30 - v4, Character4.Z * AssemblyMass * 0.75)))
    end

    if Character2 ~= nil then
        Character2:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

function self.playAnimation(_, p12) -- line: 167
    -- upvalues: AnimationUtil (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    AnimationUtil:playAnimation(p12, GameAnimationUtil:getAssetId(AnimationType.JUGGERNAUT_LEAP_ATTACK))

    if p12 == Players.LocalPlayer then
        KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.JUGGERNAUT_LEAP_FP)
    end
end

function self.playParticleEffect(p13, p14) -- line: 173
    -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p14.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.JuggernautStabGround:Clone()
    local clone2 = ReplicatedStorage.Assets.Effects.GroudCrack:Clone()

    clone.Position = Character
    clone.Parent = Workspace
    clone2.Position = Character
    clone2.Parent = Workspace

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    if Character2 and (Character2 - Character).Magnitude <= 20 then
        p13:shakeScreen(Character)
    end

    local Descendants = clone:GetDescendants()

    local function v8(p15) -- line: 209
        if p15:IsA("ParticleEmitter") then
            p15:Emit(30)
        end
    end

    for v9, v10 in Descendants do
        local _ = v9 - 1

        if v10:IsA("ParticleEmitter") then
            v10:Emit(30)
        end
    end

    task.delay(1, function() -- line: 217
        -- upvalues: clone (copy), clone2 (copy)
        clone:Destroy()
        clone2:Destroy()
    end)
end

function self.shakeScreen(_, p17) -- line: 222
    -- upvalues: KnitClient (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if not Character then
        return nil
    end

    KnitClient.Controllers.ScreenShakeController:shake(p17, Character.LookVector, {
        magnitude = 5,
        cycles = 5,
        duration = 0.4
    })
end

KnitClient.CreateController(self.new())

return nil
