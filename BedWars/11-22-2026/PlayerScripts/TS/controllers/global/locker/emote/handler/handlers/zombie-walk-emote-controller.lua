-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players = services.ContentProvider, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ZombieWalkEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ZombieWalkEmoteController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: RandomUtil (copy), KnitClient (copy), ContentProvider (copy), Players (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ZOMBIE_WALK = EmoteType.ZOMBIE_WALK
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 40
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 46
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 50
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 53
        -- upvalues: RandomUtil (copy), KnitClient (copy), ContentProvider (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local Humanoid = p6:FindFirstChildWhichIsA("Humanoid")
        local v5 = if Humanoid == nil then Humanoid else Humanoid:FindFirstChildWhichIsA("Animator")

        if not (Humanoid and v5) then
            return nil
        end

        if p5 == Players.LocalPlayer.UserId then
            p8:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                constantSpeedMultiplier = 0.3,
                blockSprint = true
            }))
        end

        local v6 = GameAnimationUtil:getAssetId(AnimationType.ZOMBIE_WALK_EMOTE_IDLE)
        local v7 = GameAnimationUtil:getAssetId(AnimationType.ZOMBIE_WALK_EMOTE_WALK)
        local v8, v9
        local v10 = true
        local v11 = Humanoid.MoveDirection.Magnitude > 0.1
        local v12 = false
        local v13, connection
        local t7 = {
            GameSound.ZOMBIE_WALK_EMOTE_FOOTSTEP_1,
            GameSound.ZOMBIE_WALK_EMOTE_FOOTSTEP_2,
            GameSound.ZOMBIE_WALK_EMOTE_FOOTSTEP_3,
            GameSound.ZOMBIE_WALK_EMOTE_FOOTSTEP_4
        }

        local function v14(p9) -- line: 109
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (ref), v9 (ref), v10 (ref), v11 (ref), connection (ref), t7 (copy), RandomUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            local v15 = v8 == p9

            if v15 then
                local v16 = v9

                if v16 ~= nil then
                    v16 = v16.IsPlaying
                end

                v15 = v16
            end

            if v15 then
                return nil
            end

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            connection = nil

            for v17, v18 in (v5:GetPlayingAnimationTracks()) do
                local _ = v17 - 1
                local Animation = v18.Animation

                if Animation ~= nil then
                    Animation = Animation.AnimationId
                end

                if Animation == v6 or Animation == v7 then
                    v18:Stop(0.1)
                end
            end

            local v19 = v9

            if v19 ~= nil then
                v19:Destroy()
            end

            v8 = p9
            v9 = GameAnimationUtil:playAnimation(v5, p9, {
                looped = true,
                fadeInTime = 0.1
            })

            if p9 == AnimationType.ZOMBIE_WALK_EMOTE_WALK and v9 then
                connection = v9:GetMarkerReachedSignal("step"):Connect(function() -- line: 146
                    -- upvalues: p4 (copy), p5 (copy), p6 (copy), v10 (ref), v11 (ref), t7 (copy), RandomUtil (copy)
                    if not (v10 and v11) then
                        return nil
                    end

                    local PrimaryPart = p6.PrimaryPart

                    if not PrimaryPart then
                        return nil
                    end

                    p4:playAudio(RandomUtil.fromList(unpack(t7)), p5, {
                        parent = PrimaryPart
                    })
                end)
            end
        end

        p8:GiveTask(function() -- line: 160
            -- upvalues: v9 (ref), v10 (ref), v13 (ref), connection (ref)
            v10 = false

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            connection = nil

            local v21 = v13

            if v21 ~= nil then
                v21:Stop()
            end

            local v22 = v13

            if v22 ~= nil then
                v22:Destroy()
            end

            v13 = nil

            local v23 = v9

            if v23 ~= nil then
                v23:Stop(0.1)
            end

            local v24 = v9

            if v24 ~= nil then
                v24:Destroy()
            end
        end)
        v14(AnimationType.ZOMBIE_WALK_EMOTE_IDLE)

        if v11 then
            local v25 = v13

            if v25 ~= nil then
                v25:Stop()
            end

            local v26 = v13

            if v26 ~= nil then
                v26:Destroy()
            end

            v13 = nil
        else
            v13 = v13 or p4:playAudio(GameSound.ZOMBIE_WALK_EMOTE_IDLE_SOUND, p5, {
                looped = true,
                parent = p6.PrimaryPart
            })
        end

        local v27 = GameAnimationUtil:getAnimation(AnimationType.ZOMBIE_WALK_EMOTE_WALK)

        task.spawn(function() -- line: 176
            -- upvalues: v10 (ref), v11 (ref), v12 (ref), v14 (copy), v27 (copy), ContentProvider (copy), AnimationType (copy)
            local function v28() -- line: 177
                -- upvalues: v27 (copy), ContentProvider (copy)
                return ContentProvider:PreloadAsync({ v27 })
            end

            local ok, result = pcall(v28)

            v27:Destroy()

            if not ok then
                warn("Failed to preload Zombie Walk animation: " .. tostring(result))
            end

            if not v10 then
                return nil
            end

            v12 = true

            if v11 then
                v14(AnimationType.ZOMBIE_WALK_EMOTE_WALK)
            end
        end)
        p8:GiveTask(Humanoid.Running:Connect(function(p10) -- line: 192
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), v11 (ref), v12 (ref), v13 (ref), v14 (copy), AnimationType (copy), GameSound (copy)
            v11 = p10 > 0.1

            if v11 then
                local v29 = v13

                if v29 ~= nil then
                    v29:Stop()
                end

                local v30 = v13

                if v30 ~= nil then
                    v30:Destroy()
                end

                v13 = nil
            else
                v13 = v13 or p4:playAudio(GameSound.ZOMBIE_WALK_EMOTE_IDLE_SOUND, p5, {
                    looped = true,
                    parent = p6.PrimaryPart
                })
            end

            v14(if not (v11 and v12) then AnimationType.ZOMBIE_WALK_EMOTE_IDLE else AnimationType.ZOMBIE_WALK_EMOTE_WALK)
        end))
    end

    function self.onDisable(_, _, _, _) -- line: 198
    end

    EmoteHandlerController:registerHandler(ZOMBIE_WALK, self)
end

KnitClient.CreateController(self.new())

return nil
