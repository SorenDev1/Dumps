-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t1 = {
    r = {
        open = "<b><font color=\"rgb(255,0,0)\">",
        close = "</font></b>"
    },
    g = {
        open = "<b><font color=\"rgb(0,255,0)\">",
        close = "</font></b>"
    },
    b = {
        open = "<b><font color=\"rgb(255,0,0)\">",
        close = "</font></b>"
    },
    n = {
        open = "<b>",
        close = "</b>"
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "MarkupUtil"
    end
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 40
end

function self.transformMarkup(_, p3) -- line: 42
    -- upvalues: v1 (copy), t1 (copy)
    for v5, v6 in (v1.keys(t1)) do
        local _ = v5 - 1
        local v7 = t1[v6]

        p3 = string.gsub(p3, "%[" .. tostring(v6) .. "%]", v7.open)
        p3 = string.gsub(p3, "%[%/" .. tostring(v6) .. "%]", v7.close)
    end

    return p3
end

function self.removeMarkup(_, p5) -- line: 55
    -- upvalues: v1 (copy), t1 (copy)
    for v9, v10 in (v1.keys(t1)) do
        local _ = v9 - 1

        p5 = string.gsub(p5, "%[" .. tostring(v10) .. "%]", "")
        p5 = string.gsub(p5, "%[%/" .. tostring(v10) .. "%]", "")
    end

    return p5
end

return {
    MarkupUtil = self
}
