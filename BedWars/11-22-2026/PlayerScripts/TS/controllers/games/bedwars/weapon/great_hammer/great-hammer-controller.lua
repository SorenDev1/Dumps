-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, AudioManager, WatchCharacterAnimation = out.ExpireList, out.AudioManager, out.WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, TweenService = services.Lighting, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedWarsGreatHammers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedWarsGreatHammers
local HammerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "weapons", "hammer-util").HammerUtil
local BaseWeaponBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "base-weapon", "base-weapon-balance").BaseWeaponBalance
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "GreatHammerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: ExpireList (copy), Maid (copy), KnitController (copy), BaseWeaponBalance (copy)
    KnitController.constructor(p1)
    p1.Name = "GreatHammerController"
    p1.effectCooldown = ExpireList.new(BaseWeaponBalance.HAMMER_CHARGE_TIME * 0.9)
    p1.localAnimMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: WatchCharacterAnimation (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), BedWarsGreatHammers (copy), HammerUtil (copy), getItemMeta (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    p2:preloadHammers()
    ClientSyncEvents.SwordSwing:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy), BedWarsGreatHammers (copy), HammerUtil (copy)
        if p3:isCancelled() then
            return nil
        end

        local swordType = p3.swordType

        if table.find(BedWarsGreatHammers, swordType) == nil then
            return nil
        end

        local chargedAttack = p3.chargedAttack

        if chargedAttack ~= nil then
            chargedAttack = chargedAttack.chargeRatio
        end

        if chargedAttack ~= 1 then
            return nil
        end

        task.delay(HammerUtil.chargedAttackSwingDuration, function() -- line: 74
            -- upvalues: p3 (copy), p2 (copy), Players (copy), EntityUtil (copy)
            local v3 = EntityUtil:getEntity(Players.LocalPlayer)

            if v3 ~= nil then
                v3 = v3:getHandItemInstanceFromCharacter()
            end

            if p3.targetEntity and v3 then
                p2:applyChargedHitEffect(p3.targetEntity, v3)
            end
        end)
    end)
    ClientSyncEvents.SwordChargedSwing:connect(function(p4) -- line: 86
        -- upvalues: p2 (copy), EntityUtil (copy), BedWarsGreatHammers (copy), getItemMeta (copy)
        if p4:isCancelled() then
            return nil
        end

        local Name = p4.weapon.Name

        if table.find(BedWarsGreatHammers, Name) == nil or not p4.chargedAttack then
            return nil
        end

        local sword = getItemMeta(Name).sword

        if sword ~= nil then
            sword = sword.chargedAttack
        end

        if not sword or not (p4.chargedAttack.chargeTime >= sword.maxChargeTimeSec) then
            return nil
        end

        local v4 = EntityUtil:getEntity(p4.fromPlayer)

        if v4 ~= nil then
            v4 = v4:getHandItemInstanceFromCharacter()
        end

        if not v4 or v4.Name ~= p4.weapon.Name then
            return nil
        end

        p2:playChargedAttackEffect(p4.fromPlayer, v4)
    end)
    ClientSyncEvents.SwordCharge:connect(function(p5) -- line: 120
        -- upvalues: p2 (copy), KnitClient2 (copy), Players (copy), ChargeState (copy), EntityUtil (copy), BedWarsGreatHammers (copy), getItemMeta (copy), ItemType (copy)
        local itemType = p5.itemType

        if table.find(BedWarsGreatHammers, itemType) == nil then
            return nil
        end

        local v5 = getItemMeta(p5.itemType)
        local chargeState = p5.chargeState

        if chargeState == ChargeState.Charged then
            local Character = Players.LocalPlayer.Character

            if Character then
                local v6 = EntityUtil:getEntity(Players.LocalPlayer)

                if v6 ~= nil then
                    v6 = v6:getHandItemInstanceFromCharacter()
                end

                p2.localAnimMaid:GiveTask(p2:playChargedEffect(Character, p5.itemType, v6))
            end
        elseif chargeState == ChargeState.Charging then
            if Players.LocalPlayer.Character then
                local v7 = EntityUtil:getEntity(Players.LocalPlayer)

                if v7 ~= nil then
                    v7 = v7:getHandItemInstanceFromCharacter()
                end

                local sword = v5.sword

                if sword ~= nil then
                    sword = sword.chargedAttack
                end

                if not sword then
                    return nil
                end

                local showHoldProgressAfterSec = sword.showHoldProgressAfterSec

                if showHoldProgressAfterSec == nil then
                    showHoldProgressAfterSec = 0
                end

                task.delay(showHoldProgressAfterSec, function() -- line: 164
                    -- upvalues: p5 (copy), v7 (ref), sword (ref), showHoldProgressAfterSec (ref), p2 (copy), KnitClient2 (copy), ItemType (copy)
                    local refId = p5.refId

                    if refId == "" or not refId or not KnitClient2.Controllers.SwordChargeController:isWeaponCharging(p5.itemType) then
                        return nil
                    end

                    local v8 = sword.maxChargeTimeSec - showHoldProgressAfterSec
                    local v9 = p2:playChargingEffect(p5.itemType, v7, v8)

                    if p5.itemType == ItemType.MYTHIC_GREAT_HAMMER then
                        p2:enableMythicHealAura()
                    end

                    if v9 then
                        p2.localAnimMaid:GiveTask(v9)
                    end
                end)
            end
        elseif chargeState == ChargeState.Idle then
            p2.localAnimMaid:DoCleaning()
        end
    end)

    local function v10(p6, p7) -- line: 191
        -- upvalues: GameAnimationUtil (copy), getItemMeta (copy)
        local sword = getItemMeta(p7).sword

        if sword ~= nil then
            sword = sword.chargedAttack

            if sword ~= nil then
                sword = sword.chargedSwingAnimations
            end
        end

        if sword ~= nil then
            for v11, v12 in sword do
                local _ = v11 - 1

                table.insert(p6, (GameAnimationUtil:getAssetId(v12)))
            end
        end

        return p6
    end

    local v14 = {}

    for i = 1, #BedWarsGreatHammers do
        v14 = v10(v14, BedWarsGreatHammers[i], i - 1, BedWarsGreatHammers)
    end

    WatchCharacterAnimation(v14, function(p8, p9) -- line: 221
        -- upvalues: p2 (copy), Maid (copy), EntityUtil (copy)
        if not p8.Character or p2.effectCooldown:has(p8.UserId) then
            return nil
        end

        p2.effectCooldown:add(p8.UserId)

        local v15 = Maid.new()

        v15:GiveTask(p9.Destroying:Connect(function() -- line: 232
            -- upvalues: p8 (copy), v15 (copy), EntityUtil (copy)
            local v16 = EntityUtil:getEntity(p8)

            if v16 ~= nil then
                v16:getHandItemInstanceFromCharacter()
            end

            v15:DoCleaning()
        end))
    end)
