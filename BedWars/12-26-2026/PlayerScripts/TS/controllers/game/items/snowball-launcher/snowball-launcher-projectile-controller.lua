-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AudioManager = out.AbilityState, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "snowball-launcher", "snowball-launcher-util")
local SNOWBALL_LAUNCHER_CYCLE, SnowballLauncherMode, SnowballLauncherUtil = v1.SNOWBALL_LAUNCHER_CYCLE, v1.SnowballLauncherMode, v1.SnowballLauncherUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SnowballLauncherProgressBar = RuntimeLib.import(script, script.Parent, "snowball-launcher-progress-bar").SnowballLauncherProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "SnowballLauncherProjectileController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 41
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "SnowballLauncherProjectileController"
    p1.Client = {}
    p1.chargeMaid = Maid.new()
    p1.overchargeStartTime = 0
    p1.snowballNum = {}
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: ClientSyncEvents (copy), ProjectileSourceController (copy), SnowballLauncherUtil (copy)
    ProjectileSourceController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 52
        -- upvalues: p2 (copy), SnowballLauncherUtil (copy)
        if p3:isCancelled() or p3.projectileType ~= "spread_frozen_snowball" or not p3.shooter then
            return nil
        end

        if p2.snowballNum[p3.shooter] == nil then
            p2.snowballNum[p3.shooter] = 0
        end

        local v4 = p2.snowballNum[p3.shooter]

        if v4 == nil then
            v4 = 0
        end

        local v5 = SnowballLauncherUtil.getForce(p3.projectile, v4)

        if v5 then
            local PrimaryPart = p3.projectile.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart:ApplyImpulse(v5)
            end
        end

        p2.snowballNum[p3.shooter] = SnowballLauncherUtil.getNextNum(v4)
    end)
end

function self.isRelevantItem(_, p5) -- line: 90
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.SNOWBALL_LAUNCHER
end

function self.getProjectileSource(p6, _) -- line: 93
    -- upvalues: SnowballLauncherMode (copy), SnowballLauncherUtil (copy)
    local v6 = p6:getCurrentMode()

    if p6:isDoneCharging() then
        return SnowballLauncherUtil.SnowballLauncherProjectile[v6]
    end

    return SnowballLauncherUtil.SnowballLauncherProjectile[SnowballLauncherMode.BASE]
end

function self.getAmmoType(_, _) -- line: 101
    -- upvalues: SnowballLauncherUtil (copy)
    return SnowballLauncherUtil.ammoType
end

function self.onStartCharging(p10) -- line: 104
    -- upvalues: AbilityState (copy), AbilityId (copy)
    p10:setAbilityState(AbilityId.SNOWBALL_LAUNCHER_CYCLE, AbilityState.DISABLED)
    p10.overchargeStartTime = 0
end

function self.onStopCharging(p11) -- line: 108
    -- upvalues: AbilityState (copy), AbilityId (copy)
    p11:setAbilityState(AbilityId.SNOWBALL_LAUNCHER_CYCLE, AbilityState.READY)
    p11.chargeMaid:DoCleaning()
end

