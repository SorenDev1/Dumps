-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BEGINNER = "beginner"
t1.beginner = "BEGINNER"

return {
    TutorialType = self
}
