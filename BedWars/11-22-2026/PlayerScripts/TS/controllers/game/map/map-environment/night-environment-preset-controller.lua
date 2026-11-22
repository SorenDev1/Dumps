-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, ReplicatedStorage, Workspace = services.Lighting, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local NIGHT_ENVIRONMENT = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "night-environment").NIGHT_ENVIRONMENT
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "NightEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: EnvironmentPreset (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.Night)
    p1.Name = "NightEnvironmentPresetController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(p3) -- line: 42
    -- upvalues: ClientSyncEvents (copy), NIGHT_ENVIRONMENT (copy), MatchState (copy), default2 (copy)
    local activationId = p3.activationId

    task.spawn(function() -- line: 44
        -- upvalues: p3 (copy), activationId (copy), ClientSyncEvents (copy), NIGHT_ENVIRONMENT (copy), MatchState (copy)
        if not p3:isActivationActive(activationId) then
            return nil
        end

        p3:createAtmosphere(NIGHT_ENVIRONMENT)
        p3:setupSky(NIGHT_ENVIRONMENT)

        local v4 = ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 50
            -- upvalues: p3 (copy), activationId (copy), NIGHT_ENVIRONMENT (copy), MatchState (copy)
            if p4.matchState ~= MatchState.RUNNING then
                return
            end

            task.delay(20, function() -- line: 52
                -- upvalues: p3 (copy), activationId (copy), NIGHT_ENVIRONMENT (copy)
                if not p3:isActivationActive(activationId) then
                    return nil
                end

                p3:tweenTime(20, 20)
                p3:tweenMoonSize(NIGHT_ENVIRONMENT, 15, 20)
            end)
            task.delay(40, function() -- line: 59
                -- upvalues: p3 (copy), activationId (copy), NIGHT_ENVIRONMENT (copy)
                if not p3:isActivationActive(activationId) then
                    return nil
                end

                p3:tweenTime(21, 20)
                p3:tweenMoonSize(NIGHT_ENVIRONMENT, 17, 20)
            end)
            task.delay(60, function() -- line: 66
                -- upvalues: p3 (copy), activationId (copy), NIGHT_ENVIRONMENT (copy)
                if not p3:isActivationActive(activationId) then
                    return nil
                end

                p3:tweenTime(22, 20)
                p3:tweenMoonSize(NIGHT_ENVIRONMENT, 19, 20)
            end)
            task.delay(80, function() -- line: 73
                -- upvalues: p3 (copy), activationId (copy), NIGHT_ENVIRONMENT (copy)
                if not p3:isActivationActive(activationId) then
                    return nil
                end

                p3:tweenTime(23, 20)
                p3:tweenMoonSize(NIGHT_ENVIRONMENT, 21, 20)
            end)
        end)

        p3.maid:GiveTask(v4)
    end)

    local connection = default2.Client:Get("SpawnFireFly"):Connect(function(p5) -- line: 84
        -- upvalues: p3 (copy)
        if not p3.enabled then
            return nil
        end

        p3:spawnFirefly(p5.positions)
    end)

    p3.maid:GiveTask(function() -- line: 90
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
end

function self.setupSky(p6, p7) -- line: 94
    -- upvalues: KnitClient2 (copy), make (copy), Lighting (copy), Workspace (copy)
    if p7.BlurEffect then
        local environmentMaid = p6.environmentMaid
        local t4 = {}

        for v5, v6 in p7.BlurEffect do
            t4[v5] = v6
        end

        t4.Parent = Lighting
        environmentMaid:GiveTask(make("BlurEffect", t4))
    end

    if p7.BloomEffect then
        local environmentMaid = p6.environmentMaid
        local t5 = {}

        for v7, v8 in p7.BloomEffect do
            t5[v7] = v8
        end

        t5.Parent = Lighting
        environmentMaid:GiveTask(make("BloomEffect", t5))
    end

    if p7.DepthOfFieldEffect then
        local environmentMaid = p6.environmentMaid
        local t6 = {}

        for v9, v10 in p7.DepthOfFieldEffect do
            t6[v9] = v10
        end

        t6.Parent = Lighting
        environmentMaid:GiveTask(make("DepthOfFieldEffect", t6))
    end

    if p7.SunRaysEffect then
        local environmentMaid = p6.environmentMaid
        local sunRayModifier = KnitClient2.Controllers.LightingController.sunRayModifier
        local t7 = {}

        for v11, v12 in p7.SunRaysEffect do
            t7[v11] = v12
        end

        environmentMaid:GiveTask(sunRayModifier:addModifier(10, t7))
    end

    if p7.Sky then
        local skyModifier = KnitClient2.Controllers.LightingController.skyModifier
        local t8 = {}

        for v13, v14 in p7.Sky do
            t8[v13] = v14
        end

        p6.skyModifier = skyModifier:addModifier(10, t8)
        p6.environmentMaid:GiveTask(p6.skyModifier)
    end

    if p7.Clouds then
        local environmentMaid = p6.environmentMaid
        local t9 = {}

        for v15, v16 in p7.Clouds do
            t9[v15] = v16
        end

        t9.Parent = Workspace.Terrain
        environmentMaid:GiveTask(make("Clouds", t9))
    end
end

function self.createAtmosphere(p8, p9) -- line: 150
    -- upvalues: KnitClient2 (copy)
    p8:tweenLighting(p9)

    if p9.ColorCorrectionEffect then
        local environmentMaid, colorCorrectionModifier = p8.environmentMaid, p8.colorCorrectionModifier
        local t10 = {}

        for v17, v18 in p9.ColorCorrectionEffect do
            t10[v17] = v18
        end

        environmentMaid:GiveTask(colorCorrectionModifier:addModifier(10, t10))
    end

    if p9.Atmosphere then
        local environmentMaid = p8.environmentMaid
        local v19 = KnitClient2.Controllers.LightingController:getAtmosphereModifier()
        local t11 = {}

        for v20, v21 in p9.Atmosphere do
            t11[v20] = v21
        end

        environmentMaid:GiveTask(v19:addModifier(10, t11))
    end
end

function self.tweenLighting(p10, p11) -- line: 171
    -- upvalues: KnitClient2 (copy), v1 (copy), Lighting (copy)
    if p11.Lighting then
        local LightingController = KnitClient2.Controllers.LightingController
        local t12 = {
            Ambient = Lighting.Ambient,
            Brightness = LightingController:getBaseBrightness(),
            ColorShift_Bottom = Lighting.ColorShift_Bottom,
            ColorShift_Top = Lighting.ColorShift_Top,
            EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
            EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            ShadowSoftness = Lighting.ShadowSoftness,
            ExposureCompensation = LightingController:getBaseExposureCompensation(),
            ClockTime = Lighting.ClockTime
        }
        local lightingModifier = KnitClient2.Controllers.LightingController.lightingModifier
        local t13 = {}

        for v22, v23 in t12 do
            t13[v22] = v23
        end

        p10.lightingModifier = lightingModifier:addModifier(10, t13)

        local lightingModifier2 = p10.lightingModifier

        p10.environmentMaid:GiveTask(function() -- line: 194
            -- upvalues: p10 (copy), lightingModifier2 (copy)
            lightingModifier2:Destroy()

            if p10.lightingModifier == lightingModifier2 then
                p10.lightingModifier = nil
            end
        end)

        local Lighting2 = p11.Lighting

        if Lighting2 ~= nil then
            Lighting2 = Lighting2.Ambient
        end

        local t14 = {
            Ambient = Lighting2
        }
        local Lighting3 = p11.Lighting

        t14.Brightness = if Lighting3 ~= nil then Lighting3.Brightness else Lighting3

        local Lighting4 = p11.Lighting

        t14.ColorShift_Bottom = if Lighting4 ~= nil then Lighting4.ColorShift_Bottom else Lighting4

        local Lighting5 = p11.Lighting

        t14.ColorShift_Top = if Lighting5 ~= nil then Lighting5.ColorShift_Top else Lighting5

        local Lighting6 = p11.Lighting

        t14.EnvironmentDiffuseScale = if Lighting6 ~= nil then Lighting6.EnvironmentDiffuseScale else Lighting6

        local Lighting7 = p11.Lighting

        t14.EnvironmentSpecularScale = if Lighting7 ~= nil then Lighting7.EnvironmentSpecularScale else Lighting7

        local Lighting8 = p11.Lighting

        t14.OutdoorAmbient = if Lighting8 ~= nil then Lighting8.OutdoorAmbient else Lighting8

        local Lighting9 = p11.Lighting

        t14.ShadowSoftness = if Lighting9 ~= nil then Lighting9.ShadowSoftness else Lighting9

        local Lighting10 = p11.Lighting

        t14.ExposureCompensation = if Lighting10 ~= nil then Lighting10.ExposureCompensation else Lighting10

        local Lighting11 = p11.Lighting

        t14.ClockTime = if Lighting11 ~= nil then Lighting11.ClockTime else Lighting11

        if not (p11.Lighting and p10.lightingModifier) then
            return
        end

        local v24 = v1.deepCopy(t14)

        for _, v25 in v1.entries(v24) do
            local v26 = v25[1]
            local v27 = v25[2]

            if type(v27) == "number" then
                v24[v26] = v27 - t12[v26] + t12[v26]
            end

            if typeof(v27) == "Color3" then
            end
        end

        if p10.lightingModifier then
            p10.lightingModifier:setProperties(v24)
        end
    end
end

function self.tweenTime(p12, p13, p14) -- line: 280
    -- upvalues: KnitClient2 (copy), v1 (copy), Linear (copy), Lighting (copy), default (copy)
    local ClockTime = Lighting.ClockTime
    local LightingController = KnitClient2.Controllers.LightingController
    local t15 = {
        Ambient = Lighting.Ambient,
        Brightness = LightingController:getBaseBrightness(),
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ColorShift_Top = Lighting.ColorShift_Top,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ShadowSoftness = Lighting.ShadowSoftness,
        ExposureCompensation = LightingController:getBaseExposureCompensation(),
        ClockTime = p13
    }

    default(p14, Linear, function(p15) -- line: 304
        -- upvalues: p12 (copy), p13 (copy), ClockTime (copy), t15 (copy), v1 (copy)
        local v28 = v1.deepCopy(t15)

        v28.ClockTime = (p13 - ClockTime) * p15 + ClockTime

        if p12.lightingModifier then
            p12.lightingModifier:setProperties(v28)
        end
    end)
end

function self.tweenMoonSize(p16, p17, p18, p19) -- line: 312
    -- upvalues: v1 (copy), Linear (copy), default (copy)
    local skyModifier = p16.skyModifier

    if skyModifier ~= nil then
        skyModifier = skyModifier:getProperties()
    end

    local MoonAngularSize = skyModifier.MoonAngularSize

    if MoonAngularSize == 0 or MoonAngularSize ~= MoonAngularSize or not MoonAngularSize then
        return nil
    end

    default(p19, Linear, function(p20) -- line: 326
        -- upvalues: p16 (copy), p17 (copy), p18 (copy), MoonAngularSize (copy), v1 (copy)
        if p17.Sky then
            local v29 = v1.deepCopy(p17.Sky)

            v29.MoonAngularSize = (p18 - MoonAngularSize) * p20 + MoonAngularSize

            if p16.skyModifier then
                p16.skyModifier:setProperties(v29)
            end
        end
    end, 0, 1)
end

self.spawnFirefly = RuntimeLib.async(function(p21, p22) -- line: 336
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local FireFly = ReplicatedStorage.Assets.Effects.FireFly

    for _, v31 in p22 do
        local clone = FireFly:Clone()

        clone.Parent = Workspace
        clone.Position = v31
        p21.maid:GiveTask(clone)
    end
end)

function self.onIntensityChanged(_, _) -- line: 345
end

function self.onDynamicEventStarted(_) -- line: 347
end

function self.onDynamicEventEnded(_) -- line: 349
end

KnitClient.CreateController(self.new())

return nil
