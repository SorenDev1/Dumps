-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local CustomKitTypes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-types").CustomKitTypes
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CustomKitGame_KitSelectionGUI = RuntimeLib.import(script, script.Parent, "ui", "custom-kit-game-kit-selection-gui").CustomKitGame_KitSelectionGUI
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "CustomKitGameController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, {
        GameType.CUSTOM_KIT,
        GameType.CUSTOM_KIT_CREATOR
    })
    p1.Name = "CustomKitGameController"
    p1.localPlayer_kits = {}
    p1.localPlayer_selectedKit = nil
    p1.allPlayers_selectedKits = {}
    p1.allPlayers_customAbilities = {}
    p1.abilityMaid = Maid.new()
    p1.kitSelectGUIMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 59
    -- upvalues: AnimationUtil (copy), KnitClient (copy), KnitClient2 (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), QueueType (copy), CustomKitTypes (copy), CustomKitUtil (copy), MatchState (copy), default2 (copy)
    default2.Client:Get("CustomKitCreation_SendProfileDataToClient"):Connect(function(p4) -- line: 61
        -- upvalues: p3 (copy), KnitClient (copy), KnitClient2 (copy), QueueType (copy), MatchState (copy)
        p3.localPlayer_kits = p4.customKits

        if KnitClient.Controllers.MatchController:getQueueType() == QueueType.CUSTOM_KIT and KnitClient2.Controllers.MatchController:getMatchState() ~= MatchState.RUNNING and KnitClient2.Controllers.MatchController:getMatchState() ~= MatchState.POST then
            p3:mountKitSelectionUI()
        end
    end)
    default2.Client:Get("CustomKitGame_SendAllPlayerCustomAbilitiesToClient"):Connect(function(p5) -- line: 71
        -- upvalues: p3 (copy)
        for v3, v4 in p5.kits do
            p3:setupFinalizedCustomKit(v3, v4)
        end
    end)
    default2.Client:Get("CustomKitGame_SelectCustomKit"):Connect(function(p6) -- line: 80
        -- upvalues: p3 (copy)
        p3:setupFinalizedCustomKit(p6.playerId, p6.customKit)
    end)
    default2.Client:Get("CustomKitGame_AbilityProjectileHit"):Connect(function(p7) -- line: 83
        -- upvalues: p3 (copy), CustomKitTypes (copy), CustomKitUtil (copy)
        local v5 = p3.allPlayers_customAbilities[p7.abilityId]

        if not v5 or v5.targetType ~= CustomKitTypes.TargetType.PROJECTILE then
            return nil
        end

        local v6 = CustomKitUtil.getAbilityPropertyValue(v5, CustomKitTypes.AbilityPropertyKey.PROJECTILE_EXPLOSION_RADIUS)

        if v6 == nil then
            return nil
        end

        local statusEffect = v5.statusEffect

        if statusEffect == CustomKitTypes.StatusEffectType.DECAY then
            p3:decayProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.SILENCE then
            p3:silenceProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.ZAPPED then
            p3:zapProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.POISON then
            p3:poisonProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.DIZZY then
            p3:dizzyProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.GROUNDED then
            p3:groundedProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.REGEN then
            p3:regenProjectileOnhit(p7.position, v6)
        elseif statusEffect == CustomKitTypes.StatusEffectType.SHIELD then
            p3:shieldProjectileOnhit(p7.position, v6)
        end
    end)
    default2.Client:Get("CustomKitGame_ProjectileAbilityUsed"):Connect(function(_) -- line: 152
    end)
    default2.Client:Get("CustomKitGame_AoeAbilityUsed"):Connect(function(p9) -- line: 153
        -- upvalues: p3 (copy), AnimationUtil (copy), make (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), CustomKitTypes (copy), CustomKitUtil (copy)
        local v7 = p3.allPlayers_customAbilities[p9.abilityId]

        if not v7 then
            print("[CustomKitGameController] No ability found for id: " .. p9.abilityId)

            return nil
        end

        local v8 = CustomKitUtil.getAbilityPropertyValue(v7, CustomKitTypes.AbilityPropertyKey.AOE_RADIUS)

        if v8 ~= nil then
            local Character = p9.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if Character then
                local t4 = {
                    Size = Vector3.new(1, v8 * 2, v8 * 2)
                }

                t4.CFrame = CFrame.new(Character) * CFrame.Angles(0, 0, 1.5707963267948966)
                t4.Anchored = true
                t4.CanCollide = false
                t4.CanQuery = false
                t4.CanTouch = false
                t4.Transparency = 0.8
                t4.Shape = Enum.PartType.Cylinder
                t4.Parent = Workspace
                t4.Color = CustomKitUtil.getAbilityColor(v7)

                local v11 = make("Part", t4)

                task.delay(1, function() -- line: 196
                    -- upvalues: v11 (copy)
                    v11:Destroy()
                end)

                local statusEffect = v7.statusEffect
                local v12 = statusEffect == CustomKitTypes.StatusEffectType.DECAY
                local v13, v14, v15

                if v12 then
                    p3:decayProjectileOnhit(Character, v8)
                    v13 = AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.VOID_DRAGON_TRANSFORM))
                    v14 = v13 == nil
                else
                    if statusEffect == CustomKitTypes.StatusEffectType.SILENCE then
                        p3:silenceProjectileOnhit(Character, v8)
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.KICKER_STOMP))

                        return
                    end

                    if statusEffect == CustomKitTypes.StatusEffectType.ZAPPED then
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.WIZARD_LIGHTNING_CAST))
                        p3:zapProjectileOnhit(Character, v8)

                        return
                    end

                    if statusEffect == CustomKitTypes.StatusEffectType.POISON then
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.CACTUS_CAST))
                        p3:poisonProjectileOnhit(Character, v8)

                        return
                    end

                    if statusEffect == CustomKitTypes.StatusEffectType.DIZZY then
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.AIRBENDER_CAST))
                        p3:dizzyProjectileOnhit(Character, v8)

                        return
                    end

                    if statusEffect == CustomKitTypes.StatusEffectType.GROUNDED then
                        local v16 = AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.DRAGON_SWORD_ULT))

                        if v16 ~= nil then
                            v16:AdjustSpeed(3)
                        end

                        p3:groundedProjectileOnhit(Character, v8)

                        return
                    end

                    if statusEffect == CustomKitTypes.StatusEffectType.SHIELD then
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.INFERNAL_SHIELD_SLAM))
                        p3:shieldProjectileOnhit(Character, v8)

                        return
                    end

                    v15 = statusEffect == CustomKitTypes.StatusEffectType.REGEN
                end

                if (not v12 or not v14) and (v12 or v15) then
                    if v12 then
                        v13:AdjustSpeed(2)
                    else
                        AnimationUtil:playAnimation(p9.player, GameAnimationUtil:getAssetId(AnimationType.WAND_CAST))
                        p3:regenProjectileOnhit(Character, v8)
                    end
                end

                return
            end

            print("[CustomKitGameController] No position found for AOE ability: " .. v7.name)
        else
            print("[CustomKitGameController] No radius found for AOE ability: " .. v7.name)
        end

        return nil
    end)
    default2.Client:Get("CustomKitGame_AuraAbilityUsed"):Connect(function(p10) -- line: 250
        -- upvalues: p3 (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), CustomKitTypes (copy), CustomKitUtil (copy)
        local v17 = p3.allPlayers_customAbilities[p10.abilityId]

        if not v17 then
            print("[CustomKitGameController] No ability found for id: " .. p10.abilityId)

            return nil
        end

        if v17.targetType ~= CustomKitTypes.TargetType.AURA then
            print("[CustomKitGameController] Ability " .. v17.name .. " is not an aura ability.")

            return nil
        end

        local v18 = CustomKitUtil.getAbilityPropertyValue(v17, CustomKitTypes.AbilityPropertyKey.AURA_RADIUS)

        if v18 ~= nil then
            local Character = p10.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if Character then
                local t5 = {
                    Name = "AURAPART",
                    Size = Vector3.new(0.25, v18 * 2, v18 * 2)
                }

                t5.CFrame = CFrame.new(Character) * CFrame.Angles(0, 0, 1.5707963267948966)
                t5.Anchored = true
                t5.CanCollide = false
                t5.CanQuery = false
                t5.CanTouch = false
                t5.Transparency = 0.5
                t5.Shape = Enum.PartType.Cylinder
                t5.Parent = Workspace
                t5.Color = CustomKitUtil.getAbilityColor(v17)

                local v21 = make("Part", t5)
                local statusEffect = v17.statusEffect

                if statusEffect then
                    local CustomEffects = ReplicatedStorage.Assets.Effects.CustomEffects
                    local v22

                    if statusEffect == CustomKitTypes.StatusEffectType.DECAY then
                        v22 = CustomEffects:WaitForChild("Decay", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.POISON then
                        v22 = CustomEffects:WaitForChild("Poison", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.REGEN then
                        v22 = CustomEffects:WaitForChild("Healing", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.ZAPPED then
                        v22 = CustomEffects:WaitForChild("Zap", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.DIZZY then
                        v22 = CustomEffects:WaitForChild("Dizzy", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.GROUNDED then
                        v22 = CustomEffects:WaitForChild("Grounded", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.SILENCE then
                        v22 = CustomEffects:WaitForChild("Silence", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.SHIELD then
                        v22 = CustomEffects:WaitForChild("Shield", 3)
                    end

                    if v22 then
                        local clone = v22:Clone()

                        clone.Parent = v21
                        clone.Enabled = true
                    end
                end

                local endTime = p10.endTime
                local connection

                connection = RunService.Heartbeat:Connect(function() -- line: 327
                    -- upvalues: p10 (copy), v21 (copy), endTime (copy), connection (ref), Workspace (copy)
                    if Workspace:GetServerTimeNow() >= endTime then
                        connection:Disconnect()
                        v21:Destroy()

                        return nil
                    end

                    local Character = p10.player.Character

                    if Character ~= nil then
                        Character = Character.PrimaryPart

                        if Character ~= nil then
                            Character = Character.Position
                        end
                    end

                    if not Character then
                        return
                    end

                    v21.CFrame = CFrame.new(Character) * CFrame.Angles(0, 0, 1.5707963267948966)
                end)

                return
            end

            print("[CustomKitGameController] No position found for aura ability: " .. v17.name)
        else
            print("[CustomKitGameController] No radius found for aura level: " .. tostring(v18))
        end

        return nil
    end)
    default2.Client:Get("CustomKitGame_SelfAbilityUsed"):Connect(function(p11) -- line: 348
        -- upvalues: p3 (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), CustomKitTypes (copy), CustomKitUtil (copy)
        local v25 = p3.allPlayers_customAbilities[p11.abilityId]

        if not v25 then
            print("[CustomKitGameController] No ability found for id: " .. p11.abilityId)

            return nil
        end

        local Character = p11.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character then
            local v26 = make("Part", {
                Size = Vector3.new(4, 6, 4),
                Anchored = true,
                CanCollide = false,
                CanQuery = false,
                CanTouch = false,
                Transparency = 1,
                CFrame = CFrame.new(Character),
                Shape = Enum.PartType.Ball,
                Parent = Workspace,
                Color = CustomKitUtil.getAbilityColor(v25)
            })

            if v25.statusEffect then
                local statusEffect = v25.statusEffect
                local v27

                if statusEffect then
                    local CustomEffects = ReplicatedStorage.Assets.Effects.CustomEffects

                    if statusEffect == CustomKitTypes.StatusEffectType.DECAY then
                        v27 = CustomEffects:WaitForChild("Decay", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.POISON then
                        v27 = CustomEffects:WaitForChild("Poison", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.REGEN then
                        v27 = CustomEffects:WaitForChild("Healing", 3)
                    elseif statusEffect == CustomKitTypes.StatusEffectType.ZAPPED then
                        v27 = CustomEffects:WaitForChild("Zap", 3)
                    end

                    if v27 then
                        local clone = v27:Clone()

                        clone.Parent = v26
                        clone.Enabled = true
                    end
                end
            end

            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 404
                -- upvalues: p11 (copy), v26 (copy), connection (ref)
                local Character = p11.player.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart
                end

                if not Character then
                    connection:Disconnect()
                    v26:Destroy()

                    return nil
                end

                v26.CFrame = CFrame.new(p11.player.Character.PrimaryPart.Position)
            end)
            task.delay(1, function() -- line: 416
                -- upvalues: v26 (copy), connection (ref)
                connection:Disconnect()
                v26:Destroy()
            end)

            return
        end

        print("[CustomKitGameController] No position found for self ability: " .. v25.name)

        return nil
    end)
    default2.Client:Get("CustomKit_ClientGameInitialized"):SendToServer({})
end

function self.setupFinalizedCustomKit(p12, p13, p14) -- line: 423
    -- upvalues: Flamework (copy), Players (copy), CustomKitUtil (copy)
    p12.allPlayers_selectedKits[p13] = p14

    for v28, v29 in p14.abilities do
        local _ = v28 - 1

        p12.allPlayers_customAbilities[v29.id] = v29
    end

    if p13 ~= Players.LocalPlayer.UserId then
        return
    end

    p12.kitSelectGUIMaid:DoCleaning()
    p12.abilityMaid:DoCleaning()
    p12.localPlayer_selectedKit = p14

    for v30, v31 in p14.abilities do
        local _ = v30 - 1
        local v32 = CustomKitUtil.createAbilityMetaFromCustomAbility(v31)
        local v33 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(v31.id, nil, v32):expect()

        p12.abilityMaid:GiveTask(v33)
    end
end

function self.trySelectKit(p15, p16) -- line: 457
    -- upvalues: default2 (copy)
    p15.kitSelectGUIMaid:DoCleaning()

    local localPlayer_kits = p15.localPlayer_kits
    local v34 = (table.find(localPlayer_kits, p16) or 0) - 1

    if v34 == -1 then
        print("[CustomKitGameController] Kit not found in localPlayerKits: " .. p16.name)
    else
        if default2.Client:Get("CustomKitGame_SelectKit"):CallServer({
            kitIndex = v34
        }) then
            p15.localPlayer_selectedKit = p16

            return true
        end

        print("[CustomKitGameController] Failed to select kit: " .. p16.name)
    end

    return false
end

function self.mountKitSelectionUI(p17) -- line: 477
    -- upvalues: src2 (copy), default (copy), Players (copy), CustomKitGame_KitSelectionGUI (copy)
    local v35 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v35 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local CustomKitGame_KitSelectionGUI2 = src2.mount(src2.createElement(CustomKitGame_KitSelectionGUI, {
        CustomKits = p17.localPlayer_kits,
        OnKitClicked = function(p18) -- OnKitClicked | line: 485
            -- upvalues: p17 (copy)
            return p17:trySelectKit(p18)
        end
    }), v35, "CustomKitGame_KitSelectionGUI")

    p17.kitSelectGUIMaid:GiveTask(function() -- line: 489
        -- upvalues: CustomKitGame_KitSelectionGUI2 (copy), src2 (copy)
        src2.unmount(CustomKitGame_KitSelectionGUI2)
    end)
end

function self.poisonProjectileOnhit(_, p20, p21) -- line: 493
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), Workspace (copy), BedwarsImageId (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.WIND_HIT_SHOUD_1, {
        rollOffMaxDistance = 100,
        position = p20
    })

    local v36 = Maid.new()
    local v37 = make("Part", {
        Size = Vector3.new(4, 4, 4),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Shape = Enum.PartType.Ball,
        Position = p20,
        Parent = Workspace
    })

    v36:GiveTask(v37)

    local v38 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 3, 0.5),
            NumberSequenceKeypoint.new(1, 5, 1)
        }),
        Lifetime = NumberRange.new(5, 5),
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(p21 / 5, p21 / 5),
        Parent = v37
    })

    CollectionService:AddTag(v38, "FirstPersonHidden")

    local v39 = make("Attachment", {
        Position = Vector3.new(0, -1, 0),
        Orientation = Vector3.new(90, 0, 0),
        Parent = v37
    })
    local v40 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2, 0.5),
            NumberSequenceKeypoint.new(1, 4, 1)
        }),
        Lifetime = NumberRange.new(3, 3),
        SpreadAngle = Vector2.new(10, 180),
        Speed = NumberRange.new(p21 / 3, p21 / 3),
        Parent = v39
    })

    v38:Emit(100)
    v40:Emit(100)
    task.delay(1, function() -- line: 540
        -- upvalues: v36 (copy)
        v36:DoCleaning()
    end)
