-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceType, DeviceUtil, RandomUtil = out.AudioCategory, out.DeviceType, out.DeviceUtil, out.RandomUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util")
local EnemyJellyfishColors, JellyfishBalance, JellyfishParts, PrismaticJellyfishColors = v2.EnemyJellyfishColors, v2.JellyfishBalance, v2.JellyfishParts, v2.PrismaticJellyfishColors
local SelfJellyfishColors, TeamJellyfishColors = v2.SelfJellyfishColors, v2.TeamJellyfishColors
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "JellyfishController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 54
    -- upvalues: KnitController (copy), default3 (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "JellyfishController"
    p1.jellyfishMaids = {}
    p1.requestPickUpJellyfishRemote = default3.Client:Get("RequestPickupJellyfish")
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Maid (copy), default (copy), CollectionService (copy), Players (copy), RunService (copy), default2 (copy), KnitController (copy), BedwarsKitSkin (copy), default3 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("jellyfish"):Connect(function(p3) -- line: 62
        -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), Maid (copy), default (copy), Players (copy), RunService (copy), default2 (copy), BedwarsKitSkin (copy), default3 (copy), GameSound (copy)
        local v5 = Maid.new()

        p2.jellyfishMaids[p3] = v5

        local v6 = p3:WaitForChild("RootPart", 5)

        if v6 ~= nil then
            v6 = v6:IsA("BasePart")
        end

        if not v6 then
            default.Warn("[JellyfishController] Missing RootPart on " .. p3:GetFullName())

            return nil
        end

        local Children = p3:GetChildren()

        local function v7(p4) -- line: 77
            -- upvalues: OutQuad (copy), default2 (copy)
            if p4:IsA("MeshPart") then
                p4.LocalTransparencyModifier = 1
                default2(1.5, OutQuad, function(p5) -- line: 80
                    -- upvalues: p4 (copy)
                    p4.LocalTransparencyModifier = p5

                    return p4.LocalTransparencyModifier
                end, 1, 0):Play()
            end
        end

        for v8, v9 in Children do
            v7(v9, v8 - 1, Children)
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p3:GetAttribute("PlacedByUserId"))
        local DEFAULT = BedwarsKitSkin.DEFAULT

        if PlayerByUserId and PlayerByUserId.Character then
            DEFAULT = KnitClient.Controllers.KitController:getKitSkin(PlayerByUserId.Character)
        end

        local t4 = {
            GameSound.JELLYFISH_DEPLOY_1,
            GameSound.JELLYFISH_DEPLOY_2,
            GameSound.JELLYFISH_DEPLOY_3
        }

        if DEFAULT == BedwarsKitSkin.JELLYFISH_HOLIDAY then
            t4 = {
                GameSound.HOLIDAY_JELLYFISH_DEPLOY_1,
                GameSound.HOLIDAY_JELLYFISH_DEPLOY_2,
                GameSound.HOLIDAY_JELLYFISH_DEPLOY_3
            }
        elseif DEFAULT == BedwarsKitSkin.JELLYFISH_DESSERT then
            t4 = {
                GameSound.DESSERT_JELLYFISH_DEPLOY_1,
                GameSound.DESSERT_JELLYFISH_DEPLOY_2,
                GameSound.DESSERT_JELLYFISH_DEPLOY_3
            }
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(t4)), {
            position = p3:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })

        local v10 = p2:setUpJellyfishAnimationTracks(p3)

        v5:GiveTask(v10.idle)
        v5:GiveTask(v10.attack)
        v5:GiveTask(v10.spawn)

        if p2:checkPositionForAnimation(p3) then
            v10.spawn:Play()
            v10.spawn.Ended:Connect(function() -- line: 114
                -- upvalues: v10 (copy)
                v10.idle:Play()
            end)
        end

        local n1 = 0

        v5:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 121
            -- upvalues: p3 (copy), v10 (copy), n1 (ref), p2 (copy)
            n1 += p6

            if not (n1 > 5) then
                return nil
            end

            n1 = 0

            local IsPlaying = v10.idle.IsPlaying or v10.attack.IsPlaying or v10.spawn.IsPlaying
            local t5 = {
                v10.idle,
                v10.attack,
                v10.spawn
            }

            local function v11(p7) -- line: 130
                return p7.IsPlaying
            end

            local v12

            for v13, v14 in t5 do
                local _ = v13 - 1

                if v14.IsPlaying == true then
                    v12 = v14
                    break
                end

                v12 = nil
            end

            if p2:checkPositionForAnimation(p3) then
                if not IsPlaying then
                    v10.idle:Play()
                end
            elseif v12 ~= nil then
                v12:Stop()
            end
        end))

        local v15 = p2:createMovementConnection(p3)

        if v15 then
            v5:GiveTask(v15)
        end

        p2:recolorJellyfish(p3)
        v5:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Team"):Connect(function() -- line: 164
            -- upvalues: p3 (copy), p2 (copy)
            p2:recolorJellyfish(p3)
        end))
        v5:GiveTask(p3:GetAttributeChangedSignal("Team"):Connect(function() -- line: 168
            -- upvalues: p3 (copy), p2 (copy)
            p2:recolorJellyfish(p3)
        end))
        default3.Client:OnEvent("JellyfishZapAttack", function(p8) -- line: 171
            -- upvalues: p3 (copy), DEFAULT (ref), v10 (copy), p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), BedwarsKitSkin (copy), GameSound (copy)
            if p8.jellyfishId ~= p3:GetAttribute("Id") or p8.ownerId ~= p3:GetAttribute("PlacedByUserId") then
                return
            end

            p2:createLightningBeam(p3, p8.targetEntityInstance)
            p2:createStaticHitEffect(p3, p8.targetEntityInstance)

            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.targetEntityInstance)

            if PlayerFromCharacter ~= nil then
                local v16, t6

                if Players.LocalPlayer == PlayerFromCharacter then
                    local t7 = {
                        GameSound.JELLYFISH_ZAP_1,
                        GameSound.JELLYFISH_ZAP_2
                    }

                    if DEFAULT == BedwarsKitSkin.JELLYFISH_HOLIDAY then
                        t7 = {
                            GameSound.HOLIDAY_JELLYFISH_ZAP_1,
                            GameSound.HOLIDAY_JELLYFISH_ZAP_2
                        }
                    elseif DEFAULT == BedwarsKitSkin.JELLYFISH_DESSERT then
                        t7 = {
                            GameSound.DESSERT_JELLYFISH_ZAP_1,
                            GameSound.DESSERT_JELLYFISH_ZAP_2
                        }
                    end

                    v16 = RandomUtil.fromList(unpack(t7))
                    t6 = {}
                    t6.position = nil
                else
                    local t8 = {
                        GameSound.JELLYFISH_ZAP_1,
                        GameSound.JELLYFISH_ZAP_2
                    }

                    if DEFAULT == BedwarsKitSkin.JELLYFISH_HOLIDAY then
                        t8 = {
                            GameSound.HOLIDAY_JELLYFISH_ZAP_1,
                            GameSound.HOLIDAY_JELLYFISH_ZAP_2
                        }
                    elseif DEFAULT == BedwarsKitSkin.JELLYFISH_DESSERT then
                        t8 = {
                            GameSound.DESSERT_JELLYFISH_ZAP_1,
                            GameSound.DESSERT_JELLYFISH_ZAP_2
                        }
                    end

                    v16 = RandomUtil.fromList(unpack(t8))
                    t6 = {}
                    t6.position = p3:GetPivot().Position
                end

                t6.category = AudioCategory.EFFECTS
                AudioManager:playAudio(v16, t6)
            end

            if p2:checkPositionForAnimation(p3) then
                v10.attack:Play()
                v10.attack.Ended:Connect(function() -- line: 193
                    -- upvalues: v10 (copy)
                    v10.idle:Play()
                end)
            end
        end)
        v5:GiveTask(p3:GetAttributeChangedSignal("State"):Connect(function() -- line: 199
            -- upvalues: p3 (copy), p2 (copy)
            local State = p3:GetAttribute("State")

            if State == 0 then
                p3.Tentacles_3.Electric.Enabled = false
            elseif State == 1 then
                p3.Tentacles_3.Electric.Enabled = true
                p2:createActivationBeam(p3)
            end
        end))
        v5:GiveTask(p3:GetAttributeChangedSignal("ActivationOrderId"):Connect(function() -- line: 213
            -- upvalues: p3 (copy), DEFAULT (ref), AudioCategory (copy), AudioManager (copy), Players (copy), BedwarsKitSkin (copy), GameSound (copy)
            local ActivationOrderId = p3:GetAttribute("ActivationOrderId")
            local v17 = p3:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
            local t9 = {
                GameSound.JELLYFISH_PULSE_2,
                GameSound.JELLYFISH_PULSE_3,
                GameSound.JELLYFISH_PULSE_4,
                GameSound.JELLYFISH_PULSE_5
            }

            if DEFAULT == BedwarsKitSkin.JELLYFISH_HOLIDAY then
                t9 = {
                    GameSound.HOLIDAY_JELLYFISH_PULSE_2,
                    GameSound.HOLIDAY_JELLYFISH_PULSE_3,
                    GameSound.HOLIDAY_JELLYFISH_PULSE_4,
                    GameSound.HOLIDAY_JELLYFISH_PULSE_5
                }
            elseif DEFAULT == BedwarsKitSkin.JELLYFISH_DESSERT then
                t9 = {
                    GameSound.DESSERT_JELLYFISH_PULSE_2,
                    GameSound.DESSERT_JELLYFISH_PULSE_3,
                    GameSound.DESSERT_JELLYFISH_PULSE_4,
                    GameSound.DESSERT_JELLYFISH_PULSE_5
                }
            end

            local v18 = t9[ActivationOrderId + 1]
            local t10 = {}

            if v17 then
                t10.position = nil
                t10.volumeMultiplier = 1 - ActivationOrderId * 0.17
            else
                t10.position = p3:GetPivot().Position
                t10.volumeMultiplier = 1.2
            end

            t10.category = AudioCategory.EFFECTS
            AudioManager:playAudio(v18, t10)
        end))

        if p3:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId then
            task.delay(1.75, function() -- line: 232
                -- upvalues: p3 (copy), p2 (copy)
                p2:createProximityPrompt(p3)
                p2:createConnectionBeams(p3)
            end)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("jellyfish"):Connect(function(p9) -- line: 239
        -- upvalues: p2 (copy)
        local v19 = p2.jellyfishMaids[p9]

        if v19 ~= nil then
            v19:DoCleaning()
        end

        p2.jellyfishMaids[p9] = nil
    end)
