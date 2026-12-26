-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local InvisibleCloakEnergyComponent = RuntimeLib.import(script, script.Parent, "ui", "invisible-cloak-energy-component").InvisibleCloakEnergyComponent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "InvisibleCloakController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "InvisibleCloakController"
    p1.playerMaid = {}
    p1.partialInvisibility = {
        transparency = 0.9
    }
    p1.fullInvisibility = {
        transparency = 1
    }
    p1.uiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.BackpackEquipEvent:connect(function(p3) -- line: 52
        -- upvalues: p2 (copy), Players (copy), ItemType (copy)
        if p3.item == ItemType.INVISIBLE_CLOAK then
            p2:equip(p3.player)
        else
            p2:unequip(p3.player)
        end

        if p3.player == Players.LocalPlayer then
            if p3.item == ItemType.INVISIBLE_CLOAK then
                p2:onEquip(p3.backpack)
            else
                p2:cleanUp()
            end
        end
    end)
    default.Client:Get("InvisibleCloakState"):Connect(function(p4) -- line: 66
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), EntityUtil (copy), GameSound (copy)
        local player = p4.player

        if not player then
            return nil
        end

        local Character = player.Character

        if not Character then
            return nil
        end

        if not p4.active then
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):removeModifier(p2.partialInvisibility)
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):removeModifier(p2.fullInvisibility)

            return
        end

        if player == Players.LocalPlayer then
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):addModifier(p2.partialInvisibility)
            AudioManager:playAudio(GameSound.INVISIBLE_CLOAK)
        else
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):removeModifier(p2.partialInvisibility)
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):addModifier(p2.fullInvisibility)
        end

        local v3 = EntityUtil:getEntity(player)

        if v3 ~= nil then
            v3 = v3:getInstance()
        end

        if v3 then
            p2:playSmokePuff(v3)
        end
    end)
end

function self.onEquip(p5, p6) -- line: 97
    -- upvalues: Flamework (copy), src (copy), ItemType (copy), InvisibleCloakEnergyComponent (copy)
    if not p6 or p6.itemType ~= ItemType.INVISIBLE_CLOAK then
        return nil
    end

    p5.uiMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(InvisibleCloakEnergyComponent, {
        backpack = p6.tool
    }))
end

function self.cleanUp(p7) -- line: 108
    p7.uiMaid:DoCleaning()
end

function self.equip(p8, p9) -- line: 111
    -- upvalues: Maid (copy), ReplicatedStorage (copy), WeldUtil (copy)
    task.spawn(function() -- line: 112
        -- upvalues: p8 (copy), p9 (copy), Maid (copy), ReplicatedStorage (copy), WeldUtil (copy)
        if not p9.Character then
            return nil
        end

        local v4 = Maid.new()
        local clone = ReplicatedStorage.Assets.Misc.CloakCape:Clone()
        local clone2 = ReplicatedStorage.Assets.Misc.CloakHood:Clone()

        v4:GiveTask(clone)
        v4:GiveTask(clone2)
        clone.Parent = p9.Character
        clone2.Parent = p9.Character
        WeldUtil:weldAccessory(p9.Character, clone)
        WeldUtil:weldAccessory(p9.Character, clone2)
        p8.playerMaid[p9.UserId] = v4
    end)
end

function self.unequip(p10, p11) -- line: 130
    local v5 = p10.playerMaid[p11.UserId]

    if v5 ~= nil then
        v5:DoCleaning()
    end
end

function self.playSmokePuff(_, p13) -- line: 138
    -- upvalues: GameQueryUtil (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.CloakSmokePuff:Clone()
    local PrimaryPart = p13.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    local v6 = make("Part", {
        CFrame = PrimaryPart,
        Anchored = true,
        CanQuery = false,
        CanCollide = false,
        Transparency = 1,
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v6, true)
    clone.Parent = v6
    clone.Speed = NumberRange.new(5)
    EffectUtil:playEffects({
        clone
    }, p13)
    task.delay(5, function() -- line: 157
        -- upvalues: v6 (copy)
        v6:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
