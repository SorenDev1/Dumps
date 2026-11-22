-- https://lua.expert

local AchievementId = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = "None"
t1.None = "NONE"

local t4 = {}

for v2, v3 in AchievementId do
    t4[v2] = v3
end

for v4, v5 in self do
    t4[v4] = v5
end

return {
    BadgeType = t4
}
