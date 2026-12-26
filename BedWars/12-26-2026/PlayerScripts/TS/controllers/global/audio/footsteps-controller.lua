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
    p1.characterSoundOverrides = {}
    p1.particleAttachment = make("Attachment", {
        Parent = Workspace.Terrain
    })
    p1.footstepModifier = StatusModifier.new(function(p2) -- line: 55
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

function self.KnitStart(p3) -- line: 80
    -- upvalues: Players (copy), ReplicatedStorage (copy)
    Players.PlayerAdded:Connect(function(p4) -- line: 81
        -- upvalues: p3 (copy)
        p3:hookPlayer(p4)
    end)

    for v5, player in (Players:GetPlayers()) do
        local _ = v5 - 1

        p3:hookPlayer(player)
    end

    Players.PlayerRemoving:Connect(function(p5) -- line: 91
        -- upvalues: p3 (copy)
        p3:unmuteFootsteps(p5)
    end)
    p3.particles = ReplicatedStorage.Assets.Effects.FootstepParticles:Clone()
    p3.particles.Parent = p3.particleAttachment
    p3.particles.Enabled = false
end

function self.hookPlayer(p6, p7) -- line: 98
    -- upvalues: RuntimeLib (copy)
    local Character = p7.Character

    RuntimeLib.Promise.defer(function() -- line: 100
        -- upvalues: p6 (copy), p7 (copy), Character (copy)
        if Character then
            p6:hookCharacter(p7, Character)
        end
    end)
    p7.CharacterAdded:Connect(function(p8) -- line: 105
        -- upvalues: p6 (copy), p7 (copy)
        p6:hookCharacter(p7, p8)
    end)
end

function self.hookCharacter(p9, p10, p11, p12) -- line: 109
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
            v6:GiveTask(function() -- line: 135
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

            p11:GetAttributeChangedSignal("NoFootstepSounds"):Connect(function() -- line: 147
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

            p11:GetAttributeChangedSignal("EnableFootstepParticles"):Connect(function() -- line: 159
                -- upvalues: p11 (copy), EnableFootstepParticles2 (ref)
                local EnableFootstepParticles = p11:GetAttribute("EnableFootstepParticles")

                if EnableFootstepParticles == nil then
                    EnableFootstepParticles = false
                end

                EnableFootstepParticles2 = EnableFootstepParticles
            end)

            local elapsed = os.clock()

            task.spawn(function() -- line: 167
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

                        if p12 ~= nil then
                            v28 = p12
                            v14 = true
                        else
                            v13 = true
                        end
                    end

                    v16 = false

                    local v29, v30

                    if v13 then
                        v29 = p9.characterSoundOverrides[p11]

                        if v29 ~= nil then
                            v16 = true
                        else
                            v30 = v29
                            v15 = true
                        end
                    end

                    v13 = false

                    if v16 then
                        v30 = v29.config
                        v15 = true
                    end

                    v16 = false

                    if v15 then
                        if v30 ~= nil then
                            v28 = v30
                            v14 = true
                        else
                            v16 = true
                        end
                    end

                    v15 = false

                    if v16 then
                        v28 = p9.footstepSoundConfig
                        v14 = true
                    end

                    v16 = false

                    local v31

                    if v14 then
                        if v28 ~= nil then
                            v16 = true
                        else
                            v31 = v28
                            v15 = true
                        end
                    end

                    v14 = false

                    if v16 then
                        v31 = v28.volume
                        v15 = true
                    end

                    v16 = false

                    local v32

                    if v15 then
                        if v31 ~= nil then
                            v32 = v31
                            v14 = true
                        else
                            v16 = true
                        end
                    end

                    v15 = false

                    if v16 then
                        v32 = 0.13
                        v14 = true
                    end

                    v16 = false

                    if v14 then
                        if v28 then
                            v16 = true
                        else
                            v15 = true
                        end
                    end

                    v14 = false

                    if v16 then
                        if v28.walk then
                            v13 = true
                        else
                            v14 = true
                        end
                    end

                    v16 = false

                    if v14 then
                        if v28.run then
                            v13 = true
                        else
                            v15 = true
                        end
                    end

                    v14 = false

                    if v15 then
                        if v27.block then
                            v16 = true
                        else
                            v14 = true
                        end
                    end

                    v15 = false

                    local v33, v34

                    if v14 then
                        if v27.terrainMaterial then
                            v15 = true
                        else
                            v33 = v32
                            v17 = true
                        end
                    end

                    v14 = false

                    local v35

                    if v15 then
                        local v36 = TerrainFootstepSounds[v27.terrainMaterial]

                        if v36 ~= nil then
                            v35 = v36
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v15 = false

                    if v14 then
                        v35 = BlockFootstepSound.WOOD
                        v18 = true
                    end

                    v14 = false

                    local v37, v38

                    if v18 then
                        v37 = FootstepSounds[v35]

                        if v37.volume ~= nil then
                            v14 = true
                        else
                            v38 = v32
                            v15 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v38 = v37.volume
                        v15 = true
                    end

                    v14 = false

                    if v15 then
                        if v23 == "walking" then
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v15 = false

                    if v14 then
                        if v37.walk then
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
                            v33 = v38
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v37.run then
                            v18 = true
                        else
                            v33 = v38
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v33 = v38
                        v34 = RandomUtil.fromList(unpack(v37.run))
                        v17 = true
                    end

                    v18 = false

                    if v15 then
                        v33 = v38
                        v34 = RandomUtil.fromList(unpack(v37.walk))
                        v17 = true
                    end

                    local v39

                    if v16 then
                        local footstepSound = getItemMeta(v27.block.Name).footstepSound

                        if footstepSound ~= nil then
                            v39 = footstepSound
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v16 = false

                    if v18 then
                        v39 = DefaultFootstepSound
                        v14 = true
                    end

                    v18 = false

                    local v40, v41

                    if v14 then
                        v40 = FootstepSounds[v39]

                        if v40.volume ~= nil then
                            v18 = true
                        else
                            v41 = v32
                            v16 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v41 = v40.volume
                        v16 = true
                    end

                    v18 = false

                    if v16 then
                        if v23 == "walking" then
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v16 = false

                    if v18 then
                        if v40.walk then
                            v16 = true
                        else
                            v14 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v23 == "running" then
                            v18 = true
                        else
                            v33 = v41
                            v34 = nil
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v40.run then
                            v14 = true
                        else
                            v33 = v41
                            v34 = nil
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v33 = v41
                        v34 = RandomUtil.fromList(unpack(v40.run))
                        v17 = true
                    end

                    v14 = false

                    if v16 then
                        v33 = v41
                        v34 = RandomUtil.fromList(unpack(v40.walk))
                        v17 = true
                    end

                    v16 = false

                    if v13 then
                        if v23 == "walking" then
                            v14 = true
                        else
                            v18 = true
                        end
                    end

                    v13 = false

                    if v14 then
                        if v28.walk then
                            v13 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v23 == "running" then
                            v14 = true
                        else
                            v33 = v32
                            v34 = nil
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        if v28.run then
                            v18 = true
                        else
                            v33 = v32
                            v34 = nil
                            v17 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        v33 = v32
                        v34 = RandomUtil.fromList(unpack(v28.run))
                        v17 = true
                    end

                    v18 = false

                    if v13 then
                        v33 = v32
                        v34 = RandomUtil.fromList(unpack(v28.walk))
                        v17 = true
                    end

                    v13 = false

                    local v42

                    if v17 then
                        if v11 then
                            v18 = true
                        else
                            v42 = v33
                            v14 = true
                        end
                    end

                    v17 = false

                    if v18 then
                        v42 = v33 * p9.localFoostepVolumeMultiplier
                        v14 = true
                    end

                    v18 = false

                    local v43

                    if v14 then
                        if v34 == "" then
                            v43 = v34
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    if v18 then
                        if v34 then
                            v14 = true
                        else
                            v43 = v34
                            v17 = true
                        end
                    end

                    v18 = false

                    if v14 then
                        v43 = v27.raycastResult
                        v17 = true
                    end

                    v14 = false

                    if v17 then
                        if v43 == "" then
                            v18 = true
                        else
                            v14 = true
                        end
                    end

                    v17 = false

                    if v14 then
                        if v43 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v14 = false

                    local v44, v45

                    if v17 then
                        elapsed = os.clock()
                        v44 = 0.85 + math.random() * 0.2

                        local particles = p9.particles

                        if particles then
                            v14 = true
                        else
                            v45 = particles
                            v13 = true
                        end
                    end

                    v17 = false

                    local v46

                    if v14 then
                        local Transparency = p11:GetAttribute("Transparency")

                        if Transparency ~= nil then
                            v46 = Transparency
                            v16 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v46 = 0
                        v16 = true
                    end

                    v17 = false

                    if v16 then
                        if v46 == 0 then
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v16 = false

                    local v47

                    if v17 then
                        v47 = true
                        v16 = true
                    end

                    v17 = false

                    if v14 then
                        v47 = false
                        v16 = true
                    end

                    v14 = false

                    local v48

                    if v16 then
                        if v47 then
                            v48 = v47
                            v17 = true
                        else
                            v14 = true
                        end
                    end

                    v16 = false

                    if v14 then
                        v48 = EnableFootstepParticles2
                        v17 = true
                    end

                    v14 = false

                    if v17 then
                        if v48 then
                            v14 = true
                        else
                            v45 = v48
                            v13 = true
                        end
                    end

                    v17 = false

                    local DisableInvisibilityFootstepParticles, v49

                    if v14 then
                        DisableInvisibilityFootstepParticles = p11:GetAttribute("DisableInvisibilityFootstepParticles")

                        if DisableInvisibilityFootstepParticles == 0 then
                            v49 = false
                            v16 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        if DisableInvisibilityFootstepParticles == DisableInvisibilityFootstepParticles then
                            v14 = true
                        else
                            v49 = false
                            v16 = true
                        end
                    end

                    v17 = false

                    if v14 then
                        if DisableInvisibilityFootstepParticles == "" then
                            v49 = false
                            v16 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v49 = DisableInvisibilityFootstepParticles
                        v16 = true
                    end

                    v17 = false

                    if v16 then
                        v45 = not v49
                        v13 = true
                    end

                    v16 = false

                    if v13 then
                        if v45 then
                            v17 = true
                        else
                            v14 = true
                        end
                    end

                    v13 = false

                    if v17 then
                        local raycastResultPosition = v27.raycastResult.Position

                        p9.particleAttachment.CFrame = CFrame.new(raycastResultPosition + Vector3.new(0, 0.1, 0))
                        v14 = true
                        p9.particles:Emit(1)
                    end

                    v17 = false

                    local v50

                    if v14 then
                        local v51 = not p10

                        if v51 then
                            v50 = v51
                            v13 = true
                        else
                            v17 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        if p9.mutedPlayers[p10] ~= nil then
                            v14 = true
                        else
                            v16 = true
                        end
                    end

                    v17 = false

                    local v52

                    if v14 then
                        v52 = true
                        v17 = true
                    end

                    v14 = false

                    if v16 then
                        v52 = false
                        v17 = true
                    end

                    v16 = false

                    if v17 then
                        v50 = not v52
                        v13 = true
                    end

                    v17 = false

                    if v13 then
                        if v50 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v13 = false

                    if v17 then
                        if v11 then
                            v16 = true
                        else
                            v13 = true
                        end
                    end

                    v17 = false

                    local AudioManager2, t4, v53

                    if v13 then
                        AudioManager2 = AudioManager
                        t4 = {
                            playbackSpeedMultiplier = v44
                        }

                        if v42 ~= nil then
                            v53 = v42
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v13 = false

                    if v17 then
                        v53 = 0.75
                        v14 = true
                    end

                    v17 = false

                    local v54

                    if v14 then
                        t4.volumeMultiplier = v53

                        if v28 ~= nil then
                            v17 = true
                        else
                            v54 = v28
                            v13 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v54 = v28.rollOffMaxDistance
                        v13 = true
                    end

                    v17 = false

                    local v55

                    if v13 then
                        if v54 ~= nil then
                            v55 = v54
                            v14 = true
                        else
                            v17 = true
                        end
                    end

                    v13 = false

                    if v17 then
                        v55 = 50
                        v14 = true
                    end

                    v17 = false

                    local v56

                    if v14 then
                        t4.rollOffMaxDistance = v55
                        t4.position = v27.raycastResult.Position
                        t4.category = AudioCategory.GAMEPLAY
                        AudioManager2:playAudio(v34, t4)

                        if v28 ~= nil then
                            v17 = true
                        else
                            v56 = v28
                            v13 = true
                        end
                    end

                    v14 = false

                    if v17 then
                        v56 = v28.overlay
                        v13 = true
                    end

                    v17 = false

                    if v13 then
                        if v56 then
                            v17 = true
                        else
                            v18 = true
                        end
                    end

                    v13 = false

                    local AudioManager3, v57, t5, v58

                    if v17 then
                        AudioManager3 = AudioManager
                        v57 = RandomUtil.fromList(unpack(v28.overlay))
                        t5 = {
                            playbackSpeedMultiplier = 0.85 + math.random() * 0.2,
                            volumeMultiplier = v42 * 0.75 / 0.5
                        }

                        if v28 ~= nil then
                            v13 = true
                        else
                            v58 = v28
                            v14 = true
                        end
                    end

                    v17 = false

                    if v13 then
                        v58 = v28.rollOffMaxDistance
                        v14 = true
                    end

                    v13 = false

                    local v59

                    if v14 then
                        if v58 ~= nil then
                            v59 = v58
                            v17 = true
                        else
                            v13 = true
                        end
                    end

                    if v13 then
                        v59 = 50
                        v17 = true
                    end

                    v13 = false

                    if v17 then
                        t5.rollOffMaxDistance = v59
                        t5.position = v27.raycastResult.Position
                        t5.category = AudioCategory.GAMEPLAY
                        v18 = true
                        AudioManager3:playAudio(v57, t5)
                    end

                    v17 = false

                    local v60

                    if v16 then
                        AudioManager:playAudio(v34, {
                            playbackSpeedMultiplier = v44,
                            volumeMultiplier = v42 / 0.5,
                            parent = p9.footstepSoundFolder,
                            category = AudioCategory.GAMEPLAY
                        })

                        if v28 ~= nil then
                            v17 = true
                        else
                            v60 = v28
                            v13 = true
                        end
                    end

                    if v17 then
                        v60 = v28.overlay
                        v13 = true
                    end

                    v17 = false

                    if v13 then
                        if v60 then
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
                            volumeMultiplier = v42 / 0.5,
                            parent = p9.footstepSoundFolder,
                            category = AudioCategory.GAMEPLAY
                        })
                    end

                    if v18 then
                        v19 = false
                        debug.profileend()
                    end
                until v19

                if p11.Parent == nil then
                    p9.characterSoundOverrides[p11] = nil
                end
            end)

            return v6
        end

        local v61 = if p10 then p10.Character == p11 else nil

        if not ((not p10 or v61) and p11:IsDescendantOf(Workspace)) then
            return v6
        end

        default.Warn("[FootstepsController] Timed out waiting for " .. p11:GetFullName() .. ".HumanoidRootPart")
    end

    return v6
end

function self.setCharacterSoundOverride(p13, p14, p15) -- line: 407
    local t6 = {
        config = p15
    }

    p13.characterSoundOverrides[p14] = t6

    return function() -- line: 414
        -- upvalues: p13 (copy), p14 (copy), t6 (copy)
        if p13.characterSoundOverrides[p14] == t6 then
            p13.characterSoundOverrides[p14] = nil
        end
    end
end

function self.findPlatform(p16, p17, p18) -- line: 424
    -- upvalues: BlockEngine (copy), Workspace (copy)
    local v62 = if p18 == nil then {} else p18
    local v63 = RaycastParams.new()

    v63.CollisionGroup = "Players"
    v63.FilterDescendantsInstances = v62
    v63.FilterType = Enum.RaycastFilterType.Exclude

    local v64 = Workspace:Raycast(p17.Position, Vector3.new(0, -9, 0), v63)

    if v64 then
        if v64.Instance:IsA("Terrain") then
            return {
                block = nil,
                raycastResult = v64,
                terrainMaterial = v64.Material
            }
        end

        if v64.Instance:IsA("BasePart") then
            if v64.Instance.CanCollide then
                local v65 = BlockEngine:getBlockInstanceFromChild(v64.Instance)

                if v65 then
                    return {
                        terrainMaterial = nil,
                        raycastResult = v64,
                        block = v65
                    }
                end

                return {
                    block = nil,
                    raycastResult = v64,
                    terrainMaterial = v64.Instance.Material
                }
            end

            table.insert(v62, v64.Instance)

            return p16:findPlatform(p17, v62)
        end
    end

    return {
        block = nil,
        terrainMaterial = nil,
        raycastResult = v64
    }
end

function self.muteHumanoidAudio(_, p20, p21) -- line: 469
    local v66 = p20:FindFirstChild(p21)

    if v66 then
        v66.Volume = 0
    end
end

function self.unmuteHumanoidAudio(_, p23, p24) -- line: 475
    local v67 = p23:FindFirstChild(p24)

    if v67 then
        v67.Volume = 1
    end
end

function self.muteFootsteps(p25, p26) -- line: 481
    p25.mutedPlayers[p26] = true
end

function self.unmuteFootsteps(p27, p28) -- line: 486
    p27.mutedPlayers[p28] = nil
end

return {
    FootstepsController = KnitClient.CreateController(self.new())
}
