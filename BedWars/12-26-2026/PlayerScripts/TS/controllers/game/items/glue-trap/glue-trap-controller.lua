-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCharacter, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "GlueTrapController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlueTrapController"
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitClient (copy), OutQuad (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy), GameSound (copy), images (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("GlueTrap", function(p3) -- line: 45
        -- upvalues: KnitClient (copy), Players (copy), images (copy)
        local TeamId = p3:GetAttribute("TeamId")
        local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.id
        end

        local v4 = TeamId == v3

        local function v5(p4) -- line: 52
            -- upvalues: v4 (copy), images (copy)
            if p4:IsA("MeshPart") and p4.Name ~= "Bucket_Steel2.001" and p4.Name ~= "bucket_hand_mesh" and p4.Name ~= "bucket_mesh" then
                local v6 = if v4 then images.items.glue_trap.handle_descendant_2 else images.items.glue_trap.handle_descendant

                p4.TextureID = v6
            end
        end

        for v7, descendant in (p3:GetDescendants()) do
            local _ = v7 - 1

            if descendant:IsA("MeshPart") and descendant.Name ~= "Bucket_Steel2.001" and descendant.Name ~= "bucket_hand_mesh" and descendant.Name ~= "bucket_mesh" then
                if v4 then
                    descendant.TextureID = images.items.glue_trap.handle_descendant_2
                else
                    descendant.TextureID = images.items.glue_trap.handle_descendant
                end
            end
        end

        p3.DescendantAdded:Connect(function(p5) -- line: 66
            -- upvalues: v5 (copy)
            return v5(p5)
        end)
    end)
    WatchCharacter(function(p6, p7) -- line: 70
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        p7:GetAttributeChangedSignal("GlueSlow"):Connect(function() -- line: 71
            -- upvalues: p6 (copy), p7 (copy), p2 (copy), KnitClient (copy), Players (copy)
            if p7:GetAttribute("GlueSlow") ~= nil then
                if Players.LocalPlayer == p6 then
                    p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        blockSprint = false,
                        moveSpeedMultiplier = p7:GetAttribute("GlueSlow")
                    })
                end
            elseif Players.LocalPlayer == p6 and p2.speedMaid then
                p2.speedMaid:Destroy()
                p2.speedMaid = nil
            end
        end)
    end)
    default2.Client:OnEvent("GlueTrapPlayAlertedAnim", function(p8) -- line: 87
        -- upvalues: p2 (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local Character = p8.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character == nil then
            return nil
        end

        local PrimaryPart = p8.trap.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        local v8 = p2:getTrapAnimator(p8.trap)

        if not v8 then
            return nil
        end

        PrimaryPart.CFrame = CFrame.lookAt(PrimaryPart.Position, Character)
        AudioManager:playAudio(GameSound.CHARGING_GLOOP_ALERT, {
            rollOffMaxDistance = 100,
            rollOffMinDistance = 30,
            position = p8.trap:GetPivot().Position
        })

        local track = v8:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_CHARGING_ALERTED))
        local track2 = track

        track:Play()
        task.delay(1, function() -- line: 118
            -- upvalues: track2 (ref), p8 (copy), v8 (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
            if not (p8.trap:IsDescendantOf(Workspace) and p8.player.Parent) or p8.trap:GetAttribute("ChargingTargetUserId") ~= p8.player.UserId then
                return nil
            end

            local PrimaryPart = p8.trap.PrimaryPart

            if not PrimaryPart then
                return nil
            end

            AudioManager:createAudioPlayer(GameSound.CHARGING_GLOOP_LOOP, {
                looping = true,
                name = "GloopChargingSound",
                volume = 0.5,
                play = true,
                parent = PrimaryPart
            })
            track2 = v8:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_CHARGING))
            track2:Play()
        end)
    end)
    default2.Client:OnEvent("GlueTrapStopCharging", function(p9) -- line: 140
        -- upvalues: p2 (copy), AnimationType (copy), GameAnimationUtil (copy)
        local trap = p9.trap

        if trap ~= nil then
            trap = trap.PrimaryPart

            if trap ~= nil then
                trap = trap:FindFirstChild("GloopChargingSound")
            end
        end

        local v9 = p2:getTrapAnimator(p9.trap)

        if v9 then
            for _, v10 in v9:GetPlayingAnimationTracks() do
                if v10.IsPlaying then
                    v10:Stop()
                end
            end

            local track = v9:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_IDLE))

            track:AdjustSpeed(0.1)
            track:Play()
        end

        if trap then
            trap:Destroy()
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p10) -- line: 164
        -- upvalues: p2 (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local projectile = p10.projectile

        if p10.projectileType ~= "glue_trap" then
            return nil
        end

        local v11 = p2:getTrapAnimator(projectile)

        if not v11 then
            return nil
        end

        local track = v11:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_FLYING))

        track:AdjustSpeed(0.1)
        track:Play()
        AudioManager:createAudioPlayer(GameSound.GLOOP_LOOP, {
            looping = true,
            volume = 3,
            play = true,
            parent = projectile:FindFirstChildWhichIsA("BasePart")
        })
    end)
    ClientSyncEvents.ProjectileHit:connect(function(p11) -- line: 185
        -- upvalues: AudioManager (copy), GameSound (copy)
        if p11:isCancelled() or p11.projectileType ~= "glue_trap" and p11.projectileType ~= "glue_trap_charging" then
            return nil
        end

        AudioManager:playAudio(GameSound.GLOOP_LANDED, {
            position = p11.hitData.hitCFrame.Position
        })
    end)
    default2.Client:OnEvent("GlueTrapReplace", function(p12) -- line: 196
        -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
        for _, v12 in p12.trap do
            local Descendants = v12:GetDescendants()

            local function v13(p13) -- line: 200
                -- upvalues: TweenService (copy)
                if p13:IsA("BasePart") then
                    TweenService:Create(p13, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Transparency = 1
                    }):Play()
                end
            end

            for v14, v15 in Descendants do
                v13(v15, v14 - 1, Descendants)
            end

            local clone = ReplicatedStorage.Assets.Effects.LightUpgradeEffect:Clone()

            clone.CFrame = v12:GetPivot()
            clone.Parent = Workspace
            task.delay(1, function() -- line: 216
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end
    end)
    default2.Client:OnEvent("GlueTrapAddCharging", function(p14) -- line: 221
        -- upvalues: p2 (copy), TweenService (copy)
        p2:setInitialTransparency(p14.trap, 1)

        local Descendants = p14.trap:GetDescendants()

        local function v16(p15) -- line: 224
            -- upvalues: TweenService (copy)
            if p15:IsA("BasePart") then
                TweenService:Create(p15, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Transparency = 0
                }):Play()
            end
        end

        for v17, v18 in Descendants do
            v16(v18, v17 - 1, Descendants)
        end
    end)
    WatchCollectionTag("GlueTrap", function(p16) -- line: 236
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), OutQuad (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if not p16:IsDescendantOf(Workspace) then
            p16.AncestryChanged:Wait()
        end

        local t4

        if not p16:IsDescendantOf(Workspace) or table.find(CollectionService:GetTags(p16), "GlueTrap") == nil then
            return nil
        else
            task.spawn(function() -- line: 243
                -- upvalues: p2 (copy), KnitClient (copy), AnimationType (copy), GameSound (copy)
                if not p2.isPreloaded then
                    KnitClient.Controllers.PreloadController:runPreload({
                        sounds = {
                            GameSound.GLOOP_POP,
                            GameSound.GLOOP_TRIGGER,
                            GameSound.CHARGING_GLOOP_ALERT,
                            GameSound.CHARGING_GLOOP_LOOP
                        },
                        animations = {
                            AnimationType.GLUE_TRAP_JUMP,
                            AnimationType.GLUE_TRAP_IDLE,
                            AnimationType.GLUE_TRAP_CHARGING,
                            AnimationType.GLUE_TRAP_CHARGING_ALERTED
                        }
                    })
                    p2.isPreloaded = true
                end
            end)

            local v20 = p2:getTrapAnimator(p16)

            t4 = {}
            t4[1] = v20

            if v20 then
                local track = v20:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_IDLE))

                track:AdjustSpeed(0.1)
                track:Play()
            end
        end

        p16.Destroying:Connect(((function(p17)
            return function() -- line: 258
                -- upvalues: p17 (copy), p16 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), OutQuad (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                local DestroyedBySwapping = p16:GetAttribute("DestroyedBySwapping")

                if DestroyedBySwapping ~= 0 and DestroyedBySwapping == DestroyedBySwapping and DestroyedBySwapping ~= "" and DestroyedBySwapping then
                    return nil
                end

                local clone = p16:Clone()

                CollectionService:RemoveTag(clone, "GlueTrap")
                clone.Parent = Workspace

                local PrimaryPart = p16.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame
                end

                if not PrimaryPart then
                    clone:Destroy()

                    return nil
                end

                clone:PivotTo(PrimaryPart)

                local Descendants = clone:GetDescendants()

                local function v21(p18) -- line: 277
                    if p18:IsA("BasePart") then
                        p18.CanCollide = false
                        p18.CanQuery = false
                    end
                end

                for v22, v23 in Descendants do
                    local _ = v22 - 1

                    if v23:IsA("BasePart") then
                        v23.CanCollide = false
                        v23.CanQuery = false
                    end
                end

                local PrimaryPart2 = clone.PrimaryPart

                if PrimaryPart2 ~= nil then
                    local GloopChargingSound = PrimaryPart2:FindFirstChild("GloopChargingSound")

                    if GloopChargingSound ~= nil then
                        GloopChargingSound:Destroy()
                    end
                end

                local PrimaryPartPosition = PrimaryPart.Position

                AudioManager:playAudio(GameSound.GLOOP_TRIGGER, {
                    position = PrimaryPartPosition,
                    category = AudioCategory.EFFECTS
                })
                p17[1] = p2:getTrapAnimator(clone)

                if p17[1] then
                    local track = p17[1]:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GLUE_TRAP_JUMP))

                    track:AdjustSpeed(0.1)
                    track:Play()
                end

                local clone2 = ReplicatedStorage.Assets.Effects.GlueExplosion:Clone()
                local v24 = PrimaryPart + Vector3.new(0, 5, 0)

                default(0.4, OutQuad, function(p19) -- line: 307
                    -- upvalues: clone (copy), PrimaryPart (ref), v24 (copy)
                    local PrimaryPart2 = clone.PrimaryPart

                    if PrimaryPart2 ~= nil then
                        PrimaryPart2 = PrimaryPart2.Parent
                    end

                    if not PrimaryPart2 then
                        return nil
                    end

                    clone:PivotTo(PrimaryPart:Lerp(v24, p19))
                end)
                task.delay(0.4, function() -- line: 317
                    -- upvalues: clone (copy), clone2 (copy), v24 (copy), AudioCategory (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
                    clone:Destroy()
                    clone2.Position = v24.Position
                    clone2.Parent = Workspace

                    for _, descendant in clone2:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(30)
                        end
                    end

                    AudioManager:playAudio(GameSound.GLOOP_POP, {
                        rollOffMinDistance = 30,
                        rollOffMaxDistance = 100,
                        position = v24.Position,
                        category = AudioCategory.EFFECTS
                    })
                end)
                task.delay(1.5, function() -- line: 333
                    -- upvalues: clone2 (copy)
                    clone2:Destroy()
                end)
            end
        end)(t4)))
    end)
end

function self.setInitialTransparency(_, p21, p22) -- line: 339
    for _, descendant in p21:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Transparency = p22
        end
    end
end

function self.getTrapAnimator(_, p24) -- line: 346
    local v25 = p24:WaitForChild("AnimationController", 3)

    if v25 then
        local v26 = v25:WaitForChild("Animator", 3)

        if if v26 == nil then v26 else v26:IsA("Animator") then
            return v26
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
