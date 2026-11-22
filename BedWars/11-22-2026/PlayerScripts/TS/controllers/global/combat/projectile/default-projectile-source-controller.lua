-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local TripleShotUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "triple-shot", "triple-shot-util").TripleShotUtil
local WizardUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "wizard", "wizard-util").WizardUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ProjectileSourceController = RuntimeLib.import(script, script.Parent, "projectile-source-controller").ProjectileSourceController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "DefaultProjectileSourceController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "DefaultProjectileSourceController"
end

function self.isRelevantItem(_, p3) -- line: 29
    -- upvalues: Players (copy), TripleShotUtil (copy), WizardUtil (copy), getItemMeta (copy), ItemType (copy)
    if p3.itemType == ItemType.LASSO
        or p3.itemType == ItemType.BLUNDERBUSS
        or WizardUtil:isWizardStaff(p3.itemType)
        or p3.itemType == ItemType.FISHING_ROD
        or p3.itemType == ItemType.VACUUM
        or p3.itemType == ItemType.FEATHER_BOW
        or TripleShotUtil.isTripleShot(p3.itemType, Players.LocalPlayer)
        or p3.itemType == ItemType.SPEAR
        or p3.itemType == ItemType.SAND_SPEAR
        or p3.itemType == ItemType.HARPOON then
        return false
    end

    local v3 = getItemMeta(p3.itemType)

    return v3.projectileSource ~= nil and not v3.projectileSource.multiShot
end

function self.onStartCharging(_) -- line: 74
end

function self.onStopCharging(_) -- line: 76
end

function self.onMaxCharge(_) -- line: 78
end

function self.onLaunch(_) -- line: 80
end

function self.onStartReload(_) -- line: 82
end

return {
    DefaultProjectileSourceController = KnitClient.CreateController(self.new())
}