end

function self.decayProjectileOnhit(_, p23, p24) -- line: 544
    -- upvalues: AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.VoidDragonTransform:Clone()

    AudioManager:playAudio(GameSound.VOID_HEALTH_DECAY, {
        rollOffMaxDistance = 100,
        position = p23
    })
    clone.Position = p23
    clone.Parent = Workspace
    clone.Anchored = true
    task.delay(1, function() -- line: 553
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local Descendants = clone:GetDescendants()

    local function v41(p25) -- line: 557
        -- upvalues: p24 (copy), CollectionService (copy)
        if not p25:IsA("ParticleEmitter") then
            return
        end

        p25.Speed = NumberRange.new(p24 / p25.Lifetime.Max, p24 / p25.Lifetime.Max)
        p25:Emit(15)
        CollectionService:AddTag(p25, "FirstPersonHidden")
    end

    for v42, v43 in Descendants do
        v41(v43, v42 - 1, Descendants)
    end
end

function self.dizzyProjectileOnhit(_, p27, p28) -- line: 568
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.CRAB_BOSS_CLAW_ATTACK, {
        rollOffMaxDistance = 100,
        position = p27
    })

    local v44 = Maid.new()
    local v45 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = Vector3.new(p28, p28, p28),
        Shape = Enum.PartType.Ball,
        Position = p27,
        Parent = Workspace
    })

    v44:GiveTask(v45)

    local v46 = ReplicatedStorage.Assets.Effects.CustomEffects:WaitForChild("Dizzy", 3)

    if v46 ~= nil then
        v46 = v46:Clone()
    end

    if v46 then
        CollectionService:AddTag(v46, "FirstPersonHidden")
        v46.Parent = v45
        v46:Emit(10 + p28 * 3)
    end

    task.delay(1, function() -- line: 599
        -- upvalues: v44 (copy)
        v44:DoCleaning()
    end)
