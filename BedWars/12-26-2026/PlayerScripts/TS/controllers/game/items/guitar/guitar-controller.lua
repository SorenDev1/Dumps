-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CollectionTagAdded, GameQueryUtil, MobileTouchType = out.AudioCategory, out.CollectionTagAdded, out.GameQueryUtil, out.MobileTouchType
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Debris, Players, ReplicatedStorage = services.CollectionService, services.Debris, services.Players, services.ReplicatedStorage
local RunService, TweenService, Workspace = services.RunService, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local MelodyKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "melody", "melody-kit-balance").MelodyKitBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "GuitarController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 49
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GuitarController"
    p1.maid = Maid.new()
    p1.playingMaid = Maid.new()
    p1.lastClickTime = -1
    p1.playing = false
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), CollectionTagAdded (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:WaitFor("GuitarHeal"):andThen(function(p3) -- line: 60
        -- upvalues: p2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        p3:Connect(function(p4) -- line: 61
            -- upvalues: p2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
            local PrimaryPart = p4.sourceEntity.PrimaryPart
            local PrimaryPart2 = p4.targetEntity.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2:FindFirstChild("RootRigAttachment")
            end

            local v3 = p4.sourceEntity:FindFirstChild(ItemType.GUITAR)

            if v3 ~= nil then
                v3 = v3:FindFirstChild("Handle")

                if v3 ~= nil then
                    v3 = v3:FindFirstChild("HealBeamAttachment")
                end
            end

            if not (PrimaryPart2 and v3 and PrimaryPart) then
                return
            end

            local v4 = p4.sourceEntity == Players.LocalPlayer.Character
            local v6 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p4.sourceEntity)]

            if not v4 then
                local melody = v6.melody

                if melody ~= nil then
                    melody = melody.guitarHealSound
                end

                if melody == nil then
                    melody = GameSound.GUITAR_HEAL_1
                end

                AudioManager:playAudio(melody, {
                    volumeMultiplier = 1.4,
                    position = PrimaryPart.Position,
                    category = AudioCategory.EFFECTS
                })
            end

            local v7 = make("Part", {
                Size = Vector3.new(1, 1, 1),
                Transparency = 1,
                Anchored = true,
                CanCollide = false,
                CFrame = PrimaryPart.CFrame,
                Parent = Workspace.CurrentCamera
            })

            GameQueryUtil:setQueryIgnored(v7, true)

            local v8 = ReplicatedStorage:WaitForChild("Assets", 10)

            if not v8 then
                default.Warn("GuitarController: \"Assets\" did not appear under " .. ReplicatedStorage:GetFullName())
                v7:Destroy()

                return nil
            end

            local v9 = v8:WaitForChild("Effects", 3)

            if not v9 then
                default.Warn("GuitarController: \"Effects\" did not appear under " .. v8:GetFullName())
                v7:Destroy()

                return nil
            end

            local v10 = v9:WaitForChild("GuitarHeal", 3)

            if not v10 then
                default.Warn("GuitarController: \"GuitarHeal\" did not appear under " .. v9:GetFullName())
                v7:Destroy()

                return nil
            end

            local clone = v10:Clone()
            local melody = v6.melody

            if melody ~= nil then
                melody = melody.particleColor
            end

            if melody then
                clone.Color = v6.melody.particleColor
            end

            clone.Parent = v7

            local v11 = Maid.new()

            v11:GiveTask(function() -- line: 134
                -- upvalues: v7 (copy), clone (copy), p2 (copy), RuntimeLib (copy)
                clone.Enabled = false
                RuntimeLib.Promise.delay(p2:getVisualPlayingTime()):andThen(function() -- line: 137
                    -- upvalues: v7 (copy)
                    v7:Destroy()
                end)
            end)

            local v12 = tick()

            v11:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 144
                -- upvalues: PrimaryPart2 (ref), v3 (ref), v7 (copy), v11 (copy), v12 (copy)
                local v14 = math.min(1, (tick() - v12) / 0.8)

                v7.CFrame = v3.WorldCFrame:Lerp(PrimaryPart2.WorldCFrame, v14)

                if v14 == 1 then
                    v11:DoCleaning()
                end
            end))

            local v16 = make("Beam", {
                TextureSpeed = 10,
                Width0 = 0,
                Width1 = 0,
                FaceCamera = true,
                Attachment0 = v3,
                Attachment1 = PrimaryPart2,
                Color = clone.Color,
                Parent = Workspace.CurrentCamera
            })

            TweenService:Create(v16, TweenInfo.new(0.2), {
                Width0 = 0.35,
                Width1 = 0.35
            }):Play()
            RuntimeLib.Promise.defer(function() -- line: 167
                -- upvalues: v16 (copy), Debris (copy), TweenService (copy)
                task.wait(0.2)
                TweenService:Create(v16, TweenInfo.new(0.4), {
                    Width0 = 0,
                    Width1 = 0
                }):Play()
                Debris:AddItem(v16, 1)
            end)
        end)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p6) -- line: 179
        -- upvalues: p2 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        if p6.userCharacter ~= Players.LocalPlayer.Character or p6.ability ~= AbilityId.MELODY_HEAL then
            return nil
        end

        local extra = p6.extra
        local v17 = true

        if extra == 0 then
        elseif extra ~= extra or extra == "" then
        elseif extra then
            if not p2.playing then
                p2:startPlaying()
            end

            v17 = false
        end

        if v17 then
            return nil
        end

        local v18 = tick()

        p2.lastClickTime = v18

        local v19 = RuntimeLib.Promise.delay(p2:getVisualPlayingTime()):andThen(function() -- line: 196
            -- upvalues: v18 (copy), p2 (copy)
            if p2.lastClickTime == v18 then
                p2:stopPlaying()
            end
        end)

        p2.playingMaid:GiveTask(function() -- line: 202
            -- upvalues: v19 (copy)
            v19:cancel()
        end)
        p2.predictedHeal = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_HEAL)

        local melody = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p6.userCharacter)].melody

        if melody ~= nil then
            melody = melody.guitarHealSound
        end

        if melody == nil then
            melody = GameSound.GUITAR_HEAL_1
        end

        AudioManager:playAudio(melody, {
            category = AudioCategory.EFFECTS
        })
    end)
    CollectionTagAdded("GuitarPlaying", function(p7) -- line: 220
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), TweenService (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local v21 = Maid.new()
        local PrimaryPart = p7.PrimaryPart

        if not PrimaryPart then
            return v21
        end

        local v22 = p7 == Players.LocalPlayer.Character
        local GUITAR_LOOP = GameSound.GUITAR_LOOP
        local v24 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p7)]

        if v24.melody then
            GUITAR_LOOP = v24.melody.guitarLoopSound
        end

        local t4 = {}

        if v22 then
            PrimaryPart = nil
            t4.position = nil
        else
            t4.position = PrimaryPart.Position
        end

        t4.parent = PrimaryPart
        t4.volumeMultiplier = v22 and 1 or 1.4
        t4.category = AudioCategory.EFFECTS

        local v25 = AudioManager:playAudioPlayer(GUITAR_LOOP, t4)

        if v25 then
            v25.TimePosition = tick() % v25.TimeLength
            v25.Looping = true
            v21:GiveTask(function() -- line: 243
                -- upvalues: v25 (copy), RuntimeLib (copy), TweenService (copy)
                TweenService:Create(v25, TweenInfo.new(0.4), {
                    Volume = 0
                }):Play()
                RuntimeLib.Promise.delay(0.4):andThen(function() -- line: 248
                    -- upvalues: v25 (copy)
                    v25:Stop()
                end)
            end)
        end

        v21:GiveTask(CollectionService:GetInstanceRemovedSignal("GuitarPlaying"):Connect(function(p8) -- line: 254
            -- upvalues: p7 (copy), v21 (copy)
            if p8 == p7 then
                v21:DoCleaning()
            end
        end))
    end)
