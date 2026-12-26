-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")

local function deepCopyWithoutClasses(p1) -- line: 5
    -- upvalues: deepCopyWithoutClasses (copy)
    local t1 = {}

    for v2, v3 in pairs(p1) do
        if type(v3) == "table" and getmetatable(v3) == nil then
            t1[v2] = deepCopyWithoutClasses(v3)
        else
            t1[v2] = v3
        end
    end

    return t1
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SimpleStateObject"
    end
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2, p3, p4) -- line: 28
    -- upvalues: signal (copy)
    if p4 ~= nil then
        p2.dontDeepCopy = p4
    else
        p2.dontDeepCopy = false
    end

    p2.changed = signal.new()
    p2.state = p3
end

function self.set(p5, p6, p7) -- line: 36
    -- upvalues: v1 (copy), deepCopyWithoutClasses (copy)
    local v6 = if p5.dontDeepCopy then v1.copy(p5.state) else deepCopyWithoutClasses(p5.state)

    table.freeze(v6)

    local v7 = if p5.dontDeepCopy then v1.copy(p5.state) else deepCopyWithoutClasses(p5.state)

    v7[p6] = p7
    table.freeze(v7)
    p5.state = v7
    p5.changed:Fire(v7, v6)
end

function self.getState(p8) -- line: 45
    return p8.state
end

function self.copy(p9) -- line: 48
    -- upvalues: deepCopyWithoutClasses (copy)
    return (deepCopyWithoutClasses(p9.state))
end

return {
    SimpleStateObject = self
}
