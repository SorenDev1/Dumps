-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear = v1.InQuad, v1.Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, RunService, Workspace = services.Lighting, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "VoidRiseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidRiseController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), InQuad (copy), Linear (copy), make (copy), Lighting (copy), RunService (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("Disaster"):OnEvent("VoidRise", function(p3) -- line: 41
        -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), InQuad (copy), Linear (copy), make (copy), Lighting (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy)
        local v4 = AudioManager:playAudio(GameSound.RAVEN_SPACE_AMBIENT, {
            volumeMultiplier = 0,
            looped = true
        })

        AudioManager:tweenAudioVolume(v4, 0.3, 1)

        local v5 = KnitClient2.Controllers.LightingController:getAtmosphereModifier():addModifier(30, {
            Density = 0,
            Haze = 0,
            Color = Color3.fromRGB(0, 0, 0)
        })

        default(2, InQuad, function(p4) -- line: 52
            -- upvalues: v5 (copy)
            local t4 = {}

            for v6, v7 in v5:getProperties() do
                t4[v6] = v7
            end

            t4.Haze = p4 * 2
            v5:setProperties(t4)
        end, 0, 1)

        local v8 = make("Part", {
            Anchored = true,
            Size = Vector3.new(2000, 2, 2000),
            CanCollide = false,
            Reflectance = -1,
            CastShadow = false,
            Position = Vector3.new(0, p3.startingLevel, 0),
            Color = Color3.fromRGB(0, 0, 0),
            TopSurface = Enum.SurfaceType.Smooth,
            BottomSurface = Enum.SurfaceType.Smooth,
            Parent = Workspace
        })

        GameQueryUtil:setQueryIgnored(v8, true)

        local v10 = default((p3.endTime - Workspace:GetServerTimeNow()) * 0.9, Linear, function(p5) -- line: 74
            -- upvalues: v8 (copy)
            v8.Position = Vector3.new(0, p5, 0)
        end, p3.startingLevel, p3.endLevel)
        local v11 = make("ColorCorrectionEffect", {
            Parent = Lighting
        })
        local connection = RunService.Heartbeat:Connect(function() -- line: 80
            -- upvalues: v5 (copy), v8 (copy), v11 (copy), Workspace (copy)
            if Workspace.CurrentCamera.CFrame.Position.Y < v8.Position.Y then
                v11.Saturation = -0.8
                v11.TintColor = Color3.fromRGB(83, 83, 83)

                local t6 = {}

                for v12, v13 in v5:getProperties() do
                    t6[v12] = v13
                end

                t6.Density = 0.9
                v5:setProperties(t6)
            else
                v11.Saturation = 0
                v11.TintColor = Color3.fromRGB(255, 255, 255)

                local t7 = {}

                for v14, v15 in v5:getProperties() do
                    t7[v14] = v15
                end

                t7.Density = 0.1
                v5:setProperties(t7)
            end
        end)

        task.delay(p3.endTime - Workspace:GetServerTimeNow(), function() -- line: 103
            -- upvalues: v4 (copy), v5 (copy), v8 (copy), v10 (copy), v11 (copy), connection (copy)
            v5:destroy()
            v10:Cancel()
            v8:Destroy()
            v4:Destroy()
            connection:Disconnect()
            v11:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
