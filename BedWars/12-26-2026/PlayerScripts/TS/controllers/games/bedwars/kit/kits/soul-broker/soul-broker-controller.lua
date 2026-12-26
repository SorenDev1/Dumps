-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out", "util", "map-util").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SoulBrokerConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "soul-broker", "soul-broker-constants").SoulBrokerConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RaycastUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "raycast", "raycast-util").RaycastUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SoulLinkIndicator = RuntimeLib.import(script, script.Parent, "ui", "soul-link-indicator").SoulLinkIndicator
local SoulTarget = RuntimeLib.import(script, script.Parent, "ui", "soul-target").SoulTarget
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "SoulBrokerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 53
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 57
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SOUL_BROKER)
    p1.Name = "SoulBrokerController"
    p1.soulLinkMaids = {}
    p1.beamMap = {}
    p1.enemyLinksMap = {}
    p1.allyLinksMap = {}
end

function self.KnitStart(p2) -- line: 65
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 68
    -- upvalues: MapUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), BedwarsImageId (copy), default2 (copy), GameSound (copy)
    KnitClient2.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.SOUL_LINK_APPLY_ALLY,
            GameSound.SOUL_LINK_APPLY_ENEMY,
            GameSound.SOUL_LINK_DAMAGE_ALLY,
            GameSound.SOUL_LINK_DAMAGE_ENEMY
        },
        imageIds = {
            BedwarsImageId.SKULL_SOLID,
            BedwarsImageId.HEART,
            BedwarsImageId.SOUL_LINK_ICON,
            BedwarsImageId.SOUL_UNLINK_ICON
        },
        instances = {
            ReplicatedStorage.Assets.Effects.SoulLinkOrb,
            ReplicatedStorage.Assets.Effects.SoulLinkEffect,
            ReplicatedStorage.Assets.Effects.SoulGuardEffect,
            ReplicatedStorage.Assets.Effects.SoulLinkBeams
        }
    })
    p3:initializeTargetting(p4)
    p4:GiveTask(default2.Client:Get("SoulLinkRemoved"):Connect(function(p5) -- line: 76
        -- upvalues: p3 (copy), Players (copy), EntityUtil (copy)
        local v3 = Players.LocalPlayer == p5.broker

        if p5.guard then
            local v4 = p3.allyLinksMap[p5.broker]

            if not v4 then
                return nil
            end

            local v5 = EntityUtil:getEntity(p5.broker)

            if v5 ~= nil then
                v5 = v5:getInstance()
            end

            if v5 then
                p3:detachBeam(p5.target, v5)
            end

            local allyLinksMap = p3.allyLinksMap
            local broker = p5.broker
            local t4 = {}
            local n1 = 0

            for v6, v7 in v4 do
                local _ = v6 - 1

                if v7 ~= p5.target == true then
                    n1 += 1
                    t4[n1] = v7
                end
            end

            allyLinksMap[broker] = t4
        else
            local v8 = p3.enemyLinksMap[p5.broker]

            if not v8 then
                return nil
            end

            for v9, v10 in v8 do
                local _ = v9 - 1

                p3:detachBeam(p5.target, v10)
                p3:detachBeam(v10, p5.target)
            end

            local enemyLinksMap = p3.enemyLinksMap
            local broker = p5.broker
            local t5 = {}
            local n2 = 0

            for v11, v12 in v8 do
                local _ = v11 - 1

                if v12 ~= p5.target == true then
                    n2 += 1
                    t5[n2] = v12
                end
            end

            enemyLinksMap[broker] = t5
        end

        if not v3 then
            return
        end

        local v13 = p3.soulLinkMaids[p5.target]

        if v13 then
            v13:DoCleaning()
            v13:Destroy()
            p3.soulLinkMaids[p5.target] = nil
        end

        if next(p3.soulLinkMaids) == nil and p3.soulUnlinkAbilityRef then
            p3.soulUnlinkAbilityRef.Destroy()
            p3.soulUnlinkAbilityRef = nil
        end
    end))
    p4:GiveTask(default2.Client:Get("SoulLinkDamage"):Connect(function(p6) -- line: 161
        -- upvalues: p3 (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        local Position = p6.to:GetPivot().Position
        local clone = ReplicatedStorage.Assets.Effects.SoulLinkOrb:Clone()

        clone.Size = Vector3.new(5, 5, 5) * math.clamp(p6.damage / 50, 0.2, 1)
        clone.Parent = Workspace
        clone.Position = p6.from:GetPivot().Position

        local v15 = TweenService:Create(clone, TweenInfo.new(0.2, Enum.EasingStyle.Cubic), {
            Position = Position
        })

        v15:Play()
        v15.Completed:Once(function() -- line: 173
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        AudioManager:playAudio(if p6.guard then GameSound.SOUL_LINK_DAMAGE_ALLY else GameSound.SOUL_LINK_DAMAGE_ENEMY, {
            position = Position
        })

        local v17 = p3:findBeam(p6.from, p6.to)

        local function v18(p7) -- line: 180
            -- upvalues: TweenService (copy)
            if not p7 then
                return
            end

            TweenService:Create(p7, TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                Brightness = 8,
                Width0 = 4,
                Width1 = 4
            }):Play()
            task.delay(0.1, function() -- line: 188
                -- upvalues: p7 (copy), TweenService (copy)
                TweenService:Create(p7, TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
                    Brightness = 4,
                    Width0 = 1,
                    Width1 = 1
                }):Play()
            end)
        end

        v18(if v17 == nil then v17 else v17.beamBack)
        v18(if v17 == nil then v17 else v17.beamFront)
        v18(if v17 == nil then v17 else v17.beamStream)

        if v17 ~= nil then
            v17 = v17.beamParticle
        end

        v18(v17)
    end))
    p4:GiveTask(default2.Client:Get("SoulLinkFormed"):Connect(function(p8) -- line: 219
        -- upvalues: p3 (copy), MapUtil (copy), EntityUtil (copy)
        if p8.guard then
            local v19 = EntityUtil:getEntity(p8.broker)

            if v19 ~= nil then
                v19 = v19:getInstance()
            end

            if v19 then
                local v20 = MapUtil.getOrCreate(p3.allyLinksMap, p8.broker, {})

                table.insert(v20, p8.target)
                p3:attachBeam(p8.target, v19, true)
                p3.allyLinksMap[p8.broker] = v20
            end
        else
            local v21 = MapUtil.getOrCreate(p3.enemyLinksMap, p8.broker, {})

            for v22, v23 in v21 do
                local _ = v22 - 1

                p3:attachBeam(p8.target, v23)
            end

            table.insert(v21, p8.target)
            p3.enemyLinksMap[p8.broker] = v21
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 251
end

function self.onKitReplicationActivated(_, _) -- line: 253
end

function self.onKitReplicationDeactivated(_) -- line: 255
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 257
end

function self.onAbilityUsed(p16, p17, p18) -- line: 259
    -- upvalues: Flamework (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), default (copy), Maid (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default2 (copy), GameSound (copy), EffectUtil (copy), SoulLinkIndicator (copy)
    if p18:isCancelled() or p17 ~= Players.LocalPlayer.Character then
        return nil
    end

    local v24 = EntityUtil:getEntity(Players.LocalPlayer)
    local ability = p18.ability

    if ability == AbilityId.SOUL_LINK then
        default2.Client:Get("AttemptSoulLink"):CallServerAsync(p16.target):andThen(function(p19) -- line: 272
            -- upvalues: p16 (copy), v24 (copy), Flamework (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), default (copy), Maid (copy), src2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy), SoulLinkIndicator (copy)
            if not p19 then
                return
            end

            if not p19.result then
                return nil
            end

            local targetEntityInstance = p19.targetEntityInstance

            if not targetEntityInstance or not v24 then
                return nil
            end

            local v25 = EntityUtil:getEntity(targetEntityInstance)

            if not v25 then
                return nil
            end

            local v26 = if targetEntityInstance == nil then targetEntityInstance else targetEntityInstance.Name

            default.Info("[SOUL BROKER] Adding soul link " .. v26)

            local v27 = v24:canAttack(v25)
            local v28 = Maid.new()

            p16.soulLinkMaids[targetEntityInstance] = v28

            local v29 = src2.mount(src2.createElement(SoulLinkIndicator, {
                IsEnemy = v27
            }), targetEntityInstance)

            v28:GiveTask(function() -- line: 301
                -- upvalues: v29 (copy), src2 (copy)
                return src2.unmount(v29)
            end)

            local v30 = p16:highlightLinkedEntity(targetEntityInstance, not v27)

            v28:GiveTask(function() -- line: 306
                -- upvalues: v30 (copy)
                return v30:Destroy()
            end)
            AudioManager:playAudio(if v27 then GameSound.SOUL_LINK_APPLY_ENEMY else GameSound.SOUL_LINK_APPLY_ALLY, {
                category = AudioCategory.EFFECTS
            })

            local clone = if v27 then ReplicatedStorage.Assets.Effects.SoulLinkEffect:Clone() else ReplicatedStorage.Assets.Effects.SoulGuardEffect:Clone()

            clone.CFrame = targetEntityInstance:GetPivot()
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil)
            AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.RAVEN_THROW), {
                looped = false
            })

            if p16.soulUnlinkAbilityRef then
                return
            end

            local v32 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
            local SOUL_UNLINK = AbilityId.SOUL_UNLINK
            local t6 = {}

            for v33, v34 in AbilityMeta[AbilityId.SOUL_UNLINK].triggerConfig do
                t6[v33] = v34
            end

            v32:enableAbility(SOUL_UNLINK, t6):andThen(function(p20) -- line: 331
                -- upvalues: p16 (copy)
                p16.soulUnlinkAbilityRef = p20
            end)
        end)
    elseif ability == AbilityId.SOUL_UNLINK then
        default.Info("[SOUL BROKER] Attempting soul unlink")
        default2.Client:Get("AttemptSoulUnlink"):CallServerAsync()
    end
