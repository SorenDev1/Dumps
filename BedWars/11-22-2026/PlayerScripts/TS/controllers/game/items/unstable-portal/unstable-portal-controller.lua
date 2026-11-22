-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InExpo
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CloudEnchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "cloud", "cloud-enchant-util").CloudEnchantUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "UnstablePortalController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UnstablePortalController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitController (copy), CloudEnchantUtil (copy), EntityUtil (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("UnstablePortalEffect"):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), CloudEnchantUtil (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p3.player)

        if not v3 then
            return nil
        end

        if CloudEnchantUtil:isAboveVoid(v3:getInstance(), 15) then
            p2:aboveAirEffect(p3.player)
        else
            p2:onGroundEffect(p3.player)
        end
    end)
    default2.Client:Get("PlayerLeavePortal"):Connect(function(p4) -- line: 48
        -- upvalues: p2 (copy)
        p2:leavePortalEffect(p4.targetPosition, p4.player)
    end)
end

function self.aboveAirEffect(_, p6) -- line: 52
    -- upvalues: InExpo (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), EntityUtil (copy)
    local v4 = EntityUtil:getEntity(p6)

    if not v4 then
        return nil
    end

    local Character = p6.Character

    if not Character then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not PrimaryPart then
        return nil
    end

    Character.Archivable = true

    local clone = Character:Clone()

    clone.Parent = Workspace
    Character:SetAttribute("Transparency", 1)
    v4:hideNametag()
    default(1, InExpo, function(p7) -- line: 74
        -- upvalues: clone (copy), scaleModel (copy)
        scaleModel(clone, 1 - p7)
    end)
    default(1, InExpo, function(p8) -- line: 77
        -- upvalues: clone (copy)
        clone:PivotTo(p8)
    end, clone.PrimaryPart.CFrame, CFrame.new(PrimaryPart - Vector3.new(0, 15, 0)))

    local clone2 = ReplicatedStorage.Assets.Effects.UnstablePortal:Clone()

    clone2.Parent = Workspace
    clone2:PivotTo(CFrame.new(PrimaryPart - Vector3.new(0, 15, 0)))
    task.delay(1, function() -- line: 88
        -- upvalues: clone (copy), clone2 (copy)
        clone2:Destroy()
        clone:Destroy()
    end)
end

function self.onGroundEffect(_, p10) -- line: 93
    -- upvalues: KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy)
    local Character = p10.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.UnstablePortal:Clone()

    clone:PivotTo(CFrame.new(Character - Vector3.new(0, 1.5, 0)))
    clone.Parent = Workspace
    KnitClient2.Controllers.VoidTeleportPortalController:jumpInPortal(p10, Character - Vector3.new(0, 1.5, 0))
    task.delay(1, function() -- line: 114
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.leavePortalEffect(_, p12, p13) -- line: 118
    -- upvalues: InExpo (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
    local Character = p13.Character

    if not Character then
        return nil
    end

    Character.Archivable = true

    local clone = ReplicatedStorage.Assets.Effects.UnstablePortal:Clone()
    local clone2 = Character:Clone()

    scaleModel(clone2, 0.1)
    clone2.Parent = Workspace
    clone2:SetAttribute("Transparency", 0)

    for v6, descendant in (clone2:GetDescendants()) do
        local _ = v6 - 1

        if (descendant:IsA("BasePart") or descendant:IsA("Decal") and not descendant:IsA("Texture")) and descendant ~= clone2.PrimaryPart then
            descendant.Transparency = 0
        end
    end

    clone:PivotTo(CFrame.new(p12 + Vector3.new(0, 9, 0)))
    clone2:PivotTo(CFrame.new(p12 + Vector3.new(0, 9, 0)))
    clone.Parent = Workspace
    default(1, InExpo, function(p14) -- line: 147
        -- upvalues: clone2 (copy), scaleModel (copy)
        scaleModel(clone2, p14)
    end)
    default(1, InExpo, function(p15) -- line: 150
        -- upvalues: clone2 (copy)
        clone2:PivotTo(p15)
    end, clone2.PrimaryPart.CFrame, CFrame.new(p12))
    task.delay(1, function() -- line: 153
        -- upvalues: Character (copy), clone (copy), clone2 (copy)
        clone2:Destroy()
        clone:Destroy()
        Character:SetAttribute("Transparency", 0)
    end)
end

KnitClient.CreateController(self.new())

return nil
