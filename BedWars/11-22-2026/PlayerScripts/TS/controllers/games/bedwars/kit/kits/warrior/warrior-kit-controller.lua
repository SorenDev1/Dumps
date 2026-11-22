-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnimationUtil, AudioManager = out.AudioCategory, out.AbilityState, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local WarriorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "warrior", "warrior-kit-util").WarriorUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local WarriorGritBar = RuntimeLib.import(script, script.Parent, "ui", "warrior-grit-bar").WarriorGritBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "WarriorKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.WARRIOR)
    p1.Name = "WarriorKitController"
    p1.bubbleEffectMaidMap = {}
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 57
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), CooldownId (copy), InventoryUtil (copy), getItemMeta (copy), GameSound (copy), WarriorGritBar (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.JUGGERNAUT_SPIN,
            AnimationType.JUGGERNAUT_SWING,
            AnimationType.JUGGERNAUT_LEAP_ATTACK
        },
        sounds = {
            GameSound.JUGGERNAUT_SPIN,
            GameSound.JUGGERNAUT_GROUND_SMASH,
            GameSound.JUGGERNAUT_LEAP,
            GameSound.STOMPER_HIT
        }
    })
    p4:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        WarriorGritBar = src.createElement(WarriorGritBar)
    })))
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.WARRIOR_STRIKE, AbilityMeta[AbilityId.WARRIOR_STRIKE].triggerConfig)
    p3.abilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.WARRIOR_STRIKE)

    local v3 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v3 ~= nil then
        v3 = v3.itemType
    end

    if not (not p3.abilityRef or v3 and getItemMeta(v3).sword) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.abilityRef, AbilityState.DISABLED)
    end

    ClientStore.changed:connect(function(p5, p6) -- line: 75
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), CooldownId (copy), getItemMeta (copy)
        local hand = p6.Inventory.observedInventory.inventory.hand

        if hand ~= nil then
            hand = hand.itemType
        end

        local hand2 = p5.Inventory.observedInventory.inventory.hand

        if hand2 ~= nil then
            hand2 = hand2.itemType
        end

        if hand == hand2 then
            return nil
        end

        local abilityRef = p3.abilityRef

        if abilityRef ~= nil then
            abilityRef = abilityRef.abilityState
        end

        if abilityRef == AbilityState.DISABLED then
            if hand2 and getItemMeta(hand2).sword then
                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.WARROIR_STRIKE) > 0 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.abilityRef, AbilityState.ON_COOLDOWN)
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.abilityRef, AbilityState.READY)
                end
            end
        elseif not (not p3.abilityRef or hand2 and getItemMeta(hand2).sword) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.abilityRef, AbilityState.DISABLED)
        end
    end)
end

function self.onKitLocalDeactivated(_) -- line: 108
end

