-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.None = "None"
t1.None = "None"
self.Night = "Night"
t1.Night = "Night"
self.Winter = "Winter"
t1.Winter = "Winter"
self.Rain = "Rain"
t1.Rain = "Rain"
self.Desert = "Desert"
t1.Desert = "Desert"
self.Forest = "Forest"
t1.Forest = "Forest"
self.Cave = "Cave"
t1.Cave = "Cave"
self.VoidSky = "Void Sky"
t1["Void Sky"] = "VoidSky"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.Heal = 0
t4[0] = "Heal"
self2.Shield = 1
t4[1] = "Shield"
self2.Speed = 2
t4[2] = "Speed"
self2.Dizzy = 3
t4[3] = "Dizzy"

return {
    EnvironmentPreset = self,
    ForestEnvironmentMushroomType = self2
}
