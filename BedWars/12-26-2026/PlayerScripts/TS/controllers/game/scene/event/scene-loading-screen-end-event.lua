-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "SceneLoadingScreenEndEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 14
    p1.activeLoadingScreen = p2
    p1.sceneActivatedFrom = p3
    p1.endAnimationSec = 0.3
end

function self.setEndAnimationLength(p4, p5) -- line: 19
    p4.endAnimationSec = p5
end

return {
    SceneLoadingScreenEndEvent = self
}
