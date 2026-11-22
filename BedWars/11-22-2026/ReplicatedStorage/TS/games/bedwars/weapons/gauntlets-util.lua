-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BedWarsGauntlets = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").BedWarsGauntlets
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.JAB = 0
t1[0] = "JAB"
self.CROSS = 1
t1[1] = "CROSS"
self.HOOK = 2
t1[2] = "HOOK"
self.UPPERCUT = 3
t1[3] = "UPPERCUT"

local t4 = {
    self.JAB,
    self.CROSS,
    self.HOOK,
    self.UPPERCUT
}
local t5 = {
    [self.JAB] = {
        fpAnimation = AnimationType.GAUNTLETS_JAB_1ST,
        animation = AnimationType.GAUNTLETS_JAB,
        impactSound = {
            GameSound.GAUNTLETS_JAB_IMPACT_1,
            GameSound.GAUNTLETS_JAB_IMPACT_2,
            GameSound.GAUNTLETS_JAB_IMPACT_3,
            GameSound.GAUNTLETS_JAB_IMPACT_4
        },
        swingSound = {
            GameSound.GAUNTLETS_JAB_SWING_1,
            GameSound.GAUNTLETS_JAB_SWING_2,
            GameSound.GAUNTLETS_JAB_SWING_3,
            GameSound.GAUNTLETS_JAB_SWING_4
        }
    },
    [self.CROSS] = {
        fpAnimation = AnimationType.GAUNTLETS_CROSS_1ST,
        animation = AnimationType.GAUNTLETS_CROSS,
        impactSound = {
            GameSound.GAUNTLETS_CROSS_IMPACT_1,
            GameSound.GAUNTLETS_CROSS_IMPACT_2,
            GameSound.GAUNTLETS_CROSS_IMPACT_3,
            GameSound.GAUNTLETS_CROSS_IMPACT_4
        },
        swingSound = {
            GameSound.GAUNTLETS_CROSS_SWING_1,
            GameSound.GAUNTLETS_CROSS_SWING_2,
            GameSound.GAUNTLETS_CROSS_SWING_3,
            GameSound.GAUNTLETS_CROSS_SWING_4
        }
    },
    [self.HOOK] = {
        fpAnimation = AnimationType.GAUNTLETS_HOOK_1ST,
        animation = AnimationType.GAUNTLETS_HOOK,
        impactSound = {
            GameSound.GAUNTLETS_HOOK_IMPACT_1,
            GameSound.GAUNTLETS_HOOK_IMPACT_2,
            GameSound.GAUNTLETS_HOOK_IMPACT_3,
            GameSound.GAUNTLETS_HOOK_IMPACT_4
        },
        swingSound = {
            GameSound.GAUNTLETS_HOOK_SWING_1,
            GameSound.GAUNTLETS_HOOK_SWING_2,
            GameSound.GAUNTLETS_HOOK_SWING_3,
            GameSound.GAUNTLETS_HOOK_SWING_4
        }
    },
    [self.UPPERCUT] = {
        fpAnimation = AnimationType.GAUNTLETS_UPPERCUT_1ST,
        animation = AnimationType.GAUNTLETS_UPPERCUT,
        impactSound = {
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_1,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_2,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_3,
            GameSound.GAUNTLETS_UPPERCUT_IMPACT_4
        },
        swingSound = {
            GameSound.GAUNTLETS_UPPERCUT_SWING_1,
            GameSound.GAUNTLETS_UPPERCUT_SWING_2,
            GameSound.GAUNTLETS_UPPERCUT_SWING_3,
            GameSound.GAUNTLETS_UPPERCUT_SWING_4
        }
    }
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 80
        return "GauntletsUtil"
    end
})

self2.__index = self2

function self2.new(...) -- line: 85
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 89
end

function self2.isGauntlets(_, p3) -- line: 91
    -- upvalues: BedWarsGauntlets (copy)
    return table.find(BedWarsGauntlets, p3) ~= nil
end

function self2.hasGauntletsEquipped(_, p5, p6) -- line: 95
    -- upvalues: EntityUtil (copy), ItemType (copy), BedWarsGauntlets (copy)
    local v4 = EntityUtil:getEntity(p5)

    if not v4 then
        return false
    end

    local v5 = v4:getItemInHand()

    if not v5 then
        return false
    end

    if p6 then
        return v5.Name == ItemType.MYTHIC_GAUNTLETS
    end

    local Name = v5.Name

    return table.find(BedWarsGauntlets, Name) ~= nil
end

function self2.getAnimation(_, p8) -- line: 115
    -- upvalues: t4 (copy), t5 (copy)
    return t5[t4[(if p8 < 0 or #t4 <= p8 then 0 else p8) + 1]]
end

function self2.getGauntletsAttackSequence(_) -- line: 122
    -- upvalues: t4 (copy)
    return t4
end

function self2.getAttack(_, p11) -- line: 125
    -- upvalues: t4 (copy)
    if #t4 <= p11 or p11 < 0 then
        return t4[1]
    end

    return t4[p11 + 1]
end

function self2.getRegionInFrontOfPlayer(_, p13, p14, p15) -- line: 131
    -- upvalues: BlockEngine (copy), make (copy), Workspace (copy), BLOCK_SIZE (copy)
    if not p13.PrimaryPart then
        return nil
    end

    local v8 = 3.8 * BLOCK_SIZE
    local Humanoid = p13:FindFirstChild("Humanoid")
    local v9 = if Humanoid then Humanoid.HipHeight else 1.5
    local v10 = p14 + p15.Unit * (v8 / 2)
    local v11 = CFrame.new(v10, v10 + p15)
    local v15 = BlockEngine:getBlockPosition(v10 - Vector3.new(v8 / 1.5, math.max(3, v9) * 2, v8 / 1.5))
    local v19 = Vector3.new(v8 / 1.5, math.max(3, v9) * 2, v8 / 1.5)
    local v20 = Region3.new(v15, BlockEngine:getBlockPosition(v10 + v19))
    local v21 = make("Part", {
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Parent = Workspace,
        Size = v20.Size,
        CFrame = v11,
        Color = Color3.fromRGB(250, 99, 158)
    })

    task.delay(1, function() -- line: 162
        -- upvalues: v21 (copy)
        v21:Destroy()
    end)

    return v20
end

return {
    GAUNTLETS_CHARGE_TIME = 0.75,
    GAUNTLETS_ATTACK_COOLDOWN = 0.21,
    GAUNTLETS_COMBO_RESET_DELAY = 2,
    GAUNTLETS_MAX_COMBO = 20,
    GAUNTLETS_DAMAGE_RAMP_PERCENT = 2,
    MYTHIC_GAUNTLETS_BLOCK_DAMAGE = 15,
    LAST_GAUNTLETS_ATTACK = "LastGauntletsAttack",
    GAUNTLETS_ATTACK_INDEX = "GauntletsAttackIndex",
    GAUNTLETS_COMBO_TOTAL = "GauntletsComboTotal",
    LAST_CHARGED_GAUNTLETS_ATTACK = "LastChargedGauntletsAttack",
    GauntletsAttacks = self,
    GauntletsAttackSequence = t4,
    GauntletsAttackMeta = t5,
    GauntletsUtil = self2
}