end

function self.isRelevantItem(_, p10) -- line: 261
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.GUITAR
end

function self.onEnable(p11, _) -- line: 264
    -- upvalues: Flamework (copy), MobileTouchType (copy), AbilityId (copy), AbilityMeta (copy)
    local v26 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "guitar-click",
        boundFunction = function(_, p14, _) -- boundFunction | line: 269
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p14 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.MELODY_HEAL)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 277
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.MELODY_HEAL)
            end
        }
    })

    p11.maid:GiveTask(v26)

    local maid = p11.maid
    local v27 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local MELODY_HEAL = AbilityId.MELODY_HEAL
    local t5 = {}

    for v28, v29 in AbilityMeta[AbilityId.MELODY_HEAL].triggerConfig do
        t5[v28] = v29
    end

    t5.getExtraData = function() -- line: 290
        -- upvalues: p11 (copy)
        return p11:getHealTarget()
    end

    t5.onPredictionResult = function(p16) -- line: 293
        -- upvalues: p11 (copy)
        if not p16 and p11.playing then
            p11:stopPlaying()
        end

        p11.predictedHeal = nil
    end

    maid:GiveTask(v27:enableAbility(MELODY_HEAL, t5):expect())
end

function self.onDisable(p17) -- line: 320
    p17:stopPlaying()
    p17.maid:DoCleaning()
end

function self.startPlaying(p18) -- line: 324
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    p18.playing = true

    local v30 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_PLAY, {
        looped = true
    })

    if v30 then
        p18.playingMaid:GiveTask(function() -- line: 330
            -- upvalues: v30 (copy)
            v30:Stop()
        end)
    end