end

function self.checkPositionForAnimation(_, p11) -- line: 248
    -- upvalues: DeviceType (copy), DeviceUtil (copy), Players (copy), JellyfishBalance (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character or DeviceUtil.guessCurrentDeviceType() == DeviceType.Mobile then
        return false
    end

    return (Character - p11:GetPivot().Position).Magnitude < JellyfishBalance.JellyfishAnimationDistance
end

function self.getBeamAttachment(_, p13) -- line: 265
    local Bell_Under = p13:FindFirstChild("Bell_Under")

    if Bell_Under ~= nil then
        Bell_Under = Bell_Under:FindFirstChild("BeamAttachment")
    end

    return if if Bell_Under == nil then Bell_Under else Bell_Under:IsA("Attachment") then Bell_Under else nil
end

function self.createConnectionBeams(p14, p15) -- line: 278
    -- upvalues: KnitClient2 (copy), Maid (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkin (copy), JellyfishBalance (copy)
    local v20 = p15:WaitForChild("RootPart", 5)

    if v20 ~= nil then
        v20 = v20:IsA("BasePart")
    end

    if not v20 then
        default.Warn("[JellyfishController] Missing RootPart on " .. p15:GetFullName())

        return nil
    end

    local v21 = p14:getBeamAttachment(p15)

    if not v21 then
        return nil
    end

    local jellyfish = CollectionService:GetTagged("jellyfish")
    local t11 = {}
    local n2 = 0

    for v22, v23 in jellyfish do
        local _ = v22 - 1

        if v23 ~= p15 == true then
            n2 += 1
            t11[n2] = v23
        end
    end

    local function v24(p16) -- line: 306
        -- upvalues: Players (copy)
        return p16:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    local t12 = {}
    local n3 = 0

    for v25, v26 in t11 do
        local _ = v25 - 1

        if v26:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
            n3 += 1
            t12[n3] = v26
        end
    end

    local t13 = {}
    local n4 = 0

    for v27, v28 in t12 do
        local _ = v27 - 1

        if (v28:GetAttribute("CenteredPosition") - p15:GetAttribute("CenteredPosition")).Magnitude < JellyfishBalance.MaxReplicationRadius == true then
            n4 += 1
            t13[n4] = v28
        end
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p15:GetAttribute("PlacedByUserId")))
    local v29 = if PlayerByUserId then KnitClient2.Controllers.KitSkinController:getKitSkin(PlayerByUserId) else BedwarsKitSkin.DEFAULT
    local v30 = ReplicatedStorage.Assets.Effects.JellyfishConnectionBeam

    if v29 == BedwarsKitSkin.JELLYFISH_DESSERT then
        v30 = ReplicatedStorage.Assets.Effects.JellyfishDessertConnectionBeam
    end

    local function v31(p17) -- line: 342
        -- upvalues: p14 (copy), p15 (copy), v21 (copy), v30 (ref), Maid (copy), default (copy)
        local v32 = p17:WaitForChild("RootPart", 5)

        if v32 ~= nil then
            v32 = v32:IsA("BasePart")
        end

        if not v32 then
            default.Warn("[JellyfishController] Missing RootPart on " .. p17:GetFullName())

            return nil
        end

        local v33 = p14:getBeamAttachment(p17)

        if not v33 then
            return nil
        end

        local v34 = Maid.new()
        local clone = v30:Clone()

        v34:GiveTask(clone)
        clone.Parent = v33
        clone.Attachment0 = v33
        clone.Attachment1 = v21
        clone.Enabled = true
        p17.Destroying:Connect(function() -- line: 363
            -- upvalues: v34 (copy)
            v34:DoCleaning()
        end)
        p15.Destroying:Connect(function() -- line: 366
            -- upvalues: v34 (copy)
            v34:DoCleaning()
        end)
    end

    for v35, v36 in t13 do
        v31(v36, v35 - 1, t13)
    end
