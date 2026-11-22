-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local CometVolleyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "comet-volley", "comet-volley-constants").CometVolleyConstants
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "CometVolleyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: KnitController (copy), AnimationType (copy), default2 (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "CometVolleyController"
    p1.cometVolleyTargetSelectedRemote = default2.Client:Get("CometVolleyTargetSelected")
    p1.ascendingAnimation = AnimationType.COMET_VOLLEY_ASCEND
    p1.targetingAnimation = AnimationType.COMET_VOLLEY_TARGETING_IDLE
    p1.firingAnimation = AnimationType.COMET_VOLLEY_COMET_FIRED
    p1.descendingAnimation = AnimationType.COMET_VOLLEY_FALLING
    p1.fireToFallingTransitionAnimation = AnimationType.COMET_VOLLEY_SHOOTING_TO_FALLING_TRANSITION
    p1.cometImpactSounds = {
        GameSound.COMET_VOLLEY_IMPACT_1,
        GameSound.COMET_VOLLEY_IMPACT_2,
        GameSound.COMET_VOLLEY_IMPACT_3,
        GameSound.COMET_VOLLEY_IMPACT_4
    }
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), scaleModel (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), GameAnimationUtil (copy), EntityUtil (copy), CometVolleyConstants (copy), ItemType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), AudioManager (copy), ItemType (copy), GameSound (copy)
        if not p2:isValidItem(p3.itemType) then
            return nil
        end

        local v3 = p3.entity:getInstance()

        if v3 == nil then
            return nil
        end

        local PrimaryPart = v3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart == nil then
            return nil
        end

        AudioManager:playAudio(if p3.itemType == ItemType.HERO_COMET_VOLLEY then GameSound.COMET_VOLLEY_HERO_CONSUME else GameSound.COMET_VOLLEY_VILLAIN_CONSUME, {
            rollOffMaxDistance = 120,
            looped = false,
            volumeMultiplier = 0.8,
            position = PrimaryPart,
            parent = v3
        })
    end)
    default2.Client:OnEvent("CometVolleyOreSpawning", function(p4) -- line: 83
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemType (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Blocks.iron_ore_mesh_block:Clone()
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart == nil then
            return nil
        end

        local v5 = if p4.itemType == ItemType.HERO_COMET_VOLLEY then GameSound.COMET_VOLLEY_HERO_ORE else GameSound.COMET_VOLLEY_VILLAIN_ORE

        clone:PivotTo(CFrame.new(p4.worldPosition))
        clone.Parent = Workspace
        PrimaryPart.Anchored = true

        local Root = clone:FindFirstChild("Root")

        if Root ~= nil then
            Root:SetAttribute("Block", false)
        end

        local Descendants = clone:GetDescendants()

        local function v6(p5) -- line: 100
            -- upvalues: p4 (copy), clone (copy), v5 (copy), AudioManager (copy), Players (copy), TweenService (copy)
            if not p5:IsA("Part") and not p5:IsA("Texture") and not p5:IsA("MeshPart") then
                return
            end

            p5.Transparency = 1

            local v7 = TweenService:Create(p5, TweenInfo.new(p4.spawnDuration), {
                Transparency = 0
            })

            v7:Play()
            v7.Completed:Connect(function() -- line: 107
                -- upvalues: p4 (copy), clone (copy), v5 (copy), AudioManager (copy)
                AudioManager:playAudio(v5, {
                    rollOffMaxDistance = 180,
                    looped = false,
                    volumeMultiplier = 0.2,
                    position = p4.worldPosition
                })

                if clone ~= nil then
                    clone:Destroy()
                end
            end)

            if p4.attackingPlayer == Players.LocalPlayer then
                AudioManager:playAudio(v5, {
                    rollOffMaxDistance = 180,
                    looped = false,
                    volumeMultiplier = 0.2
                })
            end
        end

        for v8, v9 in Descendants do
            v6(v9, v8 - 1, Descendants)
        end
    end)
    default2.Client:OnEvent("CometVolleyInitiated", function(p6) -- line: 132
        -- upvalues: p2 (copy), Flamework (copy), AnimationUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameAnimationUtil (copy), EntityUtil (copy), CometVolleyConstants (copy), ItemType (copy), GameSound (copy)
        local player = p6.player
        local Character = player.Character

        if not Character then
            return nil
        end

        local v10 = EntityUtil:getEntity(player)

        if v10 ~= nil then
            v10:hideNametag()
        end

        Character.Archivable = true

        local clone = Character:Clone()

        clone.Parent = Workspace
        clone:SetAttribute("Transparency", 0)

        if not Character.PrimaryPart then
            return nil
        end

        Character:SetAttribute("Transparency", 1)

        local connection = player:GetAttributeChangedSignal("CometVolleyState"):Connect(function() -- line: 152
            -- upvalues: p6 (copy), player (copy), clone (copy), p2 (copy), Flamework (copy), AnimationUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameAnimationUtil (copy), CometVolleyConstants (copy), ItemType (copy), GameSound (copy)
            local CometVolleyState = player:GetAttribute("CometVolleyState")
            local CometVolleyVariant = player:GetAttribute("CometVolleyVariant")
            local v11 = if CometVolleyVariant == ItemType.HERO_COMET_VOLLEY then GameSound.COMET_VOLLEY_HERO_ASCEND else GameSound.COMET_VOLLEY_VILLAIN_ASCEND
            local Character = player.Character
            local clone2 = if CometVolleyVariant == ItemType.HERO_COMET_VOLLEY then ReplicatedStorage.Assets.Effects.CometVolleyHeroEffects:Clone() else ReplicatedStorage.Assets.Effects.CometVolleyVillainEffects:Clone()

            if not Character then
                return nil
            end

            if player == Players.LocalPlayer then
                Workspace.CurrentCamera.CameraSubject = clone.Humanoid
            end

            local Animator = clone.Humanoid.Animator

            if not clone.PrimaryPart then
                return nil
            end

            clone.PrimaryPart.Anchored = true

            local v12 = false

            if CometVolleyState == "Ascending" then
                p2:handleAscendEffects(p6.targetPosition, clone.PrimaryPart, Animator, v11, clone2)
            elseif CometVolleyState == "Targeting" then
                local v13, v14, clone2

                if Players.LocalPlayer == player then
                    local clone3 = ReplicatedStorage.Assets.Misc.CometVolleyIndicator:Clone()

                    clone2 = clone3
                    clone3.Parent = Workspace
                    clone3.Anchored = true
                    v13 = p2:enableTargetIndicator(player, clone3)
                    v14 = p2:enablePlayerRotation(player, clone, p6.targetPosition)
                end

                local v15

                v15 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
                    action = "Attack",
                    actionId = "comet-volley-fire",
                    boundFunction = function(_, p8, _) -- boundFunction | line: 191
                        -- upvalues: v12 (ref), v15 (ref), p6 (copy), player (copy), clone (copy), p2 (copy)
                        if p8 == Enum.UserInputState.Begin then
                            if p2:requestCometVolley(player, clone, p6.targetPosition) then
                                v12 = true

                                return
                            end

                            v15:DoCleaning()

                            return nil
                        end

                        if p8 == Enum.UserInputState.End or p8 == Enum.UserInputState.Cancel then
                            v15:DoCleaning()
                        end
                    end
                })

                local v16 = AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(p2.targetingAnimation), {
                    looped = true
                })

                local function v17() -- line: 208
                    -- upvalues: v12 (ref), v13 (ref), v14 (ref), clone2 (ref), v16 (copy), p6 (copy), player (copy), clone (copy), p2 (copy)
                    local clone3 = clone2

                    if clone3 ~= nil then
                        clone3:Destroy()
                    end

                    local v18 = v13

                    if v18 ~= nil then
                        v18:Disconnect()
                    end

                    local v19 = v14

                    if v19 ~= nil then
                        v19:Disconnect()
                    end

                    if not v12 then
                        p2:requestCometVolley(player, clone, p6.targetPosition)
                    end

                    if v16 ~= nil then
                        v16:Stop()
                    end
                end

                v15:GiveTask(v17)
                task.delay(CometVolleyConstants.COMET_VOLLEY_TARGETING_DURATION - 0.15, function() -- line: 230
                    -- upvalues: v15 (ref), v16 (copy)
                    if v16 ~= nil then
                        v16:Stop()
                    end

                    local v20 = v15

                    if v20 ~= nil then
                        v20:DoCleaning()
                    end
                end)
            elseif CometVolleyState == "Firing" then
                AnimationUtil:playAnimation(Animator, GameAnimationUtil:getAssetId(p2.firingAnimation), {
                    looped = false
                })
            elseif CometVolleyState == "Descending" then
                p2:handleDescendEffects(p6.originPosition + Vector3.new(0, 0, 0), clone.PrimaryPart, Animator)
                task.delay(CometVolleyConstants.COMET_VOLLEY_DESCEND_DURATION, function() -- line: 255
                    -- upvalues: Character (copy), player (copy), clone (copy), Players (copy), Workspace (copy)
                    Character:SetAttribute("Transparency", 0)

                    if player == Players.LocalPlayer then
                        Workspace.CurrentCamera.CameraSubject = Character.Humanoid
                    end

                    clone:Destroy()
                end)
            end
        end)

        task.delay(CometVolleyConstants.COMET_VOLLEY_ASCEND_DURATION + CometVolleyConstants.COMET_VOLLEY_TARGETING_DURATION + CometVolleyConstants.COMET_VOLLEY_FIRING_DURATION + CometVolleyConstants.COMET_VOLLEY_DESCEND_DURATION + 0.1, function() -- line: 267
            -- upvalues: v10 (copy), connection (copy)
            if connection ~= nil then
                connection:Disconnect()
            end

            if v10 ~= nil then
                v10:showNametag()
            end
        end)
    end)
    default2.Client:OnEvent("CometSpawned", function(p10) -- line: 279
        -- upvalues: p2 (copy), scaleModel (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemType (copy)
        local clone = if p10.variant == ItemType.HERO_COMET_VOLLEY then ReplicatedStorage.Assets.Misc.HeroComet:Clone() else ReplicatedStorage.Assets.Misc.VillainComet:Clone()
        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart == nil then
            return nil
        end

        clone.Parent = Workspace
        PrimaryPart.Anchored = true
        scaleModel(clone, math.random(2, 6))

        local Comet = clone:FindFirstChild("Comet")

        if Comet ~= nil then
            local Effects = Comet:FindFirstChild("Effects")

            if Effects ~= nil then
                local Descendants = Effects:GetDescendants()

                local function v21(p11) -- line: 294
                    if p11:IsA("ParticleEmitter") then
                        p11:Emit()
                    end
                end

                for v22, v23 in Descendants do
                    local _ = v22 - 1

                    if v23:IsA("ParticleEmitter") then
                        v23:Emit()
                    end
                end
            end
        end

        local Children = clone:GetChildren()

        local function v24(p12) -- line: 306
            -- upvalues: TweenService (copy)
            if p12:IsA("MeshPart") then
                p12.Transparency = 1
                TweenService:Create(p12, TweenInfo.new(0.3), {
                    Transparency = 0
                }):Play()
            end
        end

        for v25, v26 in Children do
            v24(v26, v25 - 1, Children)
        end

        PrimaryPart:PivotTo(CFrame.new(p10.originPosition))

        local Unit = (p10.originPosition - p10.targetPosition).Unit
        local v27 = CFrame.lookAt(PrimaryPart.Position + Unit, p10.targetPosition + Unit)

        PrimaryPart:PivotTo(CFrame.new(p10.originPosition, v27.Position))

        local Comet2 = clone:FindFirstChild("Comet")

        if Comet2 ~= nil then
            local Effects = Comet2:FindFirstChild("Effects")

            if Effects ~= nil then
                local Descendants = Effects:GetDescendants()

                local function v28(p13) -- line: 330
                    if p13:IsA("ParticleEmitter") then
                        p13:Emit()
                    end
                end

                for v29, v30 in Descendants do
                    local _ = v29 - 1

                    if v30:IsA("ParticleEmitter") then
                        v30:Emit()
                    end
                end
            end
        end

        p2:tweenCometToTarget(PrimaryPart, p10.targetPosition, p10.travelDuration)
        task.delay(p10.travelDuration + 0.05, function() -- line: 341
            -- upvalues: clone (copy)
            if clone ~= nil then
                clone:Destroy()
            end

            for _, descendant in clone:GetDescendants() do
                if (descendant:IsA("Weld") or descendant:IsA("BasePart")) and descendant ~= nil then
                    descendant:Destroy()
                end
            end
        end)
    end)
end

function self.requestCometVolley(p14, p15, p16, p17) -- line: 357
    -- upvalues: AudioManager (copy), CometVolleyConstants (copy), GameSound (copy)
    if p15:GetAttribute("CometVolleyState") ~= "Targeting" then
        return false
    end

    local v31 = p14:getTargetPosition(p15, p16)

    if not v31 then
        return false
    end

    p14.cometVolleyTargetSelectedRemote:SendToServer({
        targetPosition = v31
    })
    task.delay(CometVolleyConstants.COMET_VOLLEY_FIRING_DURATION, function() -- line: 369
        -- upvalues: p17 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.COMET_VOLLEY_FIRED, {
            rollOffMaxDistance = 180,
            looped = false,
            volumeMultiplier = 0.6,
            position = p17
        })
    end)

    return true
