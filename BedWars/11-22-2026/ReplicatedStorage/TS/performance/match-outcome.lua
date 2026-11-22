-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.WIN = "win"
t1.win = "WIN"
self.LOSS = "loss"
t1.loss = "LOSS"

return {
    MatchOutcome = self
}