end

function self.createLightningBeam(p18, p19, p20) -- line: 374
    -- upvalues: KnitClient2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), BedwarsKitSkin (copy)
    local v37 = p18:getBeamAttachment(p19)

    if not v37 then
        return nil
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p19:GetAttribute("PlacedByUserId")))
    local v38 = if PlayerByUserId then KnitClient2.Controllers.KitSkinController:getKitSkin(PlayerByUserId) else BedwarsKitSkin.DEFAULT
    local StaticConnection = ReplicatedStorage.Assets.Effects.StaticConnection

    if v38 == BedwarsKitSkin.JELLYFISH_DESSERT then
        StaticConnection = ReplicatedStorage.Assets.Effects.JellyfishDessertStaticConnection
    end

    local clone = StaticConnection.Beam1:Clone()
    local clone2 = StaticConnection.Beam2:Clone()
    local clone3 = StaticConnection.PointLight:Clone()
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p20)
    local Character

    if PlayerFromCharacter then
        Character = PlayerFromCharacter.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("UpperTorso")

            if Character ~= nil then
                Character = Character:FindFirstChild("BodyFrontAttachment")
            end
        end
    else
        local v39 = make("Attachment", {
            Parent = p20:FindFirstChildWhichIsA("Part")
        })

        task.delay(1, function() -- line: 406
            -- upvalues: v39 (copy)
            v39:Destroy()
        end)
        Character = v39
    end

    if not Character then
        return nil
    end

    clone.Parent = p19
    clone.Attachment0 = v37
    clone.Attachment1 = Character
    clone2.Parent = p19
    clone2.Attachment0 = v37
    clone2.Attachment1 = Character
    clone3.Parent = Character
    task.delay(0.24, function() -- line: 420
        -- upvalues: clone (copy), clone2 (copy), clone3 (copy), TweenService (copy)
        TweenService:Create(clone, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        TweenService:Create(clone2, TweenInfo.new(0.12), {
            Width0 = 0,
            Width1 = 0
        }):Play()
        task.wait(0.12)
        clone:Destroy()
        clone2:Destroy()
        clone3:Destroy()
    end)
end

function self.createStaticHitEffect(_, p22, p23) -- line: 435
    -- upvalues: KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkin (copy), EffectUtil (copy)
    local UpperTorso = p23:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p22:GetAttribute("PlacedByUserId")))
    local v40 = if PlayerByUserId then KnitClient2.Controllers.KitSkinController:getKitSkin(PlayerByUserId) else BedwarsKitSkin.DEFAULT
    local clone = ReplicatedStorage.Assets.Effects.StaticHit:Clone()

    if v40 == BedwarsKitSkin.JELLYFISH_DESSERT then
        clone = ReplicatedStorage.Assets.Effects.JellyfishDessertStaticHit:Clone()
    end

    clone.Parent = Workspace
    clone.Anchored = false
    clone.CFrame = UpperTorso.CFrame
    clone.Lightning.Anchored = false
    clone.Lightning.CFrame = UpperTorso.CFrame
    EffectUtil:playEffects(clone:GetChildren(), p23)
    task.delay(0.2, function() -- line: 453
        -- upvalues: clone (ref)
        clone.Attachment.PointLight.Enabled = false
    end)
    task.delay(5, function() -- line: 456
        -- upvalues: clone (ref)
        clone:Destroy()
    end)
