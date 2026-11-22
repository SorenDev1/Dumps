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
    p1.lastHealTime = -1
end

function self.KnitStart(p2) -- line: 58
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), CollectionTagAdded (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), MelodyKitBalance (copy), ItemType (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:WaitFor("GuitarHeal"):andThen(function(p3) -- line: 61
        -- upvalues: p2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        p3:Connect(function(p4) -- line: 62
            -- upvalues: p2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Debris (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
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

            if v4 then
                GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_HEAL)
            end

            local GUITAR_HEAL_1 = GameSound.GUITAR_HEAL_1
            local v6 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p4.sourceEntity)]

            if v6.melody then
                GUITAR_HEAL_1 = v6.melody.guitarHealSound
            end

            AudioManager:playAudio(GUITAR_HEAL_1, {
                position = if v4 then nil else PrimaryPart.Position,
                volumeMultiplier = v4 and 1 or 1.4,
                category = AudioCategory.EFFECTS
            })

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
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), MelodyKitBalance (copy)
        if p6.userCharacter ~= Players.LocalPlayer.Character or p6.ability ~= AbilityId.MELODY_HEAL then
            return nil
        end

        if not p2.playing then
            p2:startPlaying()
        end

        local v17 = tick()

        p2.lastClickTime = v17

        local v18 = RuntimeLib.Promise.delay(p2:getVisualPlayingTime()):andThen(function() -- line: 192
            -- upvalues: v17 (copy), p2 (copy)
            if p2.lastClickTime == v17 then
                p2:stopPlaying()
            end
        end)

        p2.playingMaid:GiveTask(function() -- line: 198
            -- upvalues: v18 (copy)
            v18:cancel()
        end)

        local HEAL_COOLDOWN = MelodyKitBalance.HEAL_COOLDOWN

        if ClientSyncEvents.ItemCooldownModifierCheck:fire(HEAL_COOLDOWN).cooldown < tick() - p2.lastHealTime then
            p2:performHeal()
        end
    end)
    CollectionTagAdded("GuitarPlaying", function(p7) -- line: 207
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), TweenService (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local v19 = Maid.new()
        local PrimaryPart = p7.PrimaryPart

        if not PrimaryPart then
            return v19
        end

        local v20 = p7 == Players.LocalPlayer.Character
        local GUITAR_LOOP = GameSound.GUITAR_LOOP
        local v22 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p7)]

        if v22.melody then
            GUITAR_LOOP = v22.melody.guitarLoopSound
        end

        local t5 = {}

        if v20 then
            PrimaryPart = nil
            t5.position = nil
        else
            t5.position = PrimaryPart.Position
        end

        t5.parent = PrimaryPart
        t5.volumeMultiplier = v20 and 1 or 1.4
        t5.category = AudioCategory.EFFECTS

        local v23 = AudioManager:playAudioPlayer(GUITAR_LOOP, t5)

        if v23 then
            v23.TimePosition = tick() % v23.TimeLength
            v23.Looping = true
            v19:GiveTask(function() -- line: 230
                -- upvalues: v23 (copy), RuntimeLib (copy), TweenService (copy)
                TweenService:Create(v23, TweenInfo.new(0.4), {
                    Volume = 0
                }):Play()
                RuntimeLib.Promise.delay(0.4):andThen(function() -- line: 235
                    -- upvalues: v23 (copy)
                    v23:Stop()
                end)
            end)
        end

        v19:GiveTask(CollectionService:GetInstanceRemovedSignal("GuitarPlaying"):Connect(function(p8) -- line: 241
            -- upvalues: p7 (copy), v19 (copy)
            if p8 == p7 then
                v19:DoCleaning()
            end
        end))
    end)
end

function self.isRelevantItem(_, p10) -- line: 248
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.GUITAR
end

function self.onEnable(p11, _) -- line: 251
    -- upvalues: Flamework (copy), MobileTouchType (copy), AbilityId (copy), AbilityMeta (copy)
    local v24 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "guitar-click",
        boundFunction = function(_, p14, _) -- boundFunction | line: 256
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p14 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.MELODY_HEAL)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 264
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.MELODY_HEAL)
            end
        }
    })

    p11.maid:GiveTask(v24)
    p11.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MELODY_HEAL, AbilityMeta[AbilityId.MELODY_HEAL].triggerConfig):expect())
end

function self.onDisable(p16) -- line: 291
    p16:stopPlaying()
    p16.maid:DoCleaning()
end

function self.startPlaying(p17) -- line: 295
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    p17.playing = true

    local v25 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GUITAR_PLAY, {
        looped = true
    })

    if v25 then
        p17.playingMaid:GiveTask(function() -- line: 301
            -- upvalues: v25 (copy)
            v25:Stop()
        end)
    end