end

function self.handleDescendEffects(p18, p19, p20, p21) -- line: 379
    -- upvalues: AnimationUtil (copy), AudioManager (copy), TweenService (copy), GameAnimationUtil (copy), CometVolleyConstants (copy), GameSound (copy)
    local v32 = AnimationUtil:playAnimation(p21, GameAnimationUtil:getAssetId(p18.fireToFallingTransitionAnimation), {
        looped = false
    })
    local v34 = TweenService:Create(p20, TweenInfo.new(CometVolleyConstants.COMET_VOLLEY_DESCEND_DURATION, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        CFrame = CFrame.new(p19)
    })
    local v35 = AudioManager:playAudio(GameSound.WIND_LOOP, {
        rollOffMaxDistance = 180,
        volumeMultiplier = 1.4,
        looped = false,
        parent = p20,
        position = p20.Position
    })
    local track = p21:LoadAnimation(GameAnimationUtil:getAnimation(p18.descendingAnimation))

    task.delay(0.25, function() -- line: 395
        -- upvalues: v32 (copy), track (copy)
        if v32 ~= nil then
            v32:Stop()
        end

        track:Play()
        track.Looped = true
        track:AdjustSpeed(1)
    end)
    v34:Play()
    v34.Completed:Connect(function() -- line: 405
        -- upvalues: v35 (copy), track (copy)
        if track ~= nil then
            track:Stop()
        end

        if v35 ~= nil then
            v35:Stop()
        end
    end)
