-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "TornadoController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TornadoController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Linear (copy), make (copy), scaleModel (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), EntityUtil (copy), default (copy), GameSound (copy), GameWorldUtil (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("Tornado"):Connect(function(p3) -- line: 42
        -- upvalues: GameQueryUtil (copy), AudioManager (copy), Linear (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
        local v3 = AudioManager:playAudio(GameSound.DISASTER_TORNADO_LOOP, {
            playbackSpeedMultiplier = 2,
            rollOffMaxDistance = 1000,
            looped = true,
            parent = p3,
            position = p3.Position
        })

        GameQueryUtil:setQueryIgnored(p3, true)

        local clone = ReplicatedStorage.Assets.Effects.Tornado:Clone()

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("Weld") then
                descendant:Destroy()
            end

            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                GameQueryUtil:setQueryIgnored(descendant, true)
            end
        end

        scaleModel(clone, 0.1)
        clone:PivotTo(p3.CFrame)
        clone.Parent = Workspace

        local EndScalingTime = p3:GetAttribute("EndScalingTime")
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local n1 = 0
        local Descendants = clone:GetDescendants()

        local function v4(p4) -- line: 69
            -- upvalues: p3 (copy)
            if not p4:IsA("BasePart") then
                return
            end

            local t4 = {
                size = p4.Size
            }

            t4.positionOffset = p4.Position - p3.Position

            return { p4, t4 }
        end

        local t5 = {}
        local n2 = 0

        for v5, v6 in Descendants do
            local v7 = v4(v6, v5 - 1, Descendants)

            if v7 ~= nil then
                n2 += 1
                t5[n2] = v7
            end
        end

        local t6 = {}

        for _, v8 in t5 do
            t6[v8[1]] = v8[2]
        end

        local v9 = math.random() * 5000
        local connection = RunService.Heartbeat:Connect(function(p5) -- line: 99
            -- upvalues: p3 (copy), clone (copy), EndScalingTime (copy), ServerTimeNow (copy), n1 (ref), t6 (copy), v9 (copy), Linear (copy), Workspace (copy)
            n1 += p5

            local v11 = math.min((Workspace:GetServerTimeNow() - ServerTimeNow) / (EndScalingTime - ServerTimeNow), 1)

            Linear(v11, 6, 54, 1)

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local v12 = t6[descendant]

                    if v12 ~= nil then
                        local v13 = Linear(v11, 1, 9, 1)

                        descendant.Position = p3.Position:Lerp(p3.Position + v12.positionOffset, v13)
                        descendant.Size = v12.size * v13
                    end
                end
            end

            clone:PivotTo(p3.CFrame * CFrame.Angles(math.rad(math.noise(n1, v9) * 15), n1 * 20, (math.rad(math.noise(n1, -v9) * 15))))
        end)

        p3.AncestryChanged:Connect(function(_, p7) -- line: 129
            -- upvalues: v3 (copy), clone (copy), connection (copy)
            if p7 ~= nil then
                return
            end

            connection:Disconnect()

            if v3 ~= nil then
                v3:Destroy()
            end

            clone:Destroy()
        end)
    end)
    default.Client:GetNamespace("Disaster"):OnEvent("TornadoSucked", function(p8, p9) -- line: 140
        -- upvalues: p2 (copy), Linear (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), EntityUtil (copy), GameWorldUtil (copy)
        local v18 = EntityUtil:getLocalPlayerEntity()

        if v18 == nil then
            return nil
        end

        local EndScalingTime = p8:GetAttribute("EndScalingTime")
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local v19 = make("BodyPosition", {
            D = 100,
            MaxForce = Vector3.new(5E+07, 5E+07, 5E+07),
            Position = p8.Position,
            Parent = Players.LocalPlayer.Character.PrimaryPart
        })

        v18:getInstance().Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

        local v20 = p2.random:NextNumber(-5000, 5000)
        local v21 = p9 - Workspace:GetServerTimeNow()
        local n3 = 0
        local connection = RunService.Heartbeat:Connect(function(p10) -- line: 157
            -- upvalues: p8 (copy), EndScalingTime (copy), ServerTimeNow (copy), v19 (copy), v20 (copy), v21 (copy), n3 (ref), Linear (copy), Workspace (copy)
            n3 += p10

            local v24 = Linear(math.min((Workspace:GetServerTimeNow() - ServerTimeNow) / (EndScalingTime - ServerTimeNow), 1), 6, 30, 1)
            local v25 = Linear(n3, 0, v24, v21)
            local v26 = math.noise(n3 * 3, 0, v20) * 8
            local v27 = math.noise(n3 * 1, 0, -v20) * 4
            local v28 = math.noise(n3 * 3, 0, v20 + v20) * 8
            local v29 = math.noise(n3, v20, 0) * 4
            local v30 = math.noise(n3, -v20, 0) * 4
            local Position = p8.Position
            local v35 = Vector3.new(math.sin(n3 * 7) * (v24 + v29), 0, math.cos(n3 * 7) * (v24 + v30))
            local v37 = Vector3.new(v26, v25 + v27, v28)

            v19.Position = Position + v35 + v37
        end)

        task.delay(v21, function() -- line: 172
            -- upvalues: v18 (copy), v19 (copy), connection (copy), GameWorldUtil (copy)
            connection:Disconnect()
            v19:Destroy()

            local HumanoidRootPart = v18:getInstance().HumanoidRootPart

            if HumanoidRootPart == nil then
                return nil
            end

            HumanoidRootPart:ApplyImpulse(GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 6.283185307179586) * HumanoidRootPart.AssemblyMass * 10)
            task.wait(1)
            v18:getInstance().Humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
