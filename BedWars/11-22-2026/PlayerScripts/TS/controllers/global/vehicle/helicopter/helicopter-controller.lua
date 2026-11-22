-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HelicopterMissile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "helicopter", "helicopter-missile").HelicopterMissile
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "HelicopterController"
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
    p1.Name = "HelicopterController"
end

function self.watchHelicopterVehicle(_, p3) -- line: 37
    -- upvalues: default (copy), AudioManager (copy), WatchCollectionTag (copy), TweenService (copy), GameSound (copy)
    WatchCollectionTag(p3, function(p4) -- line: 38
        -- upvalues: default (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        if not p4.PrimaryPart then
            p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local v3 = AudioManager:createAudioPlayer(GameSound.MINICOPTER_LOOP, {
            name = "HoverSound",
            looping = true,
            volume = 0.2,
            play = true,
            parent = p4.PrimaryPart
        })

        local function v4() -- line: 49
            -- upvalues: p4 (copy), v3 (copy), default (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            local EngineOn = p4:GetAttribute("EngineOn")
            local v5 = p4.Root:WaitForChild("Propeller", 1)
            local v6 = p4.Root:WaitForChild("BackPropeller", 1)
            local HingeConstraint = if if v5 == nil then v5 else v5:IsA("BasePart") then v5:FindFirstChild("HingeConstraint") else nil
            local HingeConstraint2 = if if v6 == nil then v6 else v6:IsA("BasePart") then v6:FindFirstChild("HingeConstraint") else nil

            if not (if HingeConstraint == nil then HingeConstraint else HingeConstraint:IsA("HingeConstraint")) then
                default.Warn("[HelicopterController] Propeller hinge was not available for " .. p4:GetFullName() .. ".")
            end

            if not (if HingeConstraint2 == nil then HingeConstraint2 else HingeConstraint2:IsA("HingeConstraint")) then
                default.Warn("[HelicopterController] Back propeller hinge was not available for " .. p4:GetFullName() .. ".")
            end

            if EngineOn == true then
                if if HingeConstraint == nil then HingeConstraint else HingeConstraint:IsA("HingeConstraint") then
                    HingeConstraint.AngularVelocity = 42
                end

                if if HingeConstraint2 == nil then HingeConstraint2 else HingeConstraint2:IsA("HingeConstraint") then
                    HingeConstraint2.AngularVelocity = 42
                end

                AudioManager:playAudio(GameSound.MINICOPTER_START, {
                    rollOffMaxDistance = 300,
                    position = p4.Root.Position
                })
            else
                if if HingeConstraint == nil then HingeConstraint else HingeConstraint:IsA("HingeConstraint") then
                    HingeConstraint.AngularVelocity = 0
                end

                if if HingeConstraint2 == nil then HingeConstraint2 else HingeConstraint2:IsA("HingeConstraint") then
                    HingeConstraint2.AngularVelocity = 0
                end

                AudioManager:playAudio(GameSound.MINICOPTER_STOP, {
                    rollOffMaxDistance = 300,
                    position = p4.Root.Position
                })
            end

            TweenService:Create(v3, TweenInfo.new(0.6), {
                Volume = EngineOn == true and 0.5 or 0
            }):Play()
        end

        p4:GetAttributeChangedSignal("EngineOn"):Connect(function() -- line: 120
            -- upvalues: v4 (copy)
            v4()
        end)
        v4()
    end)
end

function self.KnitStart(p5) -- line: 126
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ExplosionType (copy), default2 (copy), GameSound (copy), HelicopterMissile (copy), VehicleType (copy)
    KnitController.KnitStart(p5)
    ClientSyncEvents.ExplosionEffect:connect(function(p6) -- line: 128
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ExplosionType (copy), GameSound (copy)
        if p6.explosionType ~= ExplosionType.HELICOPTER then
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
        task.delay(5, function() -- line: 140
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    p5:watchHelicopterVehicle(VehicleType.MINICOPTER)
    p5:watchHelicopterVehicle(VehicleType.ATTACK_HELI)
    default2.Client:GetNamespace("Helicopter"):Get("ReplicateMissile"):Connect(function(p7, p8, p9, p10) -- line: 149
        -- upvalues: HelicopterMissile (copy)
        HelicopterMissile.new(p8, p9, p7):fire(p10, function() -- line: 151
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
