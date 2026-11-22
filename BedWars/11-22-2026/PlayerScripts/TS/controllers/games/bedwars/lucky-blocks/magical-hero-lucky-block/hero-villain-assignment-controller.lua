-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local HVFaction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "hero-villain-types").HVFaction
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "HeroVillainAssignmentController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HeroVillainAssignmentController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("NotifyHeroVillainAssignment", function(p3) -- line: 32
        -- upvalues: p2 (copy), Players (copy)
        if p3.player == Players.LocalPlayer then
            p2.localAssignment = p3.faction
        end

        p2:addAssignmentCapeToPlayer(p3.player, p3.faction)
    end)
end

function self.getLocalHeroVillainAssignment(p4) -- line: 39
    return p4.localAssignment
end

function self.addAssignmentCapeToPlayer(_, p6, p7) -- line: 42
    -- upvalues: ReplicatedStorage (copy), HVFaction (copy), AccessoryUtil (copy), WeldUtil (copy)
    local Character = p6.Character

    if not Character then
        return nil
    end

    local CapeSetUP = Character:GetAttribute("CapeSetUP")

    if CapeSetUP ~= 0 and CapeSetUP == CapeSetUP and CapeSetUP ~= "" and CapeSetUP then
        return nil
    end

    Character:SetAttribute("CapeSetUP", true)

    if p7 == HVFaction.VILLAIN then
        local clone = ReplicatedStorage.Assets.Misc.LuckyBlockVillainCape:Clone()

        clone:SetAttribute("NoArmorHide", true)
        AccessoryUtil:addAccessory(Character, clone)
    else
        local clone = ReplicatedStorage.Assets.Misc.LuckyBlockHeroCape:Clone()

        clone:SetAttribute("NoArmorHide", true)
        AccessoryUtil:addAccessory(Character, clone)
    end

    WeldUtil:weldCharacterAccessories(Character)
end

KnitClient.CreateController(self.new())

return nil
