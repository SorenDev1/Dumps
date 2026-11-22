-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, RandomUtil, AudioManager = out.AudioCategory, out.MathExtras, out.RandomUtil, out.AudioManager
local StatusModifier = out.StatusModifier
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "footstep-sounds")
local BlockFootstepSound, DefaultFootstepSound, FootstepSounds, TerrainFootstepSounds = v1.BlockFootstepSound, v1.DefaultFootstepSound, v1.FootstepSounds, v1.TerrainFootstepSounds
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "FootstepsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: MathExtras (copy), StatusModifier (copy), make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FootstepsController"
    p1.footstepSoundFolder = make("Folder", {
        Name = "FootstepSounds",
        Parent = Workspace
    })
    p1.localFoostepVolumeMultiplier = 1
    p1.mutedPlayers = {}
    p1.particleAttachment = make("Attachment", {
        Parent = Workspace.Terrain
    })
    p1.footstepModifier = StatusModifier.new(function(p2) -- line: 54
        -- upvalues: p1 (copy), MathExtras (copy)
        p1.footstepSoundConfig = nil
        p1.localFootstepFrequency = nil

        local n1 = 0

        for _, v4 in p2 do
            if v4.localVolumeMultiplier ~= nil and v4.localVolumeMultiplier ~= 0 then
                n1 += MathExtras:getPercentFromMultiplier(v4.localVolumeMultiplier)
            end

            if v4.soundConfig then
                p1.footstepSoundConfig = v4.soundConfig
            end

            if v4.localFootstepFrequency ~= nil then
                p1.localFootstepFrequency = v4.localFootstepFrequency
            end

            if v4.particles ~= nil then
                p1.particles = v4.particles
                p1.particles.Parent = p1.particleAttachment
                p1.particles.Enabled = false
            end
        end

        p1.localFoostepVolumeMultiplier = MathExtras:getMultiplierFromPercent(n1)
    end)
end

function self.KnitStart(p3) -- line: 79
    -- upvalues: Players (copy), ReplicatedStorage (copy)
    Players.PlayerAdded:Connect(function(p4) -- line: 80
        -- upvalues: p3 (copy)
        p3:hookPlayer(p4)
    end)

    for v5, player in (Players:GetPlayers()) do
        local _ = v5 - 1

        p3:hookPlayer(player)
    end

    Players.PlayerRemoving:Connect(function(p5) -- line: 90
        -- upvalues: p3 (copy)
        p3:unmuteFootsteps(p5)
    end)
    p3.particles = ReplicatedStorage.Assets.Effects.FootstepParticles:Clone()
    p3.particles.Parent = p3.particleAttachment
    p3.particles.Enabled = false
end

function self.hookPlayer(p6, p7) -- line: 97
    -- upvalues: RuntimeLib (copy)
    local Character = p7.Character

    RuntimeLib.Promise.defer(function() -- line: 99
        -- upvalues: p6 (copy), p7 (copy), Character (copy)
        if Character then
            p6:hookCharacter(p7, Character)
        end
    end)
    p7.CharacterAdded:Connect(function(p8) -- line: 104
        -- upvalues: p6 (copy), p7 (copy)
        p6:hookCharacter(p7, p8)
    end)
end