end

function self.playChargingEffect(_, p11, p12, p13) -- line: 244
    -- upvalues: KnitClient2 (copy), Maid (copy), TweenService (copy), Workspace (copy), getItemMeta (copy)
    local v17 = getItemMeta(p11)
    local sword = v17.sword

    if sword ~= nil then
        sword = sword.chargedAttack
    end

    if not sword then
        return nil
    end

    local v18 = Maid.new()
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        local v19 = if p13 == nil then v17.sword.chargedAttack.maxChargeTimeSec else p13
        local v20 = TweenService:Create(CurrentCamera, TweenInfo.new(v19, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            FieldOfView = KnitClient2.Controllers.FovController:getFOV() - 5
        })

        v20:Play()
        v18:GiveTask(function() -- line: 267
            -- upvalues: CurrentCamera (copy), v20 (copy), KnitClient2 (copy), TweenService (copy)
            v20:Cancel()
            TweenService:Create(CurrentCamera, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                FieldOfView = KnitClient2.Controllers.FovController:getFOV()
            }):Play()
        end)
    end

    local v21 = if p12 == nil then p12 else p12:FindFirstChild("Handle")

    if v21 ~= nil then
        v21:FindFirstChild("StrikePosition")
    end

    return v18
end

function self.playChargedEffect(p14, p15, _, p17) -- line: 290
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    local v22 = Maid.new()
    local v23 = if p17 == nil then p17 else p17:FindFirstChild("Handle")
    local v24 = if v23 == nil then v23 else v23:FindFirstChild("StrikePosition")

    if v24 then
        local clone = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

        clone.Pulse.Orientation = Enum.ParticleOrientation.FacingCamera
        clone.Position = v24.WorldCFrame.Position
        clone.Parent = v23
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })

        local clone2 = ReplicatedStorage.Assets.Effects.BannerPoint:Clone()
        local Descendants = clone2:GetDescendants()

        local function v25(p18) -- line: 313
            p18:SetAttribute("FirstPersonVisible", false)
        end

        for v26, v27 in Descendants do
            local _ = v26 - 1

            v27:SetAttribute("FirstPersonVisible", false)
        end

        clone2.Point.Cubes.Color = ColorSequence.new(Color3.fromRGB(243, 255, 115))
        clone2.Point.Gradient.Color = ColorSequence.new(Color3.fromRGB(243, 255, 115))
        clone2.Point.Shine.Color = ColorSequence.new(Color3.fromRGB(243, 255, 115))
        clone2.Point.PointLight.Color = Color3.fromRGB(243, 255, 115)
        clone2.Position = v24.WorldCFrame.Position
        clone2.Parent = v23
        EffectUtil:playEffects({
            clone2
        }, nil, {
            sizeMultiplier = 3
        })
        WeldUtil:weldParts(v23, clone2)
        v22:GiveTask(function() -- line: 329
            -- upvalues: clone (copy), clone2 (copy)
            clone:Destroy()
            clone2:Destroy()
        end)
    end

    if v23 then
        local v28 = true

        v22:GiveTask(function() -- line: 336
            -- upvalues: v28 (ref)
            v28 = false

            return v28
        end)
        task.spawn(function() -- line: 340
            -- upvalues: p14 (copy), v23 (copy), v28 (ref)
            repeat
                p14:flashPart(v23)

                local v29 = task.wait(1)

                if v29 ~= 0 and v29 == v29 then
                    v29 = v29 and v28
                end
            until v29 == 0 or v29 ~= v29 or not v29
        end)
    end

    local v30 = AudioManager:playAudio(GameSound.JUGG_BARB_COOLDOWN_COMPLETE, {
        volumeMultiplier = 2,
        position = if p15 == Players.LocalPlayer.Character then nil else p15:GetPrimaryPartCFrame().Position
    })

    v22:GiveTask(function() -- line: 356
        -- upvalues: v30 (copy)
        if v30 ~= nil then
            v30:Destroy()
        end
    end)

    return v22
