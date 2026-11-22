-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "mage", "mage-kit-util")
local MAGE_ELEMENT_CYCLE_INDEX, MageKitUtil = v1.MAGE_ELEMENT_CYCLE_INDEX, v1.MageKitUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "MageSpellbookController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "MageSpellbookController"
    p1.Client = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 36
    -- upvalues: KnitClient (copy), Players (copy), BedwarsKit (copy), ItemType (copy)
    if p4.itemType == ItemType.MAGE_SPELLBOOK then
        return (KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.MAGE))
    end

    return false
end

function self.onEnable(p5, p6, p7) -- line: 39
    -- upvalues: Players (copy), ProjectileSourceController (copy), AnimationType (copy), GameAnimationUtil (copy)
    ProjectileSourceController.onEnable(p5, p6, p7)
    p5:setupYield(function() -- line: 41
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WIZARD_BALL_CAST, {})

        return function() -- line: 43
            -- upvalues: v4 (copy)
            if v4 ~= nil then
                v4:Stop()
            end
        end
    end)
end

function self.onDisable(p8) -- line: 51
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.onDisable(p8)
end

function self.getProjectileSource(p9, _) -- line: 54
    return p9:getNextElementProjectile()
end

function self.getNextElementProjectile(_) -- line: 57
    -- upvalues: Players (copy), BalanceFile (copy), MAGE_ELEMENT_CYCLE_INDEX (copy), MageKitUtil (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(MAGE_ELEMENT_CYCLE_INDEX)
    local v5 = BalanceFile.MAGE_ELEMENT_CYCLE[Attribute + 1]
    local v6 = MageKitUtil.getUnlockedMageElements(Players.LocalPlayer)

    if table.find(v6, v5) == nil then
        return MageKitUtil.MageElementMeta.BASE.projectileSource
    end

    return MageKitUtil.MageElementMeta[v5].projectileSource
end

function self.onStartCharging(_) -- line: 67
end

function self.onStopCharging(_) -- line: 69
end

function self.onLaunch(_, _) -- line: 71
end

function self.onStartReload(_, _) -- line: 73
end

KnitClient.CreateController(self.new())

return nil
