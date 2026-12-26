-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "UfoController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UfoController"
end

function self.watchUfoVehicle(_, p3) -- line: 37
    -- upvalues: default (copy), AudioManager (copy), WatchCollectionTag (copy), Players (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    WatchCollectionTag(p3, function(p4) -- line: 38
        -- upvalues: default (copy), AudioManager (copy), Players (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        if not p4.PrimaryPart then
            p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local v3 = AudioManager:createAudioPlayer(GameSound.UFO_ENGINE_LOOP, {
            name = "HoverSound",
            looping = true,
            volume = 0.7,
            play = true,
            parent = p4.PrimaryPart
        })
        local v4 = AudioManager:createAudioPlayer(GameSound.UFO_HOLDING_ABDUCTEE, {
            name = "AbducteeHeld",
            looping = true,
            volume = 1,
            parent = p4.PrimaryPart
        })
        local v5 = AudioManager:createAudioPlayer(GameSound.TRACTOR_BEAM_LOOP, {
            name = "TractorBeamSound",
            looping = true,
            volume = 1.2,
            parent = p4.PrimaryPart
        })

        p4:GetAttributeChangedSignal("TractorBeamEnabled"):Connect(function() -- line: 61
            -- upvalues: p4 (copy), v5 (copy)
            if p4:GetAttribute("TractorBeamEnabled") then
                v5:Play()
            else
                v5:Stop()
            end
        end)
        p4:GetAttributeChangedSignal("PlayerAbducted"):Connect(function() -- line: 68
            -- upvalues: p4 (copy), v4 (copy), Players (copy), Workspace (copy)
            if p4:GetAttribute("PlayerAbducted") then
                local AbductedPlayerUserID = p4:GetAttribute("AbductedPlayerUserID")

                if AbductedPlayerUserID == Players.LocalPlayer.UserId then
                    Workspace.CurrentCamera.CameraSubject = p4.PrimaryPart
                end

                v4:Play()

                if AbductedPlayerUserID ~= 0 and AbductedPlayerUserID == AbductedPlayerUserID and AbductedPlayerUserID then
                end
            else
                v4:Stop()

                if p4:GetAttribute("AbductedPlayerUserID") == Players.LocalPlayer.UserId then
                    Workspace.CurrentCamera.CameraSubject = Players.LocalPlayer.Character.Humanoid
                end
            end
        end)

        local function v6() -- line: 86
            -- upvalues: p4 (copy), v3 (copy), default (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            local EngineOn = p4:GetAttribute("EngineOn")
            local v7 = p4.Root:WaitForChild("SpinShell", 3)

            if not v7 then
                default.Warn("[UfoController] Missing SpinShell on vehicle " .. p4:GetFullName())

                return nil
            end

            if EngineOn == true then
                v7:ApplyImpulse((Vector3.new(0, 5000, 5000)))
                v7.HingeConstraint.AngularVelocity = 2
                AudioManager:playAudio(GameSound.UFO_ENTER, {
                    rollOffMaxDistance = 300,
                    position = p4.Root.Position
                })
            else
                v7.HingeConstraint.AngularVelocity = 0
                AudioManager:playAudio(GameSound.UFO_EXIT, {
                    rollOffMaxDistance = 300,
                    position = p4.Root.Position
                })
            end

            TweenService:Create(v3, TweenInfo.new(0.7), {
                Volume = EngineOn == true and 0.6 or 0
            }):Play()
        end

        p4:GetAttributeChangedSignal("EngineOn"):Connect(function() -- line: 115
            -- upvalues: v6 (copy)
            v6()
        end)
        v6()
    end)
end

function self.KnitStart(p5) -- line: 122
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ExplosionType (copy), GameSound (copy), VehicleType (copy)
    KnitController.KnitStart(p5)
    ClientSyncEvents.ExplosionEffect:connect(function(p6) -- line: 124
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ExplosionType (copy), GameSound (copy)
        if p6.explosionType ~= ExplosionType.UFO then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.GuidedMissileExplosion:Clone()

        clone.Position = p6.position
        clone.Parent = Workspace
        clone.Debris1:Emit(5)
        clone.Debris2:Emit(5)
        clone.ExplosionFlames:Emit(50)
        AudioManager:playAudio(GameSound.MINICOPTER_EXPLODE, {
            rollOffMaxDistance = 160,
            position = p6.position
        })
        task.delay(5, function() -- line: 136
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    p5:watchUfoVehicle(VehicleType.UFO)
end

KnitClient.CreateController(self.new())

return nil
