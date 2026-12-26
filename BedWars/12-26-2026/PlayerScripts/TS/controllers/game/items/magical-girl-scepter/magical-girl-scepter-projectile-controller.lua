-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemUpgradeTierAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").ItemUpgradeTierAttr
local MagicalGirlScepterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "magical-girl-scepter", "magical-girl-scepter-util").MagicalGirlScepterUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local MagicalGirlScepterProgressBar = RuntimeLib.import(script, script.Parent, "magical-girl-scepter-progress-bar").MagicalGirlScepterProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "MagicalGirlScepterProjectileController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "MagicalGirlScepterProjectileController"
    p1.Client = {}
    p1.chargeMaid = Maid.new()
    p1.overchargeStartTime = 0
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: KnitClient (copy), ProjectileSourceController (copy), ItemType (copy), GameSound (copy)
    ProjectileSourceController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HERO_MAGICAL_GIRL_SCEPTER, {
        sounds = {
            GameSound.HERO_SCEPTER_SHOT_1,
            GameSound.HERO_SCEPTER_SHOT_2,
            GameSound.HERO_SCEPTER_SHOT_3,
            GameSound.HERO_SCEPTER_SHOT_4,
            GameSound.HERO_SCEPTER_CHARGE,
            GameSound.SOLAR_FLARE_AFTERSHOCK_1,
            GameSound.SOLAR_FLARE_AFTERSHOCK_2,
            GameSound.SOLAR_FLARE_AFTERSHOCK_3,
            GameSound.SOLAR_FLARE_AFTERSHOCK_4,
            GameSound.SOLAR_FLARE_EXPLOSION
        }
    })
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.VILLAIN_MAGICAL_GIRL_SCEPTER, {
        sounds = {
            GameSound.VILLAIN_SCEPTER_SHOT_1,
            GameSound.VILLAIN_SCEPTER_SHOT_2,
            GameSound.VILLAIN_SCEPTER_SHOT_3,
            GameSound.VILLAIN_SCEPTER_SHOT_4,
            GameSound.VILLAIN_SCEPTER_CHARGE,
            GameSound.LUNAR_VENOM_TICK_1,
            GameSound.LUNAR_VENOM_TICK_2,
            GameSound.LUNAR_VENOM_TICK_3,
            GameSound.LUNAR_VENOM_TICK_4,
            GameSound.LUNAR_VENOM_INFECTION
        }
    })
end

function self.getProjectileSource(p3, p4) -- line: 53
    -- upvalues: getItemMeta (copy)
    local itemType = p4.itemType

    if p3:isDoneCharging() then
        local multiProjectileSource = getItemMeta(itemType).multiProjectileSource

        if multiProjectileSource ~= nil then
            multiProjectileSource = multiProjectileSource.hero_magical_girl_scepter_multi_projectile
        end

        if multiProjectileSource then
            return multiProjectileSource
        end

        local multiProjectileSource2 = getItemMeta(itemType).multiProjectileSource

        if multiProjectileSource2 ~= nil then
            multiProjectileSource2 = multiProjectileSource2.villain_magical_girl_scepter_multi_projectile
        end

        return multiProjectileSource2
    end

    local multiProjectileSource = getItemMeta(itemType).multiProjectileSource

    if multiProjectileSource ~= nil then
        multiProjectileSource = multiProjectileSource.hero_magical_girl_scepter_projectile
    end

    if multiProjectileSource then
        return multiProjectileSource
    end

    local multiProjectileSource2 = getItemMeta(itemType).multiProjectileSource

    if multiProjectileSource2 ~= nil then
        multiProjectileSource2 = multiProjectileSource2.villain_magical_girl_scepter_projectile
    end

    return multiProjectileSource2
end

function self.isRelevantItem(_, p6) -- line: 86
    -- upvalues: ItemType (copy)
    if p6.itemType == ItemType.HERO_MAGICAL_GIRL_SCEPTER then
        return true
    end

    return p6.itemType == ItemType.VILLAIN_MAGICAL_GIRL_SCEPTER
end

function self.onStartCharging(p7) -- line: 89
    -- upvalues: AudioManager (copy), Players (copy), ItemType (copy), GameSound (copy)
    local v3 = if p7:getHandItem().itemType == ItemType.HERO_MAGICAL_GIRL_SCEPTER then AudioManager:playAudio(GameSound.HERO_SCEPTER_CHARGE, {
        looped = true,
        parent = Players.LocalPlayer
    }) else AudioManager:playAudio(GameSound.VILLAIN_SCEPTER_CHARGE, {
        looped = true,
        parent = Players.LocalPlayer
    })

    p7.chargeMaid:GiveTask(v3)
    p7.overchargeStartTime = 0
end

function self.onStopCharging(p8) -- line: 106
    p8.chargeMaid:DoCleaning()
end

