-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, ExpireList, AudioManager, WatchCharacterAnimation = out.AbilityState, out.ExpireList, out.AudioManager, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CombatConstant = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "combat-constant").CombatConstant
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local DragonSlayerConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "dragon-slayer", "dragon-slayer-constants").DragonSlayerConstants
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "DragonSlayerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.DRAGON_SLAYER, {
        animations = {
            AnimationType.DRAGON_SLAYER_PUNCH,
            AnimationType.DRAGON_SLAYER_LAUNCH_LOOP,
            AnimationType.DRAGON_SLAYER_LAUNCH_IMPACT
        },
        sounds = {
            GameSound.KALIYAH_EXPLOSION,
            GameSound.KALIYAH_PUNCH,
            GameSound.KALIYAH_WALL_HIT
        }
    })
    p1.Name = "DragonSlayerController"
    p1.dragonEmblems = {}
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 59
    -- upvalues: ClientSyncEvents (copy)
    p4:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 60
        -- upvalues: p3 (copy)
        p3:handleDragonPunchAbilityUsed(p5.userCharacter, p5)
    end))
    p4:GiveTask(function() -- line: 63
        -- upvalues: p3 (copy)
        p3.dragonPunchAbility = nil
        p3:clearDragonEmblems()
    end)
end

function self.onKitLocalDeactivated(_) -- line: 68
end

