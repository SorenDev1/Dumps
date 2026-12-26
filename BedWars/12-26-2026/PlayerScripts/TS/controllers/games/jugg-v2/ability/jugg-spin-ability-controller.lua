-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local JuggernautUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "JuggSpinAbilityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggSpinAbilityController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), ScreenShakeUtil (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    default.Client:Get("JuggBarbSpinHit"):Connect(function(p3) -- line: 45
        -- upvalues: AudioManager (copy), Players (copy), ScreenShakeUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v3 = p3 == Players.LocalPlayer

        if v3 then
            ScreenShakeUtil.shakeScreenDirection(Vector2.new(0, 1), {
                magnitude = 0.15,
                duration = 0.12,
                cycles = 1
            })
        end

        local Character = p3.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local AudioManager2, JUGGERNAUT_ATTACK_IMPACT_1, t4, Character2, v4

        if v3 then
            AudioManager2 = AudioManager
            JUGGERNAUT_ATTACK_IMPACT_1 = GameSound.JUGGERNAUT_ATTACK_IMPACT_1
            t4 = {
                volumeMultiplier = 0.7,
                rollOffMaxDistance = 240,
                rollOffMinDistance = 38
            }
            v4 = false
        elseif Character then
            AudioManager2 = AudioManager
            JUGGERNAUT_ATTACK_IMPACT_1 = GameSound.JUGGERNAUT_ATTACK_IMPACT_1
            t4 = {
                volumeMultiplier = 0.7,
                rollOffMaxDistance = 240,
                rollOffMinDistance = 38
            }
            Character2 = Character
            v4 = false
        else
            v4 = true
        end

        if not v4 then
            t4.position = Character2
            AudioManager2:playAudio(JUGGERNAUT_ATTACK_IMPACT_1, t4)
        end

        local v5 = GameAnimationUtil:getAssetId(AnimationType.JUGGERNAUT_SPIN)
        local Character3 = p3.Character

        if Character3 ~= nil then
            Character3 = Character3:FindFirstChild("Humanoid")

            if Character3 ~= nil then
                Character3 = Character3:FindFirstChild("Animator")
            end
        end

        if not Character3 then
            return
        end

        local v6

        for v7, v8 in (Character3:GetPlayingAnimationTracks()) do
            local _ = v7 - 1
            local Animation = v8.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation == v5 == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        if v6 ~= nil then
            v6:AdjustSpeed(0.02)
        end

        task.delay(0.04, function() -- line: 102
            -- upvalues: v6 (ref)
            if v6 ~= nil then
                v6:AdjustSpeed(1)
            end
        end)
    end)
    default.Client:Get("NewJuggernaut"):Connect(function(p4) -- line: 110
        -- upvalues: p2 (copy), Players (copy)
        if p4.player == Players.LocalPlayer then
            p2:mountAbility()
        else
            local Juggernaut = Players.LocalPlayer:GetAttribute("Juggernaut")

            if Juggernaut == 0 or Juggernaut ~= Juggernaut or Juggernaut == "" or not Juggernaut then
                p2:unmountAbility()
            end
        end
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 120
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p5.entityInstance) == Players.LocalPlayer then
            p2:unmountAbility()
        end
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 126
        -- upvalues: Players (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy)
        if p6.ability ~= AbilityId.JUGGERNAUT_SPIN then
            return nil
        end

        local v9 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v9 ~= nil then
            v9 = v9.itemType
        end

        if v9 ~= ItemType.JUGGERNAUT_RAGE_BLADE then
            p6:setCancelled(true)
        end
    end)
    default.Client:Get("JuggernautSpinEvent"):Connect(function(p7) -- line: 138
        -- upvalues: p2 (copy)
        p2:playAnimation(p7.player)
        p2:playSpinEffect(p7.player)
    end)
end

function self.mountAbility(p8) -- line: 143
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.JUGGERNAUT_SPIN, {
        abilityType = "MiscSecondary",
        abilityButton = {
            icon = BedwarsImageId.JUGG_BARB_SPIN
        }
    }):expect()

    p8.maid:GiveTask(function() -- line: 150
        -- upvalues: v10 (copy)
        v10.Destroy()
    end)
end

function self.unmountAbility(p9) -- line: 154
    p9.maid:DoCleaning()
end

function self.playAnimation(_, p11) -- line: 157
    -- upvalues: KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), JuggernautUtil (copy)
    local Character = p11.Character

    if not Character then
        return nil
    end

    local v11 = Character:WaitForChild("Humanoid", 3)

    if not v11 then
        return nil
    end

    local v12 = v11:WaitForChild("Animator", 3)

    if not v12 then
        return nil
    end

    local v13 = if p11 == Players.LocalPlayer then KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.JUGGERNAUT_SPIN_FP, {
        looped = true
    }) else nil
    local track = v12:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JUGGERNAUT_SPIN))

    track:Play()
    task.delay(JuggernautUtil.SPIN_DURATION, function() -- line: 178
        -- upvalues: v13 (copy), track (copy)
        track:Stop()
        track:Destroy()

        if v13 then
            v13:Stop()
            v13:Destroy()
        end
    end)
end

function self.playSpinEffect(_, p13) -- line: 187
    -- upvalues: AudioManager (copy), make (copy), ReplicatedStorage (copy), JuggernautUtil (copy), default (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.JuggernautSpin:Clone()
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    clone.Position = Character.CFrame.Position
    clone.Parent = p13.Character

    local t5 = {
        Part0 = clone
    }
    local Character2 = p13.Character

    t5.Part1 = if Character2 ~= nil then Character2.PrimaryPart else Character2
    t5.Parent = clone
    make("WeldConstraint", t5)

    local v14 = AudioManager:createAudioPlayer(GameSound.JUGGERNAUT_SPIN, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.7,
        play = true,
        playbackSpeed = 1,
        parent = Character
    })
    local v15 = AudioManager:createAudioPlayer(GameSound.JUGGERNAUT_SPIN_LOOP, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.7,
        play = false,
        playbackSpeed = 1,
        looping = true,
        parent = Character
    })

    task.delay(0.75, function() -- line: 228
        -- upvalues: v15 (copy)
        v15:Play()
    end)

    local Character3 = p13.Character

    if Character3 ~= nil then
        Character3 = Character3.Destroying:Connect(function() -- line: 233
            -- upvalues: clone (copy), v15 (copy)
            clone:Destroy()
            v15:Destroy()
        end)
    end

    local connection = default.Client:Get("JuggernautSpinEnding"):Connect(function(p14) -- line: 239
        -- upvalues: p13 (copy), clone (copy), v14 (copy), v15 (copy), Character3 (ref)
        if p14.player ~= p13 then
            return
        end

        clone:Destroy()

        if Character3 ~= nil then
            Character3:Disconnect()
        end

        v15:Destroy()
        v14:Destroy()
    end)

    task.delay(JuggernautUtil.SPIN_DURATION, function() -- line: 250
        -- upvalues: clone (copy), v14 (copy), v15 (copy), Character3 (ref), connection (copy)
        connection:Disconnect()
        clone:Destroy()

        if Character3 ~= nil then
            Character3:Disconnect()
        end

        v15:Destroy()
        v14:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
