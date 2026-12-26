-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, TweenService = services.Lighting, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local UmbraBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "umbra-balance").UmbraBalance
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v1 = RuntimeLib.import(script, script.Parent, "umbra-peek-effects")
local playUmbraPeekScreenFrost, playUmbraPeekTargetParticles, preloadUmbraPeekEffect = v1.playUmbraPeekScreenFrost, v1.playUmbraPeekTargetParticles, v1.preloadUmbraPeekEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "HatterController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), make (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.HATTER)
    p1.Name = "HatterController"
    p1.speedMaid = Maid.new()
    p1.teleportMaid = Maid.new()
    p1.targetAlertMaid = Maid.new()
    p1.peekMaid = Maid.new()
    p1.peekEffectMaid = Maid.new()
    p1.teleportChannelMaid = {}
    p1.currentBorrowedHats = {}
    p1.hatterIsPeeking = false
    p1.hatterCanUseAbilities = true
    p1.initialCameraMinZoom = 0
    p1.initialCameraMaxZoom = 0
    p1.hatterToHatOrbMap = {}
    p1.camera = Workspace.CurrentCamera
    p1.peekingFilterTweenDuration = 0.4
    p1.defaultPeekEffect = {
        colorCorrection = {
            Brightness = 0.3,
            Contrast = 0.8,
            Saturation = -1,
            TintColor = Color3.fromRGB(80, 90, 87)
        },
        bloom = {
            Intensity = 0.8,
            Size = 31,
            Threshold = 0.95
        }
    }
    p1.defaultColorCorrectionTween = {
        Brightness = 0,
        Contrast = 0.05,
        Saturation = 0,
        TintColor = Color3.fromRGB(255, 255, 255)
    }
    p1.colorCorrectionEffect = make("ColorCorrectionEffect", p1.defaultColorCorrectionTween)
    p1.defaultBloomTween = {
        Intensity = 0,
        Size = 0,
        Threshold = 0
    }
    p1.bloomEffect = make("BloomEffect", p1.defaultBloomTween)
end

function self.onKitLocalActivated(p2, p3) -- line: 100
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), UmbraBalance (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), MatchState (copy), preloadUmbraPeekEffect (copy)
    p2:onKitEnabled()

    local v4 = p2:getUmbraSkin(Players.LocalPlayer)

    if if v4 == nil then v4 else v4.peekEffect then
        preloadUmbraPeekEffect(v4.peekEffect)
    end

    if if v4 == nil then v4 else v4.teleportEffect then
        KnitClient.Controllers.PreloadController:runPreload({
            instances = { v4.teleportEffect.burst }
        })
    end

    p3:GiveTask(ClientSyncEvents.LocalProjectileImpact:connect(function(p4) -- line: 120
        -- upvalues: Flamework (copy), Players (copy), UmbraBalance (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p4.projectile.Name ~= "teleport_hat" then
            return nil
        end

        if p4.hitEntity then
            local v5 = p4.hitEntity:getInstance()
            local UmbraNumHats = (Players:GetPlayerFromCharacter(v5) or v5):GetAttribute("UmbraNumHats")

            if UmbraNumHats == nil then
                UmbraNumHats = 0
            end

            if not (UmbraBalance.MAX_HATS_ON_TARGET <= UmbraNumHats) then
                return
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "Maximum Umbra Hats Reached"
            })

            local fireDelaySec = getItemMeta(ItemType.TELEPORT_HAT).projectileSource.fireDelaySec

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):removeCooldown(CooldownId.HAT_TOSS)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.HAT_TOSS, fireDelaySec * UmbraBalance.HIT_MAX_HAT_TARGET_CD_REDUCTION)
        end
    end))
    p3:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 142
        -- upvalues: p2 (copy), MatchState (copy)
        if p5.matchState == MatchState.POST then
            p2.peekEffectMaid:DoCleaning()
        end
    end))
end

function self.onKitLocalDeactivated(p6) -- line: 148
    p6.peekEffectMaid:DoCleaning()
end