end

function self.zapProjectileOnhit(_, p30, p31) -- line: 603
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.JELLYFISH_ZAP_1, {
        rollOffMaxDistance = 100,
        position = p30
    })

    local v47 = Maid.new()
    local v48 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = Vector3.new(p31, p31, p31),
        Shape = Enum.PartType.Ball,
        Position = p30,
        Parent = Workspace
    })

    v47:GiveTask(v48)

    local v49 = ReplicatedStorage.Assets.Effects.CustomEffects:WaitForChild("Zap", 3)

    if v49 ~= nil then
        v49 = v49:Clone()
    end

    if v49 then
        CollectionService:AddTag(v49, "FirstPersonHidden")
        v49.Parent = v48
        v49:Emit(10 + p31 * 3)
    end

    task.delay(1, function() -- line: 634
        -- upvalues: v47 (copy)
        v47:DoCleaning()
    end)
end

function self.groundedProjectileOnhit(_, p33, p34) -- line: 638
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.EggExplosion:Clone()

    clone.Parent = Workspace
    clone.Position = p33
    AudioManager:playAudio(GameSound.GLUE_ENCHANT_01, {
        rollOffMaxDistance = 220,
        volumeMultiplier = 2,
        position = p33
    })

    local Descendants = clone:GetDescendants()

    local function v50(p35) -- line: 648
        -- upvalues: p34 (copy)
        if not p35:IsA("ParticleEmitter") then
            return
        end

        p35:Emit(30)
        p35.Speed = NumberRange.new(p34 / p35.Lifetime.Max, p34 / p35.Lifetime.Max)
        p35:Emit(15)
    end

    for v51, v52 in Descendants do
        v50(v52, v51 - 1, Descendants)
    end

    task.delay(1, function() -- line: 659
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
end

function self.silenceProjectileOnhit(_, p37, p38) -- line: 663
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.SPEAR_HIT, {
        rollOffMaxDistance = 100,
        position = p37
    })

    local v53 = Maid.new()
    local v54 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = Vector3.new(p38, p38, p38),
        Shape = Enum.PartType.Ball,
        Position = p37,
        Parent = Workspace
    })

    v53:GiveTask(v54)

    local v55 = ReplicatedStorage.Assets.Effects.CustomEffects:WaitForChild("Silence", 3)

    if v55 ~= nil then
        v55 = v55:Clone()
    end

    if v55 then
        CollectionService:AddTag(v55, "FirstPersonHidden")
        v55.Parent = v54
        v55:Emit(10 + p38 * 3)
    end

    task.delay(1, function() -- line: 694
        -- upvalues: v53 (copy)
        v53:DoCleaning()
    end)