end

function self.stopPlaying(p19) -- line: 335
    -- upvalues: default2 (copy)
    p19.playing = false

    local predictedHeal = p19.predictedHeal

    if predictedHeal ~= nil then
        predictedHeal:Stop()
    end

    p19.predictedHeal = nil
    p19.playingMaid:DoCleaning()
    task.spawn(function() -- line: 343
        -- upvalues: default2 (copy)
        default2.Client:Get("StopPlayingGuitar"):SendToServer()
    end)
end

function self.getHealTarget(_) -- line: 347
    -- upvalues: Players (copy), EntityUtil (copy), MelodyKitBalance (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v31 = EntityUtil:getEntity(Players.LocalPlayer)

    if not (Character and v31) then
        return nil
    end

    local CharacterPosition = Character.Position
    local v32 = EntityUtil:getEntityTeamId(v31)

    if v32 == nil then
        return nil
    end

    local v33 = EntityUtil:getAliveEntityInstances()

    local function v34(p21) -- line: 361
        -- upvalues: Players (copy)
        return p21 ~= Players.LocalPlayer.Character
    end

    local t6 = {}
    local n1 = 0

    for v35, v36 in v33 do
        local _ = v35 - 1

        if v36 ~= Players.LocalPlayer.Character == true then
            n1 += 1
            t6[n1] = v36
        end
    end

    local function v37(p22) -- line: 374
        -- upvalues: EntityUtil (copy)
        return EntityUtil:getEntity(p22)
    end

    local t7 = {}
    local n2 = 0

    for v38, v39 in t6 do
        local _ = v38 - 1
        local v40 = EntityUtil:getEntity(v39)

        if v40 ~= nil then
            n2 += 1
            t7[n2] = v40
        end
    end

    local t8 = {}
    local n3 = 0

    for v41, v42 in t7 do
        local _ = v41 - 1

        if (v42:getInstance().PrimaryPart and (v42:getInstance():GetPrimaryPartCFrame().Position - CharacterPosition).Magnitude <= MelodyKitBalance.HEAL_TARGET_RANGE) == true then
            n3 += 1
            t8[n3] = v42
        end
    end

    local function v43(p23) -- line: 401
        -- upvalues: EntityUtil (copy)
        return EntityUtil:entityReceivesHealingAsPlayer(p23)
    end

    local t9 = {}
    local n4 = 0

    for v44, v45 in t8 do
        local _ = v44 - 1

        if EntityUtil:entityReceivesHealingAsPlayer(v45) == true then
            n4 += 1
            t9[n4] = v45
        end
    end

    local t10 = {}
    local n5 = 0

    for v46, v47 in t9 do
        local _ = v46 - 1

        if EntityUtil:getEntityTeamId(v47) == v32 == true then
            n5 += 1
            t10[n5] = v47
        end
    end

    local function v48(p24) -- line: 427
        return p24:isAlive()
    end

    local t11 = {}
    local n6 = 0

    for v49, v50 in t10 do
        local _ = v49 - 1

        if v50:isAlive() == true then
            n6 += 1
            t11[n6] = v50
        end
    end

    local function v51(p25) -- line: 440
        return p25:getInstance():GetAttribute("StyxGhostState") ~= true
    end

    local t12 = {}
    local n7 = 0

    for v52, v53 in t11 do
        local _ = v52 - 1

        if v51(v53) == true then
            n7 += 1
            t12[n7] = v53
        end
    end

    local function v54(p26) -- line: 453
        local v55 = p26:getMaxHealth()

        if v55 == nil then
            v55 = 0
        end

        return v55 > 0
    end

    local t13 = {}
    local n8 = 0

    for v56, v57 in t12 do
        local _ = v56 - 1
        local v58 = v57:getMaxHealth()

        if v58 == nil then
            v58 = 0
        end

        if v58 > 0 == true then
            n8 += 1
            t13[n8] = v57
        end
    end

    local function v59(p27, p28) -- line: 470
        return p27:getHealthPercent() < p28:getHealthPercent()
    end

    table.sort(t13, v59)

    local v60 = t13[1]

    if v60 ~= nil then
        v60 = v60:getInstance()
    end

    return v60
end

function self.getCooldown(_) -- line: 483
    -- upvalues: ClientSyncEvents (copy), MelodyKitBalance (copy)
    local HEAL_COOLDOWN = MelodyKitBalance.HEAL_COOLDOWN

    return ClientSyncEvents.ItemCooldownModifierCheck:fire(HEAL_COOLDOWN).cooldown
end

function self.getVisualPlayingTime(p30) -- line: 488
    -- upvalues: MelodyKitBalance (copy)
    return p30:getCooldown() + MelodyKitBalance.VISUAL_PLAYING_ADDED_TIME
end

KnitClient.CreateController(self.new())

return nil
