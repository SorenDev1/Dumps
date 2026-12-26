-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local CurrentCamera = Workspace.CurrentCamera
local t1 = {
    { "SnowmanBottom" },
    { "SnowmanTorso" },
    { "SnowmanLeftArm", "SnowmanRightArm", "SnowmanMitten" },
    { "SnowmanScarf" },
    { "SnowmanHead", "SnowmanLeftEye", "SnowmanRightEye", "SnowmanNose" },
    { "SnowmanHat" }
}
local v1 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SnowmanKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(p2, _, p4, p5) -- line: 32
    -- upvalues: Maid (copy), Workspace (copy)
    local v4 = Maid.new()
    local v5 = p2:buildSnowman(p5, p4)

    v5.Parent = Workspace
    v4:GiveTask(v5)
    v4:GiveTask(p2:animateSnowman(v5, p4))

    return v4
end

function self.animateSnowman(p6, p7, p8) -- line: 40
    -- upvalues: RuntimeLib (copy), Maid (copy), make (copy), Players (copy), TweenService (copy), t1 (copy), v1 (copy)
    local v6 = Maid.new()
    local v7 = p8 == Players.LocalPlayer.Character
    local SnowmanBottom = p7.SnowmanBottom

    if v7 then
        p8:BreakJoints()

        for _, descendant in p8:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
            end
        end
    end

    local t5 = {}
    local Children = p7:GetChildren()

    for _, v8 in Children do
        local _CFrame = v8.CFrame

        t5[v8] = _CFrame
        v8.CFrame = _CFrame * CFrame.new(0, 5, 0)
        v8.Transparency = 1
    end

    local v9 = RuntimeLib.Promise.new(function() -- line: 64
        -- upvalues: p6 (copy), p7 (copy), p8 (copy), SnowmanBottom (copy), t5 (copy), Children (copy), make (copy), TweenService (copy), t1 (copy), v1 (copy)
        for _, v10 in t1 do
            for _, v11 in v10 do
                ({})[1] = v11

                local v12

                for v13, v14 in Children do
                    local _ = v13 - 1

                    if v14.Name == v11 == true then
                        v12 = v14
                        break
                    end

                    v12 = nil
                end

                if v12 then
                    local v15 = t5[v12]

                    if v15 then
                        TweenService:Create(v12, v1, {
                            Transparency = 0,
                            CFrame = v15
                        }):Play()
                    end
                end
            end

            task.wait(0.2)
        end

        for _, child in p7:GetChildren() do
            if child:IsA("BasePart") and child ~= SnowmanBottom then
                make("WeldConstraint", {
                    Part0 = SnowmanBottom,
                    Part1 = child,
                    Parent = SnowmanBottom
                })
                child.Anchored = false
            end
        end

        p6:hideCharacter(p8)

        local _CFrame = SnowmanBottom.CFrame
        local v17 = TweenService:Create(SnowmanBottom, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            CFrame = _CFrame * CFrame.Angles(0, 3.141592653589793, 0)
        })

        v17:Play()
        v17.Completed:Wait()

        local _CFrame2 = SnowmanBottom.CFrame
        local v19 = TweenService:Create(SnowmanBottom, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = _CFrame2 * CFrame.new(0, 2, 0) * CFrame.Angles(0, 3.141592653589793, 0)
        })

        v19:Play()
        v19.Completed:Wait()

        local _CFrame3 = SnowmanBottom.CFrame

        TweenService:Create(SnowmanBottom, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            CFrame = _CFrame3 * CFrame.new(0, -2, 0)
        }):Play()
        task.delay(0.1, function() -- line: 155
            -- upvalues: p7 (copy)
            p7.SnowmanBottom.Attachment.ParticleEmitter:Emit(300)
        end)
        task.wait(1)

        local v21 = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
        local v22

        for _, child in p7:GetChildren() do
            if child:IsA("BasePart") then
                v22 = TweenService:Create(child, v21, {
                    Transparency = 1
                })
                v22:Play()
            end
        end

        v22.Completed:Wait()
        p7:Destroy()
    end)

    v6:GiveTask(function() -- line: 176
        -- upvalues: v9 (copy)
        return v9:cancel()
    end)

    return v6
end

function self.buildSnowman(_, p10, p11) -- line: 181
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), PlaceUtil (copy), CurrentCamera (copy)
    local clone = ReplicatedStorage.Assets.Misc.Snowman:Clone()
    local v23 = RaycastParams.new()

    if PlaceUtil.isLobbyServer() then
        v23.FilterDescendantsInstances = { p11 }
    else
        v23.FilterDescendantsInstances = { Workspace.Map }
    end

    if PlaceUtil.isLobbyServer() then
        v23.FilterType = Enum.RaycastFilterType.Exclude
    else
        v23.FilterType = Enum.RaycastFilterType.Include
    end

    local v24 = Workspace:Raycast(p10.Position, Vector3.new(0, -10, 0), v23)

    if v24 ~= nil then
        v24 = v24.Position
    end

    local v25 = v24 or p10.Position
    local v26 = (v25 - CurrentCamera.CFrame.Position).Unit * Vector3.new(1, 0, 1)

    clone:PivotTo(CFrame.new(v25, v25 + v26) * CFrame.Angles(0, 3.141592653589793, 0))

    return clone
end

return self