function self.onKitReplicationActivated(p7, p8) -- line: 70
    -- upvalues: MapUtil (copy), ExpireList (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKit (copy), DragonSlayerConstants (copy), default2 (copy), GameSound (copy), EffectUtil (copy), isUsingKit (copy)
    p8:GiveTask((default2.Client:Get("UpdateDragonSlayerStacks"):Connect(function(p9) -- line: 71
        -- upvalues: p7 (copy), MapUtil (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if p9.kitUser ~= Players.LocalPlayer.UserId or not isUsingKit(Players.LocalPlayer, BedwarsKit.DRAGON_SLAYER) then
            return nil
        end

        if p9.stacks == 0 then
            p7:deleteEmblem(p9.target)
            p7:updateDragonPunchAbilityState()

            return nil
        end

        local v3 = MapUtil.getOrCreate(p7.dragonEmblems, p9.target, {
            stackCount = 0
        })

        if not v3.ancestryConnection then
            v3.ancestryConnection = p9.target.AncestryChanged:Connect(function() -- line: 84
                -- upvalues: p9 (copy), p7 (copy)
                if p9.target.Parent then
                    return nil
                end

                p7:deleteEmblem(p9.target)
            end)
        end

        v3.stackCount = p9.stacks
        p7:updateDragonPunchAbilityState()
    end)))
    p8:GiveTask((RunService.Heartbeat:Connect(function() -- line: 95
        -- upvalues: p7 (copy), ReplicatedStorage (copy), Workspace (copy), DragonSlayerConstants (copy)
        p7:updateDragonPunchAbilityState()

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            return nil
        end

        for v4, v5 in p7.dragonEmblems do
            if v4.PrimaryPart then
                local Position = (v4:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)).Position
                local v6 = CFrame.new(Position, (Vector3.new(CurrentCamera.X, Position.Y, CurrentCamera.Z))) * CFrame.Angles(0, 1.5707963267948966, 0)

                if not v5.model then
                    v5.model = ReplicatedStorage.Assets.Misc.DragonEmblem:Clone()
                    v5.model.Parent = p7:getDragonEmblemFolder()
                end

                v5.model:PivotTo(v6)

                local v7 = false
                local n1 = 1

                while true do
                    if v7 then
                        n1 += 1
                    else
                        v7 = true
                    end

                    if not (n1 <= DragonSlayerConstants.MAX_STACKS) then
                        break
                    end

                    local v8 = v5.model:FindFirstChild(n1)

                    if v8 then
                        if n1 <= v5.stackCount then
                            v8.Color = Color3.fromRGB(255, 67, 45)
                            v8.Material = Enum.Material.Neon
                        else
                            v8.Color = Color3.fromRGB(185, 148, 153)
                            v8.Material = Enum.Material.Glass
                        end

                        v8.Transparency = 0.1
                    end
                end
            end
        end
    end)))
    p8:GiveTask((default2.Client:Get("PlayerDragonPunched"):Connect(function(p10) -- line: 146
        -- upvalues: p7 (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy)
        if not p10.target.PrimaryPart then
            return nil
        end

        local v9 = Maid.new()
        local Position = p10.target:GetPrimaryPartCFrame().Position
        local v10 = p10.destination - p10.destination.Position
        local Position2 = (p10.target:GetPrimaryPartCFrame() + Vector3.new(0, 5, 0)).Position
        local v11 = CFrame.new(Position2) * v10 * CFrame.Angles(0, 1.5707963267948966, 0)
        local clone = ReplicatedStorage.Assets.Misc.DragonEmblem:Clone()

        v9:GiveTask(clone)
        clone.Parent = p7:getDragonEmblemFolder()
        clone:PivotTo(v11)

        local v12 = CFrame.new(Position) * v10
        local v13 = CFrame.new(p10.destination.Position) * v10
        local Humanoid = p10.target:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChild("Animator")
        end

        if Humanoid then
            local v14 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.DRAGON_SLAYER_LAUNCH_LOOP)

            v9:GiveTask(function() -- line: 174
                -- upvalues: v14 (copy)
                if v14 ~= nil then
                    v14:Stop()
                end
            end)
        end

        default(p10.knockbackDuration, Linear, function(p11) -- line: 181
            -- upvalues: p10 (copy), v12 (copy), v13 (copy)
            if not p10.target.PrimaryPart then
                return nil
            end

            p10.target:PivotTo(v12:Lerp(v13, p11))
        end)

        local v15 = p10.target == Players.LocalPlayer.Character

        task.delay(math.max(0, p10.knockbackDuration - 0.1), function() -- line: 188
            -- upvalues: p10 (copy), v15 (copy), AudioManager (copy), GameSound (copy)
            if not (v15 or p10.target.PrimaryPart) then
                return
            end

            local t4 = {
                position = if v15 then nil else p10.target:GetPrimaryPartCFrame().Position
            }
            local KALIYAH_WALL_HIT = GameSound.KALIYAH_WALL_HIT
            local t5 = {}

            for v17, v18 in t4 or {} do
                t5[v17] = v18
            end

            AudioManager:playAudio(KALIYAH_WALL_HIT, t5)

            local KALIYAH_EXPLOSION = GameSound.KALIYAH_EXPLOSION
            local t6 = {
                rollOffMaxDistance = 80,
                rollOffMinDistance = 30
            }

            for v19, v20 in t4 do
                t6[v19] = v20
            end

            AudioManager:playAudio(KALIYAH_EXPLOSION, t6)
        end)
        task.delay(p10.knockbackDuration, function() -- line: 212
            -- upvalues: p10 (copy), v9 (copy), Humanoid (ref), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EffectUtil (copy)
            v9:DoCleaning()

            if p10.target.PrimaryPart then
                local v21 = p10.target:GetPrimaryPartCFrame().Position + Vector3.new(0, 5, 0)
                local clone = ReplicatedStorage.Assets.Effects.DragonEmblemExplode:Clone()

                clone.Position = v21
                clone.Parent = Workspace
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    destroyAfterSec = 3
                })
            end

            if Humanoid then
                GameAnimationUtil:playAnimation(Humanoid, AnimationType.DRAGON_SLAYER_LAUNCH_IMPACT)
            end
        end)
    end)))

    local v22 = ExpireList.new(2)

    p8:GiveTask((WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.DRAGON_SLAYER_PUNCH) }, function(p12, p13) -- line: 233
        -- upvalues: v22 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), BedwarsKit (copy), GameSound (copy), isUsingKit (copy)
        local Character = p12.Character

        if not Character then
            return nil
        end

        local v23 = p12 == Players.LocalPlayer

        if not isUsingKit(p12, BedwarsKit.DRAGON_SLAYER) or not v23 and v22:has(p12) then
            return nil
        end

        v22:add(p12)

        local AudioManager2, KALIYAH_PUNCH, t8, Position, v24

        if Character.PrimaryPart then
            AudioManager2 = AudioManager
            KALIYAH_PUNCH = GameSound.KALIYAH_PUNCH
            t8 = {}

            if not v23 then
                Position = Character:GetPrimaryPartCFrame().Position
            end

            v24 = false
        elseif v23 then
            AudioManager2 = AudioManager
            KALIYAH_PUNCH = GameSound.KALIYAH_PUNCH
            t8 = {}
            v24 = false
        else
            v24 = true
        end

        if not v24 then
            t8.position = Position
            AudioManager2:playAudio(KALIYAH_PUNCH, t8)
        end

        p13:GetMarkerReachedSignal("impact"):Connect(function() -- line: 251
            -- upvalues: Character (copy), v23 (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
            if v23 then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.CFrame
                    end
                end

                if Character == nil then
                    Character = CFrame.new()
                end

                KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Character.LookVector, {
                    cycles = 3
                })
            end

            task.delay(0.03, function() -- line: 275
                -- upvalues: Character (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
                local RightHand = Character:FindFirstChild("RightHand")

                if not RightHand then
                    return
                end

                local clone = ReplicatedStorage.Assets.Misc.DragonPunchRune:Clone()
                local v25 = RightHand.CFrame * CFrame.Angles(1.5707963267948966, 0, 0)

                clone.CFrame = CFrame.new(v25 * Vector3.new(0, 0, 1.5)) * (v25 - RightHand.Position)
                clone.Parent = Workspace
                task.delay(0.04, function() -- line: 288
                    -- upvalues: clone (copy), Linear (copy), default (copy)
                    local Brightness = clone.SurfaceGui.Brightness

                    default(0.4, Linear, function(p14) -- line: 290
                        -- upvalues: Brightness (copy), clone (copy)
                        for _, child in clone:GetChildren() do
                            if child:IsA("SurfaceGui") then
                                child.Brightness = (1 - p14 / 2) * Brightness

                                for _, child in child:GetChildren() do
                                    if child:IsA("ImageLabel") then
                                        child.ImageTransparency = p14
                                    end
                                end
                            end
                        end
                    end):Wait()
                    clone:Destroy()
                end)
            end)
        end)
    end)))
