-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "GiftKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(p2, _, p4, p5) -- line: 31
    -- upvalues: AudioManager (copy), Maid (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()
    local v4 = p2:buildBox(p5, p4)

    v4.Parent = Workspace
    v3:GiveTask(v4)
    v3:GiveTask(AudioManager:playAudio(GameSound.GIFT_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p5.Position
    }))
    v3:GiveTask(p2:animateBox(v4, p4))

    return v3
end

function self.animateBox(p6, p7, p8) -- line: 43
    -- upvalues: RuntimeLib (copy), Maid (copy), make (copy), Players (copy), TweenService (copy)
    local v5 = Maid.new()
    local ParticleEmitter = p7:FindFirstChild("Particle"):FindFirstChildOfClass("ParticleEmitter")

    if p8 == Players.LocalPlayer.Character then
        p8:BreakJoints()

        for _, descendant in p8:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end

    local Children = p7:GetChildren()
    local t4 = {}
    local n1 = 0

    for v6, v7 in Children do
        local _ = v6 - 1

        if (v7.Name ~= "Lid" and v7.Name ~= "Bow" and v7 ~= ParticleEmitter) == true then
            n1 += 1
            t4[n1] = v7
        end
    end

    local function v8(p9, p10) -- line: 72
        return p9.Name < p10.Name
    end

    table.sort(t4, v8)

    local t5 = {
        p7:FindFirstChild("Lid"),
        p7:FindFirstChild("Bow")
    }

    for _, v9 in t5 do
        v9.Transparency = 1
    end

    for _, v10 in t4 do
        v10.Transparency = 1
    end

    local v11 = RuntimeLib.Promise.new(function() -- line: 85
        -- upvalues: p6 (copy), p7 (copy), p8 (copy), ParticleEmitter (copy), t4 (copy), t5 (copy), make (copy), TweenService (copy)
        for _, v12 in t4 do
            local _CFrame = v12.CFrame

            v12.CFrame *= CFrame.new(0, -4, 0)

            local v14 = TweenService:Create(v12, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 0,
                CFrame = _CFrame
            })

            v14:Play()
            v14.Completed:Wait()
        end

        for _, v15 in t5 do
            local _CFrame = v15.CFrame

            v15.CFrame *= CFrame.new(0, 4, 0)

            local v17 = TweenService:Create(v15, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Transparency = 0,
                CFrame = _CFrame
            })

            v17:Play()
            v17.Completed:Wait()
        end

        p6:hideCharacter(p8)

        local Bottom = p7:FindFirstChild("Bottom")

        for _, child in p7:GetChildren() do
            if child:IsA("BasePart") and child ~= Bottom then
                make("WeldConstraint", {
                    Part0 = Bottom,
                    Part1 = child,
                    Parent = Bottom
                })
                child.Anchored = false
            end
        end

        local _CFrame = Bottom.CFrame
        local v19 = TweenService:Create(Bottom, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            CFrame = _CFrame * CFrame.Angles(0, 3.141592653589793, 0)
        })

        v19:Play()
        v19.Completed:Wait()

        local _CFrame2 = Bottom.CFrame
        local v21 = TweenService:Create(Bottom, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = _CFrame2 * CFrame.new(0, 2, 0) * CFrame.Angles(0, 3.141592653589793, 0)
        })

        v21:Play()
        v21.Completed:Wait()

        local _CFrame3 = Bottom.CFrame

        TweenService:Create(Bottom, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            CFrame = _CFrame3 * CFrame.new(0, -2, 0)
        }):Play()

        for _, child in p7:GetChildren() do
            if child:IsA("BasePart") then
                child.Anchored = true
            end
        end

        Bottom:ClearAllChildren()
        p6:scaleModel(p7, 0, (TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In)))
        ParticleEmitter:Emit(100)
        task.wait(5)
        p7:Destroy()
    end)

    v5:GiveTask(function() -- line: 188
        -- upvalues: v11 (copy)
        return v11:cancel()
    end)

    return v5
end

function self.buildBox(_, p12, p13) -- line: 193
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), PlaceUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.GiftBox:Clone()
    local v24 = Random.new()
    local v25 = RaycastParams.new()

    if PlaceUtil.isLobbyServer() then
        v25.FilterDescendantsInstances = { p13 }
    else
        v25.FilterDescendantsInstances = { Workspace.Map }
    end

    if PlaceUtil.isLobbyServer() then
        v25.FilterType = Enum.RaycastFilterType.Exclude
    else
        v25.FilterType = Enum.RaycastFilterType.Include
    end

    local v26 = Workspace:Raycast(p12.Position, Vector3.new(0, -10, 0), v25)

    if v26 ~= nil then
        v26 = v26.Position
    end

    local v27 = v26 or p12.Position
    local v29 = math.rad((v24:NextNumber(-360, 360)))

    clone:PivotTo(CFrame.new(v27) * CFrame.Angles(0, v29, 0))

    return clone
end

return self
