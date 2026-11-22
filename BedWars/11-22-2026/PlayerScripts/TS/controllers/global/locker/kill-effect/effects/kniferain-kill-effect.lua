-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager = out.GameQueryUtil, out.RandomUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutSine = v1.Linear, v1.OutSine
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local v2 = Random.new()
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "KnifeRainKillEffect"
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
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.getTargetCFrame(_, p4, p5) -- line: 37
    -- upvalues: Workspace (copy), v2 (copy)
    local n1 = 0
    local v5

    while v5 == nil and n1 < 20 do
        n1 += 1

        local v6 = p4:GetPivot() * CFrame.new(v2:NextNumber(-2, 2), v2:NextNumber(-3, 3), 0)
        local v7 = RaycastParams.new()

        v7.FilterType = Enum.RaycastFilterType.Whitelist
        v7.FilterDescendantsInstances = { p4 }

        local v8 = Workspace:Raycast(p5, (v6.Position - p5).Unit * 40, v7)

        if if v8 == nil then v8 else v8.Instance then
            v5 = CFrame.new(v8.Position)
        end
    end

    return v5
end

function self.onKill(p6, _, p8, p9) -- line: 63
    -- upvalues: GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), OutSine (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), GameWorldUtil (copy), KillEffect (copy), v2 (copy)
    local v9 = Maid.new()

    p8.Archivable = true

    local clone = p8:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p9)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p6, p8)
    v9:GiveTask(clone)
    v9:GiveTask(AudioManager:playAudio(GameSound.KNIFE_RAIN_EFFECT, {
        rollOffMaxDistance = 100,
        position = p9.Position
    }))

    local t4 = {
        ReplicatedStorage.Assets.Misc.KillEffectKnives.KillEffectKnife,
        ReplicatedStorage.Assets.Misc.KillEffectKnives.KillEffectRod
    }
    local t5 = {}
    local n2 = 0
    local n3 = 0

    while n2 < 5 and n3 < 100 do
        local v10 = GameWorldUtil.randomUnitVector(p9.LookVector * -1, 1.2217304763960306)
        local v11 = p9.Position + v10 * v2:NextNumber(13, 25)
        local Unit = (p9.Position - v11).Unit

        n3 += 1

        local v12

        if Unit.Y > 0 then
            v12 = n2
        else
            local v13 = p6:getTargetCFrame(clone, v11)

            if v13 ~= nil then
                local v14 = n2 + 1
                local clone2 = ReplicatedStorage.Assets.Misc.KillEffectKnives.KillEffectSpear:Clone()

                clone2:PivotTo(CFrame.lookAt(v11, v13.Position))
                clone2.Parent = Workspace
                GameQueryUtil:setQueryIgnored(clone2, true)
                t5[{
                    model = clone2,
                    origin = v11,
                    targetPosition = v13.Position,
                    angle = v2:NextNumber(0, 360)
                }] = true

                local v15 = false
                local n4 = 0

                while true do
                    if v15 then
                        n4 += 1
                    else
                        v15 = true
                    end

                    if not (n4 < 4) then
                        v12 = v14
                        break
                    end

                    local v18 = Vector3.new(v2:NextNumber(-2.5, 2.5), v2:NextNumber(-2.5, 2.5), v2:NextNumber(-2.5, 2.5))
                    local v19 = p6:getTargetCFrame(clone, v11 + v18)

                    if v19 ~= nil then
                        local clone = RandomUtil.fromList(unpack(t4)):Clone()

                        clone:PivotTo(CFrame.lookAt(v11 + v18, v19.Position))
                        clone.Parent = Workspace
                        GameQueryUtil:setQueryIgnored(clone, true)
                        t5[{
                            model = clone,
                            origin = clone:GetPivot().Position,
                            angle = v2:NextNumber(0, 360),
                            targetPosition = v19.Position
                        }] = true
                    end
                end
            else
                v12 = n2
            end
        end

        n2 = v12
    end

    for v20 in t5 do
        task.spawn(function() -- line: 141
            -- upvalues: v9 (copy), v20 (copy), Linear (copy), OutSine (copy), default (copy), v2 (copy)
            local v21 = 0.7 + v2:NextNumber(0.1, 0.35)
            local v22 = default(v21, OutSine, function(p10) -- line: 144
                -- upvalues: v20 (copy)
                local model = v20.model
                local _CFrame = CFrame
                local origin, origin2 = v20.origin, v20.origin
                local v23 = (v20.targetPosition - v20.origin).Unit * 3

                model:PivotTo(_CFrame.lookAt(origin:Lerp(origin2 + v23, p10), v20.targetPosition) * CFrame.Angles(0, 0, (math.rad(v20.angle))))
            end, 0, 1)

            task.wait(v21 - v2:NextNumber(0.1, 0.2))
            v22:Cancel()

            local Position = v20.model:GetPivot().Position
            local v26 = default(v2:NextNumber(0.1, 0.15), Linear, function(p11) -- line: 160
                -- upvalues: Position (copy), v20 (copy)
                local v27 = if v20.model.PrimaryPart then v20.model.PrimaryPart.Size.Z / 2 - 0.3 else 1.3
                local Unit = (v20.targetPosition - v20.origin).Unit
                local model = v20.model
                local _CFrame = CFrame
                local v28 = Position:Lerp(v20.targetPosition - Unit * v27, p11)
                local targetPosition = v20.targetPosition
                local v29 = Unit * 0.1

                model:PivotTo(_CFrame.lookAt(v28, targetPosition + v29) * CFrame.Angles(0, 0, (math.rad(v20.angle))))
            end, 0, 1)

            v9:GiveTask(function() -- line: 177
                -- upvalues: v26 (copy)
                v26:Cancel()
            end)
        end)
    end

    v9:GiveTask(function() -- line: 182
        -- upvalues: t5 (copy)
        for v31 in t5 do
            v31.model:Destroy()
        end
    end)
    task.delay(2.5, function() -- line: 187
        -- upvalues: v9 (copy)
        v9:DoCleaning()
    end)

    return v9
end

return self
