-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    OG_LOBBY_ENVIRONMENT = {
        SunRaysEffect = {
            Enabled = true,
            Spread = 0.1,
            Intensity = 0.01
        },
        Sky = {
            StarCount = 3000,
            CelestialBodiesShown = true,
            SunAngularSize = 11,
            MoonAngularSize = 11,
            SkyboxUp = images.environments.skyboxes.skybox_up,
            MoonTextureId = images.environments.lighting.moon_texture_id,
            SkyboxBk = images.environments.skyboxes.skybox_bk,
            SkyboxDn = images.environments.skyboxes.skybox_dn,
            SkyboxLf = images.environments.skyboxes.skybox_bk,
            SunTextureId = images.environments.lighting.sun_texture_id,
            SkyboxFt = images.environments.skyboxes.skybox_bk,
            SkyboxRt = images.environments.skyboxes.skybox_bk
        },
        DepthOfFieldEffect = {
            Enabled = false,
            FarIntensity = 0.1,
            FocusDistance = 0.05,
            InFocusRadius = 30,
            NearIntensity = 0.75
        },
        BloomEffect = {
            Threshold = 2,
            Enabled = true,
            Intensity = 1,
            Size = 24
        },
        Lighting = {
            ClockTime = 12.3,
            FogEnd = 1E+05,
            FogStart = 0,
            EnvironmentDiffuseScale = 1,
            EnvironmentSpecularScale = 1,
            ExposureCompensation = 0,
            GeographicLatitude = 0,
            ShadowSoftness = 0.2,
            Brightness = 3,
            GlobalShadows = true,
            ColorShift_Bottom = Color3.new(0, 0, 0),
            FogColor = Color3.new(1, 1, 1),
            Ambient = Color3.new(0.129, 0.129, 0.129),
            OutdoorAmbient = Color3.new(0.275, 0.275, 0.275),
            ColorShift_Top = Color3.new(0, 0, 0)
        },
        Atmosphere = {
            Density = 0.262,
            Haze = 0,
            Glare = 0,
            Offset = 0.177,
            Color = Color3.new(0.78, 0.78, 0.78),
            Decay = Color3.new(0.416, 0.439, 0.49)
        },
        Terrain = {
            WaterTransparency = 0.3,
            WaterReflectance = 1,
            WaterWaveSpeed = 10,
            WaterWaveSize = 0.15,
            MaterialColors = {
                LeafyGrass = Color3.new(0.325, 0.537, 0.533),
                Rock = Color3.new(0.369, 0.388, 0.384),
                Basalt = Color3.new(0.086, 0.094, 0.071),
                Sand = Color3.new(0.482, 0.424, 0.314),
                Sandstone = Color3.new(0.529, 0.337, 0.263),
                Brick = Color3.new(0.498, 0.255, 0.157),
                Cobblestone = Color3.new(0.212, 0.2, 0.161),
                Glacier = Color3.new(0.678, 0.859, 0.957),
                Ground = Color3.new(0.325, 0.286, 0.176),
                Snow = Color3.new(1, 1, 1),
                WoodPlanks = Color3.new(0.545, 0.431, 0.306),
                Limestone = Color3.new(0.737, 0.596, 0.537),
                Slate = Color3.new(0.133, 0.122, 0),
                Grass = Color3.new(0.153, 0.463, 0.353),
                Salt = Color3.new(0.729, 0.722, 0.604),
                CrackedLava = Color3.new(0.31, 0.184, 0.063),
                Pavement = Color3.new(0.776, 0.773, 0.741),
                Concrete = Color3.new(0.557, 0.569, 0.416),
                Mud = Color3.new(0.106, 0.071, 0.051),
                Asphalt = Color3.new(0.416, 0.482, 0.369),
                Ice = Color3.new(0.455, 0.71, 0.831)
            },
            WaterColor = Color3.new(0.047, 0.329, 0.361)
        },
        Clouds = {
            Density = 0.033,
            Enabled = false,
            Cover = 1,
            Color = Color3.new(1, 1, 1)
        }
    }
}