end

function self.createActivationBeam(p24, p25) -- line: 460
    -- upvalues: KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkin (copy)
    local v41 = Maid.new()
    local v42 = p24:getBeamAttachment(p25)

    if not v42 then
        return nil
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p25:GetAttribute("PlacedByUserId")))
    local v43 = if PlayerByUserId then KnitClient2.Controllers.KitSkinController:getKitSkin(PlayerByUserId) else BedwarsKitSkin.DEFAULT
    local clone = ReplicatedStorage.Assets.Effects.JellyfishActivationBeam:Clone()

    if v43 == BedwarsKitSkin.JELLYFISH_DESSERT then
        clone = ReplicatedStorage.Assets.Effects.JellyfishDessertActivationBeam:Clone()
    end

    clone.Parent = v42
    v41:GiveTask(clone)
    p25.Destroying:Connect(function() -- line: 475
        -- upvalues: v41 (copy)
        v41:DoCleaning()
    end)
    clone.Attachment1 = v42

    local v44 = p24:getJellyfishOrPlayerById(p25:GetAttribute("ActivatedBy"))

    if v44 == nil then
        v41:DoCleaning()

        return nil
    end

    v44.Destroying:Connect(function() -- line: 484
        -- upvalues: v41 (copy)
        v41:DoCleaning()
    end)

    if v44:IsA("Player") then
        local Character = v44.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("RightHand")

            if Character ~= nil then
                Character = Character:FindFirstChild("RightGripAttachment")
            end
        end

        clone.Attachment0 = Character
    else
        local v45 = p24:getBeamAttachment(v44)

        if not v45 then
            v41:DoCleaning()

            return nil
        end

        clone.Attachment0 = v45
    end

    clone.Enabled = true
    task.delay(1, function() -- line: 506
        -- upvalues: v41 (copy)
        v41:DoCleaning()
    end)
