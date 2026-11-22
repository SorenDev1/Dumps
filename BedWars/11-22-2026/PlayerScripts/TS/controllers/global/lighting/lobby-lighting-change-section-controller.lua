-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local MathExtras = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MathExtras
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutBack = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutBack
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, _, Workspace = services.Lighting, services.Players, services.RunService, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "LobbyLightingChangeSectionController"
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
    -- upvalues: Lighting (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyLightingChangeSectionController"
    p1.environmentChangeSections = {}
    p1.isTouchingEnvironmentChangeSection = false
    p1.initialClockTime = Lighting.ClockTime
    p1.sunRayRef = Lighting:FindFirstChildOfClass("SunRaysEffect")

    local SunRaysEffect = Lighting:FindFirstChildOfClass("SunRaysEffect")

    p1.initialSunRayIntensity = if SunRaysEffect ~= nil then SunRaysEffect.Intensity else SunRaysEffect
    p1.darkColorCorrectionProperties = {
        TintColor = Color3.fromRGB(227, 196, 173)
    }
    p1.transitionTime = 10
    p1.nightClockTime = 18.6
end

function self.KnitStart(_) -- line: 49
    -- upvalues: PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
    end

    return nil
end

function self.setupEnvironmentChangeSections(p3) -- line: 107
    -- upvalues: default (copy), Players (copy), Workspace (copy)
    local v3 = Workspace:WaitForChild("Lobby", 10)

    if v3 ~= nil then
        v3 = v3:WaitForChild("LightingChangeSections", 3)
    end

    if not (if v3 == nil then v3 else v3:IsA("Folder")) then
        default.Warn("[LobbyLightingChangeSectionController] LightingChangeSections was not available.")

        return nil
    end

    local Children = v3:GetChildren()

    local function v4(p4) -- line: 122
        -- upvalues: p3 (copy), Players (copy)
        if not p4:IsA("Part") or not p4 then
            return nil
        end

        p4.Transparency = 1
        table.insert(p3.environmentChangeSections, p4)
        p4.Touched:Connect(function(p5) -- line: 135
            -- upvalues: p3 (copy), Players (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if not Character or p5 ~= Character then
                return nil
            end

            if not p3.isTouchingEnvironmentChangeSection then
                p3:setCurrentLightingSection(true)
            end
        end)
    end

    for v5, v6 in Children do
        v4(v6, v5 - 1, Children)
    end
end

function self.setCurrentLightingSection(p6, p7) -- line: 156
    -- upvalues: MathExtras (copy), OutBack (copy), Lighting (copy), default2 (copy)
    p6.isTouchingEnvironmentChangeSection = p7

    if p6.currentColorCorrectionTween then
        p6.currentColorCorrectionTween:Cancel()
    end

    p6:getColorCorrectionProperties()

    local ClockTime = Lighting.ClockTime

    if p7 then
        local _, nightClockTime = p6.darkColorCorrectionProperties, p6.nightClockTime

        p6.currentColorCorrectionTween = default2(p6.transitionTime, OutBack, function(p8) -- line: 171
            -- upvalues: p6 (copy), ClockTime (copy), nightClockTime (copy), MathExtras (copy), Lighting (copy)
            Lighting.ClockTime = MathExtras:lerp(ClockTime, nightClockTime, p8)

            local v7 = p6.sunRayRef and p6.initialSunRayIntensity

            if v7 ~= 0 and v7 == v7 and v7 then
                p6.sunRayRef.Intensity = MathExtras:lerp(p6.initialSunRayIntensity, 0, p8)
            end
        end, 0, 1)
    else
        local _, initialClockTime = p6.initialColorCorrectionProperties, p6.initialClockTime

        p6.currentColorCorrectionTween = default2(p6.transitionTime, OutBack, function(p9) -- line: 203
            -- upvalues: p6 (copy), ClockTime (copy), initialClockTime (copy), MathExtras (copy), Lighting (copy)
            Lighting.ClockTime = MathExtras:lerp(ClockTime, initialClockTime, p9)

            local v8 = p6.sunRayRef and p6.initialSunRayIntensity

            if v8 ~= 0 and v8 == v8 and v8 then
                p6.sunRayRef.Intensity = MathExtras:lerp(0, p6.initialSunRayIntensity, p9)
            end
        end, 0, 1)
    end
end

function self.getColorCorrectionRef(_) -- line: 231
    -- upvalues: make (copy), Lighting (copy)
    return Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or make("ColorCorrectionEffect", {
        Brightness = 0.05,
        Contrast = 0.1,
        Enabled = true,
        Saturation = 0.2,
        TintColor = Color3.fromRGB(255, 255, 255)
    })
end

function self.getColorCorrectionProperties(p11) -- line: 240
    local v9 = p11:getColorCorrectionRef()

    return {
        Brightness = v9.Brightness,
        Contrast = v9.Contrast,
        Enabled = v9.Enabled,
        Saturation = v9.Saturation,
        TintColor = v9.TintColor
    }
end

function self.setColorCorrectionProperties(p12, p13) -- line: 250
    local v10 = p12:getColorCorrectionRef()
    local Brightness = p13.Brightness

    if Brightness ~= 0 and Brightness == Brightness and Brightness then
        v10.Brightness = p13.Brightness
    end

    local Contrast = p13.Contrast

    if Contrast ~= 0 and Contrast == Contrast and Contrast then
        v10.Contrast = p13.Contrast
    end

    if p13.Enabled then
        v10.Enabled = p13.Enabled
    end

    local Saturation = p13.Saturation

    if Saturation ~= 0 and Saturation == Saturation and Saturation then
        v10.Saturation = p13.Saturation
    end

    if p13.TintColor then
        v10.TintColor = p13.TintColor
    end
end

KnitClient.CreateController(self.new())

return nil