end

function self.playChargedAttackEffect(_, p20, _) -- line: 364
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local v31 = Maid.new()

    v31:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0,
        blockSprint = true
    }))
    task.delay(1, function() -- line: 371
        -- upvalues: v31 (copy)
        if v31 ~= nil then
            v31:DoCleaning()
        end
    end)

    local v32 = EntityUtil:getEntity(p20)

    if v32 ~= nil then
        v32 = v32:getHandItemInstanceFromCharacter()
    end

    if v32 then
        local JUGGERNAUT_ATTACK_SWING_3 = GameSound.JUGGERNAUT_ATTACK_SWING_3
        local Parent = v32.Parent

        if Parent ~= nil then
            Parent = Parent.Parent
        end

        AudioManager:playAudio(JUGGERNAUT_ATTACK_SWING_3, {
            position = Parent:GetPivot().Position
        })
        v31:GiveTask((EffectUtil:enableInstanceEffect(v32)))
    end

    return v31
end

function self.playSwingAnimEndEffect(_, p23, p24) -- line: 399
    -- upvalues: AudioManager (copy), Linear (copy), Maid (copy), make (copy), Lighting (copy), Players (copy), ReplicatedStorage (copy), default (copy), ScreenShakeUtil (copy), GameSound (copy), EffectUtil (copy)
    local v33 = Maid.new()
    local Handle = p24:FindFirstChild("Handle")
    local v34 = if Handle == nil then Handle else Handle:FindFirstChild("StrikePosition")

    if v34 then
        local clone = ReplicatedStorage.Assets.Effects.DefaultLightningImpact:Clone()

        clone.Position = v34.WorldCFrame.Position
        clone.Parent = Handle
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3,
            sizeMultiplier = 0.5
        })
        AudioManager:playAudio(GameSound.JUGGERNAUT_GROUND_SMASH, {
            position = if p23 == Players.LocalPlayer.Character then nil else p23:GetPrimaryPartCFrame().Position
        })

        if Players.LocalPlayer.Character == p23 then
            local v35 = make("DepthOfFieldEffect", {
                Name = "HammerDepthOfField",
                InFocusRadius = 20,
                FocusDistance = 0,
                FarIntensity = 0,
                Parent = Lighting
            })
            local v36 = default(0.14, Linear, function(p25) -- line: 430
                -- upvalues: v35 (copy)
                v35.FarIntensity = (math.sqrt(p25) - p25) / 1.2
            end)

            task.spawn(function() -- line: 434
                -- upvalues: v35 (copy), v36 (copy)
                v36:Wait()
                v35:Destroy()
            end)
            ScreenShakeUtil.shakeScreenDirection(Vector2.new(1, 1), {
                zMagnitude = 1,
                duration = 0.4
            })
        end
    end

    return v33
