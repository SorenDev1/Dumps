-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Lighting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Lighting
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SurvivalWorldLightingController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "SurvivalWorldLightingController"
    p1.lightingMaid = Maid.new()
end

function self.onGameInit(_) -- line: 29
end

function self.applyVoidLighting(_) -- line: 31
    -- upvalues: KnitClient2 (copy), Lighting (copy)
    local t4 = {}

    table.insert(t4, (KnitClient2.Controllers.LightingController.lightingModifier:addModifier(20, {
        Brightness = 3,
        ClockTime = 14.5,
        ExposureCompensation = 0,
        Ambient = Color3.fromRGB(70, 70, 70)
    })))

    local atmosphereModifier = KnitClient2.Controllers.LightingController.atmosphereModifier

    if atmosphereModifier ~= nil then
        atmosphereModifier = atmosphereModifier:addModifier(20, {
            Density = 0.3,
            Offset = 0.25,
            Glare = 0,
            Haze = 0,
            Color = Color3.fromRGB(199, 199, 199),
            Decay = Color3.fromRGB(106, 112, 125)
        })
    end

    if atmosphereModifier then
        table.insert(t4, atmosphereModifier)
    end

    table.insert(t4, (KnitClient2.Controllers.LightingController.sunRayModifier:addModifier(20, {
        Intensity = 0.005
    })))

    local v5 = Lighting:WaitForChild("Sky", 3)

    if v5 then
        v5:Destroy()
    end

    return t4
end

KnitClient.CreateController(self.new())

return nil