end

function self.initializeTargetting(p21, p22) -- line: 347
    -- upvalues: src2 (copy), Players (copy), RunService (copy), Workspace (copy), EntityUtil (copy), SoulBrokerConstants (copy), RaycastUtil (copy), GameWorldUtil (copy), SoulTarget (copy)
    local n3 = 0

    p22:GiveTask(function() -- line: 349
        -- upvalues: p21 (copy)
        return p21:removeTarget()
    end)
    p22:GiveTask(RunService.Heartbeat:Connect(function(p23) -- line: 352
        -- upvalues: p21 (copy), n3 (ref), src2 (copy), Players (copy), Workspace (copy), EntityUtil (copy), SoulBrokerConstants (copy), RaycastUtil (copy), GameWorldUtil (copy), SoulTarget (copy)
        n3 += p23

        if not (n3 < 0.1) then
            n3 -= 0.1

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                local Character = Players.LocalPlayer.Character
                local PrimaryPart

                if Character ~= nil then
                    PrimaryPart = Character.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                else
                    PrimaryPart = Character
                end

                if PrimaryPart and EntityUtil:getLocalPlayerEntity() then
                    local v35 = GameWorldUtil.getEntitiesWithinRadius(CurrentCamera.Position, SoulBrokerConstants.TARGETTING_RANGE)
                    local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
                    local LookVector = CurrentCamera.LookVector
                    local n4 = 1e999
                    local v36

                    for _, v37 in v35 do
                        local PlayerFromCharacter = Players:GetPlayerFromCharacter(v37:getInstance())

                        if not (if PlayerFromCharacter == nil then PlayerFromCharacter else PlayerFromCharacter:HasTag("PlayerHidden")) and PlayerFromCharacter ~= Players.LocalPlayer then
                            local Position = v37:getInstance():GetPivot().Position

                            if not ((Position - CurrentCamera.Position):Dot(LookVector) < 0) then
                                local v38 = Unit:ClosestPoint(Position)
                                local Magnitude = (Position - v38).Magnitude

                                if not (SoulBrokerConstants.TARGETTING_RANGE < Magnitude) then
                                    local v39 = Magnitude + (Unit.Origin - v38).Magnitude / 3

                                    if not (n4 <= v39) and RaycastUtil.isUnblocked(Character, v37) then
                                        n4 = v39
                                        v36 = v37:getInstance()
                                    end
                                end
                            end
                        end
                    end

                    if p21.target ~= v36 then
                        p21:removeTarget()

                        if v36 then
                            p21.targetIcon = src2.mount(src2.createElement(SoulTarget), v36.PrimaryPart)
                        end
                    end

                    p21:setTarget(v36)

                    return
                end
            end

            p21:removeTarget()
        end

        return nil
    end))