function self.hookCharacter(p9, p10, p11, p12) -- line: 108
    -- upvalues: default (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Players (copy), Workspace (copy), getItemMeta (copy), EmoteType (copy), BlockFootstepSound (copy), DefaultFootstepSound (copy), FootstepSounds (copy), TerrainFootstepSounds (copy)
    local v6 = Maid.new()
    local v7 = true
    local v8 = p11:WaitForChild("Humanoid", 5)

    if not (v8 and v8:IsA("Humanoid")) then
        local v9 = if p10 then p10.Character == p11 else nil

        if not ((not p10 or v9) and p11:IsDescendantOf(Workspace)) then
            return v6
        end

        default.Warn("[FootstepsController] Timed out waiting for " .. p11:GetFullName() .. ".Humanoid")
    else
        local v10 = p11:WaitForChild("HumanoidRootPart", 5)

        if v10 and v10:IsA("BasePart") then
            local v11 = not not (p10 and p10 == Players.LocalPlayer)

            p9:muteHumanoidAudio(v10, "Running")
            p9:muteHumanoidAudio(v10, "Landing")
            p9:muteHumanoidAudio(v10, "Jumping")
            p9:muteHumanoidAudio(v10, "Landing")
            v6:GiveTask(function() -- line: 134
                -- upvalues: p9 (copy), v7 (ref), v10 (copy)
                p9:unmuteHumanoidAudio(v10, "Running")
                p9:unmuteHumanoidAudio(v10, "Landing")
                p9:unmuteHumanoidAudio(v10, "Jumping")
                p9:unmuteHumanoidAudio(v10, "Landing")
                v7 = false
            end)

            local NoFootstepSounds = p11:GetAttribute("NoFootstepSounds")

            if NoFootstepSounds == nil then
                NoFootstepSounds = false
            end

            local NoFootstepSounds2 = NoFootstepSounds

            p11:GetAttributeChangedSignal("NoFootstepSounds"):Connect(function() -- line: 146
                -- upvalues: p11 (copy), NoFootstepSounds2 (ref)
                local NoFootstepSounds = p11:GetAttribute("NoFootstepSounds")

                if NoFootstepSounds == nil then
                    NoFootstepSounds = false
                end

                NoFootstepSounds2 = NoFootstepSounds
            end)

            local EnableFootstepParticles = p11:GetAttribute("EnableFootstepParticles")

            if EnableFootstepParticles == nil then
                EnableFootstepParticles = false
            end

            local EnableFootstepParticles2 = EnableFootstepParticles

            p11:GetAttributeChangedSignal("EnableFootstepParticles"):Connect(function() -- line: 158
                -- upvalues: p11 (copy), EnableFootstepParticles2 (ref)
                local EnableFootstepParticles = p11:GetAttribute("EnableFootstepParticles")

                if EnableFootstepParticles == nil then
                    EnableFootstepParticles = false
                end

                EnableFootstepParticles2 = EnableFootstepParticles
            end)

            local elapsed = os.clock()

            task.spawn(function() -- line: 166
                -- upvalues: p9 (copy), p10 (copy), p11 (copy), p12 (copy), v7 (ref), v8 (copy), v10 (copy), NoFootstepSounds2 (ref), EnableFootstepParticles2 (ref), elapsed (ref), v11 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), getItemMeta (copy), EmoteType (copy), BlockFootstepSound (copy), DefaultFootstepSound (copy), FootstepSounds (copy), TerrainFootstepSounds (copy)
                repeat
                    local v12 = v7

                    if v12 then
                        v12 = task.wait(0.1)

                        if v12 ~= 0 and v12 == v12 then
                            v12 = v12 and p11.Parent ~= nil
                        end
                    end

                    local v13 = false
                    local v14 = false
                    local v15 = false
                    local v16 = false
                    local v17 = false
                    local v18 = false
                    local v19 = false

                    if v12 == 0 then
                        v19 = true
                    else
                        v13 = true
                    end

                    if v13 then
                        if v12 == v12 then
                            v14 = true
                        else
                            v19 = true
                        end
                    end

                    v13 = false

                    if v14 then
                        if v12 then
                            v13 = true
                        else
                            v19 = true
                        end
                    end

                    v14 = false

                    if v13 then
                        if Workspace.CurrentCamera then
                            v14 = true
                        else
                            v19 = false
                        end
                    end

                    v13 = false

                    local CurrentCamera, v20

                    if v14 then
                        CurrentCamera = Workspace.CurrentCamera

                        if CurrentCamera ~= nil then
                            v13 = true
                        else
                            v20 = CurrentCamera
                            v15 = true
                        end
                    end

                    v14 = false

                    if v13 then
                        v20 = (CurrentCamera.CFrame.Position - v10.Position).Magnitude
                        v15 = true
                    end

                    v13 = false

                    if v15 then
                        if v20 > 80 then
                            v19 = false
                        else
                            v13 = true
                        end
                    end

                    v15 = false

                    if v13 then
                        if NoFootstepSounds2 then
                            v19 = false
                        else
                            v15 = true
                        end
                    end

                    v13 = false

                    if v15 then
                        if p11:GetAttribute("PlayingEmote") == EmoteType.ZOMBIE_WALK then
                            v19 = false
                        else
                            v13 = true
                        end
                    end

                    v15 = false

                    local v21

                    if v13 then
                        local v22 = Vector3.new(v10.AssemblyLinearVelocity.X, 0, v10.AssemblyLinearVelocity.Z)

                        if v10.Anchored then
                            v15 = true
                        else
                            v21 = v22
                            v14 = true
                        end
                    end

                    v13 = false

                    if v15 then
                        v21 = Vector3.new(0, 0, 0)
                        v14 = true
                    end

                    v15 = false

                    local State

                    if v14 then
                        State = v8:GetState()

                        if State == Enum.HumanoidStateType.Running then
                            v13 = true
                        else
                            v15 = true
                        end
                    end

                    v14 = false

                    local v23

                    if v15 then
                        if State == Enum.HumanoidStateType.RunningNoPhysics then
                            v13 = true
                        else
                            v23 = "standing"
                            v14 = true
                        end
                    end

                    v15 = false

                    if v13 then
                        if v21.Magnitude > 17 then
                            v16 = true
                        else
                            v15 = true
                        end
                    end

                    v13 = false

                    if v15 then
                        if v21.Magnitude > 1 then
                            v13 = true
                        else
                            v23 = "standing"
                            v14 = true
                        end
                    end

                    v15 = false

                    if v13 then
                        v23 = "walking"
                        v14 = true
                    end

                    v13 = false

                    if v16 then
                        v23 = "running"
                        v14 = true
                    end

                    v16 = false

                    if v14 then
                        if v23 == "standing" then
                            v19 = false
                        else
                            v13 = true
                        end
                    end

                    v14 = false

                    local v24

                    if v13 then
                        if v23 == "running" then
                            v14 = true
                        else
                            v24 = 0.3
                            v16 = true
                        end
                    end

                    v13 = false

                    if v14 then
                        v24 = 0.2
                        v16 = true
                    end

                    v14 = false

                    local v25

                    if v16 then
                        if p9.localFootstepFrequency ~= nil then
                            v14 = true
                        else
                            v25 = v24
                            v13 = true
                        end
                    end

                    v16 = false

                    if v14 then
                        if p10 == Players.LocalPlayer then
                            v16 = true
                        else
                            v25 = v24
                            v13 = true
                        end
                    end

                    v14 = false

                    if v16 then
                        v25 = 1 / (p9.localFootstepFrequency * (math.ceil(v21.Magnitude * 4) / 4))
                        v13 = true
                    end

                    v16 = false

                    if v13 then
                        if os.clock() - elapsed < v25 then
                            v19 = false
                        else
                            v16 = true
                        end
                    end

                    v13 = false

                    local v27, v28

                    if v16 then
                        debug.profilebegin("footstep")
                        v27 = p9:findPlatform(v10)

                        if p12 then
                            v28 = p12
                            v14 = true
                        else
                            v13 = true
                        end
                    end

                    v16 = false

                    if v13 then
                        v28 = p9.footstepSoundConfig
                        v14 = true
                    end

                    v13 = false

                    local v29

                    if v14 then
                        if v28 ~= nil then
                            v13 = true
                        else
                            v29 = v28
                            v16 = true
                        end
                    end

                    v14 = false

                    if v13 then
                        v29 = v28.volume
                        v16 = true
                    end

                    v13 = false

                    local v30

                    if v16 then
                        if v29 ~= nil then
                            v30 = v29
                            v14 = true
                        else
                            v13 = true
                        end
                    end

                    v16 = false

                    if v13 then
                        v30 = 0.13
                        v14 = true
                    end

                    v13 = false

                    if v14 then
                        if v28 then
                            v13 = true
                        else
                            v16 = true
                        end
                    end

                    v14 = false

                    if v13 then
                        if v28.walk then
                            v15 = true
                        else
                            v14 = true
                        end
                    end

                    v13 = false

                    if v14 then
                        if v28.run then
                            v15 = true
                        else
                            v16 = true
                        end
                    end

                    v14 = false

                    if v16 then
                        if v27.block then
                            v13 = true
                        else
                            v14 = true
                        end
                    end

                    v16 = false

                    local v31, v32

                    if v14 then
                        if v27.terrainMaterial then
                            v16 = true
                        else
                            v31 = v30
                            v17 = true
                        end
                    end

                    v14 = false

                    local v33

                    if v16 then
                        local v34 = TerrainFootstepSounds[v27.terrainMaterial]

                        if v34 ~= nil then
                            v33 = v34
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v16 = false

                    if v14 then
                        v33 = BlockFootstepSound.WOOD
                        v18 = true
                    end

                    v14 = false

                    local v35, v36

                    if v18 then
                        v35 = FootstepSounds[v33]

                        if v35.volume ~= nil then
                            v14 = true
                        else
                            v36 = v30
                            v16 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v36 = v35.volume
                        v16 = true
                    end

                    v14 = false

                    if v16 then
                        if v23 == "walking" then
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v16 = false

                    if v14 then
                        if v35.walk then
                            v16 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v23 == "running" then
                            v14 = true
                        else
                            v31 = v36
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v35.run then
                            v18 = true
                        else
                            v31 = v36
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v32 = RandomUtil.fromList(unpack(v35.run))
                        v31 = v36
                        v17 = true
                    end

                    v18 = false

                    if v16 then
                        v32 = RandomUtil.fromList(unpack(v35.walk))
                        v31 = v36
                        v17 = true
                    end

                    local v37

                    if v13 then
                        local footstepSound = getItemMeta(v27.block.Name).footstepSound

                        if footstepSound ~= nil then
                            v37 = footstepSound
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v13 = false

                    if v18 then
                        v37 = DefaultFootstepSound
                        v14 = true
                    end

                    v18 = false

                    local v38, v39

                    if v14 then
                        v38 = FootstepSounds[v37]

                        if v38.volume ~= nil then
                            v18 = true
                        else
                            v39 = v30
                            v13 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v39 = v38.volume
                        v13 = true
                    end

                    v18 = false

                    if v13 then
                        if v23 == "walking" then
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v13 = false

                    if v18 then
                        if v38.walk then
                            v13 = true
                        else
                            v14 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v23 == "running" then
                            v18 = true
                        else
                            v32 = nil
                            v31 = v39
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v38.run then
                            v14 = true
                        else
                            v32 = nil
                            v31 = v39
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v32 = RandomUtil.fromList(unpack(v38.run))
                        v31 = v39
                        v17 = true
                    end

                    v14 = false

                    if v13 then
                        v32 = RandomUtil.fromList(unpack(v38.walk))
                        v31 = v39
                        v17 = true
                    end

                    v13 = false

                    if v15 then
                        if v23 == "walking" then
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v15 = false

                    if v14 then
                        if v28.walk then
                            v15 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v23 == "running" then
                            v14 = true
                        else
                            v32 = nil
                            v31 = v30
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v28.run then
                            v18 = true
                        else
                            v32 = nil
                            v31 = v30
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v32 = RandomUtil.fromList(unpack(v28.run))
                        v31 = v30
                        v17 = true
                    end

                    v18 = false

                    if v15 then
                        v32 = RandomUtil.fromList(unpack(v28.walk))
                        v31 = v30
                        v17 = true
                    end

                    v15 = false

                    local v40

                    if v17 then
                        if v11 then
                            v18 = true
                        else
                            v40 = v31
                            v14 = true
                        end
                    end

                    v17 = false

                    if v18 then
                        v40 = v31 * p9.localFoostepVolumeMultiplier
                        v14 = true
                    end

                    v18 = false

                    local v41

                    if v14 then
                        if v32 == "" then
                            v41 = v32
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v32 then
                            v14 = true
                        else
                            v41 = v32
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v41 = v27.raycastResult
                        v17 = true
                    end

                    v14 = false

                    if v17 then
                        if v41 == "" then
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v17 = false

                    if v14 then
                        if v41 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    local v42, v43

                    if v17 then
                        elapsed = os.clock()
                        v42 = 0.85 + math.random() * 0.2

                        local particles = p9.particles

                        if particles then
                            v14 = true
                        else
                            v43 = particles
                            v15 = true
                        end
                    end

                    v17 = false

                    local v44

                    if v14 then
                        local Transparency = p11:GetAttribute("Transparency")

                        if Transparency ~= nil then
                            v44 = Transparency
                            v13 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v44 = 0
                        v13 = true
                    end

                    v17 = false

                    if v13 then
                        if v44 == 0 then
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v13 = false

                    local v45

                    if v17 then
                        v45 = true
                        v13 = true
                    end

                    v17 = false

                    if v14 then
                        v45 = false
                        v13 = true
                    end

                    v14 = false

                    local v46

                    if v13 then
                        if v45 then
                            v46 = v45
                            v17 = true
                        else
                            v14 = true
                        end
                    end

                    v13 = false

                    if v14 then
                        v46 = EnableFootstepParticles2
                        v17 = true
                    end

                    v14 = false

                    if v17 then
                        if v46 then
                            v14 = true
                        else
                            v43 = v46
                            v15 = true
                        end
                    end

                    v17 = false

                    local DisableInvisibilityFootstepParticles, v47

                    if v14 then
                        DisableInvisibilityFootstepParticles = p11:GetAttribute("DisableInvisibilityFootstepParticles")

                        if DisableInvisibilityFootstepParticles == 0 then
                            v47 = false
                            v13 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        if DisableInvisibilityFootstepParticles == DisableInvisibilityFootstepParticles then
                            v14 = true
                        else
                            v47 = false
                            v13 = true
                        end
                    end

                    v17 = false

                    if v14 then
                        if DisableInvisibilityFootstepParticles == "" then
                            v47 = false
                            v13 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v47 = DisableInvisibilityFootstepParticles
                        v13 = true
                    end

                    v17 = false

                    if v13 then
                        v43 = not v47
                        v15 = true
                    end

                    v13 = false

                    if v15 then
                        if v43 then
                            v17 = true
                        else
                            v14 = true
                        end
                    end

                    v15 = false

                    if v17 then
                        local raycastResultPosition = v27.raycastResult.Position

                        p9.particleAttachment.CFrame = CFrame.new(raycastResultPosition + Vector3.new(0, 0.1, 0))
                        v14 = true
                        p9.particles:Emit(1)
                    end

                    v17 = false

                    local v48

                    if v14 then
                        local v49 = not p10

                        if v49 then
                            v48 = v49
                            v15 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        if p9.mutedPlayers[p10] ~= nil then
                            v14 = true
                        else
                            v13 = true
                        end
                    end

                    v17 = false

                    local v50

                    if v14 then
                        v50 = true
                        v17 = true
                    end

                    v14 = false

                    if v13 then
                        v50 = false
                        v17 = true
                    end

                    v13 = false

                    if v17 then
                        v48 = not v50
                        v15 = true
                    end

                    v17 = false

                    if v15 then
                        if v48 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v15 = false

                    if v17 then
                        if v11 then
                            v13 = true
                        else
                            v15 = true
                        end
                    end

                    v17 = false

                    local AudioManager2, t4, v51

                    if v15 then
                        AudioManager2 = AudioManager
                        t4 = {
                            playbackSpeedMultiplier = v42
                        }

                        if v40 ~= nil then
                            v51 = v40
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v15 = false

                    if v17 then
                        v51 = 0.75
                        v14 = true
                    end

                    v17 = false

                    local v52

                    if v14 then
                        t4.volumeMultiplier = v51

                        if v28 ~= nil then
                            v17 = true
                        else
                            v52 = v28
                            v15 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v52 = v28.rollOffMaxDistance
                        v15 = true
                    end

                    v17 = false

                    local v53

                    if v15 then
                        if v52 ~= nil then
                            v53 = v52
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v15 = false

                    if v17 then
                        v53 = 50
                        v14 = true
                    end

                    v17 = false

                    local v54

                    if v14 then
                        t4.rollOffMaxDistance = v53
                        t4.position = v27.raycastResult.Position
                        t4.category = AudioCategory.GAMEPLAY
                        AudioManager2:playAudio(v32, t4)

                        if v28 ~= nil then
                            v17 = true
                        else
                            v54 = v28
                            v15 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v54 = v28.overlay
                        v15 = true
                    end

                    v17 = false

                    if v15 then
                        if v54 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v15 = false

                    local AudioManager3, v55, t5, v56

                    if v17 then
                        AudioManager3 = AudioManager
                        v55 = RandomUtil.fromList(unpack(v28.overlay))
                        t5 = {
                            playbackSpeedMultiplier = 0.85 + math.random() * 0.2,
                            volumeMultiplier = v40 * 0.75 / 0.5
                        }

                        if v28 ~= nil then
                            v15 = true
                        else
                            v56 = v28
                            v14 = true
                        end
                    end

                    v17 = false

                    if v15 then
                        v56 = v28.rollOffMaxDistance
                        v14 = true
                    end

                    v15 = false

                    local v57

                    if v14 then
                        if v56 ~= nil then
                            v57 = v56
                            v17 = true
                        else
                            v15 = true
                        end
                    end

                    if v15 then
                        v57 = 50
                        v17 = true
                    end

                    v15 = false

                    if v17 then
                        t5.rollOffMaxDistance = v57
                        t5.position = v27.raycastResult.Position
                        t5.category = AudioCategory.GAMEPLAY
                        v18 = true
                        AudioManager3:playAudio(v55, t5)
                    end

                    v17 = false

                    local v58

                    if v13 then
                        AudioManager:playAudio(v32, {
                            playbackSpeedMultiplier = v42,
                            volumeMultiplier = v40 / 0.5,
                            parent = p9.footstepSoundFolder,
                            category = AudioCategory.GAMEPLAY
                        })

                        if v28 ~= nil then
                            v17 = true
                        else
                            v58 = v28
                            v15 = true
                        end
                    end

                    if v17 then
                        v58 = v28.overlay
                        v15 = true
                    end

                    v17 = false

                    if v15 then
                        if v58 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    if v17 then
                        local fromList = RandomUtil.fromList
                        local overlay = v28.overlay

                        v18 = true
                        AudioManager:playAudio(fromList(unpack(overlay)), {
                            playbackSpeedMultiplier = 0.85 + math.random() * 0.2,
                            volumeMultiplier = v40 / 0.5,
                            parent = p9.footstepSoundFolder,
                            category = AudioCategory.GAMEPLAY
                        })
                    end

                    if v18 then
                        v19 = false
                        debug.profileend()
                    end
                until v19
            end)

            return v6
        end

        local v59 = if p10 then p10.Character == p11 else nil

        if not ((not p10 or v59) and p11:IsDescendantOf(Workspace)) then
            return v6
        end

        default.Warn("[FootstepsController] Timed out waiting for " .. p11:GetFullName() .. ".HumanoidRootPart")
    end

    return v6
