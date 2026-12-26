-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-handler").ProjectileHandler
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ForkTridentBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "fork-trident", "fork-trident-balance").ForkTridentBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "ForkTridentController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ForkTridentController"
    p1.swordEventMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), HandKnitController (copy), AnimationType (copy), ItemType (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:preloadForItemType(ItemType.FORK_TRIDENT, {
        sounds = {
            GameSound.FORK_TRIDENT_THROW,
            GameSound.FORK_TRIDENT_STAB,
            GameSound.FORK_TRIDENT_RETURN
        },
        animations = {
            AnimationType.FP_DAGGER_CHARGE,
            AnimationType.SPEAR_STARTUP,
            AnimationType.FORK_TRIDENT_IDLE,
            AnimationType.FP_DAGGER_SLASH,
            AnimationType.SPEAR_THROW
        }
    })
    default.Client:Get("ProjectileReturned"):Connect(function(_, p4, p5) -- line: 43
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        if p4 ~= "fork_trident_projectile" then
            return nil
        end

        local v3 = p5 == Players.LocalPlayer
        local Character

        if not v3 then
            Character = p5.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end
        end

        if not (v3 or Character) then
            return nil
        end

        AudioManager:playAudio(GameSound.FORK_TRIDENT_RETURN, {
            position = Character
        })
    end)
end

function self.isRelevantItem(_, p7) -- line: 69
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.FORK_TRIDENT
end

function self.onEnable(p8, _) -- line: 72
    -- upvalues: ClientSyncEvents (copy), ItemType (copy), ForkTridentBalance (copy)
    local v4 = ClientSyncEvents.SwordChargedSwing:connect(function(p10) -- line: 73
        -- upvalues: p8 (copy), ItemType (copy), ForkTridentBalance (copy)
        local v5 = p10.weapon.Name ~= ItemType.FORK_TRIDENT

        if not v5 then
            local chargedAttack = p10.chargedAttack

            if chargedAttack ~= nil then
                chargedAttack = chargedAttack.chargeTime
            end

            if chargedAttack == 0 or chargedAttack ~= chargedAttack then
                chargedAttack = false
            end

            v5 = not chargedAttack or p10.chargedAttack.chargeTime < ForkTridentBalance.MIN_CHARGE_TIME
        end

        if v5 then
            return nil
        end

        p8:throwTrident(p10.weapon)
    end)

    p8.swordEventMaid:GiveTask(v4)
end

function self.onDisable(p11) -- line: 92
    p11.swordEventMaid:DoCleaning()
end

function self.throwTrident(_, p13) -- line: 95
    -- upvalues: KnitClient2 (copy), ProjectileHandler (copy), getItemMeta (copy), ItemType (copy)
    local v6 = getItemMeta(ItemType.FORK_TRIDENT)

    if not v6 then
        return nil
    end

    local v7 = KnitClient2.Controllers.DefaultProjectileSourceController:getProjectileHandler()
    local v8 = if v7 == nil then v7 else v7.inputInfo
    local v9 = if v7 == nil then v7 else v7.targetPoint
    local v10 = if v7 == nil then v7 else v7.lockedAimPoint

    if v7 ~= nil then
        v7 = v7.startAtCenterOfCamera
    end

    local v11 = ProjectileHandler.new(1, 1, "fork_trident_projectile", v8, v9, nil, 0, v10, nil, v7)

    KnitClient2.Controllers.ProjectileController:launchProjectile(ItemType.FORK_TRIDENT, ItemType.FORK_TRIDENT, v11, p13, v6.projectileSource, nil, "fork_trident_projectile")
end

KnitClient.CreateController(self.new())

return nil