end

function self.createProximityPrompt(p26, p27) -- line: 510
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), EntityDamageEventZap (copy)
    local Id = p27:GetAttribute("Id")
    local v46 = Maid.new()
    local v47 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = false,
        MaxActivationDistance = 10,
        HoldDuration = 0,
        ActionText = "Pick Up",
        ObjectText = "Jellyfish",
        Parent = p27
    })

    v46:GiveTask(v47)

    local v48 = EntityDamageEventZap.On(function(p28) -- line: 522
        -- upvalues: Id (copy), v47 (copy)
        if p28:GetAttribute("Id") == Id and p28:HasTag("jellyfish") then
            v47.ActionText = "Remove"
        end
    end)

    v46:GiveTask(function() -- line: 527
        -- upvalues: v48 (copy)
        v48()
    end)

    local v49

    v49 = KnitClient.Controllers.CombatController:onEntityDeath(function(p29) -- line: 531
        -- upvalues: Id (copy), v46 (copy), v49 (ref)
        if p29.entityInstance:GetAttribute("Id") == Id and p29.entityInstance:HasTag("jellyfish") then
            v46:DoCleaning()
            v49()
        end
    end)
    v46:GiveTask(v49)
    p27.AncestryChanged:Once(function() -- line: 538
        -- upvalues: v46 (copy)
        v46:DoCleaning()
    end)
    v47.Triggered:Connect(function(p30) -- line: 541
        -- upvalues: p26 (copy), Id (copy), Players (copy)
        if p30 == Players.LocalPlayer then
            p26.requestPickUpJellyfishRemote:CallServer(Id)
        end
    end)
end

function self.getJellyfishOrPlayerById(_, p32) -- line: 547
    -- upvalues: CollectionService (copy), Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p32)

    if PlayerByUserId then
        return PlayerByUserId
    end

    local jellyfish = CollectionService:GetTagged("jellyfish")
    local t14 = {}
    local n5 = 0

    for v50, v51 in jellyfish do
        local _ = v50 - 1

        if v51:GetAttribute("Id") == p32 == true then
            n5 += 1
            t14[n5] = v51
        end
    end

    return t14[1]
end

