-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager, WatchCharacter = out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-meta").PetMeta
local PetAnimationPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-types").PetAnimationPriority
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "PetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PetController"
    p1.playerMaidMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: WatchCharacter (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 43
        -- upvalues: p2 (copy)
        local function v3() -- line: 44
            -- upvalues: p3 (copy), p4 (copy), p2 (copy)
            local PetType = p3:GetAttribute("PetType")

            if PetType then
                p2:setupPlayerPet(p3, PetType, p4)
            else
                p2:removePlayerPet(p3)
            end
        end

        p5:GiveTask(p3:GetAttributeChangedSignal("PetType"):Connect(v3))
        p5:GiveTask(function() -- line: 53
            -- upvalues: p3 (copy), p2 (copy)
            p2:removePlayerPet(p3)
        end)

        local PetType = p3:GetAttribute("PetType")

        if PetType then
            p2:setupPlayerPet(p3, PetType, p4)
        else
            p2:removePlayerPet(p3)
        end
    end)
end

function self.removePlayerPet(p6, p7) -- line: 59
    local v4 = p6.playerMaidMap[p7]

    if v4 ~= nil then
        v4:Destroy()
    end

    p6.playerMaidMap[p7] = nil
end

function self.setupPlayerPet(p8, p9, p10, p11) -- line: 70
    -- upvalues: AnimationUtil (copy), GameQueryUtil (copy), default (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), GameAnimationUtil (copy), PetMeta (copy), default2 (copy)
    p8:removePlayerPet(p9)

    local v5 = PetMeta[p10]
    local model = v5.model

    if model ~= nil and model.PrimaryPart ~= nil then
        local v6 = Maid.new()

        p8.playerMaidMap[p9] = v6
        v6:GiveTask(function() -- line: 82
            -- upvalues: p8 (copy), p9 (copy), v6 (copy)
            if p8.playerMaidMap[p9] == v6 then
                p8.playerMaidMap[p9] = nil
            end
        end)

        local clone = model:Clone()

        clone.PrimaryPart.Anchored = true

        local scaleMultiplier = v5.scaleMultiplier

        if scaleMultiplier ~= 0 and scaleMultiplier == scaleMultiplier and scaleMultiplier then
            clone:ScaleTo(v5.scaleMultiplier * clone:GetScale())
        end

        clone:PivotTo(p11:GetPivot())
        clone.Parent = Workspace
        v6:GiveTask(clone)

        local Descendants = clone:GetDescendants()

        local function v7(p12) -- line: 101
            if p12:IsA("BasePart") then
                p12.CanCollide = false
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("BasePart") then
                v9.CanCollide = false
            end
        end

        local v10 = p11:WaitForChild("Humanoid", 5)

        if p8.playerMaidMap[p9] == v6 then
            if if v10 == nil then v10 else v10:IsA("Humanoid") then
                local v11 = clone:FindFirstChildWhichIsA("Animator", true)

                if not v11 then
                    v6:Destroy()

                    return nil
                end

                local v12 = Vector3.new()
                local v13, v14, v15

                v6:GiveTask(default2.Client:Get("EmotePlaying"):Connect(function(p13) -- line: 135
                    -- upvalues: p11 (copy), v5 (copy), v11 (copy), v13 (ref), v15 (ref), AnimationUtil (copy), Players (copy), GameAnimationUtil (copy)
                    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p11)

                    if not PlayerFromCharacter then
                        return nil
                    end

                    if p13 ~= PlayerFromCharacter then
                        return
                    end

                    local v16 = v13 and v5.animations.dance

                    if v16 ~= 0 and v16 == v16 and v16 then
                        v15 = AnimationUtil:playAnimation(v11, GameAnimationUtil:getAssetId(v5.animations.dance), {
                            looped = true
                        })
                    end
                end))

                local v17 = RaycastParams.new()

                v17.CollisionGroup = "Players"
                v17.FilterType = Enum.RaycastFilterType.Exclude

                local t4 = {
                    clone
                }
                local _math = math
                local rotationOffset = v5.rotationOffset

                if rotationOffset == nil then
                    rotationOffset = 0
                end

                local v18 = _math.rad(rotationOffset)
                local heightOffset = v5.heightOffset

                if heightOffset == nil then
                    heightOffset = 0
                end

                local Pivot = p11:GetPivot()
                local v19 = -v10.HipHeight - clone:GetExtentsSize().Y / 2 + heightOffset
                local spawnHeightOffset = v5.spawnHeightOffset

                if spawnHeightOffset == nil then
                    spawnHeightOffset = 0
                end

                local v20 = Pivot * CFrame.new(0, v19 + spawnHeightOffset, 3)
                local PivotPosition = Pivot.Position
                local n1 = 0
                local v21 = false

                v6:GiveTask(RunService.Heartbeat:Connect(function(p14) -- line: 175
                    -- upvalues: p11 (copy), v5 (copy), clone (copy), v10 (copy), v11 (copy), v12 (ref), v13 (ref), v14 (ref), v15 (ref), v17 (copy), t4 (copy), v18 (copy), heightOffset (ref), v20 (ref), PivotPosition (ref), n1 (ref), v21 (ref), AnimationUtil (copy), GameQueryUtil (copy), GameAnimationUtil (copy)
                    if not v21 then
                        local Pivot = clone:GetPivot()

                        v21 = Pivot:FuzzyEq(v20, 0.001)
                        clone:PivotTo(if v21 then v20 else Pivot:Lerp(v20, 0.04))
                    end

                    n1 += p14

                    if n1 < 0.1 then
                        return nil
                    end

                    n1 = 0

                    local Pivot = p11:GetPivot()
                    local Position = if v21 then v20.Position else clone:GetPivot().Position

                    if (Pivot.Position - PivotPosition).Magnitude > 0.05 then
                        v21 = false
                        v17.FilterDescendantsInstances = t4

                        local v23 = GameQueryUtil:raycast((Pivot * CFrame.new(0, 0, 3)).Position, Vector3.new(0, -10, 0), v17)
                        local v24 = clone:GetExtentsSize().Y / 2

                        if v23 then
                            local v26 = v23.Position + Vector3.new(0, v24 + heightOffset, 0)
                            local v27 = select(2, CFrame.new(Position, Pivot.Position):ToOrientation())

                            v20 = CFrame.new(v26) * CFrame.Angles(0, v27 + v18, 0)
                        else
                            v20 = Pivot * CFrame.new(0, -v10.HipHeight - v24 + heightOffset, 3)
                        end
                    end

                    PivotPosition = Pivot.Position

                    if (Position - v12).Magnitude < 0.05 then
                        if v14 then
                            v14:Stop()
                            v14 = nil
                        end

                        v13 = v13 or AnimationUtil:playAnimation(v11, GameAnimationUtil:getAssetId(v5.animations.idle), {
                            looped = true
                        })
                    else
                        if v13 then
                            v13:Stop()
                            v13 = nil
                        end

                        if v15 then
                            v15:Stop()
                            v15 = nil
                        end

                        v14 = v14 or AnimationUtil:playAnimation(v11, GameAnimationUtil:getAssetId(v5.animations.walk), {
                            looped = true
                        })
                    end

                    v12 = Position
                end))
                v6:GiveTask(p8:setupPetPassiveAnims(v5, v11, function() -- line: 239
                    -- upvalues: v13 (ref), v14 (ref), v15 (ref)
                    return {
                        idle = v13,
                        walk = v14,
                        dance = v15
                    }
                end))

                return v6
            end

            if p9.Character == p11 and p11:IsDescendantOf(Workspace) then
                default.Warn("[PetController] Humanoid was unavailable for " .. p11.Name .. ".")
            end

            v6:Destroy()
        end

        return nil
    end

    default.Error("Error creating pet {petType}. model not found", p10)

    return nil
