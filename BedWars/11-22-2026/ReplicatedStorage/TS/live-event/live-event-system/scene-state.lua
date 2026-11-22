-- https://lua.expert

local function deepCopyWithoutClasses(p1) -- line: 2
    -- upvalues: deepCopyWithoutClasses (copy)
    local t1 = {}

    for v1, v2 in pairs(p1) do
        if type(v2) == "table" and getmetatable(v2) == nil then
            t1[v1] = deepCopyWithoutClasses(v2)
        else
            t1[v1] = v2
        end
    end

    return t1
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SceneState"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3) -- line: 25
    p2.state = {}

    if p3 ~= 0 and p3 == p3 and p3 ~= "" and p3 then
        p2.state = p3
    end
end

function self.get(p4, p5) -- line: 31
    return p4.state[p5]
end

function self.getRaw(p6) -- line: 34
    -- upvalues: deepCopyWithoutClasses (copy)
    return (deepCopyWithoutClasses(p6.state))
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "WriteableSceneState"
    end,
    __index = self
})

self2.__index = self2

function self2.new(...) -- line: 48
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p7, p8) -- line: 52
    -- upvalues: self (copy)
    self.constructor(p7, p8)
end

function self2.set(p9, p10, p11) -- line: 55
    p9.state[p10] = p11
end

return {
    SceneState = self,
    WriteableSceneState = self2
}