function self.recolorJellyfish(p33, p34) -- line: 569
    -- upvalues: KnitClient (copy), v1 (copy), default (copy), Players (copy), EnemyJellyfishColors (copy), JellyfishParts (copy), SelfJellyfishColors (copy), TeamJellyfishColors (copy)
    local v52 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if v52 ~= nil then
        v52 = v52.id
    end

    local v53 = v52 == nil or string.find(v52, "spectat")

    if v53 ~= 0 and v53 == v53 and v53 then
        return nil
    end

    local Team = p34:GetAttribute("Team")
    local PlacedByUserId = p34:GetAttribute("PlacedByUserId")
    local v54 = v52 == Team
    local v55 = if PlacedByUserId == Players.LocalPlayer.UserId then SelfJellyfishColors elseif v54 then TeamJellyfishColors else EnemyJellyfishColors
    local v56 = v1.keys(JellyfishParts)

    task.delay(0, function() -- line: 585
        -- upvalues: p33 (copy), p34 (copy), PlacedByUserId (copy), v56 (copy), v55 (copy), KnitClient (copy), default (copy), Players (copy)
        local v57 = p34:WaitForChild("RootPart", 5)

        if v57 ~= nil then
            v57 = v57:IsA("BasePart")
        end

        if not v57 then
            default.Warn("[JellyfishController] Missing RootPart on " .. p34:GetFullName())

            return nil
        end

        for v58, descendant in (p34:GetDescendants()) do
            local _ = v58 - 1
            local MeshPart = descendant:IsA("MeshPart")

            if MeshPart then
                local Name = descendant.Name

                MeshPart = table.find(v56, Name) ~= nil
            end

            if MeshPart then
                descendant.Color = v55[descendant.Name]
            end
        end

        local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

        if not PlayerByUserId then
            return nil
        end

        if KnitClient.Controllers.JellyfishPrismaticController:isPrismaticSkinEquipped(PlayerByUserId) then
            p33:applyJellyfishPrismaticEffect(p34)
        end
    end)
end

function self.applyJellyfishPrismaticEffect(_, p36) -- line: 618
    -- upvalues: Maid (copy), TweenService (copy), PrismaticJellyfishColors (copy)
    local Detail_Ring = p36.Detail_Ring

    task.spawn(function() -- line: 620
        -- upvalues: p36 (copy), Detail_Ring (copy), Maid (copy), TweenService (copy), PrismaticJellyfishColors (copy)
        local v59 = Maid.new()
        local Color3Value = Instance.new("Color3Value")

        Color3Value.Value = PrismaticJellyfishColors[1]
        v59:GiveTask(Color3Value.Changed:Connect(function(p37) -- line: 624
            -- upvalues: Detail_Ring (copy)
            Detail_Ring.Color = p37
        end))
        p36.Destroying:Connect(function() -- line: 627
            -- upvalues: v59 (copy)
            v59:DoCleaning()
        end)
        p36:GetAttributeChangedSignal("Team"):Connect(function() -- line: 630
            -- upvalues: v59 (copy)
            v59:DoCleaning()
        end)

        local n6 = 1

        while Detail_Ring.Parent ~= nil do
            local v60 = TweenService:Create(Color3Value, TweenInfo.new(3), {
                Value = PrismaticJellyfishColors[n6 + 1]
            })

            v60:Play()
            v60.Completed:Wait()
            n6 += 1

            if #PrismaticJellyfishColors <= n6 then
                n6 = 0
            end
        end

        v59:DoCleaning()
    end)
end

function self.createMovementConnection(_, p39) -- line: 648
    -- upvalues: RunService (copy)
    local v61 = math.random(0, 1) * 2 - 1
    local CenteredPosition = p39:GetAttribute("CenteredPosition")
    local n7 = 0

    return RunService.Heartbeat:Connect(function(p40) -- line: 654
        -- upvalues: p39 (copy), v61 (copy), CenteredPosition (copy), n7 (ref)
        n7 += p40

        if not p39 then
            return nil
        end

        p39:PivotTo(CFrame.new((Vector3.new(CenteredPosition.X, CenteredPosition.Y + math.sin(n7), CenteredPosition.Z))) * CFrame.Angles(0, 3.141592653589793 * n7 * 0.17 * v61, 0))
    end)
end

function self.setUpJellyfishAnimationTracks(_, p42) -- line: 665
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local AnimationController = Instance.new("AnimationController")

    AnimationController.Parent = p42

    local Animator = Instance.new("Animator")

    Animator.Parent = AnimationController

    return {
        spawn = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_SPAWN)),
        idle = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_MOUNT_IDLE)),
        attack = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_ATTACK))
    }
end

KnitClient.CreateController(self.new())

return nil