end

function self.findPlatform(p13, p14, p15) -- line: 388
    -- upvalues: BlockEngine (copy), Workspace (copy)
    local v60 = if p15 == nil then {} else p15
    local v61 = RaycastParams.new()

    v61.CollisionGroup = "Players"
    v61.FilterDescendantsInstances = v60
    v61.FilterType = Enum.RaycastFilterType.Exclude

    local v62 = Workspace:Raycast(p14.Position, Vector3.new(0, -9, 0), v61)

    if v62 then
        if v62.Instance:IsA("Terrain") then
            return {
                block = nil,
                raycastResult = v62,
                terrainMaterial = v62.Material
            }
        end

        if v62.Instance:IsA("BasePart") then
            if v62.Instance.CanCollide then
                local v63 = BlockEngine:getBlockInstanceFromChild(v62.Instance)

                if v63 then
                    return {
                        terrainMaterial = nil,
                        raycastResult = v62,
                        block = v63
                    }
                end

                return {
                    block = nil,
                    raycastResult = v62,
                    terrainMaterial = v62.Instance.Material
                }
            end

            table.insert(v60, v62.Instance)

            return p13:findPlatform(p14, v60)
        end
    end

    return {
        block = nil,
        terrainMaterial = nil,
        raycastResult = v62
    }
end

function self.muteHumanoidAudio(_, p17, p18) -- line: 433
    local v64 = p17:FindFirstChild(p18)

    if v64 then
        v64.Volume = 0
    end
end

function self.unmuteHumanoidAudio(_, p20, p21) -- line: 439
    local v65 = p20:FindFirstChild(p21)

    if v65 then
        v65.Volume = 1
    end
end

function self.muteFootsteps(p22, p23) -- line: 445
    p22.mutedPlayers[p23] = true
end

function self.unmuteFootsteps(p24, p25) -- line: 450
    p24.mutedPlayers[p25] = nil
end

return {
    FootstepsController = KnitClient.CreateController(self.new())
}
