-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "CoinFountainEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CoinFountainEmoteController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: RuntimeLib (copy), default (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local COIN_FOUNTAIN = EmoteType.COIN_FOUNTAIN
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 43
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 49
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 53
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 56
        -- upvalues: RuntimeLib (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5)
        local n1 = 0
        local t7 = {}
        local v5 = p6:WaitForChild("Humanoid", 5)

        if v5 then
            local v6 = v5:WaitForChild("Animator", 5)

            if v6 then
                local track = v6:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.ENVELOPE_THROW))

                track:Play()
                p8:GiveTask(function() -- line: 81
                    -- upvalues: track (copy)
                    track:Stop()
                    track:Destroy()
                end)
                track:GetMarkerReachedSignal("queue"):Connect(function() -- line: 85
                    -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), PlayerByUserId (copy), n1 (ref), t7 (copy), RuntimeLib (copy), default (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                    local clone = ReplicatedStorage.Assets.Misc.RedEnvelope:Clone()

                    clone.Parent = Workspace
                    clone.Anchored = true
                    clone.CanCollide = false

                    for v7, descendant in (clone:GetDescendants()) do
                        local _ = v7 - 1

                        if descendant:IsA("BasePart") then
                            clone.CanCollide = false
                        end
                    end

                    local _CFrame = p6.PrimaryPart.CFrame

                    clone:PivotTo(_CFrame + Vector3.new(0, 0.25, 0))
                    p8:GiveTask(clone)

                    local v8 = _CFrame + _CFrame.LookVector.Unit * 5
                    local v10 = TweenService:Create(clone, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                        CFrame = v8
                    })
                    local v11 = p4:playAudio(GameSound.WIND_HIT_SHOUD_1, p5, {
                        rollOffMaxDistance = 50,
                        position = p6:GetPivot().Position
                    })

                    p8:GiveTask(function() -- line: 116
                        -- upvalues: v10 (copy), v11 (copy)
                        v10:Cancel()
                        v10:Destroy()
                        v11:Stop()
                        v11:Destroy()
                    end)
                    v10:Play()

                    local v12 = RuntimeLib.Promise.new(function(p9) -- line: 123
                        -- upvalues: v10 (copy)
                        v10.Completed:Wait()
                        p9(true)
                    end):andThen(function() -- line: 126
                        -- upvalues: clone (copy), v8 (copy), p4 (copy), p5 (copy), p6 (copy), p8 (copy), PlayerByUserId (copy), n1 (ref), t7 (copy), default (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
                        local n2 = 0
                        local connection = RunService.Heartbeat:Connect(function(p10) -- line: 129
                            -- upvalues: n2 (ref), clone (copy), v8 (copy)
                            if n2 >= 1 then
                                n2 = 0
                            end

                            local v13 = v8:Lerp(v8, p10)
                            local v14 = CFrame.new(math.noise(-n2 * 80) * 0.7, 0, math.noise(-n2 * 80, -8888, -n2 * 80) * 0.7)
                            local v20 = CFrame.Angles(math.rad(math.noise(-n2 * 80) * 4), math.rad(math.noise(0, 0, (-n2 + -n2) * 80) * 4), (math.rad(math.noise(-n2 * 80, -8888, -n2 * 80) * 4)))

                            clone:PivotTo(v13 * v14 * v20)
                            n2 += p10
                        end)

                        if #t7 > 0 then
                            local function v21(p11) -- line: 143
                                p11:Destroy()
                            end

                            for v22, v23 in t7 do
                                local _ = v22 - 1

                                v23:Destroy()
                            end

                            table.clear(t7)
                        end

                        local n3 = 0
                        local connection2 = RunService.Heartbeat:Connect(function(p12) -- line: 153
                            -- upvalues: n3 (ref), v8 (copy), n1 (ref), t7 (copy), ReplicatedStorage (copy), Workspace (copy)
                            n1 += p12

                            if n1 <= 0.2 then
                                return nil
                            end

                            n1 = 0

                            if not t7 then
                                return nil
                            end

                            local v24

                            if #t7 >= 6 then
                                n3 += 1

                                if n3 >= #t7 then
                                    n3 = 0
                                end

                                v24 = t7[n3 + 1]

                                if not v24 then
                                    v24 = ReplicatedStorage.Assets.Misc.GoldCoin:Clone()
                                    t7[n3 + 1] = v24
                                    v24.Parent = Workspace
                                end
                            else
                                v24 = ReplicatedStorage.Assets.Misc.GoldCoin:Clone()
                                table.insert(t7, v24)
                                v24.Parent = Workspace
                            end

                            local v26 = math.random(2, 4)
                            local v27 = math.random(-4, 4) / 10

                            v24:PivotTo(v8)
                            v24.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                            v24:ApplyAngularImpulse((Vector3.new(v26, v26, v26)))
                            v24:ApplyImpulse(Vector3.new(v27, 1, v27) * 18)
                        end)
                        local v28 = p6:WaitForChild("Humanoid", 5)

                        if v28 then
                            local v29 = v28:WaitForChild("Animator", 5)

                            if v29 then
                                local track = v29:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.CELEBRATION))

                                track:Play()

                                local v30 = p4:playAudio(GameSound.COIN_FOUNTAIN_LOOP, p5, {
                                    rollOffMaxDistance = 25,
                                    looped = true,
                                    position = p6:GetPivot().Position
                                })

                                p8:GiveTask(function() -- line: 220
                                    -- upvalues: connection (copy), connection2 (copy), track (copy), v30 (copy), clone (copy), t7 (copy)
                                    clone:Destroy()

                                    if t7 and #t7 > 0 then
                                        local function v31(p13) -- line: 225
                                            p13:Destroy()
                                        end

                                        for v32, v33 in t7 do
                                            local _ = v32 - 1

                                            v33:Destroy()
                                        end

                                        table.clear(t7)
                                    end

                                    track:Stop()
                                    track:Destroy()
                                    v30:Stop()
                                    v30:Destroy()
                                    connection:Disconnect()
                                    connection2:Disconnect()
                                end)

                                return
                            end

                            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                                return nil
                            end

                            default.Warn("[CoinFountainEmoteController] Missing Animator for user " .. tostring(p5))
                        else
                            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                                return nil
                            end

                            default.Warn("[CoinFountainEmoteController] Missing Humanoid for user " .. tostring(p5))
                        end

                        return nil
                    end)

                    p8:GiveTask(function() -- line: 243
                        -- upvalues: v12 (copy)
                        return v12:cancel()
                    end)
                end)

                return
            end

            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[CoinFountainEmoteController] Missing Animator for user " .. tostring(p5))
        else
            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[CoinFountainEmoteController] Missing Humanoid for user " .. tostring(p5))
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 248
    end

    EmoteHandlerController:registerHandler(COIN_FOUNTAIN, self)
end

KnitClient.CreateController(self.new())

return nil
