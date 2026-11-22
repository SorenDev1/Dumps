-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Workspace = services.Lighting, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local rain = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "rain")
local DisasterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "disaster", "disaster-type").DisasterType
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "ToxicRainController"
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
    p1.Name = "ToxicRainController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameQueryUtil (copy), KnitClient2 (copy), default (copy), make (copy), Lighting (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), rain (copy), DisasterType (copy), sounds (copy)
    KnitController.KnitStart(p2)
    Workspace.CurrentCamera.ChildAdded:Connect(function(p3) -- line: 37
        -- upvalues: GameQueryUtil (copy)
        if p3.Name == "__RainEmitter" and p3:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p3, true)
        end
    end)
    ClientSyncEvents.DisasterBegan:connect(function(p4) -- line: 42
        -- upvalues: GameQueryUtil (copy), KnitClient2 (copy), default (copy), make (copy), Lighting (copy), Workspace (copy), rain (copy), DisasterType (copy), sounds (copy)
        default.Debug("Received on the client")

        if p4.disasterType ~= DisasterType.TOXIC_RAIN then
            return
        end

        rain:Enable()
        rain:SetColor(Color3.fromRGB(0, 255, 0))
        rain:SetIntensityRatio(0.5)
        rain:SetSoundId(sounds.weather.toxic_rain.toxic_rain_loop)

        local __RainEmitter = Workspace.CurrentCamera:FindFirstChild("__RainEmitter")

        if __RainEmitter then
            GameQueryUtil:setQueryIgnored(__RainEmitter, true)
        end

        local v3 = make("Clouds", {
            Cover = 0.9,
            Density = 1,
            Color = Color3.fromRGB(50, 32, 32),
            Parent = Workspace.Terrain
        })
        local v4 = make("ColorCorrectionEffect", {
            Brightness = -0.02,
            TintColor = Color3.fromRGB(224, 221, 255),
            Parent = Lighting
        })
        local v5 = KnitClient2.Controllers.LightingController.lightingModifier:addModifier(60, {
            Ambient = Color3.fromRGB(81, 68, 149),
            OutdoorAmbient = Color3.fromRGB(110, 138, 198)
        })
        local v6 = KnitClient2.Controllers.LightingController:getAtmosphereModifier():addModifier(60, {
            Density = 0.52,
            Offset = 0,
            Glare = 0,
            Haze = 10,
            Color = Color3.fromRGB(71, 216, 95),
            Decay = Color3.fromRGB(0, 0, 0)
        })

        task.delay(p4.endTime - Workspace:GetServerTimeNow(), function() -- line: 76
            -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy), rain (copy)
            rain:Disable()
            v4:Destroy()
            v3:Destroy()
            v5:destroy()
            v6:destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