end

function self.removeTarget(p24) -- line: 436
    -- upvalues: src2 (copy)
    p24.target = nil

    if p24.targetIcon then
        src2.unmount(p24.targetIcon)
        p24.targetIcon = nil
    end
end

function self.setTarget(p25, p26) -- line: 443
    p25.target = p26
end

function self.attachBeam(p27, p28, p29, p30) -- line: 446
    -- upvalues: ColorUtil (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), SoulBrokerConstants (copy)
    if p28 == p29 or not (p28:IsDescendantOf(Workspace) and p29:IsDescendantOf(Workspace)) then
        return nil
    end

    local SoulLinkBeams = ReplicatedStorage.Assets.Effects.SoulLinkBeams
    local v40 = TweenInfo.new(0.33, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 1e999, true)
    local UpperTorso = p28:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    local UpperTorso2 = p29:FindFirstChild("UpperTorso")

    if UpperTorso2 ~= nil then
        UpperTorso2 = UpperTorso2:FindFirstChild("BodyFrontAttachment")
    end

    if not UpperTorso then
        UpperTorso = make("Attachment", {
            Parent = p28.PrimaryPart
        })
    end

    if not UpperTorso2 then
        UpperTorso2 = make("Attachment", {
            Parent = p29.PrimaryPart
        })
    end

    local t7 = {
        {
            ColorSequence.new(Color3.fromRGB(0, 255, 195)),
            ColorSequence.new(if p30 then ColorUtil.WHITE else ColorUtil.BLACK)
        }
    }

    if not (UpperTorso and UpperTorso2) then
        return
    end

    local function v41(p31, p32, p33, p34) -- line: 477
        -- upvalues: p28 (copy), v40 (copy), UpperTorso (ref), UpperTorso2 (ref), Players (copy), TweenService (copy), Workspace (copy)
        p31.Color = p32

        if p34 then
            p31.Attachment0 = UpperTorso2
            p31.Attachment1 = UpperTorso
        else
            p31.Attachment0 = UpperTorso
            p31.Attachment1 = UpperTorso2
        end

        if p28 == Players.LocalPlayer.Character then
            p31.Parent = Workspace
        else
            p31.Parent = p28
        end

        p31.Brightness = 4
        TweenService:Create(p31, v40, {
            CurveSize0 = -1,
            CurveSize1 = 1,
            Width0 = 1,
            Width1 = 1
        }):Play()
        p33:GiveTask(p31)

        return p31
    end

    local function v42(p35) -- line: 493
        -- upvalues: p27 (copy), p28 (copy), p29 (copy), p30 (copy), SoulLinkBeams (copy), v41 (copy), Maid (copy), RunService (copy), Workspace (copy), SoulBrokerConstants (copy)
        local v43 = Maid.new()
        local v44 = v41(SoulLinkBeams.Beam1:Clone(), p35[1], v43)
        local v45 = v41(SoulLinkBeams.Beam1:Clone(), p35[2], v43)
        local v46 = v41(SoulLinkBeams.Beam3:Clone(), p35[1], v43, not p30)
        local v47 = v41(SoulLinkBeams.Beam4:Clone(), p35[2], v43, not p30)

        v43:GiveTask(RunService.Heartbeat:Connect(function() -- line: 499
            -- upvalues: v44 (copy), v45 (copy), v46 (copy), v47 (copy), p27 (copy), p28 (copy), p29 (copy), p30 (copy), Workspace (copy), SoulBrokerConstants (copy)
            if not (p28:IsDescendantOf(Workspace) and p29:IsDescendantOf(Workspace)) then
                p27:detachBeam(p28, p29)

                return nil
            end

            local Magnitude = (p28:GetPivot().Position - p29:GetPivot().Position).Magnitude
            local v49 = math.max(if p30 then Magnitude / SoulBrokerConstants.SOUL_GUARD_MAX_DISTANCE else Magnitude / SoulBrokerConstants.SOUL_LINK_MAX_DISTANCE, 0.1)

            v44.Transparency = NumberSequence.new(v49)
            v45.Transparency = NumberSequence.new(v49)
            v46.Transparency = NumberSequence.new(v49)
            v47.Transparency = NumberSequence.new(v49)
        end))

        local v50 = p27.beamMap[p28]

        if v50 then
            table.insert(v50, {
                target = p29,
                maid = v43,
                beamFront = v44,
                beamBack = v45,
                beamStream = v46,
                beamParticle = v47
            })
        else
            p27.beamMap[p28] = {
                {
                    target = p29,
                    maid = v43,
                    beamFront = v44,
                    beamBack = v45,
                    beamStream = v46,
                    beamParticle = v47
                }
            }
        end
    end

    for v51, v52 in t7 do
        v42(v52, v51 - 1, t7)
    end