end

function self.handleAscendEffects(p22, p23, p24, p25, p26, p27) -- line: 416
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), CollectionService (copy), TweenService (copy), GameAnimationUtil (copy), CometVolleyConstants (copy), WeldUtil (copy)
    p27:PivotTo(CFrame.new(p24.Position))
    p27.Parent = p24

    local Root = p27:FindFirstChild("Root")

    if Root == nil then
        return nil
    end

    Root.Anchored = false

    local Descendants = p27:GetDescendants()

    local function v36(p28) -- line: 425
        if p28:IsA("ParticleEmitter") then
            p28.Enabled = true
        end

        if p28:IsA("Trail") then
            p28.Enabled = true
        end
    end

    for v37, v38 in Descendants do
        local _ = v37 - 1

        if v38:IsA("ParticleEmitter") then
            v38.Enabled = true
        end

        if v38:IsA("Trail") then
            v38.Enabled = true
        end
    end

    WeldUtil:weldParts(Root, p24)
    p27:SetAttribute("RotationSpeed", 359)
    CollectionService:AddTag(p27, "RotatingObject")

    local v39 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(p22.ascendingAnimation), {
        looped = true,
        speed = 0.66
    })
    local v41 = TweenService:Create(p24, TweenInfo.new(CometVolleyConstants.COMET_VOLLEY_ASCEND_DURATION, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        CFrame = CFrame.new(p23)
    })
    local v42 = AudioManager:playAudio(p26, {
        rollOffMaxDistance = 180,
        volumeMultiplier = 1.4,
        looped = false,
        parent = p24,
        position = p24.Position,
        category = AudioCategory.EFFECTS
    })

    v41:Play()
    v41.Completed:Connect(function() -- line: 456
        -- upvalues: p27 (copy), v39 (copy), v42 (copy)
        if v39 ~= nil then
            v39:Stop()
        end

        if v42 ~= nil then
            v42:Stop()
        end

        if p27 ~= nil then
            p27:Destroy()
        end
    end)
