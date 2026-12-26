-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out", "util", "map-util").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SpiritSummonerDisplay = RuntimeLib.import(script, script.Parent, "ui", "spirit-summoner-display").SpiritSummonerDisplay
local SummonStoneItemTimerApp = RuntimeLib.import(script, script.Parent, "ui", "summon-stone-item-timer").SummonStoneItemTimerApp
local v1 = Color3.fromRGB(224, 69, 255)
local v2 = Color3.fromRGB(69, 232, 255)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "SpiritSummonerController"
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
    -- upvalues: AnimationType (copy), BedwarsKit (copy), default2 (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SPIRIT_SUMMONER, {
        sounds = {
            GameSound.SPIRIT_SUMMONING,
            GameSound.ATTACK_SPIRIT_THROW,
            GameSound.HEAL_SPIRIT_THROW,
            GameSound.ATTACK_SPIRIT_APPEAR,
            GameSound.HEAL_SPIRIT_APPEAR,
            GameSound.SPIRIT_DISPEL,
            GameSound.SPIRIT_SUMMONER_CHANGE_AFFINITY
        },
        animations = {
            AnimationType.WIZARD_BALL_CAST,
            AnimationType.USE_GRAVESTONE,
            AnimationType.SPIRIT_FLOATING_IDLE,
            AnimationType.SPIRIT_HEAL,
            AnimationType.SPIRIT_HEAL_ALT,
            AnimationType.ATTACK_SPIRIT_ATTACK,
            AnimationType.HEAL_SPIRIT_ATTACK,
            AnimationType.HEAL_SPIRIT_ATTACK_ALT
        }
    })
    p1.Name = "SpiritSummonerController"
    p1.spiritSummonedRemote = default2.Client:Get("SpiritSummoned")
    p1.spiritDispelledRemote = default2.Client:Get("SpiritDispelled")
    p1.spirits = {}
    p1.playerLastPos = {}
end

function self.onKitLocalActivated(_, p3) -- line: 61
    -- upvalues: KnitClient (copy), src (copy), default (copy), Players (copy), SpiritSummonerDisplay (copy), SummonStoneItemTimerApp (copy)
    local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v5 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v6 = src.mount(src.createElement(SpiritSummonerDisplay), v5)

    p3:GiveTask(function() -- line: 69
        -- upvalues: v6 (copy), src (copy)
        src.unmount(v6)
    end)

    local v7 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(SummonStoneItemTimerApp))

    p3:GiveTask(function() -- line: 74
        -- upvalues: v7 (copy), src (copy)
        src.unmount(v7)
    end)
end

function self.onKitLocalDeactivated(_) -- line: 78
end

