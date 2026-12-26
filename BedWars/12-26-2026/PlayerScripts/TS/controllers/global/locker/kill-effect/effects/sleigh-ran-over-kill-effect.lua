-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "animation-util").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local t1 = {
    GameSound.DEER_STOMP_1,
    GameSound.DEER_STOMP_2,
    GameSound.DEER_STOMP_3,
    GameSound.DEER_STOMP_4
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SleighRanOverKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 33
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    p1.preloaded = false
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, _) -- line: 38
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), AnimationUtil (copy), KnitClient (copy), InQuad (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), GameSound (copy), KillEffect (copy), t1 (copy)
    local v3 = Maid.new()

    if not p3.preloaded then
        local PreloadController = KnitClient.Controllers.PreloadController
        local t5 = {}
        local t6 = {}
        local v4 = #t6
        local v5 = #t1

        table.move(t1, 1, v5, v4 + 1, t6)

        local v6 = v4 + v5

        t6[v6 + 1] = GameSound.DEER_SLEIGH_CRUSH
        t6[v6 + 2] = GameSound.DEER_SLEIGH_LOOP
        t5.sounds = t6
        PreloadController:runPreload(t5)
        p3.preloaded = true
    end

    p5.Archivable = true

    local clone = p5:Clone()
    local v7 = ReplicatedStorage.Assets.Misc:WaitForChild("santa", 3)

    if not v7 then
        default.Warn("[SleighRanOverKillEffect] Missing santa asset folder")
        clone:Destroy()

        return v3
    end

    local v8 = v7:WaitForChild("santa_sleigh", 3)

    if not v8 then
        default.Warn("[SleighRanOverKillEffect] Missing santa_sleigh model")
        clone:Destroy()

        return v3
    end

    local clone2 = v8:Clone()
    local v9 = clone2:WaitForChild("sleigh", 3)

    if v9 then
        clone.Parent = Workspace
        clone.PrimaryPart.Anchored = true

        local Children = clone:GetChildren()

        local function v10(p7) -- line: 80
            if p7:IsA("Part") or p7:IsA("MeshPart") then
                p7.CanCollide = false
            end
        end

        for v11, v12 in Children do
            local _ = v11 - 1

            if v12:IsA("Part") or v12:IsA("MeshPart") then
                v12.CanCollide = false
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
            local v13 = PrimaryPart * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966) - Vector3.new(0, 1.5, 0)
            local LookVector = (PrimaryPart * CFrame.Angles(0, -1.5707963267948966, 0)).LookVector
            local v14 = PrimaryPart.Position + LookVector * 75 + Vector3.new(0, 2.5, 0)

            clone2:PivotTo(CFrame.new(v14, PrimaryPart.Position) * CFrame.Angles(0, -1.5707963267948966, 0))

            local t7 = {
                {
                    sleighDelta = Vector3.new(0, 0, 0),
                    model = v9
                }
            }

            clone2.Parent = Workspace
            AudioManager:createAudioPlayer(GameSound.DEER_SLEIGH_LOOP, {
                rollOffMinDistance = 110,
                rollOffMaxDistance = 220,
                volume = 1,
                play = true,
                looping = true,
                parent = v9.PrimaryPart
            })

            for _, child in clone2:GetChildren() do
                if child:IsA("Model") and child.Name == "deer" then
                    local t8 = {
                        model = child
                    }

                    t8.sleighDelta = (child:GetPivot():Inverse() * v9:GetPivot()).Position
                    table.insert(t7, t8)
                    AnimationUtil:playAnimation(child:FindFirstChildWhichIsA("AnimationController"):FindFirstChildWhichIsA("Animator"), "rbxassetid://8246523829", {
                        looped = true
                    })
                end
            end

            default2(5, InQuad, function(p8) -- line: 141
                -- upvalues: clone2 (copy)
                clone2:PivotTo(p8)
            end, v9.PrimaryPart.CFrame, v9.PrimaryPart.CFrame - LookVector * 150)
            task.delay(5, function() -- line: 148
                -- upvalues: clone2 (copy)
                clone2:Destroy()
            end)
            task.delay(6.5, function() -- line: 151
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
            task.delay(3.25, function() -- line: 154
                -- upvalues: clone (copy), v13 (copy), InQuad (copy), default2 (copy)
                default2(0.1, InQuad, function(p9) -- line: 155
                    -- upvalues: clone (copy)
                    clone:PivotTo(p9)
                end, clone.PrimaryPart.CFrame, v13)
            end)
            task.delay(3.35, function() -- line: 159
                -- upvalues: clone (copy), AudioCategory (copy), AudioManager (copy), InQuad (copy), default2 (copy), t1 (copy)
                local _CFrame = clone.PrimaryPart.CFrame

                default2(0.5, InQuad, function(_) -- line: 161
                    -- upvalues: _CFrame (copy), clone (copy)
                    clone:PivotTo(_CFrame * CFrame.Angles(math.random(-1, 1) * 3.141592653589793 / 32, math.random(-1, 1) * 3.141592653589793 / 32, math.random(-1, 1) * 3.141592653589793 / 32))
                end, 0, 1)

                local n1 = 0
                local v17 = false

                while true do
                    if v17 then
                        n1 += 1
                    else
                        v17 = true
                    end

                    if n1 < 4 then
                        AudioManager:playAudio(t1[n1 + 1], {
                            position = _CFrame.Position,
                            category = AudioCategory.COSMETICS
                        })
                        task.wait(0.1)
                        continue
                    end

                    break
                end
            end)
            task.delay(4, function() -- line: 187
                -- upvalues: clone (copy), v13 (copy), AudioManager (copy), InQuad (copy), scaleModel (copy), default2 (copy), GameSound (copy)
                local CFrame = clone.PrimaryPart.CFrame

                AudioManager:playAudio(GameSound.DEER_SLEIGH_CRUSH, {
                    position = CFrame.Position
                })
                default2(0.05, InQuad, function(p11) -- line: 192
                    -- upvalues: clone (copy)
                    clone:PivotTo(p11)
                end, clone.PrimaryPart.CFrame, v13 - Vector3.new(0, 1, 0))
                scaleModel(clone, (Vector3.new(1, 1, 0.1)))
            end)
        end
    else
        default.Warn("[SleighRanOverKillEffect] Missing sleigh child model")
        clone:Destroy()
        clone2:Destroy()
    end

    return v3
end

return self