function self.onLaunch(p12, p13) -- line: 112
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), SnowballLauncherMode (copy), SnowballLauncherUtil (copy), InventoryUtil (copy), GameSound (copy)
    local v7 = p12:getCurrentMode()

    if v7 ~= SnowballLauncherMode.RAPID and v7 ~= SnowballLauncherMode.SPREAD then
        return nil
    end

    if not p12:isDoneCharging() then
        return
    end

    local v8 = p12:getHandItem()
    local v9 = p12:getAmmoType(v8.itemType)
    local n1 = 0

    if v9 then
        local v10 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, v9)

        if v10 ~= nil then
            v10 = v10.amount
        end

        if v10 == nil then
            v10 = 0
        end

        n1 = v10 - 1
    end

    local projectileHandler = p12.projectileHandler
    local v11 = SnowballLauncherUtil.SnowballLauncherProjectile[v7]
    local v12 = Maid.new()

    v12:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = v11.walkSpeedMultiplier
    }))

    if v11.projectileType(v9) == "spread_frozen_snowball" then
        AudioManager:playAudio(GameSound.SNOWBALL_LAUNCHER_SPREAD_SHOT)
    elseif v11.projectileType(v9) == "rapid_frozen_snowball" then
        AudioManager:playAudio(GameSound.SNOWBALL_LAUNCHER_RAPID_SHOT)
    end

    RuntimeLib.Promise.defer(function() -- line: 145
        -- upvalues: p13 (copy), v8 (copy), v9 (copy), n1 (ref), projectileHandler (copy), v11 (copy), v12 (copy), KnitClient2 (copy)
        local multiShotCount = v11.multiShotCount

        if multiShotCount == nil then
            multiShotCount = 3
        end

        local multiShotDelay = v11.multiShotDelay

        if multiShotDelay == nil then
            multiShotDelay = 0.1
        end

        local n2 = 0
        local v13 = false

        while true do
            if v13 then
                n2 += 1
            else
                v13 = true
            end

            if not (n2 < multiShotCount - 1) then
                break
            end

            if multiShotDelay ~= 0 then
                task.wait(multiShotDelay)
            end

            if p13() then
                if v9 and n1 <= 0 then
                    break
                else
                    n1 -= 1
                    KnitClient2.Controllers.ProjectileController:launchProjectile(v8.itemType, v9, projectileHandler, v8.tool, v11)
                end
            end
        end

        v12:DoCleaning()
    end)
end

function self.onStartReload(_) -- line: 185
end

function self.getChargeTime(p15) -- line: 187
    -- upvalues: SnowballLauncherUtil (copy)
    local v15 = p15:getCurrentMode()
    local multiShotChargeTime = SnowballLauncherUtil.SnowballLauncherProjectile[v15].multiShotChargeTime

    if multiShotChargeTime == nil then
        multiShotChargeTime = 0
    end

    return multiShotChargeTime
end

function self.isDoneCharging(p16) -- line: 195
    local v16 = p16:getChargeTime()

    if v16 == 0 then
        return true
    end

    if p16.overchargeStartTime == 0 then
        return false
    end

    return v16 <= tick() - p16.overchargeStartTime
end

function self.onMaxCharge(p17) -- line: 199
    -- upvalues: default (copy), AudioManager (copy), src2 (copy), CollectionService (copy), Players (copy), SnowballLauncherUtil (copy), GameSound (copy), SnowballLauncherProgressBar (copy)
    local v17 = p17:getChargeTime()

    if v17 ~= 0 then
        p17.overchargeStartTime = tick()
        AudioManager:playAudio(GameSound.SNOWBALL_LAUNCHER_CHARGE_UP)

        local v18 = true

        p17.chargeMaid:GiveTask(function() -- line: 207
            -- upvalues: v18 (ref)
            v18 = false
        end)
        task.delay(v17, function() -- line: 210
            -- upvalues: v18 (ref), CollectionService (copy)
            if not v18 then
                return
            end

            local Tagged = CollectionService:GetTagged("projectile-preview-beam")

            local function v19(p18) -- line: 213
                p18.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end

            for v20, v21 in Tagged do
                local _ = v20 - 1

                v21.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end
        end)

        local v22 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v22 then
            local ChargeSnowballLauncher = src2.mount(src2.createElement("ScreenGui", {}, {
                src2.createElement(SnowballLauncherProgressBar, {
                    chargeTime = v17,
                    title = SnowballLauncherUtil.getTitle(p17:getCurrentMode())
                })
            }), v22, "ChargeSnowballLauncher")

            p17.chargeMaid:GiveTask(function() -- line: 232
                -- upvalues: ChargeSnowballLauncher (copy), src2 (copy)
                src2.unmount(ChargeSnowballLauncher)
            end)

            return
        end

        default.Warn("SnowballLauncherProjectileController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
    end

    return nil
end

function self.getCurrentMode(_) -- line: 236
    -- upvalues: Players (copy), SNOWBALL_LAUNCHER_CYCLE (copy), SnowballLauncherMode (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(SNOWBALL_LAUNCHER_CYCLE)

    if Attribute == nil then
        Attribute = SnowballLauncherMode.POWER
    end

    return Attribute
end

function self.setAbilityState(_, p21, p22) -- line: 243
    -- upvalues: Flamework (copy)
    local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(p21)

    if not v23 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v23, p22)
end

KnitClient.CreateController(self.new())

return nil
