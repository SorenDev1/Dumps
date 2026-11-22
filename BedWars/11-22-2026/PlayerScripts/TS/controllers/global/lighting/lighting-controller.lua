-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GroupModifierBehavior, ModifierGroup = out.GroupModifierBehavior, out.ModifierGroup
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Lighting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Lighting
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getSettingMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-meta").getSettingMeta
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local v1 = RuntimeLib.import(script, script.Parent, "default-lighting-constants")
local DefaultAtmosphereProperties, DefaultLightingProperties = v1.DefaultAtmosphereProperties, v1.DefaultLightingProperties
local LightingModifierGroup = RuntimeLib.import(script, script.Parent, "lighting-modifier-group").LightingModifierGroup
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "LightingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: GroupModifierBehavior (copy), ModifierGroup (copy), make (copy), Lighting (copy), KnitController (copy), PlaceUtil (copy), DefaultAtmosphereProperties (copy), DefaultLightingProperties (copy), LightingModifierGroup (copy), images (copy)
    KnitController.constructor(p1)
    p1.Name = "LightingController"
    p1.lightingModifier = LightingModifierGroup.new(Lighting, DefaultLightingProperties)
    p1.graphicsSettingModifier = p1.lightingModifier:addModifier(1000, {})
    p1.sunRayModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("SunRaysEffect") or make("SunRaysEffect", {
        Parent = Lighting
    }), {
        baseProperties = {
            Intensity = 0.04,
            Spread = 1
        },
        behavior = GroupModifierBehavior.Merge
    })
    p1.skyModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("Sky") or make("Sky", {
        Parent = Lighting
    }), {
        baseProperties = {
            CelestialBodiesShown = false,
            StarCount = 0,
            SkyboxBk = images.environments.skyboxes.skybox_bk_5,
            SkyboxDn = images.environments.skyboxes.skybox_dn_5,
            SkyboxFt = images.environments.skyboxes.skybox_ft_4,
            SkyboxLf = images.environments.skyboxes.skybox_lf_4,
            SkyboxRt = images.environments.skyboxes.skybox_rt_4,
            SkyboxUp = images.environments.skyboxes.skybox_up_6
        },
        behavior = GroupModifierBehavior.Merge
    })
    p1.colorCorrectionModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or make("ColorCorrectionEffect", {
        Parent = Lighting
    }), {
        baseProperties = {
            Contrast = 0.05,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        behavior = GroupModifierBehavior.Merge
    })
    p1.graphicsColorCorrection = make("ColorCorrectionEffect", {
        Name = "GraphicsSettingsColorCorrection",
        Contrast = 0,
        Saturation = 0,
        Parent = Lighting
    })

    if PlaceUtil.isLobbyServer() then
        return
    end

    p1.atmosphereModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("Atmosphere") or make("Atmosphere", {
        Parent = Lighting
    }), {
        baseProperties = DefaultAtmosphereProperties,
        behavior = GroupModifierBehavior.Merge
    })
end

function self.KnitStart(p2) -- line: 89
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), Setting (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not (PlaceUtil.isGameServer() or PlaceUtil.isLobbyServer()) then
        return nil
    end

    task.spawn(function() -- line: 94
        -- upvalues: p2 (copy), KnitClient (copy), Setting (copy)
        local v4 = KnitClient.Controllers.SettingsController:waitForSettings()

        p2:setAmbientLightingBrightness(v4[Setting.AMBIENT_LIGHTING_BRIGHTNESS])
        p2:setExposureCompensation(v4[Setting.EXPOSURE_COMPENSATION])
        p2:applyGraphicsSettings(v4)
    end)
    ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 100
        -- upvalues: p2 (copy), KnitClient (copy), Setting (copy)
        if p3.setting == Setting.AMBIENT_LIGHTING_BRIGHTNESS then
            local v5 = KnitClient.Controllers.SettingsController:getSetting(Setting.AMBIENT_LIGHTING_BRIGHTNESS)

            if v5 ~= nil then
                p2:setAmbientLightingBrightness(v5)
            end
        elseif p3.setting == Setting.EXPOSURE_COMPENSATION then
            local v6 = KnitClient.Controllers.SettingsController:getSetting(Setting.EXPOSURE_COMPENSATION)

            if v6 ~= nil then
                p2:setExposureCompensation(v6)
            end
        elseif p3.setting == Setting.GRAPHICS_SHADOWS or p3.setting == Setting.GRAPHICS_REFLECTIONS or p3.setting == Setting.GRAPHICS_AMBIENT_LIGHT or p3.setting == Setting.GRAPHICS_CONTRAST or p3.setting == Setting.GRAPHICS_SATURATION then
            local v7 = KnitClient.Controllers.SettingsController:getSettings()

            if v7 then
                p2:applyGraphicsSettings(v7)
            end
        end
    end)
