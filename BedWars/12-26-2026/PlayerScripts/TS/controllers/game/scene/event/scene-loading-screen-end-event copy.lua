-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "SceneLoadingScreenStartEvent"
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
end

return {
    SceneLoadingScreenStartEvent = self
}
