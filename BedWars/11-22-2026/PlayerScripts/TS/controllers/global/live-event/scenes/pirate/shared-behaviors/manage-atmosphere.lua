-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, GroupModifierBehavior, ModifierGroup = out.DeviceUtil, out.GameQueryUtil, out.GroupModifierBehavior, out.ModifierGroup
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, InQuart, Linear, OutQuad = v1.InQuad, v1.InQuart, v1.Linear, v1.OutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local useEffect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src", "Runtime").useEffect
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Workspace = services.Lighting, services.Workspace
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lighting", "default-lighting-constants")
local DefaultAtmosphereProperties, DefaultLightingProperties = v2.DefaultAtmosphereProperties, v2.DefaultLightingProperties
local rain = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "rain")
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v3 = Random.new()
local v4, v5

return {
    ManageAtmosphereBehavior = {
        name = "Manage Atmosphere",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 34
            -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), GroupModifierBehavior (copy), ModifierGroup (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), InQuart (copy), Linear (copy), OutQuad (copy), make (copy), src (copy), useEffect (copy), Lighting (copy), Workspace (copy), DefaultAtmosphereProperties (copy), DefaultLightingProperties (copy), rain (copy), PirateSceneTimestamps (copy), GameSound (copy), images (copy), v3 (copy), v4 (ref), v5 (ref)
            local v6 = p1.chainInfo ~= nil and p1.chainInfo.stageInChain > 0

            if not v4 then
                v4 = if DeviceUtil.isHoarceKat() then ModifierGroup.new(Lighting:FindFirstChildOfClass("Atmosphere") or make("Atmosphere", {
                    Parent = Lighting
                }), {
                    baseProperties = {
                        Density = 0.25,
                        Offset = 0,
                        Glare = 0,
                        Haze = 0,
                        Color = Color3.fromRGB(198, 198, 198),
                        Decay = Color3.fromRGB(104, 112, 124)
                    },
                    behavior = GroupModifierBehavior.Merge
                }) else KnitClient.Controllers.LightingController:getAtmosphereModifier()
            end

            if not v5 then
                v5 = if DeviceUtil.isHoarceKat() then ModifierGroup.new(Lighting, {
                    baseProperties = {
                        Brightness = 2,
                        EnvironmentDiffuseScale = 0.1,
                        EnvironmentSpecularScale = 0.1,
                        GlobalShadows = true,
                        ShadowSoftness = 0.2,
                        ClockTime = 14,
                        GeographicLatitude = -7,
                        ExposureCompensation = 0.05,
                        Ambient = Color3.fromRGB(89, 60, 86),
                        ColorShift_Bottom = Color3.fromRGB(0, 0, 0),
                        ColorShift_Top = Color3.fromRGB(117, 57, 57),
                        OutdoorAmbient = Color3.fromRGB(216, 191, 161)
                    },
                    behavior = GroupModifierBehavior.Merge
                }) else KnitClient.Controllers.LightingController.lightingModifier
            end

            local v8 = if v6 == true then 1 else math.clamp(math.floor(InQuart(p1.elapsedEventTime, 0, 1, p1.totalLength) * 10000) / 10000, 0, 1)

            if v6 and p1.elapsedEventTime > PirateSceneTimestamps.HouseExplodes then
                v8 = if p1.elapsedEventTime < PirateSceneTimestamps.CelebrationEnds + 0 then math.clamp(InQuad(p1.elapsedEventTime - PirateSceneTimestamps.HouseExplodes, 1, -1, PirateSceneTimestamps.CelebrationEnds - PirateSceneTimestamps.HouseExplodes), 0, 1) else math.clamp(InQuad(p1.elapsedEventTime - PirateSceneTimestamps.CelebrationEnds + 0, 0, 1, 2), 0, 1)
            end

            if p2:get("atmosphereModifier") then
                if v6 == true or p1.elapsedEventTime > p1.totalLength * 0.5 then
                    p2:get("atmosphereModifier"):setProperties({
                        Density = Linear(v8, DefaultAtmosphereProperties.Density, 0.35 - DefaultAtmosphereProperties.Density, 1),
                        Color = DefaultAtmosphereProperties.Color:Lerp(Color3.fromRGB(52, 70, 66), v8),
                        Haze = Linear(v8, DefaultAtmosphereProperties.Haze, 10 - DefaultAtmosphereProperties.Haze, 1)
                    })
                end
            else
                local v13 = v4

                p2:set("atmosphereModifier", v13:addModifier(100, {}))
            end

            if p2:get("lightingModifier") then
                p2:get("lightingModifier"):setProperties({
                    Ambient = DefaultLightingProperties.Ambient:Lerp(Color3.fromRGB(47, 60, 85), v8),
                    ColorShift_Top = DefaultLightingProperties.ColorShift_Top:Lerp(Color3.fromRGB(0, 0, 0), v8),
                    OutdoorAmbient = DefaultLightingProperties.OutdoorAmbient:Lerp(Color3.fromRGB(88, 112, 117), v8),
                    ClockTime = Linear(v8, DefaultLightingProperties.ClockTime, 10 - DefaultLightingProperties.ClockTime, 1),
                    Brightness = Linear(v8, DefaultLightingProperties.Brightness, 1 - DefaultLightingProperties.Brightness, 1)
                })
            else
                local v14 = v5

                p2:set("lightingModifier", v14:addModifier(100, {}))
            end

            local rainEnabled = p2:get("rainEnabled")
            local v15

            if v6 == true or p1.elapsedEventTime > p1.totalLength * 0.7 then
                if rainEnabled == true then
                    v15 = rainEnabled
                else
                    rain:Enable()
                    rain:SetIntensityRatio(0.2)
                    rain:SetTransparency(0.8)
                    rain:SetStraightTexture(images.environments.weather.rain.rain_straight_texture)
                    rain:SetSplashTexture(images.environments.weather.rain.rain_splash_texture)
                    rain:SetDirection((Vector3.new(0.1, -1, 0)))
                    rain:SetSoundId("")
                    rain:SetSize(1)

                    local __RainEmitter = Workspace.CurrentCamera:FindFirstChild("__RainEmitter")

                    if __RainEmitter then
                        GameQueryUtil:setQueryIgnored(__RainEmitter, true)
                    end

                    v15 = true
                    p2:set("rainEnabled", true)
                end
            else
                p2:set("rainEnabled", nil)
            end

            if v15 == nil then
                rain:Disable()
            end

            if p2:get("thunderLightningModifier") then
                if v6 == true or p1.elapsedEventTime > p1.totalLength * 0.8 then
                    local nextThunder = p2:get("nextThunder")

                    if nextThunder ~= 0 and nextThunder == nextThunder and nextThunder then
                        if not (not (nextThunder < os.clock()) or p1.elapsedEventTime < PirateSceneTimestamps.CelebrationEnds and p1.elapsedEventTime > PirateSceneTimestamps.CelebrationStarts and v6) then
                            p2:set("nextThunder", os.clock() + v3:NextNumber(7, 15))

                            local thunderLightningModifier = p2:get("thunderLightningModifier")

                            task.spawn(function() -- line: 138
                                -- upvalues: thunderLightningModifier (copy), AudioManager (copy), GameSound (copy), v3 (copy)
                                AudioManager:playAudio(GameSound.PIRATE_EVENT_THUNDER)

                                local v16 = v3:NextInteger(1, 3)
                                local n1 = 0
                                local v17 = false

                                while true do
                                    if v17 then
                                        n1 += 1
                                    else
                                        v17 = true
                                    end

                                    if not (n1 < v16) then
                                        break
                                    end

                                    task.wait(v3:NextNumber(0.05, 0.3))

                                    if thunderLightningModifier ~= nil then
                                        thunderLightningModifier:setProperties({
                                            Brightness = 4 + v3:NextNumber(0, 3)
                                        })
                                    end

                                    task.wait(v3:NextNumber(0.05, 0.3))

                                    if thunderLightningModifier ~= nil then
                                        thunderLightningModifier:setProperties({})
                                    end
                                end
                            end)
                        end
                    else
                        p2:set("nextThunder", os.clock() + v3:NextNumber(7, 15))
                    end
                end
            else
                local v18 = v5

                p2:set("thunderLightningModifier", v18:addModifier(200, {}))
            end

            src.portal(Workspace.Terrain, function() -- line: 170
                -- upvalues: p1 (copy), v6 (copy), OutQuad (copy), src (copy), useEffect (copy)
                local v19 = src.useInstance(function(p4) -- line: 171
                    local Clouds = Instance.new("Clouds")

                    p4.clouds = Clouds

                    return Clouds
                end)
                local v20 = if v6 == true then 1 else math.floor(OutQuad(p1.elapsedEventTime, 0, 1, p1.totalLength) * 100) / 100

                useEffect(function() -- line: 177
                    -- upvalues: v19 (copy), v20 (copy)
                    v19.clouds.Cover = v20 * 0.8
                    v19.clouds.Density = v20
                    v19.clouds.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(15, 25, 36), v20)
                end, v20)
            end)
        end
    }
}
