-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "ProfileDataKeybindLoader"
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

function self.loadKeybinds(_) -- line: 18
    -- upvalues: RuntimeLib (copy), default (copy)
    local v3, v4 = RuntimeLib.try(function() -- line: 19
        -- upvalues: RuntimeLib (copy), default (copy)
        local v5 = default.Client:Get("RetrieveProfileDataKeybinds"):CallServer()

        if v5 then
            return RuntimeLib.TRY_RETURN, {
                {
                    keyboard = v5.keyboardKeybindDefinition,
                    gamepad = v5.gamepadKeybindDefinition
                }
            }
        end

        return RuntimeLib.TRY_RETURN, { nil }
    end, function() -- line: 28
        -- upvalues: RuntimeLib (copy)
        return RuntimeLib.TRY_RETURN, { nil }
    end)

    if v3 then
        return unpack(v4)
    end
end

return {
    ProfileDataKeybindLoader = self
}
