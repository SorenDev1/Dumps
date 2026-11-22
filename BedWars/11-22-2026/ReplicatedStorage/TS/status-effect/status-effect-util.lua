-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "StatusEffectUtil"
    end
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 18
end

function self.getAttributeName(_, p3) -- line: 20
    return "StatusEffect_" .. p3
end

function self.getAllActive(p4, p5) -- line: 23
    -- upvalues: v1 (copy), StatusEffectType (copy)
    local v4 = v1.values(StatusEffectType)
    local t4 = {}
    local n1 = 0

    for v5, v6 in v4 do
        local _ = v5 - 1
        local v7 = p4:getActive(p5, v6)

        if v7 ~= nil then
            n1 += 1
            t4[n1] = v7
        end
    end

    return t4
end

function self.getActive(p6, p7, p8) -- line: 41
    if not p6:isActive(p7, p8) then
        return nil
    end

    local v8 = p6:getAttributeName(p8)
    local Attribute = p7:GetAttribute(v8)
    local Attribute2 = p7:GetAttribute(v8 .. "_stacks")
    local Attribute3 = p7:GetAttribute(v8 .. "_extraNumbers")
    local t5 = {}

    if Attribute3 ~= nil then
        for v9, v10 in (string.split(Attribute3, ",")) do
            local _ = v9 - 1

            if v10 ~= nil and v10 ~= "" then
                local v11 = tonumber(v10)

                if v11 ~= nil then
                    table.insert(t5, v11)
                end
            end
        end
    end

    local Attribute4 = p7:GetAttribute(v8 .. "_extraBooleans")
    local t6 = {}

    if Attribute4 ~= nil then
        for v12, v13 in (string.split(Attribute4, ",")) do
            local _ = v12 - 1

            if v13 ~= nil and v13 ~= "" then
                table.insert(t6, v13 == "1")
            end
        end
    end

    return {
        statusEffect = p8,
        expireTime = if Attribute == -1 then nil else Attribute,
        stacks = Attribute2,
        extraNumbers = if #t5 > 0 then t5 else nil,
        extraBooleans = if #t6 > 0 then t6 else nil
    }
end

function self.isActive(p9, p10, p11) -- line: 88
    if p10 then
        return p10:GetAttribute(p9:getAttributeName(p11)) ~= nil
    end

    return false
end

function self.hasAnyActive(p12, p13, p14) -- line: 94
    for _, v15 in p14 do
        if p12:isActive(p13, v15) then
            return true
        end
    end

    return false
end

function self.getStacks(p15, p16, p17) -- line: 102
    local v16 = p15:getActive(p16, p17)

    if v16 ~= nil then
        v16 = v16.stacks
    end

    if v16 == nil then
        v16 = 0
    end

    return v16
end

function self.getStrengthLevel(p18, p19, p20) -- line: 114
    local n2 = 0
    local v17 = false

    repeat
        if v17 then
            n2 += 1
        else
            v17 = true
        end

        if not (n2 < #p20) then
            return 0
        end
    until p18:isActive(p19, p20[n2 + 1])

    return n2 + 1
end

function self.getEntityInstances(p21, p22) -- line: 134
    -- upvalues: EntityUtil (copy)
    local v18 = EntityUtil:getAliveEntityInstances()
    local t8 = {}
    local n3 = 0

    for v19, v20 in v18 do
        local _ = v19 - 1

        if p21:isActive(v20, p22) == true then
            n3 += 1
            t8[n3] = v20
        end
    end

    return t8
end

return {
    StatusEffectUtil = self
}
