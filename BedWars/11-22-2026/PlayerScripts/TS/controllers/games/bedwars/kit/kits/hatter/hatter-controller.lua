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
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "HatterController"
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
    -- upvalues: Maid (copy), make (copy), TweenService (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.HATTER)
    p1.Name = "HatterController"
    p1.speedMaid = Maid.new()
    p1.teleportMaid = Maid.new()
    p1.targetAlertMaid = Maid.new()
    p1.peekMaid = Maid.new()
    p1.teleportChannelMaid = {}
    p1.currentBorrowedHats = {}
    p1.hatterIsPeeking = false
    p1.hatterCanUseAbilities = true
    p1.initialCameraMinZoom = 0
    p1.initialCameraMaxZoom = 0
    p1.hatterToHatOrbMap = {}
    p1.camera = Workspace.CurrentCamera
    p1.peekingFilterTweenDuration = 0.4
    p1.colorCorrectionEffect = make("ColorCorrectionEffect", {
        Brightness = 0.3,
        Contrast = 0.8,
        Saturation = -1,
        TintColor = Color3.fromRGB(80, 90, 87)
    })
    p1.tweenColorCorrectionUp = TweenService:Create(p1.colorCorrectionEffect, TweenInfo.new(p1.peekingFilterTweenDuration), {
        Brightness = 0.3,
        Contrast = 0.8,
        Saturation = -1,
        TintColor = Color3.fromRGB(80, 90, 87)
    })
    p1.defaultColorCorrectionTween = {
        Brightness = 0,
        Contrast = 0.05,
        Saturation = 0,
        TintColor = Color3.fromRGB(255, 255, 255)
    }
    p1.bloomEffect = make("BloomEffect", {
        Intensity = 0.8,
        Size = 31,
        Threshold = 0.95
    })
    p1.tweenBloomUp = TweenService:Create(p1.bloomEffect, TweenInfo.new(p1.peekingFilterTweenDuration), {
        Intensity = 0.8,
        Size = 31,
        Threshold = 0.95
    })
    p1.defaultBloomTween = {
        Intensity = 0,
        Size = 0,
        Threshold = 0
    }
end

