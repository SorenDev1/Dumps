-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ActiveModifier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ActiveModifier
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local HttpService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").HttpService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "LightingModifierGroup"
    end
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 22
    p1.lighting = p2
    p1.modifiers = {}
    p1.brightnessOffset = 0
    p1.exposureCompensationOffset = 0
    p1.baseBrightness = p2.Brightness
    p1.baseExposureCompensation = p2.ExposureCompensation
    p1:addModifier(0, p3)
end

function self.addModifier(p4, p5, p6) -- line: 31
    -- upvalues: ActiveModifier (copy), HttpService (copy)
    local v4 = HttpService:GenerateGUID(false)
    local v6 = ActiveModifier.new(p5, p6, v4, function() -- line: 33
        -- upvalues: p4 (copy)
        return p4:reconcileModifiers()
    end, function() -- line: 35
        -- upvalues: p4 (copy), v4 (copy)
        return p4:removeModifier(v4)
    end)

    p4.modifiers[v4] = v6
    p4:reconcileModifiers()

    return v6
end

function self.removeModifier(p7, p8) -- line: 42
    p7.modifiers[p8] = nil
    p7:reconcileModifiers()
end

function self.getModifiers(p9) -- line: 48
    return p9.modifiers
end

function self.setBrightnessOffset(p10, p11) -- line: 51
    p10.brightnessOffset = p11
    p10:reconcileModifiers()
end

function self.setExposureCompensationOffset(p12, p13) -- line: 55
    p12.exposureCompensationOffset = p13
    p12:reconcileModifiers()
end

function self.getBaseBrightness(p14) -- line: 59
    return p14.baseBrightness
end

function self.getBaseExposureCompensation(p15) -- line: 62
    return p15.baseExposureCompensation
end

function self.applyBrightnessOffset(p16, p17) -- line: 65
    p16.lighting.Brightness = p17 + p16.brightnessOffset
end

function self.reconcileModifiers(p18) -- line: 68
    -- upvalues: v1 (copy)
    local v7 = v1.values(p18.modifiers)

    local function v8(p19, p20) -- line: 70
        return p19:getPriority() > p20:getPriority()
    end

    table.sort(v7, v8)

    local t4 = {}

    for _, v9 in v7 do
        for _, v10 in v1.entries(v9:getProperties()) do
            local v11 = v10[1]
            local v12 = v10[2]

            if t4[v11] == nil then
                t4[v11] = v12
            end
        end
    end

    local Brightness = t4.Brightness

    p18.baseBrightness = if Brightness == nil then p18.lighting.Brightness else Brightness

    local ExposureCompensation = t4.ExposureCompensation

    p18.baseExposureCompensation = if ExposureCompensation == nil then p18.lighting.ExposureCompensation else ExposureCompensation
    t4.Brightness = p18.baseBrightness + p18.brightnessOffset
    t4.ExposureCompensation = p18.baseExposureCompensation + p18.exposureCompensationOffset

    for _, v13 in v1.entries(t4) do
        local v14 = v13[1]
        local v15 = v13[2]

        p18.lighting[v14] = v15
    end
end

return {
    LightingModifierGroup = self
}
