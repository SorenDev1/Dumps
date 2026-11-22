-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "MarshmallowRoastEmoteHandlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MarshmallowRoastEmoteHandlerController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: BedWarsAudioBuses (copy), default (copy), AudioManager (copy), KnitClient (copy), InOutExpo (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default2 (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), AccessoryUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local MARSHMALLOW_ROAST = EmoteType.MARSHMALLOW_ROAST
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 48
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 54
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 58
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 61
        -- upvalues: BedWarsAudioBuses (copy), default (copy), AudioManager (copy), InOutExpo (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), AccessoryUtil (copy), WeldUtil (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p5)
        local clone = ReplicatedStorage.Assets.Misc.MarshmallowRoast.marshmallow:Clone()

        AccessoryUtil:addAccessory(p6, clone)
        p8:GiveTask(clone)

        local clone2 = ReplicatedStorage.Assets.Misc.MarshmallowRoast.stick:Clone()

        AccessoryUtil:addAccessory(p6, clone2)
        p8:GiveTask(clone2)
        WeldUtil:weldCharacterAccessories(p6)

        local clone3 = ReplicatedStorage.Assets.Misc.MarshmallowRoast.campfire:Clone()
        local CFrame = p6.PrimaryPart.CFrame
        local v6 = Vector3.new(0, p6.Humanoid.HipHeight + p6.PrimaryPart.Size.Y / 2, 0)
        local LookVector = p6.PrimaryPart.CFrame.LookVector
        local v7 = CFrame - v6 + LookVector * Vector3.new(2, 0, 2) - Vector3.new(0, 3, 0)
        local Descendants = clone3:GetDescendants()

        local function v8(p9) -- line: 82
            if p9:IsA("BasePart") then
                p9.Transparency = 1
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                v10.Transparency = 1
            end
        end

        clone3:ScaleTo(0.7)
        clone3:PivotTo(v7)
        clone3.Parent = Workspace
        p8:GiveTask(clone3)

        local v11 = p6:WaitForChild("Humanoid", 5)

        if v11 then
            local v12 = v11:WaitForChild("Animator", 5)

            if v12 then
                local track = v12:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.MARSHMALLOW_ROAST_ACTION))

                track:Play()
                p8:GiveTask(track:GetMarkerReachedSignal("marshmallow_stuck"):Connect(function() -- line: 112
                    -- upvalues: clone (copy), clone2 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy), WeldUtil (copy)
                    local Handle = clone.Handle

                    Handle.RightGripAttachment:Destroy()
                    Handle.Parent = clone2
                    clone:Destroy()
                    WeldUtil:weldParts(Handle, clone2.Handle)
                    AudioManager:playAudio(GameSound.BAGUETTE_HIT, {
                        volumeMultiplier = 0.5,
                        playbackSpeedMultiplier = 1.5,
                        position = Handle.Position,
                        bus = BedWarsAudioBuses.EMOTE_MUSIC
                    })
                end))
                p8:GiveTask(track:GetMarkerReachedSignal("campfire_spawn"):Connect(function() -- line: 125
                    -- upvalues: p8 (copy), clone3 (copy), v7 (copy), BedWarsAudioBuses (copy), AudioManager (copy), InOutExpo (copy), TweenService (copy), default2 (copy), GameSound (copy)
                    local v13 = default2(1, InOutExpo, function(p10) -- line: 126
                        -- upvalues: clone3 (copy), v7 (copy)
                        clone3:PivotTo(v7:Lerp(v7 + Vector3.new(0, 3, 0), p10))
                    end)

                    p8:GiveTask(function() -- line: 132
                        -- upvalues: v13 (copy)
                        return v13:Cancel()
                    end)

                    local Children = clone3:GetChildren()

                    local function v14(p11) -- line: 136
                        -- upvalues: p8 (copy), TweenService (copy)
                        if not p11:IsA("BasePart") then
                            return
                        end

                        local v15 = TweenService:Create(p11, TweenInfo.new(1), {
                            Transparency = 0
                        })

                        v15:Play()
                        p8:GiveTask(v15)
                    end

                    for v16, v17 in Children do
                        v14(v17, v16 - 1, Children)
                    end

                    p8:GiveTask(task.spawn(function() -- line: 148
                        -- upvalues: v13 (copy), p8 (copy), clone3 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
                        if v13.Running then
                            v13:Wait()
                        end

                        local Descendants = clone3.fire:GetDescendants()

                        local function v18(p12) -- line: 153
                            if p12:IsA("ParticleEmitter") then
                                p12.Enabled = true
                            end
                        end

                        for v19, v20 in Descendants do
                            local _ = v19 - 1

                            if v20:IsA("ParticleEmitter") then
                                v20.Enabled = true
                            end
                        end

                        p8:GiveTask(AudioManager:playAudio(GameSound.FIRE_LOOP, {
                            volumeMultiplier = 0.5,
                            looped = true,
                            position = clone3:GetPivot().Position,
                            bus = BedWarsAudioBuses.EMOTE_MUSIC
                        }))
                    end))
                end))
                p8:GiveTask(function() -- line: 169
                    -- upvalues: track (copy)
                    track:Stop()
                    track:Destroy()
                end)

                return
            end

            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[MarshmallowRoastEmoteHandlerController] Missing Animator for user " .. tostring(p5))
        else
            if not PlayerByUserId or PlayerByUserId.Character ~= p6 or not p6:IsDescendantOf(Workspace) then
                return nil
            end

            default.Warn("[MarshmallowRoastEmoteHandlerController] Missing Humanoid for user " .. tostring(p5))
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 174
    end

    EmoteHandlerController:registerHandler(MARSHMALLOW_ROAST, self)
end

KnitClient.CreateController(self.new())

return nil
