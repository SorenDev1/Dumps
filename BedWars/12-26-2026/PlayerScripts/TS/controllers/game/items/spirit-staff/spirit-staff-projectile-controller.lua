-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local SpiritSummonerProjectile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-projectiles").SpiritSummonerProjectile
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SpiritStaffProjectileController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "SpiritStaffProjectileController"
    p1.Client = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 35
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.SPIRIT_STAFF
end

function self.getProjectileSource(_, _) -- line: 38
    -- upvalues: KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), SpiritSummonerProjectile (copy), SummonedSpiritType (copy)
    local SpiritSummonerAffinity = Players.LocalPlayer:GetAttribute("SpiritSummonerAffinity")
    local ReadySummonedAttackSpirits = Players.LocalPlayer:GetAttribute("ReadySummonedAttackSpirits")

    if ReadySummonedAttackSpirits == nil then
        ReadySummonedAttackSpirits = 0
    end

    local ReadySummonedHealSpirits = Players.LocalPlayer:GetAttribute("ReadySummonedHealSpirits")

    if ReadySummonedHealSpirits == nil then
        ReadySummonedHealSpirits = 0
    end

    local v3 = SpiritSummonerProjectile[SummonedSpiritType.ATTACK]

    if SpiritSummonerAffinity == SummonedSpiritType.ATTACK and ReadySummonedAttackSpirits > 0 then
        v3 = SpiritSummonerProjectile[SummonedSpiritType.ATTACK]
    elseif SpiritSummonerAffinity == SummonedSpiritType.HEAL and ReadySummonedHealSpirits > 0 then
        v3 = SpiritSummonerProjectile[SummonedSpiritType.HEAL]
    elseif ReadySummonedAttackSpirits > 0 then
        v3 = SpiritSummonerProjectile[SummonedSpiritType.ATTACK]
    elseif ReadySummonedHealSpirits > 0 then
        v3 = SpiritSummonerProjectile[SummonedSpiritType.HEAL]
    end

    local uma = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Players.LocalPlayer)].uma

    if uma then
        local v5 = v3.projectileType(nil)

        if v5 == "heal_spirit" then
            v3.launchSound = { uma.healSpiritThrowSound }

            return v3
        end

        if v5 == "attack_spirit" then
            v3.launchSound = { uma.attackSpiritThrowSound }
        end
    end

    return v3
end

function self.onLaunch(p7, p8) -- line: 72
    -- upvalues: RuntimeLib (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy)
    local v6 = p7:getHandItem()
    local projectileHandler = p7.projectileHandler
    local v7 = p7:getProjectileSource(v6)
    local v8 = Maid.new()

    v8:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = v7.walkSpeedMultiplier
    }))
    RuntimeLib.Promise.defer(function() -- line: 81
        -- upvalues: p8 (copy), v6 (copy), projectileHandler (copy), v7 (copy), v8 (copy), KnitClient2 (copy)
        if p8() then
            KnitClient2.Controllers.ProjectileController:launchProjectile(v6.itemType, nil, projectileHandler, v6.tool, v7)
        end

        v8:DoCleaning()
    end)
end

function self.onStartCharging(_) -- line: 88
end

function self.onStopCharging(_) -- line: 90
end

function self.onStartReload(_, _) -- line: 92
end

KnitClient.CreateController(self.new())

return nil
