-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local ItemUpgradeTierAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").ItemUpgradeTierAttr
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local ProtectorWandConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "protector-wand", "protector-wand-constants").ProtectorWandConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local ProtectorWandController = RuntimeLib.import(script, script.Parent, "protector-wand-controller").ProtectorWandController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "HeroWandController"
    end,
    __index = ProtectorWandController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), ProtectorWandConstants (copy), ProtectorWandController (copy)
    ProtectorWandController.constructor(p1)
    p1.Name = "HeroWandController"
    p1.maid = Maid.new()
    p1.targetIcon = ProtectorWandConstants.HERO_TARGET_ICON
    p1.targetIconColor = ProtectorWandConstants.HERO_TARGET_COLOR
    p1.targetIconSize = ProtectorWandConstants.HERO_TARGET_ICON_SIZE
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ItemUpgradeTierAttr (copy), BedwarsImageId (copy), InventoryUtil (copy), MatchState (copy), default (copy), GetAttribute (copy), ProtectorWandController (copy)
    ProtectorWandController.KnitStart(p2)
    ClientSyncEvents.MatchStateChange:connect(function(p3) -- line: 43
        -- upvalues: MatchState (copy)
        if p3.matchState == MatchState.RUNNING then
            return
        end

        return nil
    end)
    default.Client:OnEvent("ItemUpgraded", function(p4) -- line: 49
        -- upvalues: p2 (copy), Flamework (copy), Players (copy), AbilityId (copy), ItemUpgradeTierAttr (copy), BedwarsImageId (copy), InventoryUtil (copy), GetAttribute (copy)
        local v3 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, p4.item)

        if not v3 or not p2:isRelevantItem(v3) then
            return nil
        end

        local v4 = p2:getHandItem()

        if not v4 then
            return nil
        end

        local v5 = GetAttribute(v3.tool, ItemUpgradeTierAttr)

        if v4.itemType == v3.itemType and v5 == 1 then
            p2.bubbleAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HERO_WAND_BUBBLE, {
                abilityType = "ItemPrimary",
                abilityButton = {
                    icon = BedwarsImageId.WAND_BUBBLE
                }
            }):expect()
        end
    end)
end

function self.isRelevantItem(_, p6) -- line: 75
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.HERO_PROTECTOR_WAND
end

function self.enableWand(p7, p8) -- line: 78
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ItemUpgradeTierAttr (copy), CooldownId (copy), BedwarsImageId (copy), GetAttribute (copy)
    p7:endAutoTargeting(p7.maid)

    if p7.healAbilityRef then
        p7.healAbilityRef.Destroy()
    end

    if p7.bubbleAbilityRef then
        p7.bubbleAbilityRef.Destroy()
    end

    local v6 = GetAttribute(p8.tool, ItemUpgradeTierAttr)

    p7:beginAutoTargeting(p7.maid, p8, p7.targetIcon, p7.targetIconColor, p7.targetIconSize)
    p7.healAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HERO_WAND_HEAL, nil):expect()

    if v6 ~= 0 and v6 == v6 then
        v6 = v6 and v6 >= 1
    end

    if v6 ~= 0 and v6 == v6 and v6 then
        p7.bubbleAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HERO_WAND_BUBBLE, {
            abilityType = "ItemPrimary",
            abilityButton = {
                icon = BedwarsImageId.WAND_BUBBLE
            }
        }):expect()
    end

    p7.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "hero_wand_heal",
        boundFunction = function(_, p10, _) -- boundFunction | line: 106
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p10 == Enum.UserInputState.Begin then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.HERO_WAND_HEAL)
            end
        end
    }))
    p7.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p12) -- line: 113
        -- upvalues: p7 (copy), p8 (copy), Players (copy), AbilityId (copy), CooldownId (copy)
        if p12.userCharacter ~= Players.LocalPlayer.Character or not p7:isRelevantItem(p8) then
            return nil
        end

        if p12.ability == AbilityId.HERO_WAND_HEAL then
            p7:castToTarget(p8, p12.ability, p7.randomCastingSound, CooldownId.HERO_WAND_HEAL, 5, p7.targetIconColor)
        end

        if p12.ability == AbilityId.HERO_WAND_BUBBLE then
            p7:castToTarget(p8, p12.ability, p7.randomCastingSound)
        end
    end))
end

function self.onEnable(p13, p14, p15) -- line: 128
    p13:enableWand(p14)
    task.spawn(function() -- line: 130
        -- upvalues: p13 (copy), p15 (copy)
        return p13:setUpAnimations(p15)
    end)
end

function self.onDisable(p16) -- line: 134
    if p16.healAbilityRef then
        p16.healAbilityRef.Destroy()
    end

    if p16.bubbleAbilityRef then
        p16.bubbleAbilityRef.Destroy()
    end

    p16:endAutoTargeting(p16.maid)
    p16:cleanUpAnimations()
end

KnitClient.CreateController(self.new())

return nil
