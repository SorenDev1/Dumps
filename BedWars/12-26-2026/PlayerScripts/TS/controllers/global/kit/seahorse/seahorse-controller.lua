-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCollectionTag = out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "base-kit-controller").BaseKitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SeahorseUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "seahorse", "seahorse-util").SeahorseUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local SeahorseDisplay = RuntimeLib.import(script, script.Parent, "seahorse-display").SeahorseDisplay
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "SeahorseController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: BaseKitController (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), images (copy)
    BaseKitController.constructor(p1, BedwarsKit.SEAHORSE, {
        imageIds = {
            images.kits.seahorse.seahorse_level_1,
            images.kits.seahorse.seahorse_level_4,
            images.kits.seahorse.seahorse_level_3,
            images.kits.seahorse.seahorse_level_2
        },
        sounds = {
            GameSound.SEAHORSE_DAMAGE_BEAM,
            GameSound.SEAHORSE_DAMAGE_SHOT_1,
            GameSound.SEAHORSE_DAMAGE_SHOT_2,
            GameSound.SEAHORSE_EVOLVE_1,
            GameSound.SEAHORSE_EVOLVE_2,
            GameSound.SEAHORSE_EVOLVE_3,
            GameSound.SEAHORSE_FREEZE,
            GameSound.SEAHORSE_HEAL_BEAM,
            GameSound.SEAHORSE_HEAL_SHOT_1,
            GameSound.SEAHORSE_HEAL_SHOT_2,
            GameSound.SEAHORSE_SPEEDUP
        },
        animations = {
            AnimationType.SEAHORSE_BEAM,
            AnimationType.SEAHORSE_IDLE_LOOP,
            AnimationType.SEAHORSE_SHOOT,
            AnimationType.SEAHORSE_SPAWN,
            AnimationType.SEAHORSE_SWIM_LOOP
        }
    })
    p1.Name = "SeahorseController"
    p1.seahorseMap = {}
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 55
    -- upvalues: KnitClient (copy), src (copy), default3 (copy), SeahorseDisplay (copy)
    p4:GiveTask(default3.Client:Get("UpdateSeahorseStacks"):Connect(function(p5) -- line: 56
        -- upvalues: p3 (copy), KnitClient (copy), src (copy), SeahorseDisplay (copy)
        if p3.stackStatusTree then
            src.update(p3.stackStatusTree, src.createElement(SeahorseDisplay, {
                stacks = p5.stacks
            }))
        else
            p3.stackStatusTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(SeahorseDisplay, {
                stacks = p5.stacks
            }))
        end
    end))
end

function self.onKitLocalDeactivated(p6) -- line: 68
    -- upvalues: src (copy)
    if p6.stackStatusTree then
        src.unmount(p6.stackStatusTree)
        p6.stackStatusTree = nil
    end
end

