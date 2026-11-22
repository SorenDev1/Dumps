-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util")
local areThereAnyMatchesInKitArrays, getActiveKits = v1.areThereAnyMatchesInKitArrays, v1.getActiveKits
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "KitItemShopFilter"
    end,
    __index = BedwarsShopFilter
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: BedwarsShopFilter (copy)
    BedwarsShopFilter.constructor(p1, ...)
end

function self.apply(p2, p3, p4) -- line: 25
    -- upvalues: getActiveKits (copy)
    local v4 = p2:getInvalidItemsForKits(getActiveKits(p3), p4, p3)
    local t4 = {}
    local n1 = 0

    for v5, v6 in p4 do
        local _ = v5 - 1

        if v4[v6] == nil == true then
            n1 += 1
            t4[n1] = v6
        end
    end

    return t4
end

function self.getInvalidItemsForKit(_, p6, p7) -- line: 45
    -- upvalues: BedwarsKit (copy)
    local t5 = {}

    local function v7(p8) -- line: 48
        -- upvalues: p6 (copy), BedwarsKit (copy)
        local v8 = #(p8.requiresKit or {}) ~= 0

        if v8 then
            local v9 = not p6

            if not v9 then
                local requiresKit = p8.requiresKit

                v9 = table.find(requiresKit, p6) == nil
            end

            v8 = v9
        end

        local ignoredByKit = p8.ignoredByKit

        if ignoredByKit then
            local ignoredByKit2 = p8.ignoredByKit
            local v10 = p6 or BedwarsKit.NONE

            ignoredByKit = table.find(ignoredByKit2, v10) ~= nil
        end

        return v8 or ignoredByKit
    end

    local t6 = {}
    local n2 = 0

    for v11, v12 in p7 do
        if v7(v12, v11 - 1, p7) == true then
            n2 += 1
            t6[n2] = v12
        end
    end

    for _, v13 in t6 do
        t5[v13] = true
    end

    return t5
end

function self.getInvalidItemsForKits(_, p10, p11, p12) -- line: 84
    -- upvalues: areThereAnyMatchesInKitArrays (copy)
    local t7 = {}

    local function v14(p13) -- line: 87
        -- upvalues: p10 (copy), p12 (copy), areThereAnyMatchesInKitArrays (copy)
        local v15 = p13.requiresKit or {}
        local v16 = #v15 ~= 0 and areThereAnyMatchesInKitArrays(p10, v15)
        local v17 = p13.ignoredByKit or {}
        local v18 = #v17 ~= 0 and areThereAnyMatchesInKitArrays(p10, v17)
        local ignoreAttribute = p13.ignoreAttribute

        if ignoreAttribute ~= "" then
            ignoreAttribute = ignoreAttribute and p12:GetAttribute(p13.ignoreAttribute)
        end

        if ignoreAttribute ~= 0 and ignoreAttribute == ignoreAttribute and ignoreAttribute ~= "" and ignoreAttribute then
            return true
        end

        local requireAttribute = p13.requireAttribute
        local Attribute
        local v19 = requireAttribute

        if requireAttribute == "" then
        elseif requireAttribute then
            Attribute = p12:GetAttribute(p13.requireAttribute)

            if Attribute == 0 then
                Attribute = false
            elseif Attribute ~= Attribute or Attribute == "" then
                Attribute = false
            end

            v19 = not Attribute
        end

        if v19 ~= "" and v19 then
            return true
        end

        local v20 = #v15 > 0
        local v21 = if v20 then not v16 else nil

        if not v20 or not v21 then
            if not (#v17 > 0) then
                v18 = false
            end
        else
            v18 = v21
        end

        return v18
    end

    local t8 = {}
    local n3 = 0

    for v22, v23 in p11 do
        if v14(v23, v22 - 1, p11) == true then
            n3 += 1
            t8[n3] = v23
        end
    end

    for _, v24 in t8 do
        t7[v24] = true
    end

    return t7
end

return {
    KitItemShopFilter = self,
    default = self.new()
}
