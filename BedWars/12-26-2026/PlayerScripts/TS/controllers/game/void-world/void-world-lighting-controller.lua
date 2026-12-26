-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local WorldId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "world", "world-id").WorldId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "VoidWorldLightingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidWorldLightingController"
    p1.lightingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), KnitController (copy), WorldId (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.WorldController:watchLocalWorld(function(p3) -- line: 31
        -- upvalues: p2 (copy), WorldId (copy)
        if (if p3 == nil then p3 else p3.Name) ~= WorldId.VOID_WORLD then
            p2.lightingMaid:DoCleaning()

            return
        end

        for _, v3 in p2:applyVoidLighting() do
            p2.lightingMaid:GiveTask(v3)
        end
    end)
end

function self.applyVoidLighting(_) -- line: 45
    -- upvalues: KnitClient2 (copy), images (copy)
    local t4 = {}

    table.insert(t4, (KnitClient2.Controllers.LightingController.lightingModifier:addModifier(20, {
        Brightness = 0,
        ClockTime = 6.3,
        ExposureCompensation = 0.62,
        Ambient = Color3.fromRGB(255, 255, 255)
    })))

    local atmosphereModifier = KnitClient2.Controllers.LightingController.atmosphereModifier

    if atmosphereModifier ~= nil then
        atmosphereModifier = atmosphereModifier:addModifier(20, {
            Density = 0.45,
            Offset = 0,
            Glare = 0,
            Haze = 0,
            Color = Color3.fromRGB(193, 193, 193)
        })
    end

    if atmosphereModifier then
        table.insert(t4, atmosphereModifier)
    end

    table.insert(t4, (KnitClient2.Controllers.LightingController.sunRayModifier:addModifier(20, {
        Intensity = 0.005
    })))
    table.insert(t4, (KnitClient2.Controllers.LightingController.skyModifier:addModifier(20, {
        CelestialBodiesShown = false,
        StarCount = 3000,
        SkyboxBk = images.environments.skyboxes.back_texture,
        SkyboxDn = images.environments.skyboxes.down_texture,
        SkyboxFt = images.environments.skyboxes.front_texture,
        SkyboxLf = images.environments.skyboxes.left_texture,
        SkyboxRt = images.environments.skyboxes.right_texture,
        SkyboxUp = images.environments.skyboxes.skybox_up_3
    })))

    return t4
end

KnitClient.CreateController(self.new())

return nil