end

function self.onKitReplicationDeactivated(p15) -- line: 313
    p15:clearDragonEmblems()

    local dragonEmblemFolder = p15.dragonEmblemFolder

    if dragonEmblemFolder ~= nil then
        dragonEmblemFolder:Destroy()
    end

    p15.dragonEmblemFolder = nil
end

function self.onInnateAbilityEnabled(p16, p17, _) -- line: 321
    -- upvalues: Flamework (copy), AbilityId (copy)
    if p17.abilityId ~= AbilityId.DRAGON_SLAYER_PUNCH then
        return nil
    end

    p16.dragonPunchAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.DRAGON_SLAYER_PUNCH)
    p16:updateDragonPunchAbilityState()
end

function self.onAbilityUsed(_, _, _) -- line: 328
end

function self.handleDragonPunchAbilityUsed(p22, p23, p24) -- line: 330
    -- upvalues: Players (copy), AbilityId (copy)
    local extra, v26, v27

    if p24.ability ~= AbilityId.DRAGON_SLAYER_PUNCH or p24:isCancelled() then
        v27 = true
    elseif p23 == Players.LocalPlayer.Character then
        extra = p24.extra
        v26 = if extra ~= nil then extra.target.PrimaryPart else extra
        v27 = false
    else
        v27 = true
    end

    if v27 then
        return nil
    end

    local PrimaryPart = p23.PrimaryPart
    local v28, v29

    if not extra or extra.stacksConsumed < 1 then
        v29 = true
    elseif v26 and PrimaryPart then
        p22:deleteEmblem(extra.target)

        local PrimaryPartPosition = PrimaryPart.Position
        local Position = v26.Position
        local v32 = Vector3.new(Position.X - PrimaryPartPosition.X, 0, Position.Z - PrimaryPartPosition.Z)

        v28 = PrimaryPart.CFrame - PrimaryPartPosition

        if v32.Magnitude > 0.001 then
            local v33 = CFrame.lookAt(PrimaryPartPosition, PrimaryPartPosition + v32)

            p23:PivotTo(v33)
            v28 = v33 - PrimaryPartPosition
        end

        v29 = false
    else
        v29 = true
    end

    if v29 then
        return nil
    end

    p22:playPunchAnimation(v28)