function self.isDoneCharging(p9) -- line: 109
    local v4 = p9:getChargeTime()

    if v4 == 0 then
        return true
    end

    if p9.overchargeStartTime == 0 then
        return false
    end

    return v4 <= tick() - p9.overchargeStartTime
end

function self.onLaunch(p10, p11) -- line: 113
    -- upvalues: RuntimeLib (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ItemUpgradeTierAttr (copy), MagicalGirlScepterUtil (copy), GetAttribute (copy)
    local v5 = p10:getChargeTime()
    local v6 = v5 == 0 or p10.overchargeStartTime ~= 0 and v5 <= tick() - p10.overchargeStartTime
    local _ = Players.LocalPlayer.Character

    if v6 then
        local v7 = p10:getHandItem()
        local v8 = p10:getProjectileSource(v7)
        local projectileHandler = p10.projectileHandler
        local v9 = GetAttribute(v7.tool, ItemUpgradeTierAttr)
        local v10 = v9 ~= 0 and v9 == v9 and v9 or 0
        local v11 = Maid.new()

        v11:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            blockSprint = true,
            moveSpeedMultiplier = v8.walkSpeedMultiplier
        }))

        local multiShotDelay = v8.multiShotDelay
        local v12, v13

        if multiShotDelay == 0 then
            v13 = false
        elseif multiShotDelay == multiShotDelay and multiShotDelay then
            v12 = multiShotDelay
            v13 = true
        else
            v13 = false
        end

        if not v13 then
            v12 = 0.1
        end

        local v14 = if v10 == MagicalGirlScepterUtil.TIERS.EXTRA_PROJECTILES_1 or v10 == MagicalGirlScepterUtil.TIERS.STACKING_EFFECTS then MagicalGirlScepterUtil.NUM_BASE_PROJECTILES + MagicalGirlScepterUtil.NUM_EXTRA_PROJECTILES_1 elseif v10 == MagicalGirlScepterUtil.TIERS.EXTRA_PROJECTILES_2 then MagicalGirlScepterUtil.NUM_BASE_PROJECTILES + MagicalGirlScepterUtil.NUM_EXTRA_PROJECTILES_2 else MagicalGirlScepterUtil.NUM_BASE_PROJECTILES

        RuntimeLib.Promise.defer(function() -- line: 152
            -- upvalues: p11 (copy), v7 (copy), v8 (copy), projectileHandler (copy), v11 (copy), v12 (ref), v14 (copy), KnitClient2 (copy)
            local n1 = 0
            local v15 = false

            while true do
                if v15 then
                    n1 += 1
                else
                    v15 = true
                end

                if not (n1 < v14 - 1) then
                    break
                end

                task.wait(v12)

                if p11() then
                    KnitClient2.Controllers.ProjectileController:launchProjectile(v7.itemType, nil, projectileHandler, v7.tool, v8)
                end
            end

            v11:DoCleaning()
        end)
    end

    local v16 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.GREAT_HAMMER_SWING_1_FP)

    if v16 ~= nil then
        v16:AdjustSpeed(1.5)
    end

    local v17 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.GREAT_HAMMER_SWING_1)

    if v17 ~= nil then
        v17:AdjustSpeed(1.5)
    end
end

function self.onStartReload(_) -- line: 185
end

function self.getChargeTime(p13) -- line: 187
    -- upvalues: MagicalGirlScepterUtil (copy)
    if p13:getHandItem() then
        return MagicalGirlScepterUtil.MULTI_SHOT_CHARGE_TIME
    end

    return 0
end

function self.onMaxCharge(p14) -- line: 194
    -- upvalues: default (copy), src2 (copy), CollectionService (copy), Players (copy), MagicalGirlScepterProgressBar (copy)
    local v18 = p14:getChargeTime()

    if v18 ~= 0 then
        p14.overchargeStartTime = tick()

        local v19 = true

        p14.chargeMaid:GiveTask(function() -- line: 201
            -- upvalues: v19 (ref)
            v19 = false
        end)
        task.delay(v18, function() -- line: 204
            -- upvalues: v19 (ref), CollectionService (copy)
            if not v19 then
                return
            end

            local Tagged = CollectionService:GetTagged("projectile-preview-beam")

            local function v20(p15) -- line: 207
                p15.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end

            for v21, v22 in Tagged do
                local _ = v21 - 1

                v22.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end
        end)

        local v23 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v23 then
            local ChargeMagicalGirlScepter = src2.mount(src2.createElement("ScreenGui", {}, {
                src2.createElement(MagicalGirlScepterProgressBar, {
                    title = "Solar Flare",
                    chargeTime = v18
                })
            }), v23, "ChargeMagicalGirlScepter")

            p14.chargeMaid:GiveTask(function() -- line: 226
                -- upvalues: ChargeMagicalGirlScepter (copy), src2 (copy)
                src2.unmount(ChargeMagicalGirlScepter)
            end)

            return
        end

        default.Warn("MagicalGirlScepterProjectileController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