function self.onKitLocalActivated(p2, p3) -- line: 100
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), UmbraBalance (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
    p2:onKitEnabled()
    p3:GiveTask(ClientSyncEvents.LocalProjectileImpact:connect(function(p4) -- line: 103
        -- upvalues: Flamework (copy), Players (copy), UmbraBalance (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p4.projectile.Name ~= "teleport_hat" then
            return nil
        end

        if p4.hitEntity then
            local v3 = p4.hitEntity:getInstance()
            local UmbraNumHats = (Players:GetPlayerFromCharacter(v3) or v3):GetAttribute("UmbraNumHats")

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
end

function self.onKitLocalDeactivated(_) -- line: 126
end

function self.onKitReplicationActivated(p6, p7) -- line: 128
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    p7:GiveTask((KnitClient.Controllers.CombatController:onEntityDeath(function(p8) -- line: 129
        -- upvalues: p6 (copy)
        p6:cleanTarget(p8.entityInstance)
    end)))
    p7:GiveTask(Players.PlayerRemoving:Connect(function(p9) -- line: 133
        -- upvalues: p6 (copy)
        if p9.Character then
            p6:cleanTarget(p9.Character)
        end
    end))
    default2.Client:OnEvent("HatterChannelTeleport", function(p10) -- line: 138
        -- upvalues: p6 (copy), Maid (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not p10.player.Character then
            return nil
        end

        local v4 = Maid.new()
        local v5 = GameAnimationUtil:playAnimation(p10.player, AnimationType.USE_CROSS, {
            looped = true
        })

        v4:GiveTask(function() -- line: 147
            -- upvalues: v5 (copy)
            if v5 ~= nil then
                v5:Stop()
            end

            if v5 ~= nil then
                v5:Destroy()
            end
        end)
        p6.teleportChannelMaid[p10.player.UserId] = v4
        task.delay(p10.endTime - Workspace:GetServerTimeNow(), function() -- line: 160
            -- upvalues: v5 (copy)
            if v5 ~= nil then
                v5:Stop()
            end

            if v5 ~= nil then
                v5:Destroy()
            end
        end)
    end):andThen(function(p11) -- line: 170
        -- upvalues: p7 (copy)
        p7:GiveTask(p11)
    end)
    default2.Client:OnEvent("HatterChannelCancel", function(p12) -- line: 173
        -- upvalues: p6 (copy), Players (copy)
        local v6 = p6.teleportChannelMaid[p12.player.UserId]

        if v6 ~= nil then
            v6:DoCleaning()
        end

        if p12.player == Players.LocalPlayer then
            p6.hatterCanUseAbilities = true
        end

        p6:handleTeleportAbilityUI(p6.hatterTarget ~= nil)
        p6:handlePeekAbilityUI(p6.hatterTarget ~= nil)
    end):andThen(function(p13) -- line: 185
        -- upvalues: p7 (copy)
        p7:GiveTask(p13)
    end)
    default2.Client:OnEvent("HatterUseTeleport", function(p14) -- line: 188
        -- upvalues: p6 (copy), RuntimeLib (copy), Players (copy), Workspace (copy), ClientStore (copy), PlayerEntity (copy), EntityUtil (copy)
        local v7 = EntityUtil:getEntity(p14.hatterPlayer)

        if not RuntimeLib.instanceof(v7, PlayerEntity) then
            return nil
        end

        local hatterPlayer = p14.hatterPlayer
        local v8 = p6.teleportChannelMaid[hatterPlayer.UserId]

        if v8 ~= nil then
            v8:DoCleaning()
        end

        local PrimaryPart = v7:getInstance().PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local v9 = p6:generateRandomizedPath(p14.hatterInitialPosition, p14.targetPosition, 4, 1.5, 6)
        local v10 = p14.arriveTime - Workspace:GetServerTimeNow()

        if hatterPlayer.UserId == Players.LocalPlayer.UserId then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })
        end

        p6:updateTargetHatOrb(hatterPlayer)
        p6:traverseTeleportPath(v9, hatterPlayer, PrimaryPart, v10)
    end):andThen(function(p15) -- line: 218
        -- upvalues: p7 (copy)
        p7:GiveTask(p15)
    end)
    default2.Client:OnEvent("HatterTargetSelected", function(p16) -- line: 221
        -- upvalues: p6 (copy)
        p6:handleTargetSelected(p16.hatterPlayer, p16.target)
    end):andThen(function(p17) -- line: 223
        -- upvalues: p7 (copy)
        p7:GiveTask(p17)
    end)
    default2.Client:OnEvent("HatterProtectInvulnPlayer", function(p18) -- line: 226
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local PrimaryPart = p18.targetInstance.PrimaryPart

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
        }, p18.targetInstance, {
            destroyAfterSec = p18.duration
        })
    end):andThen(function(p19) -- line: 246
        -- upvalues: p7 (copy)
        p7:GiveTask(p19)
    end)
    default2.Client:OnEvent("HatterTargetArrival", function(p20) -- line: 250
        -- upvalues: p6 (copy), KnitClient (copy), Players (copy), ClientStore (copy)
        local speedMultiplier = p20.speedMultiplier

        p6.speedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = false,
            moveSpeedMultiplier = speedMultiplier
        }))

        if p20.hatterPlayer.UserId == Players.LocalPlayer.UserId then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = true
            })
        end

        if p6.currentBorrowedHats[p20.hatterPlayer.UserId] ~= nil then
            p6.currentBorrowedHats[p20.hatterPlayer.UserId] = nil
        end

        if next(p6.currentBorrowedHats) == nil then
            p6:handleTargetAlertAbilityUI(false)
        end

        task.delay(3, function() -- line: 273
            -- upvalues: p6 (copy)
            local speedMaid = p6.speedMaid

            if speedMaid ~= nil then
                speedMaid:DoCleaning()
            end
        end)

        if p6.hatterToHatOrbMap[p20.hatterPlayer] ~= nil then
            p6.hatterToHatOrbMap[p20.hatterPlayer] = nil
        end
    end):andThen(function(p21) -- line: 287
        -- upvalues: p7 (copy)
        p7:GiveTask(p21)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 291
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 293
end

function self.onAbilityUsed(p26, p27, p28) -- line: 295
    -- upvalues: RuntimeLib (copy), Players (copy), AbilityId (copy), PlayerEntity (copy), EntityUtil (copy)
    if p28:isCancelled() or p27 ~= Players.LocalPlayer.Character then
        return nil
    end

    local v11 = EntityUtil:getEntity(p27)

    if not RuntimeLib.instanceof(v11, PlayerEntity) then
        return nil
    end

    local ability = p28.ability

    if ability == AbilityId.HATTER_TELEPORT then
        p26.hatterCanUseAbilities = false
        p26:handleTeleportAbilityUI(false)
        p26:handlePeekAbilityUI(false)
        p26:cleanupHatterPeek()
    elseif ability == AbilityId.HATTER_PEEK then
        if p26.hatterCanUseAbilities then
            p26:handleHatterPeek(v11)
        end
    elseif ability == AbilityId.HATTER_TARGET_ALERT then
    end
end

function self.generateRandomizedPath(_, p30, p31, p32, p33, p34) -- line: 327
    local t4 = {
        p30
    }
    local v12 = 1 / p32
    local v13 = -math.abs(p34)
    local n1 = 1
    local v14 = false

    while true do
        if v14 then
            n1 += 1
        else
            v14 = true
        end

        if n1 < p32 then
            local v15 = n1 * v12

            table.insert(t4, (Vector3.new(p30.X + v15 * (p31.X - p30.X) + (math.random() * 2 - 1) * p33 * math.random() * (p34 - v13) + v13, p30.Y + v15 * (p31.Y - p30.Y) + math.random() * 2 * p33 * p34, p30.Z + v15 * (p31.Z - p30.Z) + (math.random() * 2 - 1) * p33 * math.random() * (p34 - v13) + v13)))
            continue
        end

        break
    end

    table.insert(t4, p31)

    return t4
end

function self.traverseTeleportPath(p35, p36, p37, p38, p39) -- line: 357
    -- upvalues: AudioCategory (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v20 = Maid.new()
    local n2 = 0
    local n3 = 0
    local v21 = false

    while true do
        if v21 then
            n3 += 1
        else
            v21 = true
        end

        if n3 < #p36 - 1 then
            n2 += (p36[n3 + 1] - p36[n3 + 1 + 1]).Magnitude
            continue
        end

        break
    end

    local TeleportingHatter = ReplicatedStorage.Assets.Misc:FindFirstChild("TeleportingHatter")

    if TeleportingHatter ~= nil then
        TeleportingHatter = TeleportingHatter:Clone()
    end

    local Root = TeleportingHatter:FindFirstChild("Root")

    if Root ~= nil then
        local EntryEffects = Root:FindFirstChild("EntryEffects")

        if EntryEffects ~= nil then
            local Descendants = EntryEffects:GetDescendants()

            local function v22(p40) -- line: 388
                if p40:IsA("ParticleEmitter") then
                    p40.Enabled = true
                end

                if p40:IsA("Trail") then
                    p40.Enabled = true
                end
            end

            for v23, v24 in Descendants do
                local _ = v23 - 1

                if v24:IsA("ParticleEmitter") then
                    v24.Enabled = true
                end

                if v24:IsA("Trail") then
                    v24.Enabled = true
                end
            end
        end
    end

    TeleportingHatter.Parent = Workspace

    local elapsed = os.clock()
    local t5 = {
        GameSound.UMBRA_TELEPORT_BOUNCE_1,
        GameSound.UMBRA_TELEPORT_BOUNCE_2,
        GameSound.UMBRA_TELEPORT_BOUNCE_3,
        GameSound.UMBRA_TELEPORT_BOUNCE_4
    }
    local v25 = AudioManager:playAudio(GameSound.UMBRA_TELEPORT_LOOP, {
        rollOffMaxDistance = 120,
        rollOffMinDistance = 50,
        looped = true,
        volumeMultiplier = 2,
        parent = TeleportingHatter.PrimaryPart
    })

    if p37 == Players.LocalPlayer then
        local PrimaryPart = TeleportingHatter.PrimaryPart

        if PrimaryPart then
            p35.camera.CameraSubject = PrimaryPart
            Players.LocalPlayer.CameraMinZoomDistance = p35.initialCameraMaxZoom
        end

        p38.Anchored = true
    end

    local n4 = 0
    local v26 = false

    while true do
        if v26 then
            n4 += 1
        else
            v26 = true
        end

        if not (n4 < #p36 - 1) then
            break
        end

        local v27 = p36[n4 + 1]
        local v28 = p36[n4 + 1 + 1]
        local v29 = (v27 - v28).Magnitude / n2 * p39
        local Unit = (v28 - v27).Unit
        local v30 = nil
        local TeleportingHatter2 = TeleportingHatter

        v30 = default(v29, Linear, function(p41) -- line: 439
            -- upvalues: elapsed (copy), v27 (copy), v28 (copy), Unit (copy), v30 (ref), TeleportingHatter2 (copy)
            local v31 = math.pow(p41, 0.6666666666666666)
            local PrimaryPart = TeleportingHatter2.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Parent
            end

            if not PrimaryPart then
                v30:Cancel()

                return nil
            end

            local _ = os.clock() - elapsed
            local v39 = CFrame.new(Vector3.new(0, 0, 0), Unit) * Vector3.new(math.sin(v31 * 3.141592653589793 * 3 * 2) * 3, math.sin(v31 * 3.141592653589793 * 2 * 2) * 3, math.sin(v31 * 3.141592653589793 * 3 * 2) * 3)

            TeleportingHatter2:PivotTo(CFrame.new(v27):Lerp(CFrame.new(v28) + v39, v31))
        end)
        v30:Wait()
        debug.profilebegin("hatter-bounce")

        local Root = TeleportingHatter:FindFirstChild("Root")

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

        local v40 = #p36 - 2
        local v41 = t5[1]

        if v40 / 2 < n4 then
            v41 = t5[2]
        end

        if v40 / 3 < n4 then
            v41 = t5[3]
        end

        if n4 == #p36 - 1 then
            v41 = t5[4]
        end

        local v42 = if v41 == t5[4] then 1 else n4 / (v40 - 1) * 0.2 + 0.9

        AudioManager:playAudio(v41, {
            rollOffMaxDistance = 120,
            rollOffMinDistance = 50,
            position = TeleportingHatter:GetPrimaryPartCFrame().Position,
            playbackSpeedMultiplier = v42,
            category = AudioCategory.EFFECTS
        })
        debug.profileend()
    end

    v20:DoCleaning()
    debug.profilebegin("hatter-end")

    for _, descendant in TeleportingHatter:GetDescendants() do
        if descendant:IsA("Decal") then
            descendant.Transparency = 1
        end

        if descendant:IsA("BasePart") then
            descendant.Transparency = 1
            descendant.CanCollide = false
            descendant.CanQuery = false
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

    if v25 then
        AudioManager:tweenAudioVolume(v25, 0, 1)
    end

    if p37 == Players.LocalPlayer then
        p35.hatterTarget = nil
        p35:resetPeekingEffects()
    end

    TeleportingHatter:Destroy()
    debug.profileend()
end

function self.onKitEnabled(p42) -- line: 524
    -- upvalues: Lighting (copy), Players (copy)
    p42.initialCameraMinZoom = Players.LocalPlayer.CameraMinZoomDistance
    p42.initialCameraMaxZoom = Players.LocalPlayer.CameraMaxZoomDistance
    p42.hatterIsPeeking = false
    table.clear(p42.currentBorrowedHats)
    p42.bloomEffect.Enabled = false
    p42.bloomEffect.Parent = Lighting
    p42.colorCorrectionEffect.Enabled = false
    p42.colorCorrectionEffect.Parent = Lighting
end

function self.resetPeekingEffects(p43) -- line: 534
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildWhichIsA("Humanoid")
    end

    p43.camera.CameraSubject = Character
    Players.LocalPlayer.CameraMinZoomDistance = p43.initialCameraMinZoom
    p43.colorCorrectionEffect.Brightness = p43.defaultColorCorrectionTween.Brightness
    p43.colorCorrectionEffect.Contrast = p43.defaultColorCorrectionTween.Contrast
    p43.colorCorrectionEffect.Saturation = p43.defaultColorCorrectionTween.Saturation
    p43.colorCorrectionEffect.TintColor = p43.defaultColorCorrectionTween.TintColor
    p43.bloomEffect.Intensity = p43.defaultBloomTween.Intensity
    p43.bloomEffect.Size = p43.defaultBloomTween.Size
    p43.bloomEffect.Threshold = p43.defaultBloomTween.Threshold
end

function self.handleTargetSelected(p44, p45, p46) -- line: 549
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p46)

    if Players.LocalPlayer == p45 then
        p44.hatterIsPeeking = false
        p44.hatterCanUseAbilities = true
        p44.hatterTarget = p46
        p44:handleTeleportAbilityUI(true)
        p44:handlePeekAbilityUI(true)
    end

    if Players.LocalPlayer == PlayerFromCharacter then
        p44.currentBorrowedHats[p45.UserId] = true
        p44:handleTargetAlertAbilityUI(true)
    end

    p44:refreshBorrowedHats(p45, p46)
end

function self.refreshBorrowedHats(p47, p48, p49) -- line: 568
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), WeldUtil (copy)
    if not p49.Parent then
        return nil
    end

    local v43 = Maid.new()
    local v44 = Players:GetPlayerFromCharacter(p49) or p49
    local UmbraNumHats = v44:GetAttribute("UmbraNumHats")

    if UmbraNumHats == nil then
        UmbraNumHats = 0
    end

    local n5 = 0
    local v45 = false

    while true do
        if v45 then
            n5 += 1
        else
            v45 = true
        end

        if n5 < UmbraNumHats then
            local clone = ReplicatedStorage.Assets.Effects.TeleportHat:Clone()
            local descendant

            for v46, descendant2 in (clone:GetDescendants()) do
                local _ = v46 - 1

                if descendant2:IsA("BasePart") then
                    descendant2:SetAttribute("NoArmorHide", true)
                end

                if descendant2.Name == "Neon2" and descendant2:IsA("MeshPart") then
                    descendant = descendant2
                end
            end

            local HatAttachment = clone.Handle.HatAttachment

            if descendant ~= nil then
                p47.hatterToHatOrbMap[p48] = descendant
            end

            clone.Handle.HatAttachment.CFrame = CFrame.new(HatAttachment.CFrame.X, HatAttachment.CFrame.Y - n5, HatAttachment.CFrame.Z)
            clone.Parent = p49
            WeldUtil:weldAccessory(p49, clone)
            v43:GiveTask(clone)
            continue
        end

        break
    end

    v43:GiveTask(v44:GetAttributeChangedSignal("UmbraHatStatus"):Connect(function() -- line: 619
        -- upvalues: v43 (copy), v44 (copy)
        local UmbraHatStatus = v44:GetAttribute("UmbraHatStatus")

        if UmbraHatStatus == 0 or UmbraHatStatus ~= UmbraHatStatus or UmbraHatStatus == "" or not UmbraHatStatus then
            v43:DoCleaning()
        end
    end))
end

function self.cleanTarget(p50, p51) -- line: 626
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p51)

    if PlayerFromCharacter then
        local currentBorrowedHats = p50.currentBorrowedHats
        local UserId = PlayerFromCharacter.UserId
        local v47 = currentBorrowedHats[UserId] ~= nil

        currentBorrowedHats[UserId] = nil

        if v47 and next(p50.currentBorrowedHats) == nil then
            p50:handleTargetAlertAbilityUI(false)
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            p50.hatterTarget = nil
            table.clear(p50.currentBorrowedHats)
            p50:handleTeleportAbilityUI(false)
            p50:handlePeekAbilityUI(false)
            p50:handleTargetAlertAbilityUI(false)
            p50:resetPeekingEffects()

            return nil
        end
    end

    if p51 ~= p50.hatterTarget then
        return
    end

    p50.hatterTarget = nil
    p50:handleTeleportAbilityUI(false)
    p50:handlePeekAbilityUI(false)
    p50:handleTargetAlertAbilityUI(false)
    p50:resetPeekingEffects()
