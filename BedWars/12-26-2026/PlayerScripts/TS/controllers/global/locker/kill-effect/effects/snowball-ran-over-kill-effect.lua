-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory = out.AudioManager, out.AudioCategory
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SnowballRanOverKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 33
    -- upvalues: AudioManager (copy), AudioCategory (copy), InQuad (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    if clone.PrimaryPart then
        clone.Parent = Workspace

        local clone2 = ReplicatedStorage.Assets.Effects.Snowball:Clone()

        clone.PrimaryPart.Anchored = true

        local Children = clone:GetChildren()

        local function v4(p7) -- line: 44
            if p7:IsA("Part") or p7:IsA("MeshPart") then
                p7.CanCollide = false
            end
        end

        for v5, v6 in Children do
            local _ = v5 - 1

            if v6:IsA("Part") or v6:IsA("MeshPart") then
                v6.CanCollide = false
            end
        end

        clone.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
        v3:GiveTask(clone)
        KillEffect.hideCharacter(p3, p5)

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if PrimaryPart then
            local v7 = PrimaryPart * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966) - Vector3.new(0, 2, 0)
            local LookVector = (PrimaryPart * CFrame.Angles(0, -1.5707963267948966, 0)).LookVector
            local v8 = PrimaryPart.Position + LookVector * 45 + Vector3.new(0, 1, 0)

            clone2:PivotTo(CFrame.new(v8))
            clone2.Parent = Workspace
            v3:GiveTask(clone2)
            v3:GiveTask((AudioManager:createAudioPlayer(GameSound.ROLLING_BOULDER_LOOP, {
                rollOffMinDistance = 80,
                rollOffMaxDistance = 120,
                volume = 0.6,
                play = true,
                category = AudioCategory.COSMETICS,
                parent = clone2
            })))

            local ServerTimeNow = Workspace:GetServerTimeNow()
            local Size = clone2.Size
            local v9 = ServerTimeNow
            local PrimaryPart2 = PrimaryPart

            default(3, InQuad, function(p8) -- line: 88
                -- upvalues: clone2 (copy), ServerTimeNow (copy), Size (copy), v9 (ref), PrimaryPart2 (copy), Workspace (copy)
                local _ = Workspace:GetServerTimeNow() - v9

                v9 = Workspace:GetServerTimeNow()

                local v11 = Workspace:GetServerTimeNow() - ServerTimeNow

                clone2:PivotTo(CFrame.new(p8) * CFrame.fromAxisAngle(PrimaryPart2.LookVector, -v11 * 3.141592653589793 * 2))
                clone2.Size = Size + Vector3.new(v11 * 3, v11 * 3, v11 * 3)
            end, clone2.Position, clone2.Position - LookVector * 120)
            v3:GiveTask(task.delay(1.65, function() -- line: 103
                -- upvalues: clone (copy), v7 (copy), InQuad (copy), default (copy)
                clone.PrimaryPart.Anchored = false
                default(0.15, InQuad, function(p9) -- line: 105
                    -- upvalues: clone (copy)
                    clone:PivotTo(p9)
                end, clone.PrimaryPart.CFrame, v7)
            end))
            v3:GiveTask(task.delay(1.8, function() -- line: 109
                -- upvalues: clone (copy), clone2 (copy), make (copy)
                clone.Parent = clone2
                make("WeldConstraint", {
                    Parent = clone2,
                    Part0 = clone2,
                    Part1 = clone.PrimaryPart
                })
            end))
            v3:GiveTask(task.delay(3, function() -- line: 117
                -- upvalues: clone (copy), clone2 (copy)
                clone2:Destroy()
                clone:Destroy()
            end))
        end
    end

    return v3
end

return self
