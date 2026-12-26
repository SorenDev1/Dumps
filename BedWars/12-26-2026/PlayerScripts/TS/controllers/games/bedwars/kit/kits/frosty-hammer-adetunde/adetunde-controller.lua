-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager, WatchCharacter = out.AudioCategory, out.AnimationUtil, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local FrostyHammerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FrostyHammerUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-upgrades").FrostyHammerUpgrade
local FrostyHammerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-util").FrostyHammerUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "AdetundeController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 50
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.FROSTY_HAMMER, {
        sounds = {
            GameSound.FROST_HAMMER_SLAM,
            GameSound.ICICLE_IMPACT_1,
            GameSound.ICICLE_IMPACT_2,
            GameSound.ICICLE_BREAK_1,
            GameSound.ICICLE_BREAK_2,
            GameSound.FROST_SHIELD_SUMMON
        },
        imageIds = {
            BedwarsImageId.SKATING_ON_ICE,
            BedwarsImageId.SKATING_MAX_SPEED,
            BedwarsImageId.SKATING_JUMP
        },
        animations = {
            AnimationType.FROSTY_SHIELD_SUMMON,
            AnimationType.FROSTY_HAMMER_SLAM,
            AnimationType.FROSTY_HAMMER_UPGRADE
        }
    })
    p1.Name = "AdetundeController"
    p1.upgradeMap = {}
end

function self.KnitStart(p2) -- line: 59
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 62
end

function self.onKitLocalDeactivated(_) -- line: 64
end

