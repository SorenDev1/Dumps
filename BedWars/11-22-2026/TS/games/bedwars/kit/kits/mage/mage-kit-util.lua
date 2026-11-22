-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ICE = "ice"
t1.ice = "ICE"
self.FIRE = "fire"
t1.fire = "FIRE"
self.NATURE = "nature"
t1.nature = "NATURE"

local t4 = {}

function t4.getUnlockedMageElements(p1) -- line: 37
    -- upvalues: v1 (copy), EntityUtil (copy), self (copy)
    local v3 = EntityUtil:getEntity(p1)

    if v3 ~= nil then
        v3 = v3:getInstance()
    end

    if not v3 then
        return {}
    end

    local t5 = {}

    for _, v4 in v1.values(self) do
        local Attribute = p1:GetAttribute(v4)

        if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
            table.insert(t5, v4)
        end
    end

    return t5
end

function t4.hasUnlockedMageElement(p2, p3) -- line: 58
    -- upvalues: t4 (copy)
    local v5 = t4.getUnlockedMageElements(p2)

    return table.find(v5, p3) ~= nil
end

local t6

function t4.getMageStatusEffect(p4) -- line: 68
    -- upvalues: t6 (ref)
    return t6[p4].statusEffect
end

t6 = {
    BASE = {
        hatName = "MageHatBase",
        color = Color3.fromRGB(255, 227, 173),
        projectileSource = {
            fireDelaySec = 0.7,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 77
                return "mage_spell_base"
            end,
            launchSound = {
                GameSound.WHIM_CAST_BASE_1,
                GameSound.WHIM_CAST_BASE_2,
                GameSound.WHIM_CAST_BASE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        }
    },
    [self.NATURE] = {
        hatName = "MageHatNature",
        learnSound = GameSound.WHIM_LEARN_NATURE,
        icon = BedwarsImageId.LIFE_STEAL_ELEMENT,
        color = Color3.fromRGB(107, 214, 46),
        projectileSource = {
            fireDelaySec = 0.7,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 95
                return "mage_spell_nature"
            end,
            launchSound = {
                GameSound.WHIM_CAST_NATURE_1,
                GameSound.WHIM_CAST_NATURE_2,
                GameSound.WHIM_CAST_NATURE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        colorSequence = ColorSequence.new(Color3.fromRGB(150, 240, 122), Color3.fromRGB(79, 194, 46)),
        statusEffect = StatusEffectType.MAGE_NATURE_ELEMENT
    },
    [self.FIRE] = {
        hatName = "MageHatFire",
        learnSound = GameSound.WHIM_LEARN_FIRE,
        icon = BedwarsImageId.FIRE_ENCHANT,
        color = Color3.fromRGB(227, 110, 66),
        projectileSource = {
            fireDelaySec = 0.7,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 115
                return "mage_spell_fire"
            end,
            launchSound = {
                GameSound.WHIM_CAST_FIRE_1,
                GameSound.WHIM_CAST_FIRE_2,
                GameSound.WHIM_CAST_FIRE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        statusEffect = StatusEffectType.MAGE_FIRE_ELEMENT
    },
    [self.ICE] = {
        hatName = "MageHatIce",
        learnSound = GameSound.WHIM_LEARN_ICE,
        icon = BedwarsImageId.MAGE_ICE_ICON,
        color = Color3.fromRGB(61, 184, 237),
        projectileSource = {
            fireDelaySec = 0.7,
            maxStrengthChargeSec = 0.25,
            minStrengthScalar = 0.7692307692307692,
            projectileType = function() -- projectileType | line: 134
                return "mage_spell_ice"
            end,
            launchSound = {
                GameSound.WHIM_CAST_ICE_1,
                GameSound.WHIM_CAST_ICE_2,
                GameSound.WHIM_CAST_ICE_3
            },
            firstPerson = {
                fireAnimation = AnimationType.FP_USE_ITEM
            }
        },
        statusEffect = StatusEffectType.MAGE_ICE_ELEMENT
    }
}
t4.MageElementMeta = t6

local t7 = {}

function t4.changeMageKitAppearance(p5, p6, p7) -- line: 151
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), EntityUtil (copy), ItemType (copy), WeldUtil (copy), t6 (ref), t7 (copy)
    local v6 = t6[p7]
    local v7 = EntityUtil:getEntity(p5)

    if v7 ~= nil then
        v7 = v7:getHumanoid()
    end

    local v8 = t7[p6]

    if (if v8 == nil then v8 else v8.Name) ~= v6.hatName then
        if v8 ~= nil then
            v8:Destroy()
        end

        local v9 = ReplicatedStorage.Assets.Misc:FindFirstChild(v6.hatName)

        if v9 ~= nil then
            v9 = v9:Clone()
        end

        if v9 then
            t7[p6] = v9

            if v7 ~= nil then
                v7:AddAccessory(v9)
            end
        end

        WeldUtil:weldCharacterAccessories(p6)
    end

    for _, descendant in p6:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name == "MageNeon" or descendant.Name == "TomeText") then
            descendant.Color = v6.color
        end
    end

    local v10 = KnitClient.Controllers.ViewmodelController:getViewModel()

    if v10 ~= nil then
        v10 = v10:WaitForChild(ItemType.MAGE_SPELLBOOK, 1)
    end

    if not v10 then
        return
    end

    local Handle = v10:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("TomeText")
    end

    if Handle then
        Handle.Color = v6.color
    end
end

return {
    MAGE_ELEMENT_CYCLE_INDEX = "MageElementIndex",
    MAGE_MAX_MANA = 100,
    MAGE_SPELL_MANA_COST = 15,
    MAGE_MANA_REGEN_PER_SECOND = 5,
    MAGE_REGEN_DELAY_AFTER_FIRE_SECONDS = 2.5,
    MAGE_TOME_INTERACT_DISTANCE = 10,
    MageElement = self,
    MageKitUtil = t4
}
