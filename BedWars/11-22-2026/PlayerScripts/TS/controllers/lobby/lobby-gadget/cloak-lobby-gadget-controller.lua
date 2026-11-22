-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchPlayer = out.GameQueryUtil, out.WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "CloakLobbyGadgetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CloakLobbyGadgetController"
    p1.playerMaid = {}
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: WatchPlayer (copy), KnitController (copy), LobbyGadgetType (copy)
    KnitController.KnitStart(p2)
    WatchPlayer(function(p3, p4) -- line: 38
        -- upvalues: p2 (copy), LobbyGadgetType (copy)
        if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.CLOAK then
            p2:equip(p3)
        else
            p2:unequip(p3)
        end

        p4:GiveTask(p3:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 47
            -- upvalues: p3 (copy), p2 (copy), LobbyGadgetType (copy)
            if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.CLOAK then
                p2:equip(p3)
            else
                p2:unequip(p3)
            end
        end))
    end)
end

function self.equip(p5, p6) -- line: 57
    task.spawn(function() -- line: 58
        -- upvalues: p5 (copy), p6 (copy)
        if not p6.Character then
            return nil
        end

        p5.playerMaid[p6.UserId] = p5:equipCharacter(p6.Character)
    end)
end

function self.equipCharacter(p7, p8) -- line: 68
    -- upvalues: Maid (copy), ReplicatedStorage (copy), EntityUtil (copy), WeldUtil (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.CloakCape:Clone()
    local clone2 = ReplicatedStorage.Assets.Misc.CloakHood:Clone()

    v3:GiveTask(clone)
    v3:GiveTask(clone2)
    clone.Parent = p8
    clone2.Parent = p8
    WeldUtil:weldAccessory(p8, clone)
    WeldUtil:weldAccessory(p8, clone2)

    local v4 = EntityUtil:getEntity(p8)

    if v4 ~= nil then
        v4 = v4:getInstance()
    end

    if v4 then
        p7:playSmokePuff(v4)
    end

    return v3
end

function self.unequip(p9, p10) -- line: 88
    local v5 = p9.playerMaid[p10.UserId]

    if v5 ~= nil then
        v5:DoCleaning()
    end
end

function self.playSmokePuff(_, p12) -- line: 96
    -- upvalues: GameQueryUtil (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.CloakSmokePuff:Clone()
    local PrimaryPart = p12.PrimaryPart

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
    }, p12)
    task.delay(5, function() -- line: 115
        -- upvalues: v6 (copy)
        v6:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