end

function self.getTargetPosition(_, p30, p31) -- line: 471
    -- upvalues: GameQueryUtil (copy)
    local Mouse = p30:GetMouse()

    if not Mouse then
        return nil
    end

    local UnitRay = Mouse.UnitRay
    local Character = p30.Character

    if not Character then
        return nil
    end

    local v43 = RaycastParams.new()

    v43.FilterDescendantsInstances = { Character, p31 }
    v43.FilterType = Enum.RaycastFilterType.Exclude

    local v44 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction.Unit * 1000, v43, {
        ignorePart = function(p32) -- ignorePart | line: 486
            return not (not p32:IsA("BasePart") or p32.CanCollide)
        end
    })

    if v44 ~= nil then
        v44 = v44.Position
    end

    return v44 or nil
end

function self.enableTargetIndicator(_, p34, p35) -- line: 503
    -- upvalues: CometVolleyConstants (copy)
    local Mouse = p34:GetMouse()
    local connection

    connection = Mouse.Move:Connect(function() -- line: 506
        -- upvalues: p35 (copy), Mouse (copy), connection (ref), CometVolleyConstants (copy)
        local HitPosition = Mouse.Hit.Position

        p35.CFrame = CFrame.new(HitPosition)
        task.delay(CometVolleyConstants.COMET_VOLLEY_TARGETING_DURATION - 0.15, function() -- line: 509
            -- upvalues: p35 (copy), connection (ref)
            if p35 ~= nil then
                p35:Destroy()
            end

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            return nil
        end)
    end)

    return connection
