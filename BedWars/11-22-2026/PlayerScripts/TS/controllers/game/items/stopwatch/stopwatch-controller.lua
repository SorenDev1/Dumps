-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "catrom", "src")
local InOutCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutCubic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local StopwatchConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "stopwatch", "stopwatch-constants").StopwatchConstants
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "StopwatchController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StopwatchController"
    p1.stopwatchAbilities = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioManager (copy), src (copy), InOutCubic (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), CooldownId (copy), StopwatchConstants (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    RunService.Heartbeat:Connect(function() -- line: 44
        -- upvalues: p2 (copy)
        for v4, v5 in p2.stopwatchAbilities do
            if v4.PrimaryPart and time() > v5.nextCaptureCheckpoint then
                local v6 = p2:getCurrentAnimationOfCharacter(v4)

                if v6 ~= nil then
                    v5.nextCaptureCheckpoint = time() + 1
                    table.insert(v5.checkpoints, {
                        cframe = v4:GetPrimaryPartCFrame(),
                        animation = v6
                    })
                end
            end
        end
    end)
    default2.Client:OnEvent("StopwatchActivated", function(p3) -- line: 61
        -- upvalues: p2 (copy), Flamework (copy), AudioManager (copy), Maid (copy), Players (copy), CooldownId (copy), StopwatchConstants (copy), GameSound (copy)
        local character = p3.character
        local v7 = p2:createOriginMarker(p3.cframe)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(character)
        local v8 = p2:getCurrentAnimationOfCharacter(character)

        if v8 == nil then
            return nil
        end

        local STOPWATCH_ACTIVATED = GameSound.STOPWATCH_ACTIVATED
        local PrimaryPart = character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local v9 = AudioManager:playAudio(STOPWATCH_ACTIVATED, {
            position = PrimaryPart,
            parent = character.PrimaryPart,
            rollOffMaxDistance = 150,
            volumeMultiplier = 1.5
        })
        local STOPWATCH_TICKING = GameSound.STOPWATCH_TICKING
        local PrimaryPart2 = character.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.Position
        end

        local v10 = AudioManager:playAudio(STOPWATCH_TICKING, {
            position = PrimaryPart2,
            parent = character.PrimaryPart,
            rollOffMaxDistance = 150,
            looped = true
        })

        if v10 and v9 then
            local v11 = Maid.new()

            v11:GiveTask(v10)
            v11:GiveTask(p2:attachActiveEffects(character))

            if Players.LocalPlayer == PlayerFromCharacter then
                v11:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.STOPWATCH))
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.STOPWATCH, StopwatchConstants.DURATION, {
                    cooldownBar = {
                        color = Color3.fromRGB(81, 134, 180)
                    }
                })
            end

            p2.stopwatchAbilities[character] = {
                marker = v7,
                nextCaptureCheckpoint = time() + 1,
                activeMaid = v11,
                checkpoints = {
                    {
                        cframe = p3.cframe,
                        animation = v8
                    }
                }
            }
        end
    end)
    default2.Client:OnEvent("StopwatchExpired", RuntimeLib.async(function(p4) -- line: 120
        -- upvalues: p2 (copy), AudioManager (copy), src (copy), InOutCubic (copy), CollectionService (copy), Players (copy), Workspace (copy), default (copy), GameSound (copy)
        local character = p4.character
        local v12 = p2:getCurrentAnimationOfCharacter(character)

        if v12 == nil then
            return nil
        end

        local v13 = p2.stopwatchAbilities[character]

        if v13 == nil then
            return nil
        end

        v13.activeMaid:DoCleaning()

        if p4.effect == false then
            p2:clearAbility(character)

            return nil
        end

        table.insert(v13.checkpoints, {
            cframe = character:GetPrimaryPartCFrame(),
            animation = v12
        })

        local v14 = p2:cleanCheckpoints(v13.checkpoints)

        character.Archivable = true

        local clone = character:Clone()

        clone.HumanoidRootPart.Anchored = true
        CollectionService:RemoveTag(clone, "entity")
        CollectionService:RemoveTag(clone, "inventory-entity")

        local Shirt = clone:FindFirstChildOfClass("Shirt")

        if Shirt ~= nil then
            Shirt:Destroy()
        end

        local Pants = clone:FindFirstChildOfClass("Pants")

        if Pants ~= nil then
            Pants:Destroy()
        end

        for _, descendant in clone:GetDescendants() do
            if not descendant:IsA("BasePart") or descendant == clone.PrimaryPart then
                if descendant:IsA("Decal") and descendant.Name ~= "face" or descendant:IsA("Texture") or descendant:IsA("BillboardGui") or descendant:IsA("Beam") or descendant:IsA("ParticleEmitter") then
                    descendant:Destroy()
                elseif descendant:IsA("SpecialMesh") then
                    descendant.TextureId = ""
                end
            else
                descendant.Color = Color3.fromRGB(81, 134, 180)
                descendant.Material = Enum.Material.Neon
                descendant.Transparency = 0.7

                if descendant:IsA("MeshPart") then
                    descendant.TextureID = ""
                end
            end
        end

        clone.Parent = Workspace

        local animation = nil
        local t8 = {}
        local Animator = clone.Humanoid.Animator

        character:SetAttribute("Transparency", 1)

        local v15 = p4.teleportBackTime - Workspace:GetServerTimeNow() + 0.1

        if p4.player == Players.LocalPlayer then
            if clone.Humanoid == nil then
                return nil
            end

            Workspace.CurrentCamera.CameraSubject = clone.Humanoid
            AudioManager:playAudio(GameSound.STOPWATCH_REWINDING, {
                volumeMultiplier = 2,
                playbackSpeedMultiplier = 1 / v15
            })
        end

        local v16 = #v14

        local function v17(p5) -- line: 187
            return p5.cframe
        end

        local v18 = table.create(#v14)

        for v19, v20 in v14 do
            local _ = v19 - 1

            v18[v19] = v20.cframe
        end

        local v21 = src.new(v18, 0.5, 0)

        local function v22() -- line: 198
            -- upvalues: v21 (copy)
            v21:SolvePosition(0.5)
        end

        if pcall(v22) == true then
            default(v15, InOutCubic, function(p6) -- line: 202
                -- upvalues: v14 (copy), clone (copy), animation (ref), t8 (copy), Animator (copy), v16 (ref), v21 (copy)
                local v23 = math.clamp(p6, 0, 1)
                local v24 = v21:SolvePosition(v23)
                local v25 = v24 + v21:SolveVelocity(v23) * Vector3.new(1, 0, 1)

                clone:PivotTo(CFrame.lookAt(v24, v25))

                if animation then
                    local animation2 = animation
                    local v26 = t8[animation2]

                    if v26 ~= nil then
                        v26:AdjustSpeed(v23 * 2)
                    end
                end

                local v27 = v14[v16 - 1 + 1]

                if v27 == nil then
                    return nil
                end

                if not ((v24 - v27.cframe.Position).Magnitude < 3) then
                    return
                end

                v16 -= 1

                local animation2 = animation

                if animation2 == v27.animation then
                    return nil
                end

                if animation then
                    local animation2 = animation
                    local v28 = t8[animation2]

                    if v28 ~= nil then
                        v28:Stop()
                    end
                end

                local animation3 = v27.animation
                local v29

                if t8[animation3] ~= nil then
                    v29 = t8[v27.animation]
                else
                    v29 = Animator:LoadAnimation(v27.animation)
                    t8[v27.animation] = v29
                end

                if v29 ~= nil then
                    v29:Play()
                end

                animation = v27.animation
            end, 1, 0):Wait()
        end

        clone:Destroy()
        character.Archivable = false
        character:SetAttribute("Transparency", 0)

        if p4.player == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = character.Humanoid
        end

        p2:clearAbility(character)
    end))
end

function self.clearAbility(p7, p8) -- line: 267
    local v30 = p7.stopwatchAbilities[p8]

    if v30 == nil then
        error("cannot clear ability that doesn't exist")
    end

    v30.marker:Destroy()
    v30.activeMaid:DoCleaning()
    p7.stopwatchAbilities[p8] = nil
end

function self.cleanCheckpoints(_, p10) -- line: 280
    -- upvalues: v1 (copy)
    local v31 = v1.copy(p10)

    for v32, v33 in pairs(p10) do
        local v34 = p10[v32 + 1]

        if v34 ~= nil and (v33.cframe.Position - v34.cframe.Position).Magnitude < 0.25 then
            table.remove(v31, v32 + 1)
        end
    end

    return v31
end

function self.getCurrentAnimationOfCharacter(_, p12) -- line: 295
    local PlayingAnimationTracks = p12.Humanoid.Animator:GetPlayingAnimationTracks()

    local function v35(p13, p14) -- line: 297
        return p13.WeightCurrent > p14.WeightCurrent
    end

    table.sort(PlayingAnimationTracks, v35)

    return PlayingAnimationTracks[1].Animation
end

function self.createOriginMarker(_, p16) -- line: 305
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.StopwatchEffects.StopwatchMarker:Clone()

    clone.Position = (p16 * CFrame.new(0, -2, 0)).Position
    clone.Parent = Workspace

    return clone
end

function self.attachActiveEffects(_, p18) -- line: 313
    -- upvalues: Maid (copy), make (copy), ReplicatedStorage (copy), StopwatchConstants (copy)
    local v36 = make("Attachment", {
        Position = Vector3.new(0, -1.65, 0),
        Parent = p18.HumanoidRootPart
    })
    local v37 = make("Attachment", {
        Position = Vector3.new(0, 1.1, 0),
        Parent = p18.HumanoidRootPart
    })
    local clone = ReplicatedStorage.Assets.Effects.StopwatchEffects.Trail:Clone()

    clone.Lifetime = StopwatchConstants.DURATION
    clone.Parent = p18.HumanoidRootPart
    clone.Attachment0 = v36
    clone.Attachment1 = v37

    local clone2 = ReplicatedStorage.Assets.Effects.StopwatchEffects.TrailParticles:Clone()

    clone2.Parent = p18.HumanoidRootPart

    local v38 = Maid.new()

    v38:GiveTask(v36)
    v38:GiveTask(v37)
    v38:GiveTask(clone)
    v38:GiveTask(clone2)

    return v38
end

KnitClient.CreateController(self.new())

return nil
