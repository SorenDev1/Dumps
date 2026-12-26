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
        return "VillainWandController"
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
    p1.Name = "VillainWandController"
    p1.maid = Maid.new()
    p1.targetIcon = ProtectorWandConstants.VILLAIN_TARGET_ICON
    p1.targetIconColor = ProtectorWandConstants.VILLAIN_TARGET_COLOR
    p1.targetIconSize = ProtectorWandConstants.VILLAIN_TARGET_ICON_SIZE
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ItemUpgradeTierAttr (copy), BedwarsImageId (copy), InventoryUtil (copy), MatchState (copy), default (copy), GetAttribute (copy), ProtectorWandController (copy)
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
            p2.bubbleAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VILLAIN_WAND_BUBBLE, {
                abilityType = "ItemPrimary",
                abilityButton = {
                    icon = BedwarsImageId.WAND_BUBBLE
                }
            }):expect()
        end
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 74
        -- upvalues: p2 (copy)
        local v6 = p2:getHandItem()

        if not v6 or not p2:isRelevantItem(v6) then
            return nil
        end

        p2:enableWand(v6)
    end)
end

function self.isRelevantItem(_, p7) -- line: 85
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.VILLAIN_PROTECTOR_WAND
end

function self.enableWand(p8, p9) -- line: 88
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ItemUpgradeTierAttr (copy), CooldownId (copy), BedwarsImageId (copy), GetAttribute (copy)
    p8:endAutoTargeting(p8.maid)

    if p8.healAbilityRef then
        p8.healAbilityRef.Destroy()
    end

    if p8.bubbleAbilityRef then
        p8.bubbleAbilityRef.Destroy()
    end

    local v7 = GetAttribute(p9.tool, ItemUpgradeTierAttr)

    p8:beginAutoTargeting(p8.maid, p9, p8.targetIcon, p8.targetIconColor, p8.targetIconSize)
    p8.healAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VILLAIN_WAND_HEAL, nil):expect()

    if v7 ~= 0 and v7 == v7 then
        v7 = v7 and v7 >= 1
    end

    if v7 ~= 0 and v7 == v7 and v7 then
        p8.bubbleAbilityRef = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VILLAIN_WAND_BUBBLE, {
            abilityType = "ItemPrimary",
            abilityButton = {
                icon = BedwarsImageId.WAND_BUBBLE
            }
        }):expect()
    end

    p8.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "villain_wand_heal",
        boundFunction = function(_, p11, _) -- boundFunction | line: 116
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p11 == Enum.UserInputState.Begin then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.VILLAIN_WAND_HEAL)
            end
        end
    }))
    p8.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p13) -- line: 123
        -- upvalues: p8 (copy), p9 (copy), Players (copy), AbilityId (copy), CooldownId (copy)
        if p13.userCharacter ~= Players.LocalPlayer.Character or not p8:isRelevantItem(p9) then
            return nil
        end

        if p13.ability == AbilityId.VILLAIN_WAND_HEAL then
            p8:castToTarget(p9, p13.ability, p8.randomCastingSound, CooldownId.VILLAIN_WAND_HEAL, 5, p8.targetIconColor)
        end

        if p13.ability == AbilityId.VILLAIN_WAND_BUBBLE then
            p8:castToTarget(p9, p13.ability, p8.randomCastingSound)
        end
    end))
end

function self.onEnable(p14, p15, p16) -- line: 138
    p14:enableWand(p15)
    task.spawn(function() -- line: 140
        -- upvalues: p14 (copy), p16 (copy)
        return p14:setUpAnimations(p16)
    end)
end

function self.onDisable(p17) -- line: 144
    if p17.healAbilityRef then
        p17.healAbilityRef.Destroy()
    end

    if p17.bubbleAbilityRef then
        p17.bubbleAbilityRef.Destroy()
    end

    p17:endAutoTargeting(p17.maid)
    p17:cleanUpAnimations()
end

KnitClient.CreateController(self.new())

return nil