end

function self.handleHatterPeek(p52, _) -- line: 659
    if p52.hatterTarget then
        if p52.hatterIsPeeking then
            p52:cleanupHatterPeek()

            return
        end

        p52.camera.CameraSubject = p52.hatterTarget:FindFirstChildWhichIsA("Humanoid")
        p52.bloomEffect.Enabled = true
        p52.colorCorrectionEffect.Enabled = true
        p52.tweenColorCorrectionUp:Play()
        p52.tweenBloomUp:Play()
        p52.hatterIsPeeking = true
    end
end

function self.cleanupHatterPeek(p54) -- line: 673
    p54:resetPeekingEffects()
    p54.bloomEffect.Enabled = false
    p54.colorCorrectionEffect.Enabled = false
    p54.hatterIsPeeking = false
end

function self.handleTargetAlertAbilityUI(p55, p56) -- line: 679
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local targetAlertMaid, v48

    if p56 then
        local targetAlertMaid = p55.targetAlertMaid
        local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_TARGET_ALERT = AbilityId.HATTER_TARGET_ALERT
        local t6 = {}

        for v50, v51 in AbilityMeta[AbilityId.HATTER_TARGET_ALERT].triggerConfig do
            t6[v50] = v51
        end

        targetAlertMaid:GiveTask(v49:enableAbility(HATTER_TARGET_ALERT, t6):expect())
    else
        targetAlertMaid = p55.targetAlertMaid
        v48 = targetAlertMaid == nil
    end

    if not (not p56 and v48 or p56) then
        targetAlertMaid:DoCleaning()
    end
