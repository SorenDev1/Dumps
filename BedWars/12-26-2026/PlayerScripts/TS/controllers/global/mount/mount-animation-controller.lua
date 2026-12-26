-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MountMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-meta").MountMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "MountAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MountAnimationController"
    p1.mountAnimations = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Maid (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.GenericMountMounted:connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), Maid (copy), AnimationType (copy), GameAnimationUtil (copy)
        local AnimationController = p3.model:FindFirstChildOfClass("AnimationController")

        if AnimationController == nil then
            return nil
        end

        local v3 = Maid.new()
        local v4 = p2.mountAnimations[p3.player]

        if v4 ~= nil then
            v4:DoCleaning()
        end

        p2.mountAnimations[p3.player] = v3

        local track = p3.character.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SIT_ON_DODO_BIRD))

        track.Priority = Enum.AnimationPriority.Movement
        track:Play()
        v3:GiveTask(function() -- line: 50
            -- upvalues: track (copy)
            track:Stop()
            track:Destroy()
        end)
        p2:makeTracksForMount(AnimationController, p3.mountType):andThen(function(p4) -- line: 54
            -- upvalues: p3 (copy), v3 (copy)
            if not p4 then
                v3:DoCleaning()

                return nil
            end

            local v5 = "idle"

            p4.idle:Play()
            v3:GiveTask(function() -- line: 61
                -- upvalues: p4 (copy)
                for _, v6 in pairs(p4) do
                    v6:Stop()
                    v6:Destroy()
                end
            end)
            v3:GiveTask(p3.character.Humanoid.Running:Connect(function(p5) -- line: 67
                -- upvalues: p4 (copy), v5 (ref)
                local v7 = p5 >= 1
                local v8

                if v7 then
                    v8 = tostring(v5) == "walk"
                else
                    p4[v5]:Stop()
                    v5 = "idle"
                    p4.idle:Play()
                end

                if v7 and v8 or not v7 then
                    return
                end

                p4[v5]:Stop()
                v5 = "walk"
                p4.walk:Play()
            end))
            v3:GiveTask(p3.character.Humanoid.Jumping:Connect(function(p6) -- line: 80
                -- upvalues: p4 (copy)
                if p6 and p4.jump.IsPlaying == false then
                    p4.jump:Play()
                end
            end))
            v3:GiveTask(p3.character.Humanoid.StateChanged:Connect(function(_, p8) -- line: 85
                -- upvalues: p4 (copy)
                if p8 ~= Enum.HumanoidStateType.Landed and p8 ~= Enum.HumanoidStateType.Running then
                    if p8 == Enum.HumanoidStateType.FallingDown or p8 == Enum.HumanoidStateType.Freefall then
                        p4.fall:Play()
                    end
                else
                    p4.jump:Stop()
                    p4.fall:Stop()
                end
            end))
        end)
    end)
    ClientSyncEvents.GenericMountDismounted:connect(function(p9) -- line: 95
        -- upvalues: p2 (copy)
        local v10 = p2.mountAnimations[p9.player]

        if v10 ~= nil then
            v10:DoCleaning()
        end

        p2.mountAnimations[p9.player] = nil
    end)
end

self.makeTracksForMount = RuntimeLib.async(function(_, p11, p12) -- line: 107
    -- upvalues: default (copy), GameAnimationUtil (copy), MountMeta (copy)
    local v12 = p11:WaitForChild("Animator", 2)

    if if v12 == nil then v12 else v12:IsA("Animator") then
        local v13 = MountMeta[p12]
        local track = v12:LoadAnimation(GameAnimationUtil:getAnimation(v13.animations.jump))

        track.Priority = Enum.AnimationPriority.Action

        local track2 = v12:LoadAnimation(GameAnimationUtil:getAnimation(v13.animations.fall))

        track2.Priority = Enum.AnimationPriority.Movement

        local track3 = v12:LoadAnimation(GameAnimationUtil:getAnimation(v13.animations.walk))

        track3.Priority = Enum.AnimationPriority.Movement
        track3:AdjustSpeed(2)

        local track4 = v12:LoadAnimation(GameAnimationUtil:getAnimation(v13.animations.idle))

        track4.Priority = Enum.AnimationPriority.Idle

        return {
            jump = track,
            walk = track3,
            idle = track4,
            fall = track2
        }
    end

    default.Warn("[MountAnimationController] Animator was not available for " .. p11:GetFullName() .. " after 2 seconds.")

    return nil
end)

function self.playAnimationInMount(_, p14, p15, p16, p17) -- line: 134
    -- upvalues: GameAnimationUtil (copy)
    local AnimationController = p14:FindFirstChildOfClass("AnimationController")

    if AnimationController == nil then
        return nil
    end

    local Animator = AnimationController:FindFirstChildOfClass("Animator")

    if Animator == nil then
        return nil
    end

    local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(p15))

    if p17 ~= nil then
        track.Looped = p17
    end

    track.Ended:Once(function() -- line: 147
        -- upvalues: track (copy)
        return track:Destroy()
    end)
    track:Play()

    if p16 ~= 0 and p16 == p16 and p16 then
        track:AdjustSpeed(p16)
    end

    return track
end

KnitClient.CreateController(self.new())

return nil
