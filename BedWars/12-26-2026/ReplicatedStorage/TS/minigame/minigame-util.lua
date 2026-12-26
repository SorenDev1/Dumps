-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "MinigameUtil"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 16
end

function self.getMinigameTeamIdByPlayer(_, p3) -- line: 18
    return p3:GetAttribute("MinigameTeamId")
end

self.INFO_SCREEN_DURATION = 10
self.MINIGAME_COUNTDOWN = 10

return {
    MinigameUtil = self
}