function self.onKitReplicationActivated(p5, p6) -- line: 80
    -- upvalues: MapUtil (copy), KnitClient (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKit (copy), SpiritSummonerBalance (copy), SummonedSpiritType (copy), ItemType (copy), default2 (copy)
    local connection = p5.spiritSummonedRemote:Connect(function(p7) -- line: 82
        -- upvalues: p5 (copy)
        p5:spawnSpirit(p7.player, p7.id, p7.type, p7.tier)
    end)
    local connection2 = p5.spiritDispelledRemote:Connect(function(p8) -- line: 85
        -- upvalues: p5 (copy)
        p5:despawnSpirit(p8.player, p8.id)
    end)

    p6:GiveTask(function() -- line: 88
        -- upvalues: connection (copy), connection2 (copy)
        connection:Disconnect()
        connection2:Disconnect()
    end)
    p6:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p9) -- line: 93
        -- upvalues: Players (copy), ItemType (copy)
        if p9:isCancelled() or p9.handItem.itemType ~= ItemType.SPIRIT_STAFF then
            return nil
        end

        local LocalPlayer = Players.LocalPlayer
        local ReadySummonedAttackSpirits = LocalPlayer:GetAttribute("ReadySummonedAttackSpirits")

        if ReadySummonedAttackSpirits == nil then
            ReadySummonedAttackSpirits = 0
        end

        local ReadySummonedHealSpirits = LocalPlayer:GetAttribute("ReadySummonedHealSpirits")

        if ReadySummonedHealSpirits == nil then
            ReadySummonedHealSpirits = 0
        end

        if ReadySummonedAttackSpirits + ReadySummonedHealSpirits <= 0 then
            p9:setCancelled(true)
        end
    end))

    local connection3 = default2.Client:Get("SpiritBeginTravel"):Connect(function(p10) -- line: 116
        -- upvalues: p5 (copy)
        local v8

        for v9, v10 in p5.spirits do
            local _ = v9 - 1

            if (v10.owner == p10.owner and v10.id == p10.id) == true then
                v8 = v10
                break
            end

            v8 = nil
        end

        if not v8 then
            return nil
        end

        v8.instance:PivotTo(CFrame.new(p10.startPos))
        p5:showSpirit(v8)

        if p10.targetEntityInstance then
            p5:moveSpiritToEntity(v8, p10.targetEntityInstance, p10.travelTime)
        elseif p10.targetItemDrop then
            p5:moveSpiritToItem(v8, p10.targetItemDrop, p10.travelTime)
        end
    end)

    p6:GiveTask(function() -- line: 142
        -- upvalues: connection3 (copy)
        connection3:Disconnect()
    end)

    local connection4 = default2.Client:Get("SpiritBeginReturn"):Connect(function(p11) -- line: 146
        -- upvalues: p5 (copy), EntityUtil (copy)
        local v11

        for v12, v13 in p5.spirits do
            local _ = v12 - 1

            if (v13.owner == p11.owner and v13.id == p11.id) == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        if not v11 then
            return nil
        end

        v11.instance:PivotTo(CFrame.new(p11.startPos))
        p5:showSpirit(v11)

        local v14 = EntityUtil:getEntity(p11.owner)

        if v14 ~= nil then
            v14 = v14:getInstance()
        end

        if v14 then
            p5:moveSpiritToEntity(v11, v14, p11.travelTime)
        end
    end)

    p6:GiveTask(function() -- line: 175
        -- upvalues: connection4 (copy)
        connection4:Disconnect()
    end)

    local connection5 = default2.Client:Get("SpiritLaunched"):Connect(function(p12) -- line: 179
        -- upvalues: p5 (copy)
        local v15 = p5:getSpiritById(p12.id)

        if not v15 then
            return nil
        end

        p5:hideSpirit(v15)
    end)

    p6:GiveTask(function() -- line: 186
        -- upvalues: connection5 (copy)
        connection5:Disconnect()
    end)

    local v16 = default2.Client:OnEvent("WormholeUse", function(p13, _, _) -- line: 190
        -- upvalues: p5 (copy), MapUtil (copy), SpiritSummonerBalance (copy)
        local Character = p13.Character

        if not Character then
            return nil
        end

        local v17 = p5:getCharacterCenter(Character)
        local v18 = MapUtil.getOrCreate(p5.playerLastPos, p13, {})

        if not v17 then
            return
        end

        table.insert(v18, 1, v17 + Character:GetPivot().LookVector.Unit * Vector3.new(-2.5, -2.5, -2.5))

        if #v18 > SpiritSummonerBalance.SPIRIT_TRAIL_DISTANCE * (SpiritSummonerBalance.SPIRIT_MAX_TRAIL_COUNT + 1) then
            v18[#v18] = nil
        end
    end)

    p6:GiveTask(function() -- line: 209
        -- upvalues: v16 (copy)
        v16:cancel()
    end)

    local Players2 = Players:GetPlayers()

    local function v20(p16) -- line: 214
        -- upvalues: p5 (copy), p6 (copy), KnitClient (copy), BedwarsKit (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(p16, BedwarsKit.SPIRIT_SUMMONER) then
            return
        end

        local connection = p16:GetAttributeChangedSignal("SpiritSummonerTier"):Connect(function() -- line: 216
            -- upvalues: p16 (copy), p5 (copy)
            for v21, v22 in p5.spirits do
                local _ = v21 - 1

                if v22.owner.UserId == p16.UserId then
                    v22.tier = p16:GetAttribute("SpiritSummonerTier")
                    v22.instance:ScaleTo(p5:getSpiritScale(v22.tier))
                end
            end
        end)

        p6:GiveTask(function() -- line: 228
            -- upvalues: connection (copy)
            connection:Disconnect()
        end)
    end

    for v23, player in Players2 do
        v20(player, v23 - 1, Players2)
    end

    local connection6 = RunService.Heartbeat:Connect(function(p17) -- line: 237
        -- upvalues: p5 (copy), MapUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), SpiritSummonerBalance (copy), SummonedSpiritType (copy)
        for _, player in Players:GetPlayers() do
            if player.Character then
                local v24 = p5:getCharacterCenter(player.Character)
                local v25 = MapUtil.getOrCreate(p5.playerLastPos, player, {})

                if v24 then
                    local v26 = v24 + player.Character:GetPivot().LookVector.Unit * Vector3.new(-2.5, -2.5, -2.5)

                    if #v25 == 0 or v25[1] ~= v26 then
                        table.insert(v25, 1, v26)

                        if #v25 > SpiritSummonerBalance.SPIRIT_TRAIL_DISTANCE * (SpiritSummonerBalance.SPIRIT_MAX_TRAIL_COUNT + 1) then
                            v25[#v25] = nil
                        end
                    end
                end
            end
        end

        for _, v27 in p5.spirits do
            if v27.travel.active then
                v27.travel.elapsedTime += p17

                if v27.targetEntityInstance and not v27.travel.item then
                    v27.travel.destPos = p5:getEntityDestPos(v27).Position
                end

                local v28 = v27.travel.elapsedTime / v27.travel.duration
                local v29 = v27.travel.startPos:Lerp(v27.travel.destPos, v28)

                v27.instance:PivotTo(CFrame.lookAt(v29, v27.travel.destPos))

                if v27.travel.elapsedTime >= v27.travel.duration then
                    v27.travel.active = false
                end

                if v27.animation.animator then
                    if v27.animation.attackAnimationTrack then
                        local attackAnimationTrack = v27.animation.attackAnimationTrack

                        if attackAnimationTrack ~= nil then
                            attackAnimationTrack:Stop()
                        end

                        local attackAnimationTrack2 = v27.animation.attackAnimationTrack

                        if attackAnimationTrack2 ~= nil then
                            attackAnimationTrack2:Destroy()
                        end

                        v27.animation.attackAnimationTrack = nil
                    end

                    if v27.animation.healAnimationTrack then
                        local healAnimationTrack = v27.animation.healAnimationTrack

                        if healAnimationTrack ~= nil then
                            healAnimationTrack:Stop()
                        end

                        local healAnimationTrack2 = v27.animation.healAnimationTrack

                        if healAnimationTrack2 ~= nil then
                            healAnimationTrack2:Destroy()
                        end

                        v27.animation.healAnimationTrack = nil
                    end
                end

                if v27.animation.animator and not v27.animation.floatAnimationTrack then
                    v27.animation.floatAnimationTrack = GameAnimationUtil:playAnimation(v27.animation.animator, AnimationType.SPIRIT_FLOATING_IDLE, {
                        looped = true
                    })
                end
            else
                local v30 = EntityUtil:getPlayerFromEntityInstance(v27.targetEntityInstance)

                if v30 and v30 == v27.owner then
                    p5:setSpiritFollowPosition(v27)

                    local v31 = p5:getCharacterCenter(v27.targetEntityInstance) or v27.targetEntityInstance:GetPivot().Position
                    local v32 = Vector3.new(0, v27.instance:GetPivot().Position.Y, 0)
                    local v33 = v31 * Vector3.new(1, 0, 1) + v32

                    v27.instance:PivotTo(CFrame.lookAt(v27.instance:GetPivot().Position, v33))
                    v27.floatDelta += p17
                    v27.instance:PivotTo(v27.instance:GetPivot() + Vector3.new(0, math.sin(v27.floatDelta * 2 + 6.283185307179586) * 0.8, 0))

                    if v27.animation.animator then
                        if v27.animation.attackAnimationTrack then
                            local attackAnimationTrack = v27.animation.attackAnimationTrack

                            if attackAnimationTrack ~= nil then
                                attackAnimationTrack:Stop()
                            end

                            local attackAnimationTrack2 = v27.animation.attackAnimationTrack

                            if attackAnimationTrack2 ~= nil then
                                attackAnimationTrack2:Destroy()
                            end

                            v27.animation.attackAnimationTrack = nil
                        end

                        if v27.animation.healAnimationTrack then
                            local healAnimationTrack = v27.animation.healAnimationTrack

                            if healAnimationTrack ~= nil then
                                healAnimationTrack:Stop()
                            end

                            local healAnimationTrack2 = v27.animation.healAnimationTrack

                            if healAnimationTrack2 ~= nil then
                                healAnimationTrack2:Destroy()
                            end

                            v27.animation.healAnimationTrack = nil
                        end
                    end

                    if v27.animation.animator and not v27.animation.floatAnimationTrack then
                        v27.animation.floatAnimationTrack = GameAnimationUtil:playAnimation(v27.animation.animator, AnimationType.SPIRIT_FLOATING_IDLE, {
                            looped = true
                        })
                    end
                else
                    v27.elapsedTime += p17
                    v27.instance:PivotTo(p5:getEntityDestPos(v27))

                    if v27.animation.animator and v27.animation.floatAnimationTrack then
                        local floatAnimationTrack = v27.animation.floatAnimationTrack

                        if floatAnimationTrack ~= nil then
                            floatAnimationTrack:Stop()
                        end

                        local floatAnimationTrack2 = v27.animation.floatAnimationTrack

                        if floatAnimationTrack2 ~= nil then
                            floatAnimationTrack2:Destroy()
                        end

                        v27.animation.floatAnimationTrack = nil
                    end

                    local v36 = EntityUtil:getEntity(v27.owner)
                    local v37 = EntityUtil:getEntity(v27.targetEntityInstance)

                    if v37 and v27.animation.animator then
                        if (if v36 == nil then v36 else v36:canAttack(v37)) and not v27.animation.attackAnimationTrack then
                            v27.animation.attackAnimationTrack = GameAnimationUtil:playAnimation(v27.animation.animator, if v27.type == SummonedSpiritType.ATTACK then AnimationType.ATTACK_SPIRIT_ATTACK else AnimationType.HEAL_SPIRIT_ATTACK, {
                                looped = true
                            })

                            if v27.animation.healAnimationTrack then
                                local healAnimationTrack = v27.animation.healAnimationTrack

                                if healAnimationTrack ~= nil then
                                    healAnimationTrack:Stop()
                                end

                                local healAnimationTrack2 = v27.animation.healAnimationTrack

                                if healAnimationTrack2 ~= nil then
                                    healAnimationTrack2:Destroy()
                                end

                                v27.animation.healAnimationTrack = nil
                            end
                        else
                            if v36 ~= nil then
                                v36 = v36:canAttack(v37)
                            end

                            if not v36 and not v27.animation.healAnimationTrack then
                                v27.animation.healAnimationTrack = GameAnimationUtil:playAnimation(v27.animation.animator, AnimationType.SPIRIT_HEAL, {
                                    looped = true
                                })

                                if v27.animation.attackAnimationTrack then
                                    local attackAnimationTrack = v27.animation.attackAnimationTrack

                                    if attackAnimationTrack ~= nil then
                                        attackAnimationTrack:Stop()
                                    end

                                    local attackAnimationTrack2 = v27.animation.attackAnimationTrack

                                    if attackAnimationTrack2 ~= nil then
                                        attackAnimationTrack2:Destroy()
                                    end

                                    v27.animation.attackAnimationTrack = nil
                                end
                            end
                        end
                    end
                end
            end
        end
    end)

    p6:GiveTask(function() -- line: 427
        -- upvalues: connection6 (copy)
        connection6:Disconnect()
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 431
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 433
end

function self.onAbilityUsed(_, p23, p24) -- line: 435
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    if p24:isCancelled() then
        return nil
    end

    local v39 = p23 == Players.LocalPlayer.Character
    local uma = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p23)].uma
    local ability = p24.ability

    if ability == AbilityId.CHANGE_SPIRIT_AFFINITY then
        if v39 then
            AudioManager:playAudio(GameSound.SPIRIT_SUMMONER_CHANGE_AFFINITY, {
                position = nil,
                category = AudioCategory.EFFECTS
            })
        end
    elseif ability == AbilityId.SUMMON_ATTACK_SPIRIT or ability == AbilityId.SUMMON_HEAL_SPIRIT then
        AudioManager:playAudio(if uma then uma.spiritSummonedSound else GameSound.SPIRIT_SUMMONING, {
            position = if p24.userCharacter == Players.LocalPlayer.Character then nil else p24.userCharacter:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })

        if v39 then
            AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
                looped = false
            })
        end
    end
