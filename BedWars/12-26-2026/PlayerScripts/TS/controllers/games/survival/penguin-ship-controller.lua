-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, TweenService = services.CollectionService, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "PenguinShipController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "PenguinShipController"
end

function self.onGameInit(_) -- line: 39
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default (copy), GameSound (copy), WeldUtil (copy)
    CollectionService:GetInstanceAddedSignal("PenguinShip"):Connect(function(p3) -- line: 40
        -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), WeldUtil (copy)
        p3:GetPropertyChangedSignal("PrimaryPart"):Wait()

        local clone = ReplicatedStorage.Assets.Misc.PenguinPirateShip:Clone()

        if not clone then
            return nil
        end

        local Humanoid = clone:FindFirstChildOfClass("Humanoid")

        if Humanoid ~= nil then
            Humanoid:Destroy()
        end

        clone:SetPrimaryPartCFrame(p3:GetPrimaryPartCFrame())

        for _, child in clone:GetChildren() do
            if child:IsA("BasePart") then
                child.CanCollide = false
                child.Massless = true
            end
        end

        clone.Parent = p3
        WeldUtil:weldPartsWithJoint(p3.PrimaryPart, clone.PrimaryPart, "Motor6D")
        clone.PrimaryPart.Name = "Main"

        for _, child in clone:GetChildren() do
            child.Parent = p3
        end

        clone:Destroy()

        local v3 = p3:WaitForChild("Humanoid", 5)

        if v3 ~= nil then
            v3 = v3:WaitForChild("Animator", 5)
        end

        if v3 then
            AnimationUtil:playAnimation(v3, GameAnimationUtil:getAssetId(AnimationType.PENGUIN_PIRATE_SHIP_FLY), {
                looped = true
            })
        end

        local MaxHealth = p3:GetAttribute("MaxHealth")

        if MaxHealth == nil then
            MaxHealth = 1000
        end

        local n1 = 100
        local v4 = p3:WaitForChild("FireEffect", 3)

        p3:GetAttributeChangedSignal("Health"):Connect(function() -- line: 84
            -- upvalues: p3 (copy), MaxHealth (ref), n1 (ref), v4 (copy)
            local Health = p3:GetAttribute("Health")

            if Health == nil then
                Health = 0
            end

            local v5 = Health * 100 / MaxHealth

            if n1 > 70 and v5 < 70 then
                if v4 ~= nil then
                    local v6 = v4:WaitForChild("1", 3)

                    if v6 ~= nil then
                        local Descendants = v6:GetDescendants()

                        local function v7(p4) -- line: 97
                            if p4:IsA("ParticleEmitter") then
                                p4.Enabled = true
                            end
                        end

                        for v8, v9 in Descendants do
                            local _ = v8 - 1

                            if v9:IsA("ParticleEmitter") then
                                v9.Enabled = true
                            end
                        end
                    end
                end
            elseif not (n1 > 40 and v5 < 40) then
                if n1 > 10 and v5 < 10 and v4 ~= nil then
                    local v10 = v4:WaitForChild("3", 3)

                    if v10 ~= nil then
                        local Descendants = v10:GetDescendants()

                        local function v11(p5) -- line: 129
                            if p5:IsA("ParticleEmitter") then
                                p5.Enabled = true
                            end
                        end

                        for v12, v13 in Descendants do
                            local _ = v12 - 1

                            if v13:IsA("ParticleEmitter") then
                                v13.Enabled = true
                            end
                        end
                    end
                end
            elseif v4 ~= nil then
                local v14 = v4:WaitForChild("2", 3)

                if v14 ~= nil then
                    local Descendants = v14:GetDescendants()

                    local function v15(p6) -- line: 113
                        if p6:IsA("ParticleEmitter") then
                            p6.Enabled = true
                        end
                    end

                    for v16, v17 in Descendants do
                        local _ = v16 - 1

                        if v17:IsA("ParticleEmitter") then
                            v17.Enabled = true
                        end
                    end
                end
            end

            n1 = v5
        end)
        AudioManager:playAudio(GameSound.PIRATE_EVENT_MOTHERSHIP)
        task.delay(1, function() -- line: 143
            -- upvalues: p3 (copy), KnitClient (copy), EntityUtil (copy)
            local v18 = EntityUtil:getEntity(p3)

            if v18 then
                KnitClient.Controllers.ShipBarController:mountEntityBossBar(v18, {
                    DisplayName = "Pirate Ship",
                    Gradient = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 56, 56)),
                    OffsetY = Vector2.new(0, 0.15)
                })
            end
        end)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p7) -- line: 154
        -- upvalues: AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        if not CollectionService:HasTag(p7.entityInstance, "PenguinShip") then
            return
        end

        local Descendants = p7.entityInstance:GetDescendants()

        local function v19(p8) -- line: 158
            if p8:IsA("Part") then
                p8.Anchored = false
            end
        end

        for v20, v21 in Descendants do
            local _ = v20 - 1

            if v21:IsA("Part") then
                v21.Anchored = false
            end
        end

        local PrimaryPart = p7.entityInstance.PrimaryPart
        local v22 = TweenInfo.new(5)
        local PrimaryPart2 = p7.entityInstance.PrimaryPart

        if PrimaryPart2 ~= nil then
            local _CFrame = PrimaryPart2.CFrame
            local v23 = CFrame.Angles(3.141592653589793 * math.random(), 0, 3.141592653589793 * math.random())

            PrimaryPart2 = (_CFrame + Vector3.new(10, -90, 0)) * v23
        end

        TweenService:Create(PrimaryPart, v22, {
            CFrame = PrimaryPart2
        }):Play()

        local PrimaryPartPosition = p7.entityInstance.PrimaryPart.Position
        local clone = ReplicatedStorage.Assets.Effects.DragonMortarExplosion:Clone()

        clone:PivotTo(CFrame.new(PrimaryPartPosition))
        clone.Parent = Workspace

        local Descendants2 = clone:GetDescendants()

        local function v24(p9) -- line: 186
            if p9:IsA("ParticleEmitter") then
                p9:Emit(30)
            end
        end

        for v25, v26 in Descendants2 do
            local _ = v25 - 1

            if v26:IsA("ParticleEmitter") then
                v26:Emit(30)
            end
        end

        AudioManager:playAudio(GameSound.PIRATE_MOTHERSHIP_CANNON_EXPLODE, {
            rollOffMinDistance = 300,
            position = PrimaryPartPosition
        })

        local CaptainPenguin = p7.entityInstance:FindFirstChild("CaptainPenguin")

        if CaptainPenguin ~= nil then
            CaptainPenguin:Destroy()
        end
    end)
    default.Client:Get("CaptainPirateSpawn"):Connect(function(p10) -- line: 204
        -- upvalues: AnimationUtil (copy), AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        task.delay(2, function() -- line: 205
            -- upvalues: CollectionService (copy)
            for _, v27 in CollectionService:GetTagged("PiratePenguin") do
                local Descendants = v27:GetDescendants()

                local function v28(p11) -- line: 208
                    if p11:IsA("ParticleEmitter") then
                        p11.Enabled = true
                    end
                end

                for v29, v30 in Descendants do
                    local _ = v29 - 1

                    if v30:IsA("ParticleEmitter") then
                        v30.Enabled = true
                    end
                end
            end
        end)

        local v31 = p10.captain:WaitForChild("HumanoidRootPart", 3)
        local v32 = if v31 == nil then v31 else v31.Position

        if v31 and v32 then
            local v33 = p10.captain:WaitForChild("Humanoid", 5)

            if not v33 then
                return nil
            end

            local v34 = v33:WaitForChild("Animator", 5)

            if not v34 then
                return nil
            end

            AnimationUtil:playAnimation(v34, GameAnimationUtil:getAssetId(AnimationType.CAPTAIN_PENGUIN_ABILITY))
            AudioManager:playAudio(GameSound.PENGUIN_PIRATE)

            local clone = ReplicatedStorage.Assets.Effects.Impulse:Clone()

            clone.Parent = Workspace
            clone:PivotTo(CFrame.new(v32))

            local connection = RunService.Heartbeat:Connect(function(_) -- line: 240
                -- upvalues: v31 (copy), clone (copy), Workspace (copy)
                if clone.Parent ~= Workspace or not v31.CFrame then
                    return nil
                end

                clone:PivotTo(v31.CFrame)
            end)
            local Children = clone:GetChildren()

            local function v35(p13) -- line: 247
                if p13:IsA("ParticleEmitter") then
                    p13:Emit(1)
                end
            end

            for v36, v37 in Children do
                local _ = v36 - 1

                if v37:IsA("ParticleEmitter") then
                    v37:Emit(1)
                end
            end

            task.delay(2, function() -- line: 255
                -- upvalues: clone (copy), connection (copy)
                clone:Destroy()
                connection:Disconnect()
            end)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