function self.onKitReplicationActivated(p6, p7) -- line: 66
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), FrostyHammerUpgrade (copy), FrostyHammerUtil (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    p7:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p8) -- line: 67
        -- upvalues: Players (copy), EntityUtil (copy), FrostyHammerUpgrade (copy), FrostyHammerUtil (copy), InventoryUtil (copy), ItemType (copy)
        if p8.swordType ~= ItemType.FROSTY_HAMMER then
            return
        end

        if not EntityUtil:getLocalPlayerEntity() or not InventoryUtil.getToolFromInventory(Players.LocalPlayer, ItemType.FROSTY_HAMMER) then
            return nil
        end

        local v4 = FrostyHammerUtil.getUpgradesFromHammer(Players.LocalPlayer)
        local SPEED = FrostyHammerUpgrade.SPEED

        p8.attackSpeed = FrostyHammerUtil.getAttackSpeed(v4[SPEED])

        if Players.LocalPlayer:GetAttribute("HammerHitCount") == 0 then
            p8.attackSpeed = 1
        end
    end))
    default.Client:Get("FrostyHammerStrike"):Connect(function(p9) -- line: 88
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.FROSTY_HAMMER_SLAM), {
            looped = false
        })

        if p9.player == Players.LocalPlayer then
            KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.JUGGERNAUT_ATTACK_3_FP)
        end

        local Character = p9.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local v5 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p9.player)

        if v5 ~= nil then
            v5 = v5.adetunde

            if v5 ~= nil then
                v5 = v5.slamSound
            end
        end

        if v5 == nil then
            v5 = GameSound.FROST_HAMMER_SLAM
        end

        AudioManager:playAudio(v5, {
            rollOffMaxDistance = 220,
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end)
    default.Client:Get("FrostyHammerStrikeEffect"):Connect(function(p10) -- line: 122
        -- upvalues: p6 (copy), AudioManager (copy), GameSound (copy)
        local center, count = p10.center, p10.count

        if count == nil then
            count = 0
        end

        p6:playSlamEffect(center, count, p10.player)

        if p10.count == 1 then
            AudioManager:playAudio(GameSound.ICICLE_IMPACT_1, {
                rollOffMaxDistance = 220,
                position = p10.center.Position
            })
        elseif p10.count == 2 then
            AudioManager:playAudio(GameSound.ICICLE_IMPACT_2, {
                rollOffMaxDistance = 220,
                position = p10.center.Position
            })
        end
    end)
    default.Client:Get("FrostShieldAdded"):Connect(function(p11) -- line: 142
        -- upvalues: p6 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v6 = AnimationUtil:playAnimation(p11.player, GameAnimationUtil:getAssetId(AnimationType.FROSTY_SHIELD_SUMMON))

        if v6 ~= nil then
            v6:AdjustSpeed(2)
        end

        local v7 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p11.player)

        if v7 ~= nil then
            v7 = v7.adetunde

            if v7 ~= nil then
                v7 = v7.shieldSound
            end
        end

        if v7 == nil then
            v7 = GameSound.FROST_SHIELD_SUMMON
        end

        local Character = p11.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local t4 = {
            position = Character,
            rollOffMaxDistance = 220
        }

        t4.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v7, t4)
        p6:equipFrostArmor(p11.player)
    end)
    WatchCharacter(function(_, p13) -- line: 175
        -- upvalues: p6 (copy)
        p13:GetAttributeChangedSignal("StormStack"):Connect(function() -- line: 176
            -- upvalues: p13 (copy), p6 (copy)
            local StormStack = p13:GetAttribute("StormStack")

            if StormStack == nil then
                StormStack = 0
            end

            p6:handleStormEffect(p13, StormStack)
        end)
        p13:GetAttributeChangedSignal("StormStartTime"):Connect(function() -- line: 184
            -- upvalues: p13 (copy), p6 (copy)
            local StormStartTime = p13:GetAttribute("StormStartTime")

            if StormStartTime == 0 or StormStartTime ~= StormStartTime or StormStartTime == "" or not StormStartTime then
                p6:removeStrom(p13)
            end
        end)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 192
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 194
end

function self.onAbilityUsed(_, _, _) -- line: 196
end

function self.equipFrostArmor(p21, p22) -- line: 198
    -- upvalues: KnitClient (copy), make (copy), ReplicatedStorage (copy), EntityUtil (copy), ShieldType (copy), WeldUtil (copy)
    print("AdetundeController: equipFrostArmor ", p22.Name)

    local Character = p22.Character

    if not Character then
        return nil
    end

    local v8 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p22)

    if v8 ~= nil then
        v8 = v8.adetunde
    end

    local v9 = if v8 == nil then v8 else v8.frostArmorLeft:Clone()

    if v9 == nil then
        v9 = ReplicatedStorage.Assets.Effects.FrostArmorLeft:Clone()
    end

    local v10 = if v8 == nil then v8 else v8.frostArmorRight:Clone()

    if v10 == nil then
        v10 = ReplicatedStorage.Assets.Effects.FrostArmorRight:Clone()
    end

    local v11 = if v8 == nil then v8 else v8.frostVest:Clone()

    if v11 == nil then
        v11 = ReplicatedStorage.Assets.Effects.FrostVest:Clone()
    end

    local v12 = if v8 == nil then v8 else v8.frostHelmet:Clone()

    if v12 == nil then
        v12 = ReplicatedStorage.Assets.Effects.FrostHelmet:Clone()
    end

    local t5 = {
        v9,
        v10,
        v11,
        v12
    }

    for v13, v14 in t5 do
        local _ = v13 - 1

        v14.Parent = Character
    end

    WeldUtil:weldCharacterAccessories(Character)

    local Handle = t5[3]:FindFirstChild("Handle")

    if v8 ~= nil then
        v8 = v8.frostShieldChargingEffect

        if v8 ~= nil then
            v8 = v8:Clone()
        end
    end

    if v8 == nil then
        v8 = ReplicatedStorage.Assets.Effects.FrostShieldCharging:Clone()
    end

    v8.Position = Handle.Position
    v8.Parent = Handle
    make("WeldConstraint", {
        Part0 = v8,
        Part1 = Handle,
        Parent = v8
    })

    local clone = ReplicatedStorage.Assets.Effects.FrostShieldEffect:Clone()
    local TrailLibrary = clone:FindFirstChild("TrailLibrary")

    if not TrailLibrary then
        return nil
    end

    require(TrailLibrary).InwardTrail:Init({
        EndPoint = Handle
    }, {
        Duration = 0.3,
        Offset = 17,
        Radius = 13,
        Count = 9,
        Interval = 0.03,
        Easing = "Linear"
    })

    local v15 = EntityUtil:getEntity(p22)
    local v16

    if v15 ~= nil then
        v15 = v15:getInstance():GetAttributeChangedSignal("Shield_" .. ShieldType.FROSTY_SHIELD):Connect(function() -- line: 293
            -- upvalues: p21 (copy), p22 (copy), t5 (copy), v16 (ref)
            for v17, v18 in t5 do
                local _ = v17 - 1

                v18:Destroy()

                local v19 = v16

                if v19 ~= nil then
                    v19:Disconnect()
                end

                p21:frostShieldBreakAnimation(p22)
            end
        end)
    end

    v16 = v15

    local v20 = false
    local n1 = 0

    while true do
        if v20 then
            n1 += 1
        else
            v20 = true
        end

        if n1 < 7 then
            local function v21(p23) -- line: 322
                local Handle = p23:FindFirstChild("Handle")

                if Handle then
                    Handle.Transparency -= 0.1
                end
            end

            for v22, v23 in t5 do
                local _ = v22 - 1
                local Handle = v23:FindFirstChild("Handle")

                if Handle then
                    Handle.Transparency -= 0.1
                end
            end

            task.wait(0.1)
            continue
        end

        break
    end

    v8:Destroy()
    clone:Destroy()