end

function self.KnitStart(p25) -- line: 477
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p25)
end

function self.spawnSpirit(p26, p27, p28, p29, p30) -- line: 480
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), scalePart (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), SummonedSpiritType (copy), GameSound (copy), EffectUtil (copy), v1 (copy), v2 (copy)
    local uma = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p27)].uma
    local clone = if uma then if p29 == SummonedSpiritType.ATTACK then uma.attackSpirit:Clone() else uma.healSpirit:Clone() elseif p29 == SummonedSpiritType.ATTACK then ReplicatedStorage.Assets.Misc.AttackSpirit:Clone() else ReplicatedStorage.Assets.Misc.HealSpirit:Clone()
    local v43 = if p29 == SummonedSpiritType.ATTACK then v1 else v2

    clone:ScaleTo(p26:getSpiritScale(p30))

    local Descendants = clone:GetDescendants()

    local function v44(p31) -- line: 492
        -- upvalues: p27 (copy), CollectionService (copy), Players (copy)
        if p27 == Players.LocalPlayer then
            p31:SetAttribute("FirstPersonVisible", false)
            CollectionService:AddTag(p31, "FirstPersonHidden")
        end

        if p31:IsA("BasePart") then
            p31:SetAttribute("InitialTransparency", p31.Transparency)
        elseif p31:IsA("MeshPart") then
            p31:SetAttribute("InitialTransparency", p31.Transparency)
        elseif p31:IsA("Part") then
            p31:SetAttribute("InitialTransparency", p31.Transparency)
        end
    end

    for v45, v46 in Descendants do
        v44(v46, v45 - 1, Descendants)
    end

    local v49 = Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(0, 2))

    if not p27.Character then
        return nil
    end

    clone.Parent = Workspace

    local AnimationController = clone:FindFirstChild("AnimationController")

    if AnimationController ~= nil then
        AnimationController = AnimationController:FindFirstChild("Animator")
    end

    local v50 = EntityUtil:getEntity(p27)

    if v50 ~= nil then
        v50 = v50:getInstance()
    end

    if not v50 then
        return nil
    end

    local t5 = {
        elapsedTime = 0,
        circlingRadius = 5,
        speedMultiplier = 1,
        floatDelta = 0,
        id = p28,
        type = p29,
        tier = p30,
        instance = clone,
        owner = p27,
        targetEntityInstance = v50,
        offset = v49,
        animation = {
            floatAnimationTrack = nil,
            attackAnimationTrack = nil,
            healAnimationTrack = nil,
            animator = AnimationController
        },
        travel = {
            active = false,
            elapsedTime = 0,
            startPos = Vector3.new(0, 0, 0),
            destPos = Vector3.new(0, 0, 0),
            duration = 0,
            item = false
        }
    }

    table.insert(p26.spirits, t5)

    local v51 = p26:setSpiritFollowPosition(t5)
    local clone2 = ReplicatedStorage.Assets.Effects.SpiritSummonEffect:Clone()

    scalePart(clone2, 0.5)

    for v52, descendant in (clone2:GetDescendants()) do
        local _ = v52 - 1

        if descendant:IsA("ParticleEmitter") then
            descendant.Color = ColorSequence.new(v43)
        end
    end

    clone2.Parent = Workspace
    clone2:PivotTo(v51)
    EffectUtil:playEffects({
        clone2
    }, nil, {
        disableEffectsAfterSec = 0.1
    })
    task.delay(0.5, function() -- line: 569
        -- upvalues: clone2 (copy)
        clone2:Destroy()
    end)

    local v53 = if uma then if p29 == SummonedSpiritType.ATTACK then uma.attackSpiritAppearSound else uma.healSpiritAppearSound elseif p29 == SummonedSpiritType.ATTACK then GameSound.ATTACK_SPIRIT_APPEAR else GameSound.HEAL_SPIRIT_APPEAR

    if p27 == Players.LocalPlayer then
        AudioManager:playAudio(v53, {
            position = nil,
            category = AudioCategory.EFFECTS
        })
    elseif p27.Character then
        local Character = p27.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        local t6 = {
            position = Character
        }

        t6.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v53, t6)
    end

    return t5
