-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "RocketBeltController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RocketBeltController"
    p1.rocketMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 42
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.ROCKET_BELT
end

function self.equip(p4) -- line: 45
    -- upvalues: Flamework (copy), AudioManager (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.EQUIP_JET_PACK)

    local v3 = true

    p4.rocketMaid:GiveTask(function() -- line: 48
        -- upvalues: v3 (ref)
        v3 = false

        return v3
    end)
    task.spawn(function() -- line: 52
        -- upvalues: p4 (copy), v3 (ref), Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local ROCKET_BELT = AbilityId.ROCKET_BELT
        local image = getItemMeta(ItemType.ROCKET_BELT).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "MiscPrimary"

        local v5 = v4:enableAbility(ROCKET_BELT, t4):expect()

        if v3 then
            p4.rocketMaid:GiveTask(v5)
        else
            v5.Destroy()
        end
    end)
end

function self.unequip(p5) -- line: 74
    p5.rocketMaid:DoCleaning()
end

function self.KnitStart(p6) -- line: 77
    -- upvalues: AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AbilityId (copy), CooldownId (copy), InventoryUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p6)
    ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 79
        -- upvalues: Players (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default (copy)
        local Character = Players.LocalPlayer.Character
        local v6 = p7.ability == AbilityId.ROCKET_BELT and Character ~= nil and p7.userCharacter == Character

        if v6 then
            local v7 = InventoryUtil.getBackpackItem(Players.LocalPlayer)

            if v7 ~= nil then
                v7 = v7.itemType
            end

            v6 = v7 == ItemType.ROCKET_BELT
        end

        if not v6 then
            return
        end

        local PrimaryPart = Character.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        default.Client:Get("RocktBeltUsed"):SendToServer({
            player = Players.LocalPlayer
        })

        local AssemblyMass = PrimaryPart.AssemblyMass

        PrimaryPart:ApplyImpulse((Vector3.new(0, 65, 0) + PrimaryPart.CFrame.LookVector * 100) * (AssemblyMass * 1.2))
    end)
    ClientSyncEvents.CooldownExpired:connect(function(p8) -- line: 105
        -- upvalues: AudioManager (copy), Players (copy), CooldownId (copy), InventoryUtil (copy), ItemType (copy), GameSound (copy)
        local v8 = p8.cooldownId == CooldownId.ROCKET_BELT

        if v8 then
            local v9 = InventoryUtil.getBackpackItem(Players.LocalPlayer)

            if v9 ~= nil then
                v9 = v9.itemType
            end

            v8 = v9 == ItemType.ROCKET_BELT
        end

        if v8 then
            AudioManager:playAudio(GameSound.JETPACK_COOLDOWN_READY)
        end
    end)
    default.Client:Get("RocketBeltLaunch"):Connect(function(p9) -- line: 118
        -- upvalues: p6 (copy)
        p6:playEffect(p9.player)
    end)
    ClientSyncEvents.BackpackEquipEvent:connect(function(p10) -- line: 121
        -- upvalues: p6 (copy), Players (copy), ItemType (copy)
        if p10.player == Players.LocalPlayer then
            if p10.item == ItemType.ROCKET_BELT then
                p6:equip()
            else
                p6:unequip()
            end
        end
    end)
end

function self.playEffect(p11, p12) -- line: 131
    -- upvalues: EntityUtil (copy), ItemType (copy)
    EntityUtil:getEntity(p12)

    local Character = p12.Character

    if Character ~= nil then
        Character = Character:WaitForChild(ItemType.ROCKET_BELT, 5)
    end

    if (if Character == nil then Character else Character.Name) ~= ItemType.ROCKET_BELT then
        return nil
    end

    local v10 = Character:WaitForChild("Handle", 3)

    if not v10 then
        return nil
    end

    local v11 = v10:WaitForChild("LeftEffectAttachment", 3)

    if v11 ~= nil then
        v11 = v11:WaitForChild("Effect", 3)
    end

    local v12 = v10:WaitForChild("RightEffectAttachment", 3)

    if v12 ~= nil then
        v12 = v12:WaitForChild("Effect", 3)
    end

    if not (v11 and v12) then
        return nil
    end

    v11.Enabled = true
    v12.Enabled = true

    local Character2 = p12.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    p11:playLaunchEffect(Character2)
    task.delay(0.5, function() -- line: 173
        -- upvalues: v11 (ref), v12 (ref)
        if v11 then
            v11.Enabled = false
        end

        if v12 then
            v12.Enabled = false
        end
    end)
end

function self.playLaunchEffect(_, p14) -- line: 182
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    if not p14 then
        return nil
    end

    AudioManager:playAudio(GameSound.JETPACK_LAUNCH, {
        rollOffMaxDistance = 45,
        volumeMultiplier = 0.5,
        position = p14
    })

    local v13 = p14 - Vector3.new(0, 2, 0)
    local clone = ReplicatedStorage.Assets.Effects.RocketLaunchEffect:Clone()

    clone:PivotTo(CFrame.new(v13))
    clone.Parent = Workspace
    GameQueryUtil:setQueryIgnored(clone, true)
    task.delay(0.5, function() -- line: 198
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
