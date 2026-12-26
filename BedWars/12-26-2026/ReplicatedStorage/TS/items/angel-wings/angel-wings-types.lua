-- https://lua.expert

local ReplicatedStorage = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DARK = 0
t1[0] = "DARK"
self.LIGHT = 1
t1[1] = "LIGHT"
self.CYAN = 2
t1[2] = "CYAN"

return {
    AngelWingsTypes = self,
    AngelWingsColors = {
        [self.DARK] = {
            neonColor = Color3.fromRGB(117, 47, 74),
            wingsDecalColor = Color3.fromRGB(80, 39, 126),
            EffectModel = ReplicatedStorage.Assets.Effects.DarkAngelWingsEffect,
            ExplosionEffect = ReplicatedStorage.Assets.Effects.AngelVoidExplosion
        },
        [self.LIGHT] = {
            neonColor = Color3.fromRGB(177, 157, 117),
            wingsDecalColor = Color3.fromRGB(255, 59, 41),
            EffectModel = ReplicatedStorage.Assets.Effects.LightAngelWingsEffect,
            ExplosionEffect = ReplicatedStorage.Assets.Effects.AngelLightExplosion
        },
        [self.CYAN] = {
            neonColor = Color3.fromRGB(30, 215, 232),
            wingsDecalColor = Color3.fromRGB(8, 40, 43),
            EffectModel = ReplicatedStorage.Assets.Effects.CyanAngelWingsEffect,
            ExplosionEffect = ReplicatedStorage.Assets.Effects.AngelLightExplosion
        }
    }
}
