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
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local TripleShotUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "triple-shot", "triple-shot-util").TripleShotUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TripleShotProgressBar = RuntimeLib.import(script, script.Parent, "triple-shot-progress-bar").TripleShotProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "TripleShotProjectileController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 35
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "TripleShotProjectileController"
    p1.Client = {}
    p1.chargeMaid = Maid.new()
    p1.overchargeStartTime = 0
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 45
    -- upvalues: Players (copy), TripleShotUtil (copy)
    return TripleShotUtil.isTripleShot(p4.itemType, Players.LocalPlayer)
end

function self.onStartCharging(p5) -- line: 48
    p5.overchargeStartTime = 0
end

function self.onStopCharging(p6) -- line: 51
    p6.chargeMaid:DoCleaning()
end

function self.onLaunch(p7, p8) -- line: 54
    -- upvalues: RuntimeLib (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), InventoryUtil (copy), getItemMeta (copy)
    local v3 = p7:getChargeTime()

    if v3 ~= 0 and (p7.overchargeStartTime == 0 or not (v3 <= tick() - p7.overchargeStartTime)) then
        return
    end

    local v4 = p7:getHandItem()
    local v5 = getItemMeta(v4.itemType)
    local v6 = p7:getAmmoType(v4.itemType)
    local n1 = 0

    if v6 then
        local v7 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, v6)

        if v7 ~= nil then
            v7 = v7.amount
        end

        if v7 == nil then
            v7 = 0
        end

        n1 = v7 - 1
    end

    local projectileHandler = p7.projectileHandler
    local v8 = p7:getProjectileSource(v4)
    local v9 = Maid.new()

    v9:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = true,
        moveSpeedMultiplier = v8.walkSpeedMultiplier
    }))
    RuntimeLib.Promise.defer(function() -- line: 85
        -- upvalues: p8 (copy), v4 (copy), v5 (copy), v6 (copy), n1 (ref), projectileHandler (copy), v8 (copy), v9 (copy), KnitClient2 (copy)
        local projectileSource = v5.projectileSource

        if projectileSource ~= nil then
            projectileSource = projectileSource.multiShotCount
        end

        local v10, v11

        if projectileSource == 0 then
            v11 = false
        elseif projectileSource == projectileSource and projectileSource then
            v10 = projectileSource
            v11 = true
        else
            v11 = false
        end

        if not v11 then
            v10 = 3
        end

        local projectileSource2 = v5.projectileSource

        if projectileSource2 ~= nil then
            projectileSource2 = projectileSource2.multiShotDelay
        end

        local v12, v13

        if projectileSource2 == 0 then
            v13 = false
        elseif projectileSource2 == projectileSource2 and projectileSource2 then
            v12 = projectileSource2
            v13 = true
        else
            v13 = false
        end

        if not v13 then
            v12 = 0.1
        end

        local n2 = 0
        local v14 = false

        repeat
            if v14 then
                n2 += 1
            else
                v14 = true
            end

            local v15

            if n2 < v10 - 1 then
                task.wait(v12)

                if p8() then
                    if v6 and n1 <= 0 then
                        v15 = true
                    else
                        n1 -= 1

                        local ProjectileController = KnitClient2.Controllers.ProjectileController
                        local itemType, tool = v4.itemType, v4.tool

                        v15 = false
                        ProjectileController:launchProjectile(itemType, v6, projectileHandler, tool, v8)
                    end
                else
                    v15 = false
                end
            else
                v15 = true
            end
        until v15

        v9:DoCleaning()
    end)
end

function self.onStartReload(_) -- line: 131
end

function self.getChargeTime(p10) -- line: 133
    -- upvalues: ClientSyncEvents (copy), getItemMeta (copy)
    local v17 = p10:getHandItem()

    if v17 ~= nil then
        v17 = v17.itemType
    end

    if v17 then
        local v18 = getItemMeta(v17)

        if v18 ~= nil then
            v18 = v18.projectileSource

            if v18 ~= nil then
                v18 = v18.multiShotChargeTime
            end
        end

        if v18 ~= 0 and v18 == v18 and v18 then
            return ClientSyncEvents.ProjectileMaxChargeTimeModifierCheck:fire(v18).maxChargeTime
        end
    end

    return 0
end

function self.onMaxCharge(p11) -- line: 156
    -- upvalues: default (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), CollectionService (copy), Players (copy), BedwarsKitSkinMeta (copy), GameSound (copy), TripleShotProgressBar (copy)
    local v19 = p11:getChargeTime()

    if v19 ~= 0 then
        p11.overchargeStartTime = tick()
        AudioManager:playAudio(GameSound.CHARGE_TRIPLE_SHOT)

        local v20 = true

        p11.chargeMaid:GiveTask(function() -- line: 164
            -- upvalues: v20 (ref)
            v20 = false
        end)
        task.delay(v19, function() -- line: 167
            -- upvalues: v20 (ref), CollectionService (copy)
            if not v20 then
                return
            end

            local Tagged = CollectionService:GetTagged("projectile-preview-beam")

            local function v21(p12) -- line: 170
                p12.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end

            for v22, v23 in Tagged do
                local _ = v22 - 1

                v23.Color = ColorSequence.new(Color3.fromRGB(112, 219, 255))
            end
        end)

        local Character = Players.LocalPlayer.Character
        local multishot

        if Character then
            local multishot2 = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)].multishot

            if multishot2 ~= nil then
                multishot2 = multishot2.progressBarColor
            end

            multishot = multishot2
        end

        local v25 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v25 then
            local ChargeMultiShot = src2.mount(src2.createElement("ScreenGui", {}, {
                src2.createElement(TripleShotProgressBar, {
                    title = "Triple Shot",
                    progressColor = multishot,
                    chargeTime = v19
                })
            }), v25, "ChargeMultiShot")

            p11.chargeMaid:GiveTask(function() -- line: 200
                -- upvalues: ChargeMultiShot (copy), src2 (copy)
                src2.unmount(ChargeMultiShot)
            end)

            return
        end

        default.Warn("TripleShotProjectileController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