end

function self.despawnSpirit(p32, p33, p34) -- line: 599
    -- upvalues: AudioManager (copy), scalePart (copy), ReplicatedStorage (copy), Workspace (copy), SummonedSpiritType (copy), GameSound (copy), EffectUtil (copy), v1 (copy), v2 (copy)
    local n1 = -1

    for v54, v55 in p32.spirits do
        local _ = v54 - 1

        if (v55.owner == p33 and v55.id == p34) == true then
            n1 = v54 - 1
            break
        end
    end

    if n1 == -1 then
        return nil
    end

    local v56 = p32.spirits[n1 + 1]

    if v56 ~= nil then
        v56.instance:Destroy()
    end

    table.remove(p32.spirits, n1 + 1)

    local v57 = if v56.type == SummonedSpiritType.ATTACK then v1 else v2
    local clone = ReplicatedStorage.Assets.Effects.SpiritDispelEffect:Clone()

    scalePart(clone, 0.5)

    for v58, descendant in (clone:GetDescendants()) do
        local _ = v58 - 1

        if descendant:IsA("ParticleEmitter") then
            descendant.Color = ColorSequence.new(v57)
        end
    end

    clone.Parent = Workspace
    clone:PivotTo(v56.instance:GetPivot())
    EffectUtil:playEffects({
        clone
    }, nil)
    task.delay(1, function() -- line: 639
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    AudioManager:playAudio(GameSound.SPIRIT_DISPEL, {
        position = v56.instance:GetPivot().Position
    })
end

function self.moveSpiritToEntity(_, p36, p37, p38) -- line: 647
    p36.travel.active = true
    p36.travel.duration = p38
    p36.travel.elapsedTime = 0
    p36.travel.startPos = p36.instance:GetPivot().Position
    p36.travel.destPos = p37:GetPivot().Position
    p36.targetEntityInstance = p37
    p36.travel.item = false
end

function self.moveSpiritToItem(_, p40, p41, p42) -- line: 656
    p40.travel.active = true
    p40.travel.duration = p42
    p40.travel.elapsedTime = 0
    p40.travel.startPos = p40.instance:GetPivot().Position
    p40.travel.destPos = p41:GetPivot().Position
    p40.travel.item = true
end

function self.getCharacterCenter(_, p44) -- line: 664
    if not p44.PrimaryPart then
        return nil
    end

    local Humanoid = p44:FindFirstChildWhichIsA("Humanoid")
    local v59 = if Humanoid then Humanoid.HipHeight else 0

    return p44.PrimaryPart.Position + Vector3.new(0, -1 * (v59 + p44.PrimaryPart.Size.Y / 2), 0) + Vector3.new(0, 2.5, 0)
end

function self.setSpiritFollowPosition(p45, p46) -- line: 680
    -- upvalues: MapUtil (copy), SpiritSummonerBalance (copy)
    local v61 = MapUtil.getOrCreate(p45.playerLastPos, p46.owner, {})[(p46.id % SpiritSummonerBalance.SPIRIT_MAX_TRAIL_COUNT + 1) * SpiritSummonerBalance.SPIRIT_TRAIL_DISTANCE + 1]

    if v61 then
        p46.instance:PivotTo(CFrame.new(v61) * CFrame.new(p46.offset))
    end

    return p46.instance:GetPivot()
end

function self.getSpiritById(p47, p48) -- line: 696
    for v62, v63 in p47.spirits do
        local _ = v62 - 1

        if v63.id == p48 == true then
            return v63
        end
    end

    return nil
end

function self.hideSpirit(_, p50) -- line: 712
    local Descendants = p50.instance:GetDescendants()

    local function v64(p51) -- line: 714
        if p51:IsA("BasePart") or p51:IsA("MeshPart") or p51:IsA("Part") then
            p51.Transparency = 1
        elseif p51:IsA("Trail") then
            p51.Enabled = false
        end
    end

    for v65, v66 in Descendants do
        local _ = v65 - 1

        if v66:IsA("BasePart") or v66:IsA("MeshPart") or v66:IsA("Part") then
            v66.Transparency = 1
        elseif v66:IsA("Trail") then
            v66.Enabled = false
        end
    end
end

function self.showSpirit(_, p53) -- line: 725
    local Descendants = p53.instance:GetDescendants()

    local function v67(p54) -- line: 727
        if not (p54:IsA("BasePart") or p54:IsA("MeshPart") or p54:IsA("Part")) then
            if p54:IsA("Trail") then
                p54.Enabled = true
            end
        else
            local InitialTransparency = p54:GetAttribute("InitialTransparency")

            p54.Transparency = if InitialTransparency == nil then 0 else InitialTransparency
        end
    end

    for v68, v69 in Descendants do
        v67(v69, v68 - 1, Descendants)
    end
end

function self.getEntityDestPos(p55, p56) -- line: 742
    local v70 = p55:getCharacterCenter(p56.targetEntityInstance) or Vector3.new(0, 0, 0)
    local circlingRadius = p56.circlingRadius

    if circlingRadius == nil then
        circlingRadius = 300
    end

    local v75 = v70 + Vector3.new(math.sin((p56.elapsedTime + p56.id * 8) / 1) * circlingRadius, 0, math.cos((p56.elapsedTime + p56.id * 8) / 1) * circlingRadius)

    return CFrame.lookAt(v75, v70)
end

function self.getSpiritScale(_, p58) -- line: 754
    return 0.5 + 0.1 * p58
end

KnitClient.CreateController(self.new())

return nil