end

function self.applyChargedHitEffect(_, p27, _) -- line: 445
    -- upvalues: Linear (copy), make (copy), Lighting (copy), ReplicatedStorage (copy), default (copy), ScreenShakeUtil (copy), EffectUtil (copy)
    local v37 = make("DepthOfFieldEffect", {
        Name = "ChargedHammerDepthOfField",
        InFocusRadius = 20,
        FocusDistance = 0,
        FarIntensity = 0,
        Parent = Lighting
    })
    local v38 = default(0.14, Linear, function(p29) -- line: 454
        -- upvalues: v37 (copy)
        v37.FarIntensity = (math.sqrt(p29) - p29) / 1.2
    end)

    task.spawn(function() -- line: 458
        -- upvalues: v37 (copy), v38 (copy)
        v38:Wait()
        v37:Destroy()
    end)
    ScreenShakeUtil.shakeScreenDirection(Vector2.new(1, 1), {
        zMagnitude = 1,
        duration = 0.4
    })

    local clone = ReplicatedStorage.Assets.Effects.SolidOutlinePulse:Clone()

    clone:PivotTo(p27:getInstance():GetPivot())
    clone.Parent = p27:getInstance()
    EffectUtil:enableInstanceEffect(clone)
    EffectUtil:playEffects({
        clone
    }, p27:getInstance(), {
        destroyAfterSec = 0.5,
        sizeMultiplier = 1
    })
end

function self.flashPart(_, p31, p32, p33) -- line: 476
    local v39 = p32
    local v40 = p33

    if p32 == nil then
        v39 = Color3.fromRGB(255, 255, 255)
    end

    if p33 == nil then
        v40 = 0.1
    end

    local function v41(p34) -- line: 483
        -- upvalues: v39 (ref), v40 (ref)
        if not (p34:IsA("BasePart") or p34:IsA("MeshPart")) then
            return nil
        end

        local v42 = ""

        if p34:IsA("MeshPart") then
            v42 = p34.TextureID
        end

        local Material, Color = p34.Material, p34.Color

        if p34:IsA("MeshPart") then
            p34.TextureID = ""
        end

        p34.Material = Enum.Material.Neon
        p34.Color = v39
        task.delay(v40, function() -- line: 500
            -- upvalues: p34 (copy), v42 (ref), Material (copy), Color (copy)
            if p34:IsA("MeshPart") then
                p34.TextureID = v42
            end

            p34.Material = Material
            p34.Color = Color
        end)
    end

    task.spawn(function() -- line: 509
        -- upvalues: p31 (copy), v41 (copy)
        v41(p31)

        for v43, descendant in (p31:GetDescendants()) do
            local _ = v43 - 1

            v41(descendant)
        end
    end)
end

function self.enableMythicHealAura(p35) -- line: 520
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), BaseWeaponBalance (copy), GameSound (copy)
    local Character = Players.LocalPlayer.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local v44 = AudioManager:playAudioPlayer(GameSound.FLAG_BUFF, {
        looped = true,
        position = Character.PrimaryPart:GetPivot().Position,
        parent = Character
    })
    local v45 = KnitClient2.Controllers.PirateFlagController:createBuffCircleIndicator(Character:GetPivot().Position, BaseWeaponBalance.MYTHIC_HAMMER_AURA_HEAL_RADIUS, {
        fadeOutAfterSec = 1,
        transparency = 0.5,
        color = Color3.fromRGB(102, 255, 87)
    })

    v45.Anchored = true
    p35.localAnimMaid:GiveTask(v45)
    p35.localAnimMaid:GiveTask(function() -- line: 542
        -- upvalues: v44 (copy), AudioManager (copy)
        if not v44 then
            return nil
        end

        AudioManager:tweenAudioVolume(v44, 0, 0.8)
        task.delay(2, function() -- line: 547
            -- upvalues: v44 (copy)
            v44:Destroy()
        end)
    end)
