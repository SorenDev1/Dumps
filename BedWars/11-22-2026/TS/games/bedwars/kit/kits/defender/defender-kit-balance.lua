-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CpsConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-constants").CpsConstants
local t1 = {
    DefenseBlockDiscount = 0.2,
    ScannerRefundMultiplier = 0.5,
    ScannerResourceProgressScale = 1600,
    ScannerWoolPlaceResourceAmount = 1,
    ScannerUpgradeBlockCount = 4,
    ScannerNearbyUpgradeRadius = 1,
    ScannerActionRange = 6 * BLOCK_SIZE,
    ScannerActionCooldown = 1 / CpsConstants.BLOCK_PLACE_CPS,
    ScannerBlockUpgradeOrder = {
        ItemType.WOOL_WHITE,
        ItemType.STONE_BRICK,
        ItemType.OBSIDIAN
    },
    BedDefenseSchematics = {
        ItemType.WOOL_WHITE,
        ItemType.WOOL_WHITE,
        ItemType.WOOL_WHITE
    },
    BlockCreationTime = 2
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.PLACE = "place"
t2.place = "PLACE"
self.REFUND = "refund"
t2.refund = "REFUND"
self.UPGRADE = "upgrade"
t2.upgrade = "UPGRADE"

local t6 = {
    self.PLACE,
    self.UPGRADE,
    self.REFUND
}
local t5 = {
    ScannerModes = t6
}

function t5.getNextMode(p1) -- line: 52
    -- upvalues: self (copy), t6 (copy)
    return t6[((if p1 == nil then -1 else (table.find(t6, p1) or 0) - 1) + 1) % #t6 + 1] or self.PLACE
end

function t5.getModeTitle(p2) -- line: 65
    -- upvalues: self (copy)
    if p2 == self.REFUND then
        return "Refund"
    end

    if p2 == self.UPGRADE then
        return "Upgrade"
    end

    if p2 == self.PLACE then
    end

    return "Place"
end

function t5.getModeIcon(p3) -- line: 80
    -- upvalues: getItemMeta (copy), ItemType (copy), self (copy)
    if p3 == self.REFUND then
        return getItemMeta(ItemType.IRON).image
    end

    if p3 == self.UPGRADE then
        return getItemMeta(ItemType.TINKERS_WRENCH).image
    end

    if p3 == self.PLACE then
    end

    return getItemMeta(ItemType.DEFENSE_SCANNER).image
end

function t5.getShopBlockType(p4) -- line: 95
    -- upvalues: getItemMeta (copy), ItemType (copy)
    local block = getItemMeta(p4).block

    if block ~= nil then
        block = block.wool
    end

    if block then
        return ItemType.WOOL_WHITE
    end

    return p4
end

function t5.getRefundCurrency(_, p6) -- line: 103
    return p6
end

function t5.getScaledRefundValue(p7, p8) -- line: 107
    -- upvalues: t1 (copy)
    if p8 <= 0 then
        return 0
    end

    return (math.floor(p7 * t1.ScannerRefundMultiplier * t1.ScannerResourceProgressScale / p8))
end

function t5.getRefundAmount(p9, p10) -- line: 114
    -- upvalues: t1 (copy)
    if p10 <= 0 then
        return 0
    end

    return (math.floor((p9 + p10) / t1.ScannerResourceProgressScale))
end

function t5.getNextRefundProgress(p11, p12) -- line: 121
    -- upvalues: t1 (copy)
    if p12 <= 0 then
        return p11
    end

    return (p11 + p12) % t1.ScannerResourceProgressScale
end

function t5.getRefundProgress(p13, p14) -- line: 128
    -- upvalues: t1 (copy)
    local ScannerResourceProgressScale = t1.ScannerResourceProgressScale

    if not (p14 > 0) then
        local v5 = 0

        return {
            current = p13,
            required = ScannerResourceProgressScale,
            blocksUntilNextRefund = v5
        }
    end

    return {
        current = p13,
        required = ScannerResourceProgressScale,
        blocksUntilNextRefund = math.max(1, (math.ceil((ScannerResourceProgressScale - p13) / p14)))
    }
end

function t5.getScaledPlacementValue(p15, p16, p17) -- line: 138
    -- upvalues: t1 (copy)
    if p15 <= 0 then
        return 0
    end

    return (math.floor(p16 * p17 * t1.ScannerResourceProgressScale / p15))
end

function t5.getPlacementBlockCount(p18, p19) -- line: 145
    -- upvalues: t1 (copy)
    if p19 <= 0 then
        return 0
    end

    return (math.floor((p18 + p19) / t1.ScannerResourceProgressScale))
end

function t5.getNextPlacementProgress(p20, p21, p22) -- line: 152
    -- upvalues: t1 (copy)
    return (math.max(0, p20 + p21 - p22 * t1.ScannerResourceProgressScale))
end

function t5.getNextUpgradeBlockType(p23) -- line: 156
    -- upvalues: getItemMeta (copy), ItemType (copy), t1 (copy)
    local block = getItemMeta(p23).block

    if block ~= nil then
        block = block.wool
    end

    local v11 = if block then ItemType.WOOL_WHITE else p23
    local v12 = (table.find(t1.ScannerBlockUpgradeOrder, v11) or 0) - 1

    return if not (v12 < 0) and not (#t1.ScannerBlockUpgradeOrder - 1 <= v12) then t1.ScannerBlockUpgradeOrder[v12 + 1 + 1] else nil
end

return {
    DefenderKitBalance = t1,
    DefenderScannerMode = self,
    DefenderScannerUtil = t5,
    DefenderSchematicColors = {
        normal = Color3.fromRGB(69, 112, 179),
        click = Color3.fromRGB(204, 105, 15),
        error = Color3.fromRGB(183, 27, 42)
    }
}