end

function self.enablePlayerRotation(_, p37, p38, p39) -- line: 523
    -- upvalues: CometVolleyConstants (copy)
    local Mouse = p37:GetMouse()
    local connection

    connection = Mouse.Move:Connect(function() -- line: 526
        -- upvalues: p38 (copy), p39 (copy), Mouse (copy), connection (ref), CometVolleyConstants (copy)
        local HitPosition = Mouse.Hit.Position

        task.delay(CometVolleyConstants.COMET_VOLLEY_TARGETING_DURATION - 0.15, function() -- line: 528
            -- upvalues: connection (ref)
            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            return nil
        end)

        local v45 = HitPosition - p39

        p38:PivotTo((CFrame.new(p39, p39 + v45)))
    end)

    return connection
end

function self.tweenCometToTarget(p40, p41, p42, p43) -- line: 542
    -- upvalues: RandomUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), EffectUtil (copy)
    local Unit = (p42 - p41.Position).Unit
    local v47 = CFrame.lookAt(p41.Position, p42 + Unit)
    local v49 = TweenService:Create(p41, TweenInfo.new(p43, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        CFrame = CFrame.new(p42, v47.Position)
    })

    v49:Play()
    v49.Completed:Connect(function() -- line: 552
        -- upvalues: p40 (copy), p41 (copy), p42 (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), EffectUtil (copy)
        AudioManager:playAudio(RandomUtil.fromList(unpack(p40.cometImpactSounds)), {
            rollOffMaxDistance = 140,
            volumeMultiplier = 0.8,
            position = p42
        })

        if p41 ~= nil then
            p41:Destroy()
        end

        local clone = ReplicatedStorage.Assets.Effects.WizardImpact:Clone()

        if not clone.PrimaryPart then
            return nil
        end

        EffectUtil:playEffects({
            clone
        }, nil)

        local v51 = Vector3.new(0, clone.PrimaryPart.Size.Y / 2 + 0.5, 0)

        clone:PivotTo(CFrame.new(p42 + v51))
        clone.Parent = Workspace
        task.delay(0.5, function() -- line: 572
            -- upvalues: clone (copy), Linear (copy), default (copy)
            local ImageLabel, Brightness = clone.Crack.SurfaceGui.ImageLabel, clone.Crack.SurfaceGui.Brightness

            default(0.5, Linear, function(p44) -- line: 576
                -- upvalues: ImageLabel (copy), Brightness (copy), clone (copy)
                clone.Crack.SurfaceGui.Brightness = Brightness * (1 - p44)
                ImageLabel.ImageTransparency = p44 * 0.4
            end)
            task.wait(1.5)
            default(1.5, Linear, function(p45) -- line: 582
                -- upvalues: ImageLabel (copy)
                ImageLabel.ImageTransparency = 0.4 + p45 * 0.6
            end):Wait()
            clone:Destroy()
        end)
    end)
end

function self.isValidItem(_, p47) -- line: 590
    -- upvalues: ItemType (copy)
    return p47 == ItemType.HERO_COMET_VOLLEY or p47 == ItemType.VILLAIN_COMET_VOLLEY
end

KnitClient.CreateController(self.new())

return nil