end

function self.regenProjectileOnhit(_, p40, p41) -- line: 698
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.HEALING_BACKPACK_USED, {
        rollOffMaxDistance = 100,
        position = p40
    })

    local v56 = Maid.new()
    local v57 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = Vector3.new(p41, p41, p41),
        Shape = Enum.PartType.Ball,
        Position = p40,
        Parent = Workspace
    })

    v56:GiveTask(v57)

    local v58 = ReplicatedStorage.Assets.Effects.CustomEffects:WaitForChild("Healing", 3)

    if v58 ~= nil then
        v58 = v58:Clone()
    end

    if v58 then
        CollectionService:AddTag(v58, "FirstPersonHidden")
        v58.EmissionDirection = Enum.NormalId.Top
        v58.Parent = v57
        v58:Emit(10 + p41 * 3)
    end

    task.delay(1, function() -- line: 730
        -- upvalues: v56 (copy)
        v56:DoCleaning()
    end)
end

function self.shieldProjectileOnhit(_, p43, p44) -- line: 734
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.STONE_SHIELD_REACTIVE, {
        rollOffMaxDistance = 100,
        position = p43
    })

    local v59 = Maid.new()
    local v60 = make("Part", {
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Size = Vector3.new(p44, p44, p44),
        Shape = Enum.PartType.Ball,
        Position = p43,
        Parent = Workspace
    })

    v59:GiveTask(v60)

    local v61 = ReplicatedStorage.Assets.Effects.CustomEffects:WaitForChild("Shield", 3)

    if v61 ~= nil then
        v61 = v61:Clone()
    end

    if v61 then
        v61.EmissionDirection = Enum.NormalId.Top
        CollectionService:AddTag(v61, "FirstPersonHidden")
        v61.Parent = v60
        v61:Emit(10 + p44 * 3)
    end

    task.delay(1, function() -- line: 766
        -- upvalues: v59 (copy)
        v59:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
