-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    {
        manaRegenRate = 0.33,
        castRange = 50,
        itemType = ItemType.WIZARD_STAFF,
        manaId = AbilityId.WIZARD_MANA,
        abilities = { AbilityId.LIGHTNING_STRIKE }
    },
    {
        manaRegenRate = 0.5,
        castRange = 55,
        itemType = ItemType.WIZARD_STAFF_2,
        manaId = AbilityId.WIZARD_MANA_2,
        abilities = { AbilityId.LIGHTNING_STRIKE },
        extraAbilities = { AbilityId.SHOCKWAVE }
    },
    {
        manaRegenRate = 0.6,
        castRange = 60,
        itemType = ItemType.WIZARD_STAFF_3,
        manaId = AbilityId.WIZARD_MANA_3,
        abilities = {
            AbilityId.LIGHTNING_STRIKE,
            AbilityId.LIGHTNING_STORM
        },
        extraAbilities = { AbilityId.SHOCKWAVE }
    }
}
local t2 = {
    {
        manaCost = 1,
        abilityType = AbilityId.LIGHTNING_STRIKE,
        imageId = BedwarsImageId.WIZARD_LIGHTNING_STRIKE
    },
    {
        manaCost = 1,
        abilityType = AbilityId.SHOCKWAVE,
        imageId = BedwarsImageId.WIZARD_SHOCKWAVE
    },
    {
        manaCost = 4,
        abilityType = AbilityId.LIGHTNING_STORM,
        imageId = BedwarsImageId.WIZARD_THUNDERSTORM
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "WizardUtil"
    end
})

self.__index = self

function self.new(...) -- line: 48
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 52
end

function self.isWizardStaff(_, p3) -- line: 54
    -- upvalues: t1 (copy)
    local v3

    for v4, v5 in t1 do
        local _ = v4 - 1

        if v5.itemType == p3 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    return not not v3
end

function self.getStaffs(_) -- line: 69
    -- upvalues: t1 (copy)
    local t6 = {}

    for v6, v7 in t1 do
        local _ = v6 - 1

        table.insert(t6, v7.itemType)
    end

    return t6
end

function self.getStaffAbilities(_, p6) -- line: 81
    -- upvalues: t1 (copy)
    local v8

    for v9, v10 in t1 do
        local _ = v9 - 1

        if v10.itemType == p6 == true then
            v8 = v10
            break
        end

        v8 = nil
    end

    if v8 ~= nil then
        v8 = v8.abilities
    end

    return v8
end

function self.getStaffExtraAbilities(_, p8) -- line: 101
    -- upvalues: t1 (copy)
    local v11

    for v12, v13 in t1 do
        local _ = v12 - 1

        if v13.itemType == p8 == true then
            v11 = v13
            break
        end

        v11 = nil
    end

    if v11 ~= nil then
        v11 = v11.extraAbilities
    end

    return v11
end

function self.getManaId(_, p10) -- line: 121
    -- upvalues: t1 (copy)
    local v14

    for v15, v16 in t1 do
        local _ = v15 - 1

        if v16.itemType == p10 == true then
            v14 = v16
            break
        end

        v14 = nil
    end

    if v14 ~= nil then
        v14 = v14.manaId
    end

    return v14
end

function self.getManaRegenRate(_, p12) -- line: 141
    -- upvalues: t1 (copy)
    local v17

    for v18, v19 in t1 do
        local _ = v18 - 1

        if v19.itemType == p12 == true then
            v17 = v19
            break
        end

        v17 = nil
    end

    if v17 ~= nil then
        v17 = v17.manaRegenRate
    end

    if v17 == nil then
        v17 = 0.2
    end

    return v17
end

function self.getManaIds(_) -- line: 165
    -- upvalues: t1 (copy)
    local t7 = {}

    for v20, v21 in t1 do
        local _ = v20 - 1

        table.insert(t7, v21.manaId)
    end

    return t7
end

function self.getAbilityImage(_, p15) -- line: 177
    -- upvalues: t2 (copy)
    local v22

    for v23, v24 in t2 do
        local _ = v23 - 1

        if v24.abilityType == p15 == true then
            v22 = v24
            break
        end

        v22 = nil
    end

    if v22 ~= nil then
        v22 = v22.imageId
    end

    return v22
end

function self.getAbilityCost(_, p17) -- line: 196
    -- upvalues: t2 (copy)
    local v25

    for v26, v27 in t2 do
        local _ = v26 - 1

        if v27.abilityType == p17 == true then
            v25 = v27
            break
        end

        v25 = nil
    end

    if v25 ~= nil then
        v25 = v25.manaCost
    end

    return v25
end

function self.hasAbility(_, p19, p20) -- line: 215
    -- upvalues: t1 (copy)
    local v28

    for v29, v30 in t1 do
        local _ = v29 - 1

        if v30.itemType == p19 == true then
            v28 = v30
            break
        end

        v28 = nil
    end

    local v31

    if v28 ~= nil then
        local abilities = v28.abilities

        v31 = table.find(abilities, p20) ~= nil
    else
        v31 = v28
    end

    if not v31 then
        local extraAbilities

        if v28 ~= nil then
            extraAbilities = v28.extraAbilities

            if extraAbilities ~= nil then
                extraAbilities = table.find(extraAbilities, p20) ~= nil
            end
        else
            extraAbilities = v28
        end

        v31 = extraAbilities
    end

    return not not v31
end

function self.getCastRange(_, p22) -- line: 253
    -- upvalues: t1 (copy)
    local v32

    for v33, v34 in t1 do
        local _ = v33 - 1

        if v34.itemType == p22 == true then
            v32 = v34
            break
        end

        v32 = nil
    end

    if v32 ~= nil then
        v32 = v32.castRange
    end

    if v32 == nil then
        v32 = 0
    end

    return v32
end

return {
    WizardStaffs = t1,
    WizardAbilities = t2,
    WizardUtil = self
}