end

function self.applyGraphicsSettings(p4, p5) -- line: 119
    -- upvalues: getSettingMeta (copy), Setting (copy)
    local t4 = {}

    if p5[Setting.GRAPHICS_SHADOWS] == false then
        t4.GlobalShadows = false
    end

    if p5[Setting.GRAPHICS_REFLECTIONS] == false then
        t4.EnvironmentSpecularScale = 0
    end

    if p5[Setting.GRAPHICS_AMBIENT_LIGHT] == false then
        t4.EnvironmentDiffuseScale = 0
    end

    p4.graphicsSettingModifier:setProperties(t4)

    local v8 = getSettingMeta(Setting.GRAPHICS_CONTRAST)
    local v9 = getSettingMeta(Setting.GRAPHICS_SATURATION)
    local _math = math
    local v10 = p5[Setting.GRAPHICS_CONTRAST]

    if v10 == nil then
        v10 = v8.defaultValue
    end

    local graphicsColorCorrection = p4.graphicsColorCorrection
    local min, max = v8.min, v8.max

    graphicsColorCorrection.Contrast = _math.clamp(v10, min, max)

    local _math2 = math
    local v11 = p5[Setting.GRAPHICS_SATURATION]

    if v11 == nil then
        v11 = v9.defaultValue
    end

    local graphicsColorCorrection2 = p4.graphicsColorCorrection
    local min2, max2 = v9.min, v9.max

    graphicsColorCorrection2.Saturation = _math2.clamp(v11, min2, max2)
end

function self.setAmbientLightingBrightness(p6, p7) -- line: 146
    -- upvalues: getSettingMeta (copy), Setting (copy)
    local v12 = getSettingMeta(Setting.AMBIENT_LIGHTING_BRIGHTNESS)

    p6.lightingModifier:setBrightnessOffset((math.clamp(p7, v12.min, v12.max)))
end

function self.setExposureCompensation(p8, p9) -- line: 150
    -- upvalues: getSettingMeta (copy), Setting (copy)
    local v13 = getSettingMeta(Setting.EXPOSURE_COMPENSATION)

    p8.lightingModifier:setExposureCompensationOffset((math.clamp(p9, v13.min, v13.max)))
end

function self.getBaseBrightness(p10) -- line: 154
    return p10.lightingModifier:getBaseBrightness()
end

function self.getBaseExposureCompensation(p11) -- line: 157
    return p11.lightingModifier:getBaseExposureCompensation()
end

function self.applyBrightnessOffset(p12, p13) -- line: 160
    p12.lightingModifier:applyBrightnessOffset(p13)
end

function self.getAtmosphereModifier(p14) -- line: 163
    -- upvalues: GroupModifierBehavior (copy), ModifierGroup (copy), make (copy), Lighting (copy), DefaultAtmosphereProperties (copy)
    if not p14.atmosphereModifier then
        p14.atmosphereModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("Atmosphere") or make("Atmosphere", {
            Parent = Lighting
        }), {
            baseProperties = DefaultAtmosphereProperties,
            behavior = GroupModifierBehavior.Merge
        })
    end

    return p14.atmosphereModifier
end

function self.getAtmosphere(_) -- line: 174
    -- upvalues: make (copy), Lighting (copy)
    return Lighting:FindFirstChildOfClass("Atmosphere") or make("Atmosphere", {
        Parent = Lighting
    })
end

KnitClient.CreateController(self.new())

return nil
