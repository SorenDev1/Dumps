-- https://lua.expert

return {
    LobbyEnvironment = {
        Terrain = {
            WaterTransparency = 0.5,
            WaterReflectance = 1,
            WaterWaveSpeed = 15,
            WaterWaveSize = 0.15,
            MaterialColors = {
                LeafyGrass = Color3.new(0.325, 0.537, 0.533),
                Rock = Color3.new(0.725, 0.8, 0.616),
                Basalt = Color3.new(0.337, 0.29, 0.22),
                Sand = Color3.new(0.792, 0.635, 0.455),
                Sandstone = Color3.new(0.596, 0.384, 0.31),
                Brick = Color3.new(0.533, 0.329, 0.239),
                Cobblestone = Color3.new(0.278, 0.263, 0.212),
                Glacier = Color3.new(0.396, 0.69, 0.918),
                Ground = Color3.new(0.325, 0.286, 0.176),
                Snow = Color3.new(1, 1, 1),
                WoodPlanks = Color3.new(0.549, 0.431, 0.314),
                Limestone = Color3.new(0.314, 0.208, 0.184),
                Slate = Color3.new(0.239, 0.157, 0.137),
                Grass = Color3.new(0.153, 0.463, 0.353),
                Salt = Color3.new(0.776, 0.741, 0.71),
                CrackedLava = Color3.new(0.91, 0.576, 0.106),
                Pavement = Color3.new(0.58, 0.58, 0.549),
                Concrete = Color3.new(0.329, 0.259, 0.165),
                Mud = Color3.new(0.49, 0.443, 0.392),
                Asphalt = Color3.new(0.451, 0.482, 0.42),
                Ice = Color3.new(0.753, 0.945, 1)
            },
            WaterColor = Color3.new(0.431, 0.631, 0.718)
        },
        SunRaysEffect = {
            Enabled = true,
            Spread = 0.1,
            Intensity = 0.04
        },
        DepthOfFieldEffect = {
            Enabled = true,
            FarIntensity = 0.21,
            FocusDistance = 0.05,
            InFocusRadius = 250,
            NearIntensity = 0.75
        },
        Sky = {
            StarCount = 5000,
            SkyboxUp = "rbxassetid://8139676647",
            MoonTextureId = "rbxassetid://8139665943",
            SkyboxBk = "rbxassetid://8139677359",
            CelestialBodiesShown = true,
            SkyboxDn = "rbxassetid://8139677253",
            SkyboxLf = "rbxassetid://8139676988",
            SunTextureId = "rbxassetid://6196665106",
            SunAngularSize = 11,
            SkyboxFt = "rbxassetid://8139677111",
            SkyboxRt = "rbxassetid://8139676842",
            MoonAngularSize = 30
        },
        ColorCorrectionEffect = {
            Enabled = true,
            Saturation = 0.2,
            Contrast = 0.1,
            Brightness = 0.02,
            TintColor = Color3.new(1, 1, 1)
        },
        Atmosphere = {
            Density = 0.356,
            Haze = 1.5,
            Glare = 0,
            Offset = 0.924,
            Color = Color3.new(0.584, 0.773, 0.933),
            Decay = Color3.new(0.361, 0.235, 0.051)
        },
        BloomEffect = {
            Threshold = 1.7,
            Enabled = true,
            Intensity = 1,
            Size = 1
        },
        Lighting = {
            ClockTime = 11.8,
            FogEnd = 2000,
            FogStart = 0,
            EnvironmentDiffuseScale = 0.194,
            EnvironmentSpecularScale = 0.495,
            ExposureCompensation = 0,
            GeographicLatitude = 201,
            ShadowSoftness = 0.1,
            Brightness = 3,
            GlobalShadows = true,
            ColorShift_Bottom = Color3.new(0, 0, 0),
            FogColor = Color3.new(0.71, 0.776, 0.988),
            Ambient = Color3.new(0.647, 0.671, 1),
            OutdoorAmbient = Color3.new(0.576, 0.58, 0.561),
            ColorShift_Top = Color3.new(0.851, 0.949, 1)
        },
        Clouds = {
            Density = 0.7,
            Enabled = true,
            Cover = 0.5,
            Color = Color3.new(1, 1, 1)
        }
    }
}
