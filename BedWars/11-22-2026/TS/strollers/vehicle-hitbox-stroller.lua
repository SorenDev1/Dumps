-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out")
local Controller, Service = out.Controller, out.Service
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "VehicleHitboxStroller"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.onStart(_) -- line: 21
end

Reflect.defineMetadata(self, "identifier", "shared/strollers/vehicle-hitbox-stroller@VehicleHitboxStroller")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Service", Service, { {} })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    VehicleHitboxStroller = self
}
