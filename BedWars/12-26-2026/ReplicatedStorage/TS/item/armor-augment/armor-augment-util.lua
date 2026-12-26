-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BLOCKING_AUGMENT = "blocking_augment"
t1.blocking_augment = "BLOCKING_AUGMENT"
self.ABSORBING_AUGMENT = "absorbing_augment"
t1.absorbing_augment = "ABSORBING_AUGMENT"

return {
    AugmentName = self
}