end

function self.setupPetPassiveAnims(_, p16, p17, p18) -- line: 248
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), RunService (copy), GameAnimationUtil (copy), PetAnimationPriority (copy)
    local v28 = Maid.new()
    local v29 = time() + math.random(5, 15)
    local v30
    local type = nil
    local passiveActions = p16.animations.passiveActions

    v28:GiveTask(function() -- line: 254
        -- upvalues: v30 (ref)
        local v31 = v30

        if v31 ~= nil then
            v31 = v31.IsPlaying
        end

        if v31 then
            v30:Stop()
        end
    end)

    if passiveActions then
        local function v32(p19) -- line: 264
            -- upvalues: PetAnimationPriority (copy)
            return p19.type == PetAnimationPriority.OVERLAY
        end

        local t5 = {}
        local n2 = 0

        for v33, v34 in passiveActions do
            local _ = v33 - 1

            if v34.type == PetAnimationPriority.OVERLAY == true then
                n2 += 1
                t5[n2] = v34
            end
        end

        v28:GiveTask(RunService.Heartbeat:Connect(function() -- line: 278
            -- upvalues: p17 (copy), p18 (copy), v29 (ref), v30 (ref), type (ref), passiveActions (copy), t5 (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), GameAnimationUtil (copy), PetAnimationPriority (copy)
            if v30 and not v30.IsPlaying then
                v30 = nil
                type = nil
            end

            if not v30 and time() <= v29 then
                return nil
            end

            local v36 = p18()
            local dance = v36.dance

            if dance ~= nil then
                dance = dance.IsPlaying
            end

            local v37 = dance == true
            local idle = v36.idle

            if idle ~= nil then
                idle = idle.IsPlaying
            end

            local v38 = idle == true

            if v38 then
                local walk = v36.walk

                if walk ~= nil then
                    walk = walk.IsPlaying
                end

                v38 = not walk and not v37
            end

            local v39 = not v37

            v39 = v39 and (type ~= PetAnimationPriority.OVERRIDE or v38)

            if not v39 then
                local v40 = v30

                if v40 ~= nil then
                    v40:Stop()
                end

                v30 = nil
                type = nil
            end

            if not v37 then
                local v41 = v30

                if v41 ~= nil then
                    v41 = v41.IsPlaying
                end

                v37 = v41 or time() <= v29
            end

            if v37 then
                return nil
            end

            local v42 = if v38 then passiveActions else t5

            if #v42 == 0 then
                return nil
            end

            local v43 = RandomUtil.fromList(unpack(v42))

            type = v43.type
            v30 = AnimationUtil:playAnimation(p17, GameAnimationUtil:getAssetId(v43.id))

            local sound = v43.sound

            if sound ~= "" and sound then
                local Parent = p17.Parent

                if Parent ~= nil then
                    Parent = Parent.Parent
                end

                if Parent and Parent.PrimaryPart then
                    AudioManager:playAudio(v43.sound, {
                        rollOffMaxDistance = 220,
                        position = Parent.PrimaryPart.Position,
                        category = AudioCategory.COSMETICS
                    })
                end
            end

            v29 = time() + math.random(5, 15)
        end))
    end

    return v28
end

KnitClient.CreateController(self.new())

return nil
