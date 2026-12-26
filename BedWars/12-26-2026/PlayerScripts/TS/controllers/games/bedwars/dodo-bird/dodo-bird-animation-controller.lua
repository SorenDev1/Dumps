-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CollectionTagAdded, ConstantManager = out.CollectionTagAdded, out.ConstantManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = ConstantManager.registerConstants(script, {
    DodoSquawkFrequencyRange = NumberRange.new(15, 30)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "DodoBirdAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "DodoBirdAnimationController"
    p1.dodoBirdMountMaids = {}
    p1.dodoBirdAnimationData = {}
    p1.dodoBirdTrackRequests = {}
    p1.nextDodoBirdTrackRequestId = 0
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: CollectionTagAdded (copy), KnitClient2 (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), KnitController (copy), v1 (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("dodo-bird-mount", function(p3) -- line: 45
        -- upvalues: p2 (copy), KnitClient2 (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), v1 (copy)
        local Parent = p3.Parent
        local v4 = if Parent == nil then nil else Players:GetPlayerFromCharacter(Parent)

        if Parent ~= nil and v4 ~= nil then
            local v5 = Maid.new()

            p2.dodoBirdMountMaids[p3] = v5
            p2:makeTracksForDodoBirdMount(p3):andThen(function(p4) -- line: 53
                -- upvalues: p3 (copy), Parent (copy), v5 (copy), v4 (copy), p2 (copy), KnitClient2 (copy), CollectionService (copy), RunService (copy), Workspace (copy), v1 (copy)
                if not p4 then
                    return nil
                end

                local Humanoid = Parent:FindFirstChildOfClass("Humanoid")

                if p2.dodoBirdMountMaids[p3] == v5 and CollectionService:HasTag(p3, "dodo-bird-mount") and p3:IsDescendantOf(Workspace) and p3.Parent == Parent and v4.Character == Parent and Humanoid then
                    local v6 = "idle"

                    p4.idle:Play()
                    v5:GiveTask(function() -- line: 64
                        -- upvalues: p4 (copy), p2 (copy)
                        return p2:destroyTracks(p4)
                    end)
                    v5:GiveTask(Humanoid.Running:Connect(function(p5) -- line: 67
                        -- upvalues: p4 (copy), v6 (ref)
                        p4[v6]:Stop()

                        if p5 >= 1 then
                            v6 = "walk"
                            p4.walk:Play()
                        else
                            v6 = "idle"
                            p4.idle:Play()
                        end
                    end))
                    v5:GiveTask(Humanoid.Jumping:Connect(function(p6) -- line: 77
                        -- upvalues: p4 (copy)
                        if p6 and p4.jump.IsPlaying == false then
                            p4.jump:Play()
                        end
                    end))
                    v5:GiveTask(Humanoid.StateChanged:Connect(function(_, p8) -- line: 82
                        -- upvalues: p4 (copy)
                        if p8 == Enum.HumanoidStateType.Landed then
                            p4.jump:Stop()
                            p4.falling:Stop()
                        elseif p8 == Enum.HumanoidStateType.FallingDown or p8 == Enum.HumanoidStateType.Freefall then
                            p4.falling:Play()
                        end
                    end))
                    v5:GiveTask(RunService.Heartbeat:Connect(function() -- line: 90
                        -- upvalues: p4 (copy), v6 (ref), p3 (copy), KnitClient2 (copy), v1 (copy)
                        if p3:GetAttribute("NextSquawk") < time() then
                            p3:SetAttribute("NextSquawk", time() + math.random(v1.DodoSquawkFrequencyRange.Min, v1.DodoSquawkFrequencyRange.Max))

                            if v6 == "idle" then
                                KnitClient2.Controllers.DodoBirdEffectController:playSquawkSound(p3)
                                p4.squawk:Play()
                            end
                        end
                    end))

                    return
                end

                p2:destroyTracks(p4)

                return nil
            end)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("dodo-bird-mount"):Connect(function(p9) -- line: 103
        -- upvalues: p2 (copy)
        local v7 = p2.dodoBirdMountMaids[p9]

        if v7 then
            v7:DoCleaning()
            p2.dodoBirdMountMaids[p9] = nil
        end
    end)
    CollectionTagAdded("dodo-bird", function(p10) -- line: 111
        -- upvalues: p2 (copy), CollectionService (copy), Workspace (copy)
        local nextDodoBirdTrackRequestId = p2.nextDodoBirdTrackRequestId

        p2.nextDodoBirdTrackRequestId += 1
        p2.dodoBirdTrackRequests[p10] = nextDodoBirdTrackRequestId
        p2:makeTracksForDodoBird(p10):andThen(function(p11) -- line: 118
            -- upvalues: p10 (copy), nextDodoBirdTrackRequestId (copy), p2 (copy), CollectionService (copy), Workspace (copy)
            if not p11 then
                return nil
            end

            if p2.dodoBirdTrackRequests[p10] == nextDodoBirdTrackRequestId and CollectionService:HasTag(p10, "dodo-bird") and p10:IsDescendantOf(Workspace) then
                p2.dodoBirdAnimationData[p10] = {
                    state = "idle",
                    tracks = p11
                }

                return
            end

            p2:destroyTracks(p11)

            return nil
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("dodo-bird"):Connect(function(p12) -- line: 135
        -- upvalues: p2 (copy)
        p2.dodoBirdTrackRequests[p12] = nil

        local v8 = p2.dodoBirdAnimationData[p12]

        if v8 then
            p2:destroyTracks(v8.tracks)
        end

        p2.dodoBirdAnimationData[p12] = nil
    end)
    RunService.Heartbeat:Connect(function() -- line: 144
        -- upvalues: p2 (copy), KnitClient2 (copy), CollectionService (copy), v1 (copy)
        for _, v9 in CollectionService:GetTagged("dodo-bird") do
            local v10 = p2.dodoBirdAnimationData[v9]

            if v10 ~= nil then
                local state, tracks = v10.state, v10.tracks

                if v9.RootPart.AssemblyLinearVelocity.Magnitude > 1 then
                    v10.state = "walk"
                else
                    v10.state = "idle"
                end

                if v10.state ~= state then
                    tracks[state]:Stop()
                    tracks[v10.state]:Play()
                end

                if v9:GetAttribute("NextSquawk") < time() then
                    v9:SetAttribute("NextSquawk", time() + math.random(v1.DodoSquawkFrequencyRange.Min, v1.DodoSquawkFrequencyRange.Max))

                    if v10.state == "idle" then
                        KnitClient2.Controllers.DodoBirdEffectController:playSquawkSound(v9)
                        tracks.squawk:Play()
                    end
                end
            end
        end
    end)
end

self.makeTracksForDodoBirdMount = RuntimeLib.async(function(_, p14) -- line: 172
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local v12 = p14:WaitForChild("AnimationController", 2)

    if not v12 then
        return nil
    end

    local v13 = v12:WaitForChild("Animator", 2)

    if not v13 then
        return nil
    end

    local track = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_FLUTTER))

    track.Priority = Enum.AnimationPriority.Action

    local track2 = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_FALL))

    track2.Priority = Enum.AnimationPriority.Movement

    local track3 = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_WALK))

    track3.Priority = Enum.AnimationPriority.Movement
    track3:AdjustSpeed(2)

    local track4 = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_IDLE))

    track4.Priority = Enum.AnimationPriority.Idle

    local track5 = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_SQUAWK))

    track5.Looped = false
    track5.Priority = Enum.AnimationPriority.Action

    return {
        jump = track,
        walk = track3,
        idle = track4,
        falling = track2,
        squawk = track5
    }
end)
self.makeTracksForDodoBird = RuntimeLib.async(function(_, p16) -- line: 201
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local v15 = p16:WaitForChild("AnimationController", 2)

    if not v15 then
        return nil
    end

    local v16 = v15:WaitForChild("Animator", 2)

    if not v16 then
        return nil
    end

    local track = v16:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_SQUAWK))

    track.Looped = false

    return {
        walk = v16:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_WALK)),
        idle = v16:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_IDLE)),
        squawk = track
    }
end)

function self.destroyTracks(_, p18) -- line: 218
    p18.walk:Destroy()
    p18.idle:Destroy()
    p18.squawk:Destroy()

    if p18.jump ~= nil then
        p18.jump:Destroy()
        p18.falling:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