end

function self.handleTeleportAbilityUI(p57, p58) -- line: 696
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local teleportMaid, v52

    if p58 then
        local teleportMaid = p57.teleportMaid
        local v53 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_TELEPORT = AbilityId.HATTER_TELEPORT
        local t7 = {}

        for v54, v55 in AbilityMeta[AbilityId.HATTER_TELEPORT].triggerConfig do
            t7[v54] = v55
        end

        teleportMaid:GiveTask(v53:enableAbility(HATTER_TELEPORT, t7):expect())
    else
        teleportMaid = p57.teleportMaid
        v52 = teleportMaid == nil
    end

    if not (not p58 and v52 or p58) then
        teleportMaid:DoCleaning()
    end
end

function self.handlePeekAbilityUI(p59, p60) -- line: 713
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    local peekMaid, v56

    if p60 then
        local peekMaid = p59.peekMaid
        local v57 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local HATTER_PEEK = AbilityId.HATTER_PEEK
        local t8 = {}

        for v58, v59 in AbilityMeta[AbilityId.HATTER_PEEK].triggerConfig do
            t8[v58] = v59
        end

        peekMaid:GiveTask(v57:enableAbility(HATTER_PEEK, t8):expect())
    else
        peekMaid = p59.peekMaid
        v56 = peekMaid == nil
    end

    if not (not p60 and v56 or p60) then
        peekMaid:DoCleaning()
    end
end

function self.updateTargetHatOrb(p61, p62) -- line: 730
    local v60 = p61.hatterToHatOrbMap[p62]

    if v60 == nil then
        return nil
    end

    v60.Color = Color3.new(0.8902, 0.7294, 0.0353)
end

KnitClient.CreateController(self.new())

return nil