end

function self.disableMythicHealAura(_) -- line: 552
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local BuffCircle = Character:FindFirstChild("BuffCircle")

    if BuffCircle ~= nil then
        BuffCircle:Destroy()
    end
end

function self.preloadHammers(_) -- line: 566
    -- upvalues: KnitClient (copy), AnimationType (copy), getItemMeta (copy), ItemType (copy)
    local sword = getItemMeta(ItemType.WOOD_GREAT_HAMMER).sword

    if not sword then
        return nil
    end

    local t7 = {
        AnimationType.GREAT_HAMMER_CHARGE,
        AnimationType.GREAT_HAMMER_CHARGE_FP
    }
    local t8 = t7

    if sword.swingAnimations then
        t8 = {}

        local v46 = #t8
        local v47 = #t7

        table.move(t7, 1, v47, v46 + 1, t8)

        local v48 = v46 + v47
        local swingAnimations = sword.swingAnimations

        table.move(swingAnimations, 1, #swingAnimations, v48 + 1, t8)
    end

    local t9 = t8

    if sword.firstPersonSwingAnimations then
        t9 = {}

        local v49 = #t9
        local v50 = #t8

        table.move(t8, 1, v50, v49 + 1, t9)

        local v51 = v49 + v50
        local firstPersonSwingAnimations = sword.firstPersonSwingAnimations

        table.move(firstPersonSwingAnimations, 1, #firstPersonSwingAnimations, v51 + 1, t9)
    end

    local chargedAttack = sword.chargedAttack

    if chargedAttack ~= nil then
        chargedAttack = chargedAttack.chargedSwingAnimations
    end

    local t10 = t9

    if chargedAttack then
        t10 = {}

        local v52 = #t10
        local v53 = #t9

        table.move(t9, 1, v53, v52 + 1, t10)

        local v54 = v52 + v53
        local chargedSwingAnimations = sword.chargedAttack.chargedSwingAnimations

        table.move(chargedSwingAnimations, 1, #chargedSwingAnimations, v54 + 1, t10)
    end

    local chargedAttack2 = sword.chargedAttack

    if chargedAttack2 ~= nil then
        chargedAttack2 = chargedAttack2.firstPersonChargedSwingAnimations
    end

    local t11 = t10

    if chargedAttack2 then
        t11 = {}

        local v55 = #t11
        local v56 = #t10

        table.move(t10, 1, v56, v55 + 1, t11)

        local v57 = v55 + v56
        local firstPersonChargedSwingAnimations = sword.chargedAttack.firstPersonChargedSwingAnimations

        table.move(firstPersonChargedSwingAnimations, 1, #firstPersonChargedSwingAnimations, v57 + 1, t11)
    end

    local t12 = {}
    local t13 = t12

    if sword.swingSounds then
        t13 = {}

        local v58 = #t13
        local v59 = #t12

        table.move(t12, 1, v59, v58 + 1, t13)

        local v60 = v58 + v59
        local swingSounds = sword.swingSounds

        table.move(swingSounds, 1, #swingSounds, v60 + 1, t13)
    end

    local hitSound = sword.hitSound

    if hitSound ~= "" and hitSound then
        local t14 = {}
        local v61 = #t14
        local v62 = #t13

        table.move(t13, 1, v62, v61 + 1, t14)
        t13 = t14
        t14[v61 + v62 + 1] = sword.hitSound
    end

    local chargedAttack3 = sword.chargedAttack

    if chargedAttack3 ~= nil then
        chargedAttack3 = chargedAttack3.chargedSwingSounds
    end

    local t15 = t13

    if chargedAttack3 then
        t15 = {}

        local v63 = #t15
        local v64 = #t13

        table.move(t13, 1, v64, v63 + 1, t15)

        local v65 = v63 + v64
        local chargedSwingSounds = sword.chargedAttack.chargedSwingSounds

        table.move(chargedSwingSounds, 1, #chargedSwingSounds, v65 + 1, t15)
    end

    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.WOOD_GREAT_HAMMER, {
        animations = t11,
        sounds = t15
    })
end

KnitClient.CreateController(self.new())

return nil
