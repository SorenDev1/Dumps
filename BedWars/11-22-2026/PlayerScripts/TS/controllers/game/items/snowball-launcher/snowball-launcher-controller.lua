-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "snowball-launcher", "snowball-launcher-util")
local SnowballLauncherMode, SnowballLauncherUtil = v1.SnowballLauncherMode, v1.SnowballLauncherUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local SnowballLauncherProgressBar = RuntimeLib.import(script, script.Parent, "snowball-launcher-progress-bar").SnowballLauncherProgressBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "SnowballLauncherController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: Maid (copy), HandKnitController (copy), getItemMeta (copy), ItemType (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SnowballLauncherController"
    p1.abilityMaid = Maid.new()
    p1.abilityIcon = getItemMeta(ItemType.SNOWBALL_LAUNCHER).image
    p1.frostedMaids = {}
    p1.frozenMaids = {}
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), EntityUtil (copy), SnowballLauncherUtil (copy), ItemType (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy), SnowballLauncherProgressBar (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.SNOWBALL_LAUNCHER, {
        sounds = {
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_1,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_2,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_3,
            GameSound.SNOWBALL_LAUNCHER_SINGLE_SHOT_4,
            GameSound.SNOWBALL_LAUNCHER_POWER_SHOT,
            GameSound.SNOWBALL_LAUNCHER_SPREAD_SHOT,
            GameSound.SNOWBALL_LAUNCHER_RAPID_SHOT,
            GameSound.SNOWBALL_LAUNCHER_CHARGE_UP,
            GameSound.SNOWBALL_LAUNCHER_SWITCH_MODE
        }
    })
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), EntityUtil (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.FROZEN then
            return nil
        end

        local v4 = EntityUtil:getPlayerFromEntityInstance(p3.entityInstance)

        p2.frozenMaids[p3.entityInstance] = p2:setFrozenEffects(p3.entityInstance, v4)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 68
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.FROZEN then
            return nil
        end

        p2:removeFrozenEffects(p4.entityInstance)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p5) -- line: 75
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy)
        if p5.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local v5 = EntityUtil:getPlayerFromEntityInstance(p5.entityInstance)

        if Players.LocalPlayer == v5 then
            p2.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = false,
                moveSpeedMultiplier = 0.5
            })
        end

        p2:setFrostedEffects(p5.entityInstance, v5)
    end)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p6) -- line: 91
        -- upvalues: Players (copy), EntityUtil (copy), ItemType (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p6.handItem.itemType ~= ItemType.TELEPEARL then
            return
        end

        local v6 = EntityUtil:getEntity(Players.LocalPlayer)

        if v6 ~= nil then
            v6 = v6:getInstance()
        end

        if v6 and StatusEffectUtil:isActive(v6, StatusEffectType.FROSTED) then
            p6:setCancelled(true)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p7) -- line: 103
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy)
        if p7.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local v7 = EntityUtil:getPlayerFromEntityInstance(p7.entityInstance)

        if Players.LocalPlayer == v7 and p2.speedMaid then
            p2.speedMaid:Destroy()
            p2.speedMaid = nil
        end

        p2:removeFrostedEffects(p7.entityInstance)
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p8) -- line: 117
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AudioManager (copy), src (copy), Players (copy), AbilityId (copy), SnowballLauncherUtil (copy), GameSound (copy), SnowballLauncherProgressBar (copy)
        if p8.ability ~= AbilityId.SNOWBALL_LAUNCHER_CYCLE or p8.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        AudioManager:playAudio(GameSound.SNOWBALL_LAUNCHER_SWITCH_MODE, {
            category = AudioCategory.EFFECTS
        })
        task.spawn(function() -- line: 127
            -- upvalues: p2 (copy), default (copy), src (copy), Players (copy), SnowballLauncherUtil (copy), SnowballLauncherProgressBar (copy)
            if p2.tree then
                src.unmount(p2.tree)
            end

            local v8 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v8 then
                default.Warn("SnowballLauncherController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

                return nil
            end

            p2.tree = src.mount(src.createElement("ScreenGui", {}, {
                src.createElement(SnowballLauncherProgressBar, {
                    noBar = true,
                    chargeTime = 1,
                    title = SnowballLauncherUtil.getTitle(Players.LocalPlayer:GetAttribute("SnowballLauncherCycle"))
                })
            }), v8, "ChargeSnowballLauncher")
        end)
    end)
end

function self.isRelevantItem(_, p10) -- line: 146
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.SNOWBALL_LAUNCHER
end

function self.onEnable(p11, _, _) -- line: 149
    -- upvalues: Players (copy), SnowballLauncherMode (copy)
    Players.LocalPlayer:SetAttribute("SnowballLauncherCycle", SnowballLauncherMode.POWER)
    p11:mountCycleAbility()
end

function self.onDisable(p14) -- line: 153
    p14:unmountAbility()
end

function self.mountCycleAbility(p15) -- line: 156
    -- upvalues: Flamework (copy), AbilityId (copy)
    local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local SNOWBALL_LAUNCHER_CYCLE = AbilityId.SNOWBALL_LAUNCHER_CYCLE
    local abilityIcon = p15.abilityIcon

    if abilityIcon == nil then
        abilityIcon = ""
    end

    local t4 = {
        abilityButton = {
            icon = abilityIcon
        }
    }

    t4.abilityType = "ItemPrimary"

    local v10 = v9:enableAbility(SNOWBALL_LAUNCHER_CYCLE, t4):expect()

    p15.abilityMaid:GiveTask(function() -- line: 171
        -- upvalues: v10 (copy)
        v10.Destroy()
    end)
end

function self.unmountAbility(p16) -- line: 175
    p16.abilityMaid:DoCleaning()
end

function self.removeFrozenEffects(p17, p18) -- line: 178
    local v11 = p17.frozenMaids[p18]

    if v11 ~= nil then
        v11:DoCleaning()
    end
end

function self.setFrozenEffects(_, _, p21) -- line: 186
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), VignetteType (copy)
    local v12 = Maid.new()

    if p21 == Players.LocalPlayer then
        KnitClient.Controllers.VignetteController:createVignette(VignetteType.ICE)
        v12:GiveTask(function() -- line: 190
            -- upvalues: KnitClient (copy), VignetteType (copy)
            KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.ICE)
        end)
    end

    return v12
end

function self.removeFrostedEffects(p22, p23) -- line: 196
    local v13 = p22.frostedMaids[p23]

    if v13 then
        v13:DoCleaning()
        p22.frostedMaids[p23] = nil
    end
end

function self.setFrostedEffects(p24, p25, p26, p27) -- line: 207
    -- upvalues: KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), VignetteType (copy)
    local v14 = Maid.new()

    if p24.frostedMaids[p25] == nil then
        local clone = ReplicatedStorage.Assets.Effects.FrostedEffect:Clone()

        clone.Parent = Workspace

        for v15, child in (clone:GetChildren()) do
            local _ = v15 - 1

            child.Parent = p25.UpperTorso
            v14:GiveTask(child)
            CollectionService:AddTag(child, "FirstPersonHidden")
            child:SetAttribute("FirstPersonVisible", false)
        end

        if p26 == Players.LocalPlayer then
            KnitClient.Controllers.VignetteController:createVignette(VignetteType.FROSTED, {
                transparencyMultiplier = p27
            })
            v14:GiveTask(function() -- line: 230
                -- upvalues: KnitClient (copy), VignetteType (copy)
                KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.FROSTED)
            end)
        end

        p24.frostedMaids[p25] = v14
    end

    return v14
end

KnitClient.CreateController(self.new())

return nil