end

function self.updateDragonPunchAbilityState(p25) -- line: 356
    -- upvalues: Flamework (copy), AbilityState (copy), CooldownId (copy)
    local dragonPunchAbility = p25.dragonPunchAbility

    if not dragonPunchAbility or dragonPunchAbility.abilityState ~= AbilityState.READY and dragonPunchAbility.abilityState ~= AbilityState.DISABLED and dragonPunchAbility.abilityState ~= AbilityState.ON_COOLDOWN then
        return nil
    end

    local DISABLED = AbilityState.DISABLED

    if p25:hasEligiblePunchTarget() then
        DISABLED = if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.DRAGON_SLAYER_PUNCH) > 0 then AbilityState.ON_COOLDOWN else AbilityState.READY
    end

    if dragonPunchAbility.abilityState ~= DISABLED then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(dragonPunchAbility, DISABLED)
    end
end

function self.hasEligiblePunchTarget(p26) -- line: 372
    -- upvalues: CombatConstant (copy), EntityUtil (copy)
    local v34 = EntityUtil:getLocalPlayerEntity()
    local v35 = if v34 == nil then v34 else v34:getInstance().PrimaryPart

    if not v34 or not v35 or v34:isDead() then
        return false
    end

    for v36, v37 in p26.dragonEmblems do
        if not (v37.stackCount < 1) and v36.PrimaryPart then
            local v38 = EntityUtil:getEntity(v36)

            if v38 and v38:isAlive() and v34:canAttack(v38) and EntityUtil:entityReceivesDamageAsPlayer(v38) and (v35.Position - v36.PrimaryPart.Position).Magnitude <= CombatConstant.RAYCAST_SWORD_CHARACTER_DISTANCE then
                return true
            end
        end
    end

    return false
end

function self.playPunchAnimation(_, p28) -- line: 398
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), DragonSlayerConstants (copy)
    local v39 = Maid.new()
    local v40 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.DRAGON_SLAYER_PUNCH)

    if v40 ~= nil then
        v40:AdjustSpeed(DragonSlayerConstants.PUNCH_ANIMATION_SPEED)
    end

    v39:GiveTask(function() -- line: 405
        -- upvalues: v40 (copy)
        if v40 ~= nil then
            v40:Stop()
        end
    end)
    v39:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0
    }))
    v39:GiveTask(RunService.Heartbeat:Connect(function() -- line: 414
        -- upvalues: p28 (copy), v39 (copy), Players (copy)
        local Character = Players.LocalPlayer.Character

        if not (if Character == nil then Character else Character.PrimaryPart) then
            v39:DoCleaning()

            return nil
        end

        Character:PivotTo(CFrame.new(Character:GetPrimaryPartCFrame().Position) * p28)
    end))
    task.delay(DragonSlayerConstants.PUNCH_MOVEMENT_LOCK_SEC, function() -- line: 429
        -- upvalues: v39 (copy)
        v39:DoCleaning()
    end)

    return v39
end

function self.deleteEmblem(p29, p30) -- line: 434
    local v41 = p29.dragonEmblems[p30]

    if v41 ~= nil then
        local ancestryConnection = v41.ancestryConnection

        if ancestryConnection ~= nil then
            ancestryConnection:Disconnect()
        end
    end

    if v41 ~= nil then
        local model = v41.model

        if model ~= nil then
            model:Destroy()
        end
    end

    p29.dragonEmblems[p30] = nil
end

function self.clearDragonEmblems(p31) -- line: 456
    for v42 in p31.dragonEmblems do
        p31:deleteEmblem(v42)
    end
end

function self.getDragonEmblemFolder(p32) -- line: 461
    -- upvalues: make (copy), Workspace (copy)
    if not p32.dragonEmblemFolder then
        p32.dragonEmblemFolder = make("Folder", {
            Name = "DragonEmblems",
            Parent = Workspace
        })
    end

    return p32.dragonEmblemFolder
end

KnitClient.CreateController(self.new())

return nil