function self.onKitReplicationActivated(p7, p8) -- line: 151
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    p8:GiveTask((KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 152
        -- upvalues: p7 (copy)
        p7:cleanTarget(p9.entityInstance)
    end)))
    p8:GiveTask(Players.PlayerRemoving:Connect(function(p10) -- line: 156
        -- upvalues: p7 (copy)
        if p10.Character then
            p7:cleanTarget(p10.Character)
        end
    end))
    default2.Client:OnEvent("HatterChannelTeleport", function(p11) -- line: 161
        -- upvalues: p7 (copy), Maid (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not p11.player.Character then
            return nil
        end

        local v6 = Maid.new()
        local v7 = GameAnimationUtil:playAnimation(p11.player, AnimationType.USE_CROSS, {
            looped = true
        })

        v6:GiveTask(function() -- line: 170
            -- upvalues: v7 (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)
        p7.teleportChannelMaid[p11.player.UserId] = v6
        task.delay(p11.endTime - Workspace:GetServerTimeNow(), function() -- line: 183
            -- upvalues: v7 (copy)
            if v7 ~= nil then
                v7:Stop()
            end

            if v7 ~= nil then
                v7:Destroy()
            end
        end)
    end):andThen(function(p12) -- line: 193
        -- upvalues: p8 (copy)
        p8:GiveTask(p12)
    end)
    default2.Client:OnEvent("HatterChannelCancel", function(p13) -- line: 196
        -- upvalues: p7 (copy), Players (copy)
        local v8 = p7.teleportChannelMaid[p13.player.UserId]

        if v8 ~= nil then
            v8:DoCleaning()
        end

        if p13.player == Players.LocalPlayer then
            p7.hatterCanUseAbilities = true
        end

        p7:handleTeleportAbilityUI(p7.hatterTarget ~= nil)
        p7:handlePeekAbilityUI(p7.hatterTarget ~= nil)
    end):andThen(function(p14) -- line: 208
        -- upvalues: p8 (copy)
        p8:GiveTask(p14)
    end)
    default2.Client:OnEvent("HatterUseTeleport", function(p15) -- line: 211
        -- upvalues: p7 (copy), RuntimeLib (copy), Players (copy), Workspace (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy)
        local v9 = EntityUtil:getEntity(p15.hatterPlayer)

        if not RuntimeLib.instanceof(v9, PlayerEntity) then
            return nil
        end

        local hatterPlayer = p15.hatterPlayer
        local v10 = p7.teleportChannelMaid[hatterPlayer.UserId]

        if v10 ~= nil then
            v10:DoCleaning()
        end

        local PrimaryPart = v9:getInstance().PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local v11 = p7:generateRandomizedPath(p15.hatterInitialPosition, p15.targetPosition, 4, 1.5, 6)
        local v12 = p15.arriveTime - Workspace:GetServerTimeNow()

        if hatterPlayer.UserId == Players.LocalPlayer.UserId then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })
        end

        p7:updateTargetHatOrb(hatterPlayer)
        p7:traverseTeleportPath(v11, hatterPlayer, PrimaryPart, v12, p15.target)
    end):andThen(function(p16) -- line: 241
        -- upvalues: p8 (copy)
        p8:GiveTask(p16)
    end)
    default2.Client:OnEvent("HatterTargetSelected", function(p17) -- line: 244
        -- upvalues: p7 (copy)
        p7:handleTargetSelected(p17.hatterPlayer, p17.target)
    end):andThen(function(p18) -- line: 246
        -- upvalues: p8 (copy)
        p8:GiveTask(p18)
    end)
    default2.Client:OnEvent("HatterProtectInvulnPlayer", function(p19) -- line: 249
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local PrimaryPart = p19.targetInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.HatterDudEffect:Clone()

        clone.CFrame = CFrame.new(PrimaryPart, PrimaryPart + PrimaryPart)
        clone.Parent = Workspace
        AudioManager:playAudio(GameSound.UMBRA_INVULNERABILITY_HIT, {
            volumeMultiplier = 1.5,
            position = PrimaryPart
        })
        EffectUtil:playEffects({
            clone
        }, p19.targetInstance, {
            destroyAfterSec = p19.duration
        })
    end):andThen(function(p20) -- line: 269
        -- upvalues: p8 (copy)
        p8:GiveTask(p20)
    end)
    default2.Client:OnEvent("HatterTargetArrival", function(p21) -- line: 273
        -- upvalues: p7 (copy), KnitClient (copy), Players (copy), ClientStore (copy)
        local speedMultiplier = p21.speedMultiplier

        p7.speedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = false,
            moveSpeedMultiplier = speedMultiplier
        }))

        if p21.hatterPlayer.UserId == Players.LocalPlayer.UserId then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = true
            })
        end

        if p7.currentBorrowedHats[p21.hatterPlayer.UserId] ~= nil then
            p7.currentBorrowedHats[p21.hatterPlayer.UserId] = nil
        end

        if next(p7.currentBorrowedHats) == nil then
            p7:handleTargetAlertAbilityUI(false)
        end

        task.delay(3, function() -- line: 296
            -- upvalues: p7 (copy)
            local speedMaid = p7.speedMaid

            if speedMaid ~= nil then
                speedMaid:DoCleaning()
            end
        end)

        if p7.hatterToHatOrbMap[p21.hatterPlayer] ~= nil then
            p7.hatterToHatOrbMap[p21.hatterPlayer] = nil
        end
    end):andThen(function(p22) -- line: 310
        -- upvalues: p8 (copy)
        p8:GiveTask(p22)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 314
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 316
end

function self.onAbilityUsed(p27, p28, p29) -- line: 318
    -- upvalues: RuntimeLib (copy), Players (copy), AbilityId (copy), PlayerEntity (copy), EntityUtil (copy)
    if p29:isCancelled() or p28 ~= Players.LocalPlayer.Character then
        return nil
    end

    local v13 = EntityUtil:getEntity(p28)

    if not RuntimeLib.instanceof(v13, PlayerEntity) then
        return nil
    end

    local ability = p29.ability

    if ability == AbilityId.HATTER_TELEPORT then
        p27.hatterCanUseAbilities = false
        p27:handleTeleportAbilityUI(false)
        p27:handlePeekAbilityUI(false)
        p27:cleanupHatterPeek()
    elseif ability == AbilityId.HATTER_PEEK then
        if p27.hatterCanUseAbilities then
            p27:handleHatterPeek(v13)
        end
    elseif ability == AbilityId.HATTER_TARGET_ALERT then
    end
end

function self.generateRandomizedPath(_, p31, p32, p33, p34, p35) -- line: 350
    local t4 = {
        p31
    }
    local v14 = 1 / p33
    local v15 = -math.abs(p35)
    local n1 = 1
    local v16 = false

    while true do
        if v16 then
            n1 += 1
        else
            v16 = true
        end

        if n1 < p33 then
            local v17 = n1 * v14

            table.insert(t4, (Vector3.new(p31.X + v17 * (p32.X - p31.X) + (math.random() * 2 - 1) * p34 * math.random() * (p35 - v15) + v15, p31.Y + v17 * (p32.Y - p31.Y) + math.random() * 2 * p34 * p35, p31.Z + v17 * (p32.Z - p31.Z) + (math.random() * 2 - 1) * p34 * math.random() * (p35 - v15) + v15)))
            continue
        end

        break
    end

    table.insert(t4, p32)

    return t4
end

function self.traverseTeleportPath(p36, p37, p38, p39, p40, p41) -- line: 380
    -- upvalues: AudioCategory (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v22 = Maid.new()
    local n2 = 0
    local n3 = 0
    local v23 = false

    while true do
        if v23 then
            n3 += 1
        else
            v23 = true
        end

        if n3 < #p37 - 1 then
            n2 += (p37[n3 + 1] - p37[n3 + 1 + 1]).Magnitude
            continue
        end

        break
    end

    local v24 = p36:getUmbraSkin(p38)
    local v25 = if v24 == nil then v24 else v24.teleportEffect
    local v26 = if v24 == nil then v24 else v24.teleportingHatter

    if v26 == nil then
        v26 = ReplicatedStorage.Assets.Misc.TeleportingHatter
    end

    local clone = v26:Clone()
    local Root = clone:FindFirstChild("Root")

    if Root ~= nil then
        local EntryEffects = Root:FindFirstChild("EntryEffects")

        if EntryEffects ~= nil then
            local Descendants = EntryEffects:GetDescendants()

            local function v27(p42) -- line: 421
                if p42:IsA("ParticleEmitter") then
                    p42.Enabled = true
                end

                if p42:IsA("Trail") then
                    p42.Enabled = true
                end
            end

            for v28, v29 in Descendants do
                local _ = v28 - 1

                if v29:IsA("ParticleEmitter") then
                    v29.Enabled = true
                end

                if v29:IsA("Trail") then
                    v29.Enabled = true
                end
            end
        end
    end

    clone.Parent = Workspace

    if v25 then
        p36:playTeleportBurst(v25.burst, p37[1], 1)
    end

    local elapsed = os.clock()
    local t5 = {
        GameSound.UMBRA_TELEPORT_BOUNCE_1,
        GameSound.UMBRA_TELEPORT_BOUNCE_2,
        GameSound.UMBRA_TELEPORT_BOUNCE_3,
        GameSound.UMBRA_TELEPORT_BOUNCE_4
    }
    local sounds

    if v24 ~= nil then
        sounds = v24.sounds

        if sounds ~= nil then
            sounds = sounds.teleportBounces
        end
    else
        sounds = v24
    end

    if v24 ~= nil then
        v24 = v24.sounds

        if v24 ~= nil then
            v24 = v24.teleportLoop
        end
    end

    if v24 == nil then
        v24 = GameSound.UMBRA_TELEPORT_LOOP
    end

    local v30 = AudioManager:playAudio(v24, {
        rollOffMaxDistance = 120,
        rollOffMinDistance = 50,
        looped = true,
        volumeMultiplier = 2,
        parent = clone.PrimaryPart
    })

    if p38 == Players.LocalPlayer then
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart then
            p36.camera.CameraSubject = PrimaryPart
            Players.LocalPlayer.CameraMinZoomDistance = p36.initialCameraMaxZoom
        end

        p39.Anchored = true
    end

    local n4 = 0
    local v31 = false

    while true do
        if v31 then
            n4 += 1
        else
            v31 = true
        end

        if not (n4 < #p37 - 1) then
            break
        end

        local v32 = p37[n4 + 1]
        local v33 = p37[n4 + 1 + 1]
        local v34 = (v32 - v33).Magnitude / n2 * p40
        local Unit = (v33 - v32).Unit
        local v35 = nil

        v35 = default(v34, Linear, function(p43) -- line: 495
            -- upvalues: clone (copy), elapsed (copy), v32 (copy), v33 (copy), Unit (copy), v35 (ref)
            local v36 = math.pow(p43, 0.6666666666666666)
            local PrimaryPart = clone.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Parent
            end

            if not PrimaryPart then
                v35:Cancel()

                return nil
            end

            local _ = os.clock() - elapsed
            local v44 = CFrame.new(Vector3.new(0, 0, 0), Unit) * Vector3.new(math.sin(v36 * 3.141592653589793 * 3 * 2) * 3, math.sin(v36 * 3.141592653589793 * 2 * 2) * 3, math.sin(v36 * 3.141592653589793 * 3 * 2) * 3)

            clone:PivotTo(CFrame.new(v32):Lerp(CFrame.new(v33) + v44, v36))
        end)
        v35:Wait()
        debug.profilebegin("hatter-bounce")

        local Root = clone:FindFirstChild("Root")

        if Root ~= nil then
            Root = Root:FindFirstChild("EntryEffects")

            if Root ~= nil then
                Root = Root:FindFirstChild("Blast")
            end
        end

        if Root then
            EffectUtil:playEffects({
                Root
            }, nil)
        end

        if v25 then
            local v45 = n4 == #p37 - 2
            local v46

            if v45 then
                local PrimaryPart

                if p41 ~= nil then
                    PrimaryPart = p41.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                else
                    PrimaryPart = p41
                end

                v46 = PrimaryPart
            else
                v46 = v33
            end

            if v46 then
                p36:playTeleportBurst(v25.burst, v46, if v45 then 1 else v25.bounceBurstScale)
            end
        end

        local v47 = #p37 - 2
        local v48 = t5[1]

        if v47 / 2 < n4 then
            v48 = t5[2]
        end

        if v47 / 3 < n4 then
            v48 = t5[3]
        end

        if n4 == #p37 - 1 then
            v48 = t5[4]
        end

        local v49

        if sounds then
            v48 = sounds[math.min(n4, #sounds - 1) + 1]
            v49 = 1
        else
            v49 = if v48 == t5[4] then 1 else n4 / (v47 - 1) * 0.2 + 0.9
        end

        AudioManager:playAudio(v48, {
            rollOffMaxDistance = 120,
            rollOffMinDistance = 50,
            position = clone:GetPrimaryPartCFrame().Position,
            playbackSpeedMultiplier = v49,
            category = AudioCategory.EFFECTS
        })
        debug.profileend()
    end

    v22:DoCleaning()
    debug.profilebegin("hatter-end")

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("Decal") then
            descendant.Transparency = 1
        end

        if descendant:IsA("BasePart") then
            descendant.Transparency = 1
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.Anchored = true
        end

        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false
        end

        if descendant:IsA("PointLight") then
            descendant.Enabled = false
        end

        if descendant:IsA("Trail") then
            descendant.Enabled = false
        end
    end

    if v30 then
        AudioManager:tweenAudioVolume(v30, 0, 1)
    end

    if p38 == Players.LocalPlayer then
        p36.hatterTarget = nil
        p36:resetPeekingEffects()
    end

    if v25 then
        task.delay(v25.trailLingerSec, function() -- line: 601
            -- upvalues: clone (copy)
            return clone:Destroy()
        end)
    else
        clone:Destroy()
    end

    debug.profileend()
end

function self.playTeleportBurst(_, p45, p46, p47) -- line: 609
    -- upvalues: Workspace (copy), EffectUtil (copy)
    local clone = p45:Clone()

    clone.CFrame = CFrame.new(p46)
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 3,
        sizeMultiplier = p47,
        particleMultiplier = p47
    })
end

function self.onKitEnabled(p48) -- line: 619
    -- upvalues: Lighting (copy), Players (copy)
    p48.initialCameraMinZoom = Players.LocalPlayer.CameraMinZoomDistance
    p48.initialCameraMaxZoom = Players.LocalPlayer.CameraMaxZoomDistance
    p48.hatterIsPeeking = false
    table.clear(p48.currentBorrowedHats)
    p48.bloomEffect.Enabled = false
    p48.bloomEffect.Parent = Lighting
    p48.colorCorrectionEffect.Enabled = false
    p48.colorCorrectionEffect.Parent = Lighting
end

function self.getUmbraSkin(_, p50) -- line: 629
    -- upvalues: KnitClient (copy)
    local v51 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p50)

    if v51 ~= nil then
        v51 = v51.umbra
    end

    return v51
end

function self.playPeekEffects(p51, p52) -- line: 636
    -- upvalues: AudioManager (copy), Players (copy), TweenService (copy), playUmbraPeekScreenFrost (copy), playUmbraPeekTargetParticles (copy)
    local v52 = p51:getUmbraSkin(Players.LocalPlayer)
    local v53 = if v52 == nil then v52 else v52.peekEffect

    if v53 == nil then
        v53 = p51.defaultPeekEffect
    end

    p51.peekEffectMaid:DoCleaning()
    p51.bloomEffect.Enabled = true
    p51.colorCorrectionEffect.Enabled = true

    local v54 = TweenInfo.new(p51.peekingFilterTweenDuration)

    for _, v55 in {
            TweenService:Create(p51.colorCorrectionEffect, v54, v53.colorCorrection),
            TweenService:Create(p51.bloomEffect, v54, v53.bloom)
        } do
        v55:Play()
        p51.peekEffectMaid:GiveTask(function() -- line: 654
            -- upvalues: v55 (copy)
            return v55:Cancel()
        end)
    end

    if v53.screenFrostColor then
        p51.peekEffectMaid:GiveTask(playUmbraPeekScreenFrost(v53.screenFrostColor))
    end

    if v53.targetParticles then
        p51.peekEffectMaid:GiveTask(playUmbraPeekTargetParticles(p52, v53.targetParticles))
    end

    if v52 ~= nil then
        v52 = v52.sounds

        if v52 ~= nil then
            v52 = v52.peekLoop
        end
    end

    if v52 ~= "" and v52 then
        local v56 = AudioManager:playAudio(v52, {
            looped = true
        })

        p51.peekEffectMaid:GiveTask(function() -- line: 676
            -- upvalues: v56 (copy)
            local v57 = v56

            if v56 ~= nil then
                v57 = v56:Stop()
            end

            return v57
        end)
    end
end

function self.resetPeekingEffects(p53) -- line: 685
    -- upvalues: Players (copy)
    p53.peekEffectMaid:DoCleaning()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildWhichIsA("Humanoid")
    end

    p53.camera.CameraSubject = Character
    Players.LocalPlayer.CameraMinZoomDistance = p53.initialCameraMinZoom
    p53.colorCorrectionEffect.Brightness = p53.defaultColorCorrectionTween.Brightness
    p53.colorCorrectionEffect.Contrast = p53.defaultColorCorrectionTween.Contrast
    p53.colorCorrectionEffect.Saturation = p53.defaultColorCorrectionTween.Saturation
    p53.colorCorrectionEffect.TintColor = p53.defaultColorCorrectionTween.TintColor
    p53.bloomEffect.Intensity = p53.defaultBloomTween.Intensity
    p53.bloomEffect.Size = p53.defaultBloomTween.Size
    p53.bloomEffect.Threshold = p53.defaultBloomTween.Threshold
end

function self.handleTargetSelected(p54, p55, p56) -- line: 701
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p56)

    if Players.LocalPlayer == p55 then
        p54.peekEffectMaid:DoCleaning()
        p54.hatterIsPeeking = false
        p54.hatterCanUseAbilities = true
        p54.hatterTarget = p56
        p54:handleTeleportAbilityUI(true)
        p54:handlePeekAbilityUI(true)
    end

    if Players.LocalPlayer == PlayerFromCharacter then
        p54.currentBorrowedHats[p55.UserId] = true
        p54:handleTargetAlertAbilityUI(true)
    end

    p54:refreshBorrowedHats(p55, p56)
end

function self.refreshBorrowedHats(p57, p58, p59) -- line: 721
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), WeldUtil (copy)
    if not p59.Parent then
        return nil
    end

    local v58 = Maid.new()
    local v59 = Players:GetPlayerFromCharacter(p59) or p59
    local UmbraNumHats = v59:GetAttribute("UmbraNumHats")

    if UmbraNumHats == nil then
        UmbraNumHats = 0
    end

    local v60 = p57:getUmbraSkin(p58)

    if v60 ~= nil then
        v60 = v60.borrowedHat
    end

    local Children = p59:GetChildren()

    local function v61(p60) -- line: 739
        return p60:HasTag("UmbraBorrowedHat")
    end

    local t6 = {}
    local n5 = 0

    for v62, v63 in Children do
        local _ = v62 - 1

        if v63:HasTag("UmbraBorrowedHat") == true then
            n5 += 1
            t6[n5] = v63
        end
    end

    local v67 = false
    local v68 = math.max(math.min(#t6, UmbraNumHats - 1), 0)

    while true do
        if v67 then
            v68 += 1
        else
            v67 = true
        end

        if not (v68 < UmbraNumHats) then
            break
        end

        local clone = (if v68 ~= UmbraNumHats - 1 or not v60 then ReplicatedStorage.Assets.Effects.TeleportHat else v60):Clone()
        local descendant = nil

        for v69, descendant2 in (clone:GetDescendants()) do
            local _ = v69 - 1

            if descendant2:IsA("BasePart") then
                descendant2:SetAttribute("NoArmorHide", true)
            end

            if descendant2.Name == "Neon2" and descendant2:IsA("MeshPart") then
                descendant = descendant2
            end
        end

        local HatAttachment = clone.Handle.HatAttachment

        if descendant ~= nil then
            p57.hatterToHatOrbMap[p58] = descendant
        end

        clone.Handle.HatAttachment.CFrame = CFrame.new(HatAttachment.CFrame.X, HatAttachment.CFrame.Y - v68, HatAttachment.CFrame.Z)
        clone:AddTag("UmbraBorrowedHat")
        clone.Parent = p59
        WeldUtil:weldAccessory(p59, clone)
        v58:GiveTask(clone)
    end

    v58:GiveTask(v59:GetAttributeChangedSignal("UmbraHatStatus"):Connect(function() -- line: 795
        -- upvalues: v58 (copy), v59 (copy)
        local UmbraHatStatus = v59:GetAttribute("UmbraHatStatus")

        if UmbraHatStatus == 0 or UmbraHatStatus ~= UmbraHatStatus or UmbraHatStatus == "" or not UmbraHatStatus then
            v58:DoCleaning()
        end
    end))
end

function self.cleanTarget(p61, p62) -- line: 802
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p62)

    if PlayerFromCharacter then
        local currentBorrowedHats = p61.currentBorrowedHats
        local UserId = PlayerFromCharacter.UserId
        local v70 = currentBorrowedHats[UserId] ~= nil

        currentBorrowedHats[UserId] = nil

        if v70 and next(p61.currentBorrowedHats) == nil then
            p61:handleTargetAlertAbilityUI(false)
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            p61.hatterTarget = nil
            table.clear(p61.currentBorrowedHats)
            p61:handleTeleportAbilityUI(false)
            p61:handlePeekAbilityUI(false)
            p61:handleTargetAlertAbilityUI(false)
            p61:resetPeekingEffects()

            return nil
        end
    end

    if p62 ~= p61.hatterTarget then
        return
    end

    p61.hatterTarget = nil
    p61:handleTeleportAbilityUI(false)
    p61:handlePeekAbilityUI(false)
    p61:handleTargetAlertAbilityUI(false)
    p61:resetPeekingEffects()
end

function self.handleHatterPeek(p63, _) -- line: 835
    if p63.hatterTarget then
        if p63.hatterIsPeeking then
            p63:cleanupHatterPeek()

            return
        end

        p63.camera.CameraSubject = p63.hatterTarget:FindFirstChildWhichIsA("Humanoid")
        p63:playPeekEffects(p63.hatterTarget)
        p63.hatterIsPeeking = true
    end
end

function self.cleanupHatterPeek(p65) -- line: 846
    p65:resetPeekingEffects()
    p65.bloomEffect.Enabled = false
    p65.colorCorrectionEffect.Enabled = false
    p65.hatterIsPeeking = false
end

function self.handleTargetAlertAbilityUI(p66, p67) -- line: 852
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local targetAlertMaid, v71

    if p67 then
        local targetAlertMaid = p66.targetAlertMaid
        local v72 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_TARGET_ALERT = AbilityId.HATTER_TARGET_ALERT
        local t7 = {}

        for v73, v74 in AbilityMeta[AbilityId.HATTER_TARGET_ALERT].triggerConfig do
            t7[v73] = v74
        end

        targetAlertMaid:GiveTask(v72:enableAbility(HATTER_TARGET_ALERT, t7):expect())
    else
        targetAlertMaid = p66.targetAlertMaid
        v71 = targetAlertMaid == nil
    end

    if not (not p67 and v71 or p67) then
        targetAlertMaid:DoCleaning()
    end
end

function self.handleTeleportAbilityUI(p68, p69) -- line: 869
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local teleportMaid, v75

    if p69 then
        local teleportMaid = p68.teleportMaid
        local v76 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_TELEPORT = AbilityId.HATTER_TELEPORT
        local t8 = {}

        for v77, v78 in AbilityMeta[AbilityId.HATTER_TELEPORT].triggerConfig do
            t8[v77] = v78
        end

        teleportMaid:GiveTask(v76:enableAbility(HATTER_TELEPORT, t8):expect())
    else
        teleportMaid = p68.teleportMaid
        v75 = teleportMaid == nil
    end

    if not (not p69 and v75 or p69) then
        teleportMaid:DoCleaning()
    end
end

function self.handlePeekAbilityUI(p70, p71) -- line: 886
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local peekMaid, v79

    if p71 then
        local peekMaid = p70.peekMaid
        local v80 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_PEEK = AbilityId.HATTER_PEEK
        local t9 = {}

        for v81, v82 in AbilityMeta[AbilityId.HATTER_PEEK].triggerConfig do
            t9[v81] = v82
        end

        peekMaid:GiveTask(v80:enableAbility(HATTER_PEEK, t9):expect())
    else
        peekMaid = p70.peekMaid
        v79 = peekMaid == nil
    end

    if not (not p71 and v79 or p71) then
        peekMaid:DoCleaning()
    end
end

function self.updateTargetHatOrb(p72, p73) -- line: 903
    local v83 = p72.hatterToHatOrbMap[p73]

    if v83 == nil then
        return nil
    end

    v83.Color = Color3.new(0.8902, 0.7294, 0.0353)
end

KnitClient.CreateController(self.new())

return nil