end

function self.frostShieldBreakAnimation(_, p25) -- line: 337
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), make (copy), ReplicatedStorage (copy), GameSound (copy)
    local v24 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p25)

    if v24 ~= nil then
        v24 = v24.adetunde
    end

    if v24 ~= nil then
        v24 = v24.frostShieldBreakEffect

        if v24 ~= nil then
            v24 = v24:Clone()
        end
    end

    if v24 == nil then
        v24 = ReplicatedStorage.Assets.Effects.FrostShieldBreak:Clone()
    end

    local Character = p25.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    v24.Position = Character.Position

    local v25 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p25)

    if v25 ~= nil then
        v25 = v25.adetunde

        if v25 ~= nil then
            v25 = v25.shieldBlastSound
        end
    end

    if v25 == nil then
        v25 = GameSound.FROST_SHIELD_EXPLOSION
    end

    AudioManager:playAudio(v25, {
        rollOffMaxDistance = 220,
        position = Character.Position,
        category = AudioCategory.EFFECTS
    })
    make("WeldConstraint", {
        Part0 = v24,
        Part1 = Character,
        Parent = v24
    })
    v24.Parent = Character

    local Descendants = v24:GetDescendants()

    local function v26(p26) -- line: 388
        if p26:IsA("ParticleEmitter") then
            p26:Emit(20)
        end
    end

    for v27, v28 in Descendants do
        local _ = v27 - 1

        if v28:IsA("ParticleEmitter") then
            v28:Emit(20)
        end
    end

    task.delay(1, function() -- line: 396
        -- upvalues: v24 (ref)
        v24:Destroy()
    end)
end

function self.playSlamEffect(_, p28, p29, p30) -- line: 400
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy)
    local v29 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p30)

    if v29 ~= nil then
        v29 = v29.adetunde
    end

    if v29 ~= nil then
        v29 = v29.frostHammerSlamEffect:Clone()
    end

    if v29 == nil then
        v29 = ReplicatedStorage.Assets.Effects.FrostHammerSlamEffect:Clone()
    end

    v29.CFrame = p28 * CFrame.Angles(1.5707963267948966, 0, 0) - Vector3.new(0, 2, 0)
    v29.Anchored = true
    v29.Parent = Workspace

    local v30 = 30 - p29 * 10

    for v31, descendant in (v29:GetDescendants()) do
        local _ = v31 - 1

        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(v30 * 2)
        end
    end

    task.delay(1, function() -- line: 431
        -- upvalues: v29 (ref)
        v29:Destroy()
    end)
end