function self.onKitReplicationActivated(p8, p9) -- line: 110
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    default.Client:Get("WarriorStrike"):Connect(function(p10) -- line: 111
        -- upvalues: p8 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local JUGGERNAUT_SPIN, JUGGERNAUT_SPIN_FP = AnimationType.JUGGERNAUT_SPIN, AnimationType.JUGGERNAUT_SPIN_FP
        local JUGGERNAUT_SPIN2 = GameSound.JUGGERNAUT_SPIN
        local Character = p10.user.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local strikeLevel = p10.strikeLevel

        if strikeLevel == 1 then
            JUGGERNAUT_SPIN = AnimationType.JUGGERNAUT_SWING
            JUGGERNAUT_SPIN_FP = AnimationType.NEW_SWORD_SWING_FP
            JUGGERNAUT_SPIN2 = GameSound.JUGGERNAUT_GROUND_SMASH
            p8:strikeEffect(p10.user)
        elseif strikeLevel == 2 then
            JUGGERNAUT_SPIN = AnimationType.JUGGERNAUT_LEAP_ATTACK
            JUGGERNAUT_SPIN2 = GameSound.JUGGERNAUT_LEAP
            JUGGERNAUT_SPIN_FP = AnimationType.JUGGERNAUT_LEAP_FP
            p8:fullGritStrikeEffect(p10.user)
        elseif strikeLevel == 3 then
            JUGGERNAUT_SPIN = AnimationType.JUGGERNAUT_LEAP_ATTACK
            JUGGERNAUT_SPIN_FP = AnimationType.JUGGERNAUT_LEAP_FP
            JUGGERNAUT_SPIN2 = GameSound.JUGGERNAUT_LEAP
            p8:fullGritStrikeEffect(p10.user)
        elseif strikeLevel == 0 then
            p8:spinEffect(p10.user)
        end

        AnimationUtil:playAnimation(p10.user, GameAnimationUtil:getAssetId(JUGGERNAUT_SPIN), {
            looped = false
        })

        if p10.user == Players.LocalPlayer then
            AnimationUtil:playAnimation(p10.user, GameAnimationUtil:getAssetId(JUGGERNAUT_SPIN), {
                looped = false
            })
            KnitClient.Controllers.ViewmodelController:playAnimation(JUGGERNAUT_SPIN_FP)
        end

        if Character then
            AudioManager:playAudio(JUGGERNAUT_SPIN2, {
                position = Character,
                category = AudioCategory.EFFECTS
            })

            if p10.strikeLevel > 1 then
                local delay = task.delay
                local Character2 = Character

                delay(0.7, function() -- line: 167
                    -- upvalues: Character2 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.STOMPER_HIT, {
                        position = Character2
                    })
                end)
            end
        end
    end)
    p9:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p11) -- line: 175
        -- upvalues: p8 (copy), StatusEffectType (copy)
        if p11.statusEffect == StatusEffectType.WARRIOR_FINAL_STAND then
            p8:createBubble(p11.entityInstance)
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p12) -- line: 180
        -- upvalues: p8 (copy), Players (copy), StatusEffectType (copy)
        if p12.statusEffect == StatusEffectType.WARRIOR_FINAL_STAND then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p12.entityInstance)

            if PlayerFromCharacter then
                local v4 = p8.bubbleEffectMaidMap[PlayerFromCharacter]

                if v4 ~= nil then
                    v4:DoCleaning()
                end

                p8.bubbleEffectMaidMap[PlayerFromCharacter] = nil
            end
        end
    end))
    default.Client:Get("WarriorRevive"):Connect(function(p13) -- line: 193
        -- upvalues: p8 (copy)
        p8:playReviveEffect(p13.player)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 197
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 199
end

function self.onAbilityUsed(_, _, _) -- line: 201
end

function self.spinEffect(_, p22) -- line: 203
    -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local v5 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.JuggernautSpin:Clone()

    clone.Parent = Workspace

    local Character = p22.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    v5:GiveTask(clone)
    v5:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 216
        -- upvalues: clone (copy), Character (ref)
        local CharacterPosition = Character.Position

        if CharacterPosition then
            clone.Position = CharacterPosition
        end
    end))
    task.delay(0.5, function() -- line: 222
        -- upvalues: v5 (copy)
        v5:DoCleaning()
    end)
end

function self.strikeEffect(p24, p25) -- line: 226
    -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local v6 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.JuggernautSpin:Clone()

    clone.Parent = Workspace

    local Character = p25.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    task.delay(0.3, function() -- line: 238
        -- upvalues: p24 (copy), p25 (copy)
        p24:playSlashEffect(p25)
    end)
    v6:GiveTask(clone)
    v6:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 242
        -- upvalues: clone (copy), Character (ref)
        local _CFrame = Character.CFrame

        if _CFrame then
            clone:PivotTo(_CFrame * CFrame.Angles(3.141592653589793, 0, 5.497787143782138))
        end
    end))
    task.delay(0.4, function() -- line: 250
        -- upvalues: v6 (copy)
        v6:DoCleaning()
    end)
end

function self.fullGritStrikeEffect(p27, p28) -- line: 254
    task.delay(0.25, function() -- line: 255
        -- upvalues: p27 (copy), p28 (copy)
        p27:playSlashEffect(p28)
    end)
    task.delay(0.7, function() -- line: 258
        -- upvalues: p27 (copy), p28 (copy)
        p27:playParticleEffect(p28)
    end)
end

