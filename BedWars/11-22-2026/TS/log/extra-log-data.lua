-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Namespace = "namespace"
t1.namespace = "Namespace"
self.MatchId = "matchId"
t1.matchId = "MatchId"
self.QueueType = "queueType"
t1.queueType = "QueueType"

return {
    UserIdLogDataProperty = "userId",
    extractExtraLogData = function(p1) -- extractExtraLogData | line: 37
        -- upvalues: v1 (copy), self (copy)
        local t4 = {}

        for v3, v4 in (v1.values(self)) do
            local _ = v3 - 1

            if p1[v4] ~= nil then
                t4[v4] = p1[v4]
            end
        end

        return t4
    end,
    ExtraLogDataProperties = self
}
