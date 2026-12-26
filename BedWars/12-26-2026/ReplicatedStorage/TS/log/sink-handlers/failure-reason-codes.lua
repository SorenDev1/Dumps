-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MinLogLevelNotMet = 0
t1[0] = "MinLogLevelNotMet"
self.MaxLogLevelNotMet = 1
t1[1] = "MaxLogLevelNotMet"
self.InvalidEnvironment = 2
t1[2] = "InvalidEnvironment"
self.SampleRate = 3
t1[3] = "SampleRate"
self.LackPermissions = 4
t1[4] = "LackPermissions"
self.Spam = 5
t1[5] = "Spam"

return {
    FailureReasonCodes = self
}