end

function self.stopPlaying(p18) -- line: 306
    -- upvalues: default2 (copy)
    p18.playing = false
    p18.playingMaid:DoCleaning()
    task.spawn(function() -- line: 309
        -- upvalues: default2 (copy)
        default2.Client:Get("StopPlayingGuitar"):SendToServer()
    end)
end

function self.performHeal(p19) -- line: 313
    -- upvalues: Players (copy), EntityUtil (copy), MelodyKitBalance (copy), default2 (copy)
    p19.lastHealTime = tick()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v26 = EntityUtil:getEntity(Players.LocalPlayer)
    local v27

    if Character and v26 then
        local CharacterPosition = Character.Position
        local v28 = EntityUtil:getEntityTeamId(v26)

        if v28 == nil then
            return nil
        end

        local v29 = EntityUtil:getAliveEntityInstances()

        local function v30(p20) -- line: 329
            -- upvalues: Players (copy)
            return p20 ~= Players.LocalPlayer.Character
        end

        local t6 = {}
        local n1 = 0

        for v31, v32 in v29 do
            local _ = v31 - 1

            if v32 ~= Players.LocalPlayer.Character == true then
                n1 += 1
                t6[n1] = v32
            end
        end

        local function v33(p21) -- line: 342
            -- upvalues: EntityUtil (copy)
            return EntityUtil:getEntity(p21)
        end

        local t7 = {}
        local n2 = 0

        for v34, v35 in t6 do
            local _ = v34 - 1
            local v36 = EntityUtil:getEntity(v35)

            if v36 ~= nil then
                n2 += 1
                t7[n2] = v36
            end
        end

        local t8 = {}
        local n3 = 0

        for v37, v38 in t7 do
            local _ = v37 - 1

            if (v38:getInstance().PrimaryPart and (v38:getInstance():GetPrimaryPartCFrame().Position - CharacterPosition).Magnitude <= MelodyKitBalance.HEAL_TARGET_RANGE) == true then
                n3 += 1
                t8[n3] = v38
            end
        end

        local function v39(p22) -- line: 369
            -- upvalues: EntityUtil (copy)
            return EntityUtil:entityReceivesHealingAsPlayer(p22)
        end

        local t9 = {}
        local n4 = 0

        for v40, v41 in t8 do
            local _ = v40 - 1

            if EntityUtil:entityReceivesHealingAsPlayer(v41) == true then
                n4 += 1
                t9[n4] = v41
            end
        end

        local t10 = {}
        local n5 = 0

        for v42, v43 in t9 do
            local _ = v42 - 1

            if EntityUtil:getEntityTeamId(v43) == v28 == true then
                n5 += 1
                t10[n5] = v43
            end
        end

        local function v44(p23) -- line: 395
            return p23:isAlive()
        end

        local t11 = {}
        local n6 = 0

        for v45, v46 in t10 do
            local _ = v45 - 1

            if v46:isAlive() == true then
                n6 += 1
                t11[n6] = v46
            end
        end

        local function v47(p24) -- line: 408
            return p24:getInstance():GetAttribute("StyxGhostState") ~= true
        end

        local t12 = {}
        local n7 = 0

        for v48, v49 in t11 do
            local _ = v48 - 1

            if v47(v49) == true then
                n7 += 1
                t12[n7] = v49
            end
        end

        local function v50(p25) -- line: 421
            local v51 = p25:getMaxHealth()

            if v51 == nil then
                v51 = 0
            end

            return v51 > 0
        end

        local t13 = {}
        local n8 = 0

        for v52, v53 in t12 do
            local _ = v52 - 1
            local v54 = v53:getMaxHealth()

            if v54 == nil then
                v54 = 0
            end

            if v54 > 0 == true then
                n8 += 1
                t13[n8] = v53
            end
        end

        local function v55(p26, p27) -- line: 438
            return p26:getHealthPercent() < p27:getHealthPercent()
        end

        table.sort(t13, v55)
        v27 = if #t13 > 0 then t13[1]:getInstance() else nil
    end

    default2.Client:Get("PlayGuitar"):SendToServer({
        healTarget = v27
    })
end

function self.getCooldown(_) -- line: 451
    -- upvalues: ClientSyncEvents (copy), MelodyKitBalance (copy)
    local HEAL_COOLDOWN = MelodyKitBalance.HEAL_COOLDOWN

    return ClientSyncEvents.ItemCooldownModifierCheck:fire(HEAL_COOLDOWN).cooldown
end

function self.getVisualPlayingTime(p29) -- line: 456
    -- upvalues: MelodyKitBalance (copy)
    return p29:getCooldown() + MelodyKitBalance.VISUAL_PLAYING_ADDED_TIME
end

KnitClient.CreateController(self.new())

return nil
