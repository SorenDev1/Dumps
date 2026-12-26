-- https://lua.expert

local EventType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BATTLEPASS = "battlepass"
t1.battlepass = "BATTLEPASS"
self.BEDCOIN = "bedcoin"
t1.bedcoin = "BEDCOIN"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

for v4, v5 in EventType do
    t4[v4] = v5
end

return {
    MissionGenerator = t4
}