end

function self.detachBeam(p36, p37, p38) -- line: 545
    local v53 = p36.beamMap[p37]
    local v54

    if v53 ~= nil then
        v54 = {}

        local n5 = 0

        for v55, v56 in v53 do
            local _ = v55 - 1

            if v56.target == p38 == true then
                n5 += 1
                v54[n5] = v56
            end
        end
    else
        v54 = v53
    end

    if v53 ~= nil then
        local t9 = {}
        local n6 = 0

        for v57, v58 in v53 do
            local _ = v57 - 1

            if v58.target ~= p38 == true then
                n6 += 1
                t9[n6] = v58
            end
        end

        v53 = t9
    end

    if v53 then
        p36.beamMap[p37] = v53

        if #v53 == 0 then
            p36.beamMap[p37] = nil
        end
    end

    if v54 ~= nil then
        local function v59(p39) -- line: 597
            p39.maid:DoCleaning()
            p39.maid:Destroy()
        end

        for v60, v61 in v54 do
            local _ = v60 - 1

            v61.maid:DoCleaning()
            v61.maid:Destroy()
        end
    end
end

function self.findBeam(p40, p41, p42) -- line: 606
    local v62 = p40.beamMap[p41]

    if v62 ~= nil then
        local v63

        for v64, v65 in v62 do
            local _ = v64 - 1

            if v65.target == p42 == true then
                v63 = v65
                break
            end

            v63 = nil
        end

        v62 = v63
    end

    local v66 = p40.beamMap[p42]

    if v66 ~= nil then
        local v67

        for v68, v69 in v66 do
            local _ = v68 - 1

            if v69.target == p41 == true then
                v67 = v69
                break
            end

            v67 = nil
        end

        v66 = v67
    end

    return v62 or v66
end

function self.highlightLinkedEntity(_, p44, p45) -- line: 649
    -- upvalues: ColorUtil (copy), make (copy), SoulBrokerConstants (copy), StatefulEntityUtil (copy)
    local EntityUUID = p44:GetAttribute("EntityUUID")
    local v70 = if EntityUUID ~= "" and EntityUUID then StatefulEntityUtil:getGameEntity(EntityUUID) else nil

    return (make("Highlight", {
        Name = "SoulLinkHighlight",
        FillTransparency = 1,
        Parent = v70 or p44,
        OutlineColor = if p45 then ColorUtil.WHITE else SoulBrokerConstants.SOUL_LINK_COLOR
    }))
end

KnitClient.CreateController(self.new())

return nil
