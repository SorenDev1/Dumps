-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, TweenService = services.Lighting, services.Players, services.TweenService
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "GrimReaperWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.GRIM_REAPER)
    p1.Name = "GrimReaperWinEffectController"
    p1.lightingMaid = Maid.new()
    p1.changedEnvironment = false
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: WinEffect (copy)
    WinEffect.KnitStart(p2)
end

function self.onWin(p3, _) -- line: 37
    -- upvalues: KnitClient2 (copy), Lighting (copy), Players (copy), TweenService (copy), images (copy)
    if p3.changedEnvironment then
        return
    end

    p3.changedEnvironment = true

    local v3 = TweenService:Create(Lighting, TweenInfo.new(1), {
        Brightness = 10,
        Ambient = Color3.fromRGB(189, 112, 217)
    })

    v3:Play()

    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere then
        TweenService:Create(Atmosphere, TweenInfo.new(1), {
            Glare = 0.3,
            Haze = 10,
            Color = Color3.fromRGB(231, 195, 197),
            Decay = Color3.fromRGB(135, 70, 156)
        }):Play()
        p3.lightingMaid:GiveTask(Atmosphere)
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if Character then
        KnitClient2.Controllers.ScreenShakeController:shake(Character, Vector3.new(0, -1, 0), {
            zMagnitude = 1,
            magnitude = 1,
            cycles = 30,
            duration = 2
        })
    end

    v3.Completed:Connect(function() -- line: 69
        -- upvalues: p3 (copy), KnitClient2 (copy), Lighting (copy), TweenService (copy), images (copy)
        TweenService:Create(Lighting, TweenInfo.new(1), {
            Brightness = 2,
            Ambient = Color3.fromRGB(112, 20, 232)
        }):Play()

        local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

        if Atmosphere then
            TweenService:Create(Atmosphere, TweenInfo.new(1), {
                Glare = 1,
                Haze = 2,
                Color = Color3.fromRGB(231, 195, 197),
                Decay = Color3.fromRGB(135, 70, 156)
            }):Play()
            p3.lightingMaid:GiveTask(Atmosphere)
        end

        local v4 = KnitClient2.Controllers.LightingController.skyModifier:addModifier(20, {
            CelestialBodiesShown = false,
            StarCount = 3000,
            SkyboxBk = images.environments.skyboxes.back_texture,
            SkyboxDn = images.environments.skyboxes.down_texture,
            SkyboxFt = images.environments.skyboxes.front_texture,
            SkyboxLf = images.environments.skyboxes.left_texture,
            SkyboxRt = images.environments.skyboxes.right_texture,
            SkyboxUp = images.environments.skyboxes.skybox_up_3
        })

        p3.lightingMaid:GiveTask(v4)
    end)
end

KnitClient.CreateController(self.new())

return nil
