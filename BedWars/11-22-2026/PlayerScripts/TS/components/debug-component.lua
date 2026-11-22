-- https://lua.expert

local IS_DEV = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "shared-constants").IS_DEV
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "DebugPartComponent"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_, p2) -- line: 17
    -- upvalues: IS_DEV (copy)
    if not p2:IsA("BasePart") then
        error("Any instance with DebugPart tag must be a BasePart")
    end

    p2.CanCollide = false
    p2.Transparency = IS_DEV and 0.5 or 1
end

function self.Destroy(_) -- line: 24
end

self.Tag = "DebugPart"

return self
