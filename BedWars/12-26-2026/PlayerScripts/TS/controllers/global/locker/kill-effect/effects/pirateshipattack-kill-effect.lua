-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, OutExpo, OutSine = v1.InExpo, v1.OutExpo, v1.OutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "PirateShipAttackKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), InExpo (copy), OutExpo (copy), OutSine (copy), Maid (copy), make (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy)
    local v4 = Maid.new()
    local v5 = true

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v6(p7) -- line: 48
        if p7:IsA("BasePart") then
            p7.CanCollide = false
            p7.CanQuery = false
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            v8.CanCollide = false
            v8.CanQuery = false
        end
    end

    KillEffect.hideCharacter(p3, p5)
    v4:GiveTask(clone)

    local Pivot = clone:GetPivot()
    local clone2 = ReplicatedStorage.Assets.Misc.PirateShip:Clone()

    clone2:PivotTo(Pivot * (CFrame.new(5, 8, 10) * CFrame.fromOrientation(0.5235987755982988, 1.5707963267948966, 0)))

    local RootPart = clone2:FindFirstChild("RootPart")

    if RootPart ~= nil then
        local master_bone = RootPart:FindFirstChild("master_bone")

        if master_bone ~= nil then
            local hull = master_bone:FindFirstChild("hull")

            if hull ~= nil then
                hull:Destroy()
            end
        end
    end

    local Descendants2 = clone2:GetDescendants()

    local function v9(p8) -- line: 77
        if p8:IsA("BasePart") then
            p8.CanCollide = false
            p8.CanQuery = false
            p8.Transparency = 1
        elseif p8:IsA("Decal") then
            p8.Transparency = 1
        end
    end

    for v10, v11 in Descendants2 do
        local _ = v10 - 1

        if v11:IsA("BasePart") then
            v11.CanCollide = false
            v11.CanQuery = false
            v11.Transparency = 1
        elseif v11:IsA("Decal") then
            v11.Transparency = 1
        end
    end

    scaleModel(clone2, 0.05)
    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local Descendants3 = clone2:GetDescendants()

    local function v12(p9) -- line: 94
        -- upvalues: OutExpo (copy), default (copy)
        if p9:IsA("BasePart") then
            default(0.75, OutExpo, function(p10) -- line: 96
                -- upvalues: p9 (copy)
                p9.Transparency = p10

                return p9.Transparency
            end, 1, 0)
        end
    end

    for v13, v14 in Descendants3 do
        local _ = v13 - 1

        if v14:IsA("BasePart") then
            default(0.75, OutExpo, function(p11) -- line: 96
                -- upvalues: v14 (copy)
                v14.Transparency = p11

                return v14.Transparency
            end, 1, 0)
        end
    end

    local function fireCannon() -- line: 105
        -- upvalues: p6 (copy), v4 (copy), v5 (ref), Pivot (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), InExpo (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
        if not v5 then
            return nil
        end

        local v15 = make("Part", {
            Name = "PirateShipAttackKillEffect_CannonBall",
            Size = Vector3.new(2, 2, 2),
            CanCollide = false,
            CanQuery = false,
            Shape = Enum.PartType.Ball,
            Color = Color3.fromHex("#353536")
        })

        v4:GiveTask(v15)
        v15.CFrame = clone2:GetPivot()
        v15.Parent = Workspace
        make("Trail", {
            Attachment0 = make("Attachment", {
                Position = Vector3.new(0, -0.75, 0),
                Parent = v15
            }),
            Attachment1 = make("Attachment", {
                Position = Vector3.new(0, 0.75, 0),
                Parent = v15
            }),
            Parent = v15,
            Transparency = NumberSequence.new(0.6)
        })
        default(0.5, InExpo, function(p12) -- line: 137
            -- upvalues: v15 (copy)
            v15.CFrame = p12

            return v15.CFrame
        end, v15.CFrame, Pivot * CFrame.new(0, -3 + v15.Size.Y / 2, 0)):Wait()

        if not v5 then
            return nil
        end

        if v15 then
            v15:Destroy()

            local clone = ReplicatedStorage.Assets.Effects.GuidedMissileExplosion:Clone()

            v4:GiveTask(clone)
            clone.Position = p6.Position
            clone.Parent = Workspace
            clone.Debris1.Size = NumberSequence.new(0.25)
            clone.Debris2.Size = NumberSequence.new(0.5)
            clone.Debris2.Lifetime = NumberRange.new(4)
            clone.ExplosionFlames.Size = NumberSequence.new(1.5)
            clone.Debris1:Emit(5)
            clone.Debris2:Emit(5)
            clone.ExplosionFlames:Emit(50)
        end

        v4:GiveTask(AudioManager:playAudio(GameSound.MINICOPTER_EXPLODE, {
            rollOffMaxDistance = 160,
            position = p6.Position,
            category = AudioCategory.COSMETICS
        }))
    end

    local v20 = RuntimeLib.Promise.new(function() -- line: 168
        -- upvalues: v4 (copy), v5 (ref), clone (copy), Pivot (copy), clone2 (copy), fireCannon (copy), RuntimeLib (copy), OutExpo (copy), OutSine (copy), make (copy), RunService (copy), default (copy)
        default(1, OutSine, function(p13) -- line: 169
            -- upvalues: clone2 (copy)
            return clone2:PivotTo(p13)
        end, clone2:GetPivot(), Pivot * (CFrame.new(0, 10, 10) * CFrame.Angles(0, 1.5707963267948966, 0))):Wait()

        local v24 = Pivot

        v4:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 179
            -- upvalues: v24 (ref), clone2 (copy)
            v24 *= CFrame.Angles(0, -0.005, 0)

            local v26 = v24
            local v27 = CFrame.new(0, 10, 10)
            local v28 = CFrame.Angles(0, 1.5707963267948966, 0)

            clone2:PivotTo(v26 * v27 * v28)
        end))

        local v29 = Random.new(os.time())
        local v31 = math.round((v29:NextInteger(4, 6)))
        local v32 = false
        local n1 = 0

        while true do
            if v32 then
                n1 += 1
            else
                v32 = true
            end

            if n1 < v31 then
                if not v5 then
                    return nil
                end

                local v33 = RuntimeLib.Promise.new(function() -- line: 207
                    -- upvalues: fireCannon (copy)
                    return fireCannon()
                end)

                v4:GiveTask(function() -- line: 210
                    -- upvalues: v33 (copy)
                    return v33:cancel()
                end)
                task.wait(v29:NextNumber(0.3, 0.6))
                continue
            end

            break
        end

        local Descendants = clone2:GetDescendants()

        local function v34(p15) -- line: 218
            -- upvalues: OutExpo (copy), default (copy)
            if p15:IsA("BasePart") then
                default(0.75, OutExpo, function(p16) -- line: 220
                    -- upvalues: p15 (copy)
                    p15.Transparency = p16

                    return p15.Transparency
                end, 0, 1)
            end
        end

        for v35, v36 in Descendants do
            local _ = v35 - 1

            if v36:IsA("BasePart") then
                default(0.75, OutExpo, function(p17) -- line: 220
                    -- upvalues: v36 (copy)
                    v36.Transparency = p17

                    return v36.Transparency
                end, 0, 1)
            end
        end

        if not v5 then
            return nil
        end

        clone:BreakJoints()
        v4:GiveTask(make("Explosion", {
            BlastRadius = 1,
            DestroyJointRadiusPercent = 0,
            Position = clone:GetPivot().Position,
            Parent = game.Workspace
        }))

        local v37 = RuntimeLib.Promise.delay(1):andThen(function() -- line: 241
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end)

        v4:GiveTask(function() -- line: 245
            -- upvalues: v37 (copy)
            return v37:cancel()
        end)
    end)

    v4:GiveTask(function() -- line: 249
        -- upvalues: v4 (copy), v5 (ref), v20 (copy)
        v4:DoCleaning()
        v5 = false
        v20:cancel()
    end)
    v4:GiveTask(function() -- line: 254
        -- upvalues: Workspace (copy)
        local Children = Workspace:GetChildren()

        local function v38(p18) -- line: 256
            if p18.Name == "PirateShipAttackKillEffect_CannonBall" then
                p18:Destroy()
            end
        end

        for v39, v40 in Children do
            local _ = v39 - 1

            if v40.Name == "PirateShipAttackKillEffect_CannonBall" then
                v40:Destroy()
            end
        end
    end)

    return v4
end

return self
