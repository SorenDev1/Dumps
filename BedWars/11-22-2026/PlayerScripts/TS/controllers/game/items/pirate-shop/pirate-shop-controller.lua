-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter = out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "PirateHatController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PirateHatController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: AudioManager (copy), WatchCharacter (copy), Players (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("UnlockPirateCategory", function(p3) -- line: 35
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), GameSound (copy)
        for v3, v4 in p3.players do
            local _ = v3 - 1

            p2:equipPirateHat(v4)

            if Players.LocalPlayer == v4 then
                AudioManager:playAudio(GameSound.HANNAH_UNSHEATH_SWORD)
            end
        end
    end)
    WatchCharacter(function(p4, _) -- line: 47
        -- upvalues: p2 (copy)
        if p4:GetAttribute("HasPirateUnlock") == true then
            p2:equipPirateHat(p4)
        end
    end)
end

function self.equipPirateHat(_, p7) -- line: 53
    -- upvalues: ReplicatedStorage (copy), EntityUtil (copy), WeldUtil (copy)
    local Character = p7.Character

    if not Character then
        return nil
    end

    local v5 = EntityUtil:getEntity(p7)

    if not v5 then
        return nil
    end

    local v6 = v5:getHumanoid()

    if not v6 then
        return nil
    end

    local t4 = {}

    for _, child in Character:GetChildren() do
        if child:IsA("Accessory") and child.Name == "HatAttachment" and table.find(t4, child) == nil then
            table.insert(t4, child)
            child:Destroy()
        end
    end

    local clone = ReplicatedStorage.Assets.Misc.PirateHat:Clone()

    clone:SetAttribute("IsPirateHat", true)
    clone:SetAttribute("NoArmorHide", true)
    v6:AddAccessory(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.Parrot:Clone()

    clone2:SetAttribute("IsParrot", true)
    clone2:SetAttribute("NoArmorHide", true)
    v6:AddAccessory(clone2)
    clone.Destroying:Connect(function() -- line: 86
        -- upvalues: Character (copy), v6 (copy), t4 (copy), WeldUtil (copy)
        for _, v7 in t4 do
            v6:AddAccessory(v7)
            WeldUtil:weldCharacterAccessories(Character)
        end
    end)
    WeldUtil:weldCharacterAccessories(Character)
end

KnitClient.CreateController(self.new())

return nil