function self.handleStormEffect(_, p32, p33) -- line: 435
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), v1 (copy), FrostyHammerBalance (copy), GameSound (copy)
    local v32 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p32)

    if v32 ~= nil then
        v32 = v32.adetunde
    end

    local Children = p32:GetChildren()

    local function v33(p34) -- line: 442
        -- upvalues: v1 (copy)
        return v1.includes(p34.Name, "FrostHammerStorm") and p34:IsA("Model")
    end

    local v34

    for v35, v36 in Children do
        local _ = v35 - 1

        if (v1.includes(v36.Name, "FrostHammerStorm") and v36:IsA("Model")) == true then
            v34 = v36
            break
        end

        v34 = nil
    end

    if not v34 and p33 > 0 then
        local PrimaryPart = p32.PrimaryPart

        if not (PrimaryPart and PrimaryPart:IsDescendantOf(Workspace)) then
            return nil
        end

        local v37 = if v32 == nil then v32 else v32.frostHammerStormEffect:Clone()

        v34 = if v37 ~= nil then v37 else ReplicatedStorage.Assets.Effects.FrostHammerStorm:Clone()

        local PrimaryPart2 = v34.PrimaryPart

        if not PrimaryPart2 then
            v34:Destroy()

            return nil
        end

        v34:PivotTo(PrimaryPart.CFrame - Vector3.new(0, 6, 0))
        make("WeldConstraint", {
            Part0 = PrimaryPart2,
            Part1 = PrimaryPart,
            Parent = PrimaryPart2
        })
        v34.Parent = p32
    end

    if p33 >= 1 then
        local PrimaryPart

        if v34 ~= nil then
            PrimaryPart = v34.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("Aura")

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart:FindFirstChild("Level1")
                end
            end
        else
            PrimaryPart = v34
        end

        if PrimaryPart then
            PrimaryPart:Emit(30)
        end
    end

    if p33 >= 2 then
        local PrimaryPart

        if v34 ~= nil then
            PrimaryPart = v34.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:FindFirstChild("Aura")

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart:FindFirstChild("Level2")
                end
            end
        else
            PrimaryPart = v34
        end

        if PrimaryPart then
            PrimaryPart:Emit(30)
        end
    end

    if not (FrostyHammerBalance.STORM_STACK_REQ <= p33 and v34) then
        return
    end

    local PrimaryPart = p32.PrimaryPart
    local PrimaryPart2 = v34.PrimaryPart

    if not PrimaryPart or not PrimaryPart2 then
        return nil
    end

    local Descendants = v34:GetDescendants()

    local function v38(p35) -- line: 527
        if p35:IsA("ParticleEmitter") then
            p35.Enabled = true
        end
    end

    for v39, v40 in Descendants do
        local _ = v39 - 1

        if v40:IsA("ParticleEmitter") then
            v40.Enabled = true
        end
    end

    local v41 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p32)

    if v41 ~= nil then
        v41 = v41.adetunde

        if v41 ~= nil then
            v41 = v41.stormStartSound
        end
    end

    if v41 == nil then
        v41 = GameSound.FROST_STORM_START
    end

    AudioManager:playAudio(v41, {
        rollOffMaxDistance = 220,
        position = PrimaryPart2.Position,
        category = AudioCategory.EFFECTS
    })

    local v42 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p32)

    if v42 ~= nil then
        v42 = v42.adetunde

        if v42 ~= nil then
            v42 = v42.stormLoopSound
        end
    end

    if v42 == nil then
        v42 = GameSound.FROST_STORM_LOOP
    end

    AudioManager:createAudioPlayer(v42, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.7,
        play = true,
        playbackSpeed = 1,
        looping = true,
        category = AudioCategory.EFFECTS,
        parent = PrimaryPart2
    })

    if v32 ~= nil then
        v32 = v32.auraEffect:Clone()
    end

    if v32 == nil then
        v32 = ReplicatedStorage.Assets.Effects.FrostHammerAura:Clone()
    end

    v32.Parent = v34

    local v43 = Maid.new()

    v43:GiveTask(v32)
    v43:GiveTask(v34.Destroying:Connect(function() -- line: 587
        -- upvalues: v43 (copy)
        return v43:DoCleaning()
    end))

    local n2 = 0

    v43:GiveTask(RunService.Heartbeat:Connect(function(p36) -- line: 591
        -- upvalues: p32 (copy), v32 (ref), v34 (ref), PrimaryPart (copy), n2 (ref), Workspace (copy)
        if p32.PrimaryPart ~= PrimaryPart or not PrimaryPart:IsDescendantOf(Workspace) then
            v34:Destroy()

            return nil
        end

        n2 += p36

        local v45 = CFrame.new(PrimaryPart.Position)
        local v46 = CFrame.Angles(0, n2 * 0.8, 0)

        v32.CFrame = v45 * v46
    end))
end

function self.removeStrom(_, p38) -- line: 603
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Workspace (copy), v1 (copy), GameSound (copy)
    local Children = p38:GetChildren()

    local function v47(p39) -- line: 605
        -- upvalues: v1 (copy)
        return v1.includes(p39.Name, "FrostHammerStorm") and p39:IsA("Model")
    end

    local v48

    for v49, v50 in Children do
        local _ = v49 - 1

        if (v1.includes(v50.Name, "FrostHammerStorm") and v50:IsA("Model")) == true then
            v48 = v50
            break
        end

        v48 = nil
    end

    if v48 ~= nil then
        local Descendants = v48:GetDescendants()

        local function v51(p40) -- line: 621
            if p40:IsA("ParticleEmitter") then
                p40.Enabled = false
            end
        end

        for v52, v53 in Descendants do
            local _ = v52 - 1

            if v53:IsA("ParticleEmitter") then
                v53.Enabled = false
            end
        end
    end

    local v54 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p38)

    if v54 ~= nil then
        v54 = v54.adetunde

        if v54 ~= nil then
            v54 = v54.stormEndSound
        end
    end

    if v54 == nil then
        v54 = GameSound.FROST_STORM_END
    end

    local PrimaryPart

    if v48 ~= nil then
        PrimaryPart = v48.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    else
        PrimaryPart = v48
    end

    AudioManager:playAudio(v54, {
        position = PrimaryPart,
        rollOffMaxDistance = 220,
        volumeMultiplier = 3,
        category = AudioCategory.EFFECTS
    })

    if not v48 then
        return
    end

    v48.Parent = Workspace
    task.delay(0.5, function() -- line: 658
        -- upvalues: v48 (ref)
        if v48 ~= nil then
            v48:Destroy()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