function self.onKitReplicationActivated(p7, p8) -- line: 74
    -- upvalues: RandomUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), SeahorseUtil (copy), default3 (copy), GameSound (copy), EffectUtil (copy)
    p8:GiveTask(WatchCollectionTag("seahorse_data", function(p9) -- line: 75
        -- upvalues: p7 (copy), p8 (copy)
        p8:GiveTask(p7:registerSeahorseData(p9))
    end))
    p8:GiveTask(default3.Client:Get("SeahorseBeamBlast"):Connect(function(p10) -- line: 78
        -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        local PrimaryPart = p10.target.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        local v3 = p10.target == Players.LocalPlayer.Character

        if v3 then
            local v5 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = p10.heal and 1.2 or 0.3
            })

            task.delay(p10.heal and 2.5 or 0.5, function() -- line: 92
                -- upvalues: v5 (copy)
                v5.Destroy()
            end)
        end

        local v6 = if p10.heal then GameSound.SEAHORSE_SPEEDUP else GameSound.SEAHORSE_FREEZE

        if v3 then
            PrimaryPart = nil
        end

        AudioManager:playAudio(v6, {
            position = PrimaryPart
        })
    end))
    p8:GiveTask(default3.Client:Get("SeahorseBasicShot"):Connect(function(p11) -- line: 100
        -- upvalues: p7 (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), SeahorseUtil (copy), GameSound (copy), EffectUtil (copy)
        local v7 = p7.seahorseMap[p11.fromSeahorseId]
        local v8 = if v7 == nil then v7 else v7.model
        local PrimaryPart = p11.target.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Parent
        end

        if not PrimaryPart then
            return nil
        end

        local seahorse = ReplicatedStorage.Assets.Effects.seahorse
        local v9 = Maid.new()
        local v10 = true

        v9:GiveTask(function() -- line: 119
            -- upvalues: v10 (ref)
            v10 = false

            return v10
        end)

        if v7 then
            v7.inAction = true
            v7.target = p11.target
            v9:GiveTask(function() -- line: 126
                -- upvalues: v7 (copy)
                v7.inAction = false
                v7.target = nil
            end)
        end

        local n1 = 0
        local v11 = false

        while true do
            if v11 then
                n1 += 1
            else
                v11 = true
            end

            if not (n1 < p11.shotCount and v10) or not (if v8 == nil then v8 else v8.Parent) then
                break
            end

            local startPosition = v8.RootPart.start.Position
            local clone = (if p11.heal then seahorse.heal_shard else seahorse.damage_shard):Clone()

            clone.Parent = Workspace

            local v12 = if p11.heal then RandomUtil.fromList(GameSound.SEAHORSE_HEAL_SHOT_1, GameSound.SEAHORSE_HEAL_SHOT_2) else RandomUtil.fromList(GameSound.SEAHORSE_DAMAGE_SHOT_1, GameSound.SEAHORSE_DAMAGE_SHOT_2)
            local t6 = {
                position = if (if v7 == nil then v7 else v7.data.Owner.Value) == Players.LocalPlayer.Character then nil else startPosition
            }

            t6.playbackSpeedMultiplier = 0.95 + math.random() * 0.1
            AudioManager:playAudio(v12, t6)

            local Animator = v8.AnimationController:FindFirstChild("Animator")

            if Animator then
                GameAnimationUtil:playAnimation(Animator, AnimationType.SEAHORSE_SHOOT)
            end

            local v13 = default2(SeahorseUtil.BASIC_SHOT_TRAVEL_DURATION_SEC, Linear, function(p12) -- line: 168
                -- upvalues: p11 (copy), v9 (copy), startPosition (copy), clone (copy)
                local PrimaryPart = p11.target.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame.Position
                end

                if not PrimaryPart then
                    return v9:DoCleaning()
                end

                local v14 = startPosition:Lerp(PrimaryPart, p12)
                local Unit = (PrimaryPart - startPosition).Unit

                clone.CFrame = CFrame.new(v14, PrimaryPart + Unit)
                clone.CFrame = clone.CFrame * CFrame.Angles(0, 0, 3.141592653589793 * (if p11.heal then 1 else -1))
            end)

            v9:GiveTask(function() -- line: 184
                -- upvalues: v13 (copy)
                return v13:Cancel()
            end)
            task.spawn(function() -- line: 187
                -- upvalues: p11 (copy), seahorse (copy), clone (copy), v13 (copy), RandomUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                v13:Wait()

                local clone2 = (if p11.heal then seahorse.heal_impact else seahorse.damage_impact):Clone()

                EffectUtil:disableEffects(clone2:GetDescendants())

                local CFramePosition = clone.CFrame.Position

                clone2.Position = CFramePosition
                clone2.Parent = Workspace
                EffectUtil:playEffects({
                    clone2
                }, p11.target, {
                    destroyAfterSec = 3
                })
                clone:Destroy()

                local v16 = if p11.heal then RandomUtil.fromList(GameSound.TRINITY_LIGHT_ORB_HEAL) else RandomUtil.fromList(GameSound.ICICLE_IMPACT_1, GameSound.ICICLE_IMPACT_2)

                if p11.target == Players.LocalPlayer.Character then
                    CFramePosition = nil
                end

                AudioManager:playAudio(v16, {
                    position = CFramePosition,
                    playbackSpeedMultiplier = 0.95 + math.random() * 0.1,
                    volumeMultiplier = p11.heal and 0.4 or 1
                })
            end)
            task.wait(SeahorseUtil.TIME_BETWEEN_BASIC_SHOT_SEC)
        end

        if not v7 then
            return
        end

        v7.target = nil
        task.delay(0.2, function() -- line: 210
            -- upvalues: v7 (copy)
            v7.inAction = false
        end)
    end))
    p8:GiveTask(default3.Client:Get("SeahorseShootBeam"):Connect(function(p13) -- line: 215
        -- upvalues: p7 (copy), AudioManager (copy), Linear (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), SeahorseUtil (copy), GameSound (copy)
        local v17 = if p13.heal then Color3.fromRGB(70, 253, 42) else Color3.fromRGB(188, 231, 249)
        local seahorse = ReplicatedStorage.Assets.Effects.seahorse
        local v18 = p7.seahorseMap[p13.fromSeahorseId]

        if not v18 then
            return nil
        end

        local model = v18.model
        local PrimaryPart = p13.target.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Parent
        end

        if not PrimaryPart then
            return nil
        end

        local v19 = Maid.new()
        local v20 = true

        v19:GiveTask(function() -- line: 234
            -- upvalues: v20 (ref)
            v20 = false
        end)
        v18.inAction = true
        v18.target = p13.target
        v19:GiveTask(function() -- line: 240
            -- upvalues: v18 (copy)
            v18.inAction = false
            v18.target = nil
        end)
        v18.beamMaid = v19

        local start = model.RootPart.start

        AudioManager:playAudio(if p13.heal then GameSound.SEAHORSE_HEAL_BEAM else GameSound.SEAHORSE_DAMAGE_BEAM, {
            position = if (if v18 == nil then v18 else v18.data.Owner.Value) == Players.LocalPlayer.Character then nil else start.Position
        })

        local Animator = model.AnimationController:FindFirstChild("Animator")

        if Animator then
            local v22 = GameAnimationUtil:playAnimation(Animator, AnimationType.SEAHORSE_BEAM)

            if v22 then
                v19:GiveTask(function() -- line: 261
                    -- upvalues: v22 (copy)
                    return v22:Stop(0.1)
                end)
            end
        end

        for _, descendant in start:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true
                descendant.Color = ColorSequence.new(v17)
                v19:GiveTask(function() -- line: 270
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false

                    return descendant.Enabled
                end)
            end
        end

        local clone = (if p13.heal then seahorse.heal_impact else seahorse.damage_impact):Clone()

        v19:GiveTask(clone)

        local v23 = clone:FindFirstChild("end")

        for _, child in model.Beam:GetChildren() do
            if child:IsA("Beam") then
                child.Color = ColorSequence.new(v17)
                child.Attachment1 = v23
                child.Enabled = true
                v19:GiveTask(function() -- line: 286
                    -- upvalues: child (copy)
                    child.Enabled = false

                    return child.Enabled
                end)
            end
        end

        local _CFrame = start.CFrame

        clone.CFrame = _CFrame
        clone.Parent = Workspace

        local v24 = default2(0.2, Linear, function(p14) -- line: 294
            -- upvalues: p13 (copy), v19 (copy), clone (copy), _CFrame (copy)
            local PrimaryPart = p13.target.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            if not PrimaryPart then
                return v19:DoCleaning()
            end

            local v25 = _CFrame.Position:Lerp(PrimaryPart, p14)
            local Unit = (PrimaryPart - _CFrame.Position).Unit

            clone.CFrame = CFrame.new(v25, PrimaryPart + Unit)
        end)

        v19:GiveTask(function() -- line: 308
            -- upvalues: v24 (copy)
            return v24:Cancel()
        end)
        task.spawn(function() -- line: 311
            -- upvalues: p13 (copy), v19 (copy), v20 (ref), clone (copy), v24 (copy), RunService (copy)
            v24:Wait()

            if not v20 then
                return nil
            end

            v19:GiveTask(RunService.Heartbeat:Connect(function() -- line: 316
                -- upvalues: p13 (copy), v19 (copy), clone (copy)
                if not p13.target.PrimaryPart then
                    return v19:DoCleaning()
                end

                clone.Position = p13.target.PrimaryPart.Position
            end))
        end)
        task.delay(SeahorseUtil.BEAM_DURATION_SEC, function() -- line: 323
            -- upvalues: v19 (copy)
            v19:DoCleaning()
        end)
    end))
    p8:GiveTask(default3.Client:Get("SeahorseBeamEnd"):Connect(function(p15) -- line: 327
        -- upvalues: p7 (copy)
        local v26 = p7.seahorseMap[p15.fromSeahorseId]

        if v26 ~= nil then
            local beamMaid = v26.beamMaid

            if beamMaid ~= nil then
                beamMaid:DoCleaning()
            end
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 339
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 341
end

function self.onAbilityUsed(_, _, _) -- line: 343
end

function self.registerSeahorseData(p23, p24) -- line: 345
    -- upvalues: default (copy), Maid (copy)
    local v27 = Maid.new()

    if not p24:WaitForChild("Loaded", 5) then
        default.Warn("[SeahorseController] Loaded marker was not available for " .. p24.Name .. ".")

        return v27
    end

    v27:GiveTask(p24.AncestryChanged:Connect(function() -- line: 352
        -- upvalues: v27 (copy)
        v27:DoCleaning()
    end))

    local v28 = Maid.new()

    v27:GiveTask(v28)
    v28:GiveTask(p23:spawnSeahorse(p24))
    v27:GiveTask(p24:GetAttributeChangedSignal("Level"):Connect(function() -- line: 358
        -- upvalues: p23 (copy), p24 (copy), v28 (copy)
        v28:DoCleaning()
        v28:GiveTask(p23:spawnSeahorse(p24, true))
    end))

    return v27
end

function self.spawnSeahorse(p25, p26, p27) -- line: 364
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    local v29 = p27 ~= nil and p27
    local v30 = Maid.new()
    local v31 = p26:WaitForChild("Owner", 1)

    if v31 ~= nil then
        v31 = v31.Value
    end

    if if v31 == nil then v31 else v31:IsA("Model") then
        local v32 = EntityUtil:getEntity(v31)

        if if v32 == nil then v32 else v32:isAlive() then
            local clone = ReplicatedStorage.Assets.Misc.seahorse:FindFirstChild("level_" .. tostring(p26:GetAttribute("Level"))):Clone()

            p25.seahorseMap[p26:GetAttribute("Id")] = {
                model = clone,
                data = p26
            }
            print("SPAWNING: " .. tostring(p26:GetAttribute("Id")))
            v30:GiveTask(clone)

            local AnimationController = clone:FindFirstChild("AnimationController")

            if AnimationController ~= nil then
                AnimationController = AnimationController:FindFirstChild("Animator")
            end

            local v33 = if v31 == Players.LocalPlayer.Character then RunService.RenderStepped else RunService.Heartbeat
            local n2 = 50
            local v34, v35 = clone:GetPivot().Position, clone:GetPivot().Position
            local v36 = true
            local v37 = Vector3.new(0, 0, 0)
            local v38

            v30:GiveTask(v33:Connect(function(p28) -- line: 412
                -- upvalues: p25 (copy), p26 (copy), v30 (copy), v32 (copy), clone (copy), AnimationController (ref), n2 (ref), v34 (ref), v35 (ref), v36 (ref), v37 (ref), v38 (ref), AnimationType (copy), GameAnimationUtil (copy)
                if not (v32:isAlive() and v32:isStreamedIn() and clone.PrimaryPart) then
                    return v30:DoCleaning()
                end

                local PrimaryPart = v32:getInstance().PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame
                end

                if not PrimaryPart then
                    return nil
                end

                v34 = PrimaryPart * Vector3.new(-3, 1.5, 0)

                local v39 = p25.seahorseMap[p26:GetAttribute("Id")]
                local v40 = if v39 == nil then v39 else v39.inAction

                if v36 then
                    local v41 = v38

                    if v41 ~= nil then
                        v41:Stop()
                    end

                    local v42 = v38

                    if v42 ~= nil then
                        v42:Destroy()
                    end

                    v38 = nil
                end

                if not v36 and v40 then
                    n2 = 0
                end

                if not v36 and not v40 then
                    local v44 = n2

                    n2 = math.min(v44 + 50 * p28 * 2, 50)

                    if AnimationController and not v38 then
                        v38 = GameAnimationUtil:playAnimation(AnimationController, AnimationType.SEAHORSE_SWIM_LOOP, {
                            looped = true
                        })
                    end
                end

                local Position = clone:GetPrimaryPartCFrame().Position
                local Magnitude = (v34 - Position).Magnitude
                local v45 = if Magnitude > 60 then v34 else Position:Lerp(v34, (math.clamp(p28 * n2 / Magnitude, 0, 1)))

                if v40 then
                    Vector3.new(v37.X, 0, v37.Z)

                    local v48 = if v37.Magnitude > 15 * p28 then v37.Unit * (15 * p28) else v37 * math.max(1 - 0.8 * p28, 0)

                    v45 = v35 + v48
                end

                local PrimaryPartCFrame = clone:GetPrimaryPartCFrame()
                local v51 = CFrame.new(v45) * (PrimaryPartCFrame - PrimaryPartCFrame.Position)

                clone:PivotTo(v51)
                v37 = v45 - v35
                v35 = v45
                v36 = (v45 - v34).Magnitude < 0.5

                if v39 ~= nil then
                    v39 = v39.target

                    if v39 ~= nil then
                        v39 = v39.PrimaryPart

                        if v39 ~= nil then
                            v39 = v39.Position
                        end
                    end
                end

                local v52 = v39 or PrimaryPart * Vector3.new(-3, 1.5, -1)

                if v45 == v52 then
                    v52 = v45 + Vector3.new(1, 0, 0)
                end

                clone:PivotTo(v51:Lerp(CFrame.new(v45, v52), (math.clamp(p28 * 10, 0, 1))))
            end))
            clone.Parent = game.Workspace

            if AnimationController then
                GameAnimationUtil:playAnimation(AnimationController, AnimationType.SEAHORSE_IDLE_LOOP, {
                    looped = true
                })
                GameAnimationUtil:playAnimation(AnimationController, AnimationType.SEAHORSE_SPAWN)
            end

            if v29 then
                local PrimaryPart = v32:getInstance().PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                local AudioManager2, v55, t9, PrimaryPart2, v56

                if v32:getInstance() == Players.LocalPlayer.Character then
                    AudioManager2 = AudioManager
                    v55 = ({
                        GameSound.SEAHORSE_EVOLVE_1,
                        GameSound.SEAHORSE_EVOLVE_2,
                        GameSound.SEAHORSE_EVOLVE_3
                    })[p26:GetAttribute("Level") - 1 + 1]
                    t9 = {}
                    v56 = false
                elseif PrimaryPart then
                    AudioManager2 = AudioManager
                    v55 = ({
                        GameSound.SEAHORSE_EVOLVE_1,
                        GameSound.SEAHORSE_EVOLVE_2,
                        GameSound.SEAHORSE_EVOLVE_3
                    })[p26:GetAttribute("Level") - 1 + 1]
                    t9 = {}
                    PrimaryPart2 = PrimaryPart
                    v56 = false
                else
                    v56 = true
                end

                if not v56 then
                    t9.position = PrimaryPart2
                    AudioManager2:playAudio(v55, t9)
                end
            end
        end
    end

    return v30
end

KnitClient.CreateController(self.new())

return nil