function self.playSlashEffect(_, p30) -- line: 262
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local Character = p30.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.WarriorStrike:Clone()

    clone:PivotTo(Character)
    clone.Parent = Workspace
    clone:PivotTo(Character * CFrame.new(0, 0, -6))
    task.delay(0.15, function() -- line: 281
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playParticleEffect(p31, p32) -- line: 285
    -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p32.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local v7 = if Character == nil then Character else Character.Position

    if not (v7 and Character) then
        return nil
    end

    local v8 = Character.LookVector * 3
    local v9 = v7 + Vector3.new(0, -2, 0) + v8
    local clone = ReplicatedStorage.Assets.Effects.JuggernautStabGround:Clone()
    local clone2 = ReplicatedStorage.Assets.Effects.GroudCrack:Clone()

    clone.Position = v9
    clone.Parent = Workspace
    clone2.Position = v9
    clone2.Parent = Workspace

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    if Character2 and (Character2 - v9).Magnitude <= 20 then
        p31:shakeScreen(v9)
    end

    local Descendants = clone:GetDescendants()

    local function v10(p33) -- line: 330
        if p33:IsA("ParticleEmitter") then
            p33:Emit(30)
        end
    end

    for v11, v12 in Descendants do
        local _ = v11 - 1

        if v12:IsA("ParticleEmitter") then
            v12:Emit(30)
        end
    end

    task.delay(1, function() -- line: 338
        -- upvalues: clone (copy), clone2 (copy)
        clone:Destroy()
        clone2:Destroy()
    end)
end

function self.shakeScreen(_, p35) -- line: 343
    -- upvalues: KnitClient (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if not Character then
        return nil
    end

    KnitClient.Controllers.ScreenShakeController:shake(p35, Character.LookVector, {
        magnitude = 5,
        cycles = 5,
        duration = 0.4
    })
end

function self.createBubble(p36, p37) -- line: 358
    -- upvalues: AudioManager (copy), Maid (copy), make (copy), Players (copy), Workspace (copy), EntityUtil (copy), WarriorUtil (copy), GameSound (copy)
    local PrimaryPart, PrimaryPart2 = p37.PrimaryPart, p37.PrimaryPart

    if PrimaryPart2 ~= nil then
        PrimaryPart2 = PrimaryPart2.Position
    end

    local v13 = Maid.new()
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p37)
    local v14 = EntityUtil:getEntity(p37)

    if not (PrimaryPart2 and PrimaryPart and PlayerFromCharacter and v14) then
        return nil
    end

    p36.bubbleEffectMaidMap[PlayerFromCharacter] = v13

    local v15 = make("Part", {
        Name = "FinalStandBubble",
        Size = Vector3.new(5, 5, 5),
        Anchored = false,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        Transparency = 0,
        Massless = true,
        CFrame = PrimaryPart.CFrame,
        Material = Enum.Material.ForceField,
        Shape = Enum.PartType.Ball,
        Parent = Workspace,
        Color = Color3.fromRGB(255, 0, 0)
    })

    v15:SetAttribute("FirstPersonVisible", false)
    make("WeldConstraint", {
        Part1 = v15,
        Part0 = PrimaryPart,
        Parent = v15
    })
    v13:GiveTask(v15)
    v13:GiveTask((AudioManager:createAudioPlayer(GameSound.WARRIOR_FINAL_STAND_LOOP, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.5,
        play = true,
        looping = true,
        parent = v15
    })))
    PlayerFromCharacter:GetAttributeChangedSignal(WarriorUtil.GRIT_ATTRIBUTE):Connect(function() -- line: 403
        -- upvalues: PlayerFromCharacter (copy), v15 (copy), WarriorUtil (copy)
        v15.Transparency = 1 - PlayerFromCharacter:GetAttribute(WarriorUtil.GRIT_ATTRIBUTE) / 50
    end)
    PrimaryPart.Destroying:Connect(function() -- line: 406
        -- upvalues: v13 (copy)
        v13:DoCleaning()
    end)
end

function self.playReviveEffect(_, p39) -- line: 410
    -- upvalues: AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
    local Character = p39.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v16 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.WarriorEffect:Clone()

    v16:GiveTask(clone)
    clone.Parent = Workspace
    clone.Position = Character.Position
    AudioManager:playAudio(GameSound.WARRIOR_FINAL_STAND_KILL, {
        position = Character.Position
    })

    local Descendants = clone:GetDescendants()

    local function v17(p40) -- line: 428
        if p40:IsA("ParticleEmitter") then
            p40:Emit(30)
        end
    end

    for v18, v19 in Descendants do
        local _ = v18 - 1

        if v19:IsA("ParticleEmitter") then
            v19:Emit(30)
        end
    end

    v16:GiveTask(RunService.Heartbeat:Connect(function() -- line: 436
        -- upvalues: Character (ref), clone (copy)
        local CharacterPosition = Character.Position

        if CharacterPosition then
            clone.Position = CharacterPosition
        end
    end))
    task.delay(1, function() -- line: 442
        -- upvalues: v16 (copy)
        v16:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
