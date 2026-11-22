-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService, Workspace = services.CollectionService, services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "RavenExplosionKillEffect"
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
    p1.ravenPositionMap = {}
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 50
        if p7:IsA("GuiObject") or p7:IsA("UIStroke") or p7:IsA("Decal") then
            p7.Transparency = 1
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("GuiObject") or v6:IsA("UIStroke") or v6:IsA("Decal") then
            v6.Transparency = 1
        end
    end

    task.delay(1.2, function() -- line: 62
        -- upvalues: clone (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        local Humanoid = clone:FindFirstChild("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChild("Animator")
        end

        local v7 = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(AnimationType.RAVEN_ATTACK_KILL_EFFECT), {
            looped = false
        })

        if v7 ~= nil then
            v7.Stopped:Connect(function() -- line: 73
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end
    end)

    local t4 = {}
    local PrimaryPart = clone.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame.LookVector
    end

    local PrimaryPart2 = clone.PrimaryPart

    if PrimaryPart2 ~= nil then
        PrimaryPart2 = PrimaryPart2.CFrame.RightVector
    end

    local n1 = 0
    local v8 = false

    while true do
        if v8 then
            n1 += 1
        else
            v8 = true
        end

        if not (n1 < 5) then
            break
        end

        local v9 = 0.7853981633974483 * n1 - 1.5707963267948966
        local v10 = math.sin(v9) * 4
        local v11 = math.cos(v9) * 4
        local v12

        if PrimaryPart ~= nil then
            local v13 = PrimaryPart * v11
            local v14 = if PrimaryPart2 == nil then PrimaryPart2 else PrimaryPart2 * v10

            if v14 == nil then
                v14 = Vector3.new()
            end

            v12 = v13 + v14
        else
            v12 = PrimaryPart
        end

        local PrimaryPart3 = clone.PrimaryPart

        table.insert(t4, (if PrimaryPart3 == nil then PrimaryPart3 else PrimaryPart3.Position + (v12 or Vector3.new()) + Vector3.new(0, -1, 0)) or Vector3.new())
    end

    local PrimaryPart3 = clone.PrimaryPart

    if PrimaryPart3 ~= nil then
        PrimaryPart3 = PrimaryPart3.Position
    end

    if PrimaryPart ~= nil then
        PrimaryPart *= 15
    end

    local v16 = if PrimaryPart3 == nil then PrimaryPart3 else PrimaryPart3 + (PrimaryPart or Vector3.new()) + Vector3.new(0, 10, 0)
    local _CFrame = CFrame
    local v17 = v16 or Vector3.new()
    local PrimaryPart4 = clone.PrimaryPart

    if PrimaryPart4 ~= nil then
        PrimaryPart4 = PrimaryPart4.Position
    end

    if PrimaryPart4 == nil then
        PrimaryPart4 = Vector3.new()
    end

    local v18 = _CFrame.lookAt(v17, PrimaryPart4)
    local _CFrame2 = CFrame
    local v19 = t4[3]
    local PrimaryPart5 = clone.PrimaryPart

    if PrimaryPart5 ~= nil then
        PrimaryPart5 = PrimaryPart5.Position
    end

    if PrimaryPart5 == nil then
        PrimaryPart5 = Vector3.new()
    end

    p3:createAndAnimateRaven(v18, _CFrame2.lookAt(v19, PrimaryPart5), v3)

    local v20 = RuntimeLib.Promise.delay(2.3):andThen(function() -- line: 175
        -- upvalues: p3 (copy), v3 (copy), clone (copy), t4 (copy), PrimaryPart3 (ref)
        local n2 = 0
        local v21 = false

        repeat
            if v21 then
                n2 += 1
            else
                v21 = true
            end

            local v22 = false
            local v23 = false
            local v24 = false
            local v25 = false

            if n2 < 5 then
                v22 = true
            else
                v25 = true
            end

            if v22 then
                if n2 == 2 then
                    v25 = false
                else
                    v23 = true
                end
            end

            v22 = false

            local v26, v27

            if v23 then
                v26 = t4[n2 + 1]

                if PrimaryPart3 then
                    v27 = PrimaryPart3
                    v24 = true
                else
                    v22 = true
                end
            end

            v23 = false

            if v22 then
                v27 = Vector3.new()
                v24 = true
            end

            v22 = false

            local v28, PrimaryPart, v29

            if v24 then
                local v30 = v26 - v27

                v28 = v30 / v30.Magnitude * 15
                PrimaryPart = PrimaryPart3

                if PrimaryPart3 ~= nil then
                    v22 = true
                else
                    v29 = PrimaryPart3
                    v23 = true
                end
            end

            v24 = false

            if v22 then
                v29 = PrimaryPart + v28 + Vector3.new(0, 10, 0)
                v23 = true
            end

            v22 = false

            local _CFrame, v31

            if v23 then
                _CFrame = CFrame

                if v29 then
                    v31 = v29
                    v24 = true
                else
                    v22 = true
                end
            end

            v23 = false

            if v22 then
                v31 = Vector3.new()
                v24 = true
            end

            v22 = false

            local PrimaryPart2, v32

            if v24 then
                PrimaryPart2 = clone.PrimaryPart

                if PrimaryPart2 ~= nil then
                    v22 = true
                else
                    v32 = PrimaryPart2
                    v23 = true
                end
            end

            v24 = false

            if v22 then
                v32 = PrimaryPart2.Position
                v23 = true
            end

            v22 = false

            local v33

            if v23 then
                if v32 ~= nil then
                    v33 = v32
                    v24 = true
                else
                    v22 = true
                end
            end

            v23 = false

            if v22 then
                v33 = Vector3.new()
                v24 = true
            end

            v22 = false

            local v34, v35, _CFrame2, v36, PrimaryPart4, v37

            if v24 then
                v34 = _CFrame.lookAt(v31, v33)
                v35 = p3
                _CFrame2 = CFrame
                v36 = t4[n2 + 1]
                PrimaryPart4 = clone.PrimaryPart

                if PrimaryPart4 ~= nil then
                    v22 = true
                else
                    v37 = PrimaryPart4
                    v23 = true
                end
            end

            v24 = false

            if v22 then
                v37 = PrimaryPart4.Position
                v23 = true
            end

            v22 = false

            local v38

            if v23 then
                if v37 ~= nil then
                    v38 = v37
                    v24 = true
                else
                    v22 = true
                end
            end

            if v22 then
                v38 = Vector3.new()
                v24 = true
            end

            if v24 then
                v35:createAndAnimateRaven(v34, _CFrame2.lookAt(v36, v38), v3)
                v25 = false
                task.wait(0.3)
            end
        until v25
    end)

    v3:GiveTask(function() -- line: 232
        -- upvalues: v20 (copy)
        return v20:cancel()
    end)

    local v39 = RuntimeLib.Promise.delay(4.6):andThen(function() -- line: 236
        -- upvalues: p3 (copy), v3 (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local v40 = ReplicatedStorage:WaitForChild("Assets", 10)

        if not v40 then
            default.Warn("[RavenExplosionKillEffect] Missing ReplicatedStorage.Assets")

            return nil
        end

        local v41 = v40:WaitForChild("Effects", 3)

        if not v41 then
            default.Warn("[RavenExplosionKillEffect] Missing ReplicatedStorage.Assets.Effects")

            return nil
        end

        local v42 = v41:WaitForChild("Raven", 3)

        if not v42 then
            default.Warn("[RavenExplosionKillEffect] Missing Raven effects folder")

            return nil
        end

        local v43 = v42:WaitForChild("Explosion", 3)

        if v43 then
            local ravenPositionMap = p3.ravenPositionMap

            local function v44(p8, p9) -- line: 258
                -- upvalues: v43 (copy), v3 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
                v3:GiveTask(AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                    position = p8,
                    category = AudioCategory.COSMETICS
                }))

                local clone = v43:Clone()

                GameQueryUtil:setQueryIgnored(clone, true)
                clone.Position = p8
                clone.Parent = Workspace

                for _, descendant in clone:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant.Rate)
                    end
                end

                p9:Destroy()
                v3:GiveTask(clone)
                task.wait(0.2)
            end

            for v45, v46 in ravenPositionMap do
                v44(v46, v45, ravenPositionMap)
            end

            return
        end

        default.Warn("[RavenExplosionKillEffect] Missing Raven Explosion effect")

        return nil
    end)

    v3:GiveTask(function() -- line: 281
        -- upvalues: v39 (copy)
        return v39:cancel()
    end)
    task.delay(5.4, function() -- line: 284
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

function self.createAndAnimateRaven(p10, p11, p12, p13) -- line: 289
    -- upvalues: default (copy), CollectionService (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
    local v47 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v47 then
        default.Warn("[RavenExplosionKillEffect] Missing ReplicatedStorage.Assets")

        return nil
    end

    local v48 = v47:WaitForChild("Effects", 3)

    if not v48 then
        default.Warn("[RavenExplosionKillEffect] Missing ReplicatedStorage.Assets.Effects")

        return nil
    end

    local v49 = v48:WaitForChild("Raven", 3)

    if not v49 then
        default.Warn("[RavenExplosionKillEffect] Missing Raven effects folder")

        return nil
    end

    local v50 = v49:WaitForChild("Raven", 3)

    if v50 then
        local clone = v50:Clone()

        clone.Parent = Workspace

        if clone.PrimaryPart then
            clone.PrimaryPart.CanCollide = false
            clone.PrimaryPart.Anchored = true
        end

        clone:SetAttribute("FromKillEffect", true)
        CollectionService:AddTag(clone, "raven")
        clone:PivotTo(p11)

        if clone.PrimaryPart then
            TweenService:Create(clone.PrimaryPart, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
                CFrame = p12
            }):Play()
        end

        p10.ravenPositionMap[clone] = p12.Position
        p13:GiveTask(clone)

        return
    end

    default.Warn("[RavenExplosionKillEffect] Missing Raven model")

    return nil
end

return self
