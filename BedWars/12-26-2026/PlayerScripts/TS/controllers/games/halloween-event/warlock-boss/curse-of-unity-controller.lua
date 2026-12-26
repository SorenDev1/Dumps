-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CurseOfUnityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CurseOfUnityController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("WarlockBoss"):Get("WarlockCurseOfUnity"):Connect(function(p3) -- line: 36
        -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
        local targetPlayer, fromPosition, radius, explodeAt = p3.targetPlayer, p3.fromPosition, p3.radius, p3.explodeAt

        AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_CAST, {
            rollOffMaxDistance = 300,
            position = fromPosition
        })

        local v3 = explodeAt - Workspace:GetServerTimeNow()
        local Character = targetPlayer.Character

        if not Character then
            return nil
        end

        local Position = Character:GetPivot().Position
        local clone = ReplicatedStorage.Assets.Effects.Warlock.Ball:Clone()
        local Descendants = clone:GetDescendants()

        local function v4(p4) -- line: 55
            if not p4:IsA("BasePart") then
                return
            end

            p4.CanCollide = false
            p4.CanQuery = false
            p4.Transparency = 1
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("BasePart") then
                v6.CanCollide = false
                v6.CanQuery = false
                v6.Transparency = 1
            end
        end

        clone:PivotTo(CFrame.new(fromPosition))
        clone.Parent = Workspace

        local v7 = (if math.random() < 0.5 then -1 else 1) * (0.5235987755982988 + math.random() * 0.5235987755982988)
        local v8 = clone:GetPrimaryPartCFrame().Position

        default(0.3, Linear, function(p5) -- line: 69
            -- upvalues: fromPosition (copy), Position (copy), clone (copy), v7 (copy), v8 (ref)
            if clone.Parent then
                local v9 = Position - fromPosition
                local v10 = CFrame.lookAt(Vector3.new(0, 0, 0), v9) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, v7, 0) * Vector3.new(0, 0, 1)
                local v14 = (Position - fromPosition) * p5 + fromPosition + v10 * (math.sin((math.pow(9.87 * p5, 0.5))) * 0.16666666666666666 * v9.Magnitude)
                local v15 = v14 - v8

                clone:PivotTo(CFrame.new(v14, v14 + v15) * CFrame.Angles(0, 1.5707963267948966, 0))
                v8 = v14
            end
        end)
        AudioManager:playAudio(GameSound.CURSE_INFLICT, {
            rollOffMaxDistance = 300,
            parent = Character.PrimaryPart
        })

        local clone2 = ReplicatedStorage.Assets.Effects.Warlock.UnityCurseAura:Clone()
        local Descendants2 = clone2:GetDescendants()

        local function v16(p6) -- line: 101
            if not p6:IsA("BasePart") then
                return
            end

            p6.CanCollide = false
            p6.CanQuery = false
            p6.Anchored = false
            p6.CanTouch = false
        end

        for v17, v18 in Descendants2 do
            local _ = v17 - 1

            if v18:IsA("BasePart") then
                v18.CanCollide = false
                v18.CanQuery = false
                v18.Anchored = false
                v18.CanTouch = false
            end
        end

        clone2.Root.Size = Vector3.new(0.1, radius * 2, radius * 2)
        clone2.Root.OnExplode.Size = Vector3.new(0.1, radius * 2, radius * 2)
        clone2.Parent = Character

        local v23 = AudioManager:playAudio(GameSound.CURSE_LOOP, {
            rollOffMaxDistance = 100,
            looped = true,
            volumeMultiplier = 7,
            parent = Character.PrimaryPart
        })
        local connection = RunService.Heartbeat:Connect(function(p7) -- line: 123
            -- upvalues: Character (copy), clone2 (copy)
            local Position = Character:GetPivot().Position

            clone2:PivotTo(CFrame.new(Position - Vector3.new(0, 2.6, 0)) * CFrame.Angles(0, 0, 1.5707963267948966))

            for v24, descendant in (clone2.Root.SurfaceGui:GetDescendants()) do
                local _ = v24 - 1

                if descendant:IsA("ImageLabel") then
                    descendant.Rotation += p7 * 30
                end
            end
        end)

        task.delay(v3, function() -- line: 141
            -- upvalues: radius (copy), Character (copy), clone2 (copy), v23 (copy), connection (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy), EffectUtil (copy)
            local Character2 = Players.LocalPlayer.Character

            if Character2 ~= nil then
                Character2 = Character2:GetPivot().Position
            end

            if Character2 ~= nil then
                Character2 = (Character2 - clone2:GetPivot().Position).Magnitude
            end

            if Character2 ~= 0 and Character2 == Character2 then
                Character2 = Character2 and Character2 <= radius
            end

            if Character2 ~= 0 and Character2 == Character2 and Character2 then
                KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
                    magnitude = 1.6
                })
            end

            EffectUtil:playInstanceEffects({
                clone2.Root.OnExplode
            }, {
                destroyAfterSec = 1,
                sizeMultiplier = 0.3
            })
            AudioManager:playAudio(GameSound.CURSE_ACTIVATE, {
                rollOffMaxDistance = 200,
                position = Character:GetPivot().Position
            })
            task.delay(0.5, function() -- line: 170
                -- upvalues: clone2 (copy), v23 (copy), connection (copy)
                clone2:Destroy()

                if v23 ~= nil then
                    v23:Destroy()
                end

                connection:Disconnect()
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
