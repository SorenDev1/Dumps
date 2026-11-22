-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "CannonHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "CannonHandController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 32
    -- upvalues: ItemType (copy)
    if p4.itemType == ItemType.TNT then
        return true
    end

    return p4.itemType == ItemType.SIEGE_TNT
end

function self.onEnable(p5, _) -- line: 35
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.CannonController:stopAiming()
    p5:updateAllCannonPrompts()
end

function self.onDisable(p7) -- line: 39
    p7:updateAllCannonPrompts()
end

function self.updateAllCannonPrompts(p8) -- line: 42
    -- upvalues: KnitClient (copy)
    for v3, v4 in (KnitClient.Controllers.CannonController:getCannons()) do
        local _ = v3 - 1

        p8:updateCannonPrompts(v4)
    end
end

function self.updateCannonPrompts(p9, p10) -- line: 51
    -- upvalues: KnitClient (copy), getItemMeta (copy)
    if KnitClient.Controllers.CannonController:isAiming() then
        p10.AimPrompt.Enabled = false
        p10.StopAimingPrompt.Enabled = true
        p10.FirePrompt.Enabled = false
        p10.LaunchSelfPrompt.Enabled = false

        return nil
    end

    if p9:isEnabled() then
        p10.AimPrompt.Enabled = false
        p10.StopAimingPrompt.Enabled = false

        local v5 = p9:getHandItem()

        if v5 ~= nil then
            v5 = v5.itemType
        end

        if v5 then
            local v6 = getItemMeta(v5)

            p10.FirePrompt.ObjectText = "Consumes " .. v6.displayName
        else
            p10.FirePrompt.ObjectText = "Consumes Ammo"
        end

        p10.FirePrompt.Enabled = true

        return nil
    end

    p10.AimPrompt.Enabled = true
    p10.LaunchSelfPrompt.Enabled = true
    p10.StopAimingPrompt.Enabled = false
    p10.FirePrompt.Enabled = false
end

function self.fireCannon(p11, p12) -- line: 81
    -- upvalues: BlockEngine (copy), default (copy)
    local v7 = p11:getHandItem()

    if not v7 then
        return nil
    end

    default.Client:Get("FireCannon"):SendToServer({
        cannonBlockPos = BlockEngine:getBlockPosition(p12.Position),
        itemType = v7.itemType
    })
end

function self.launchSelf(_, p14) -- line: 91
    -- upvalues: BlockEngine (copy), Players (copy), default (copy)
    if not default.Client:Get("LaunchSelfFromCannon"):CallServer({
        cannonBlockPos = BlockEngine:getBlockPosition(p14.Position)
    }) then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local LookVector = p14:GetAttribute("LookVector")

    if not LookVector then
        return nil
    end

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.AssemblyMass
        end
    end

    if Character2 == nil then
        Character2 = 0
    end

    Character:ApplyImpulse(LookVector * Character2 * 200)
end

KnitClient.CreateController(self.new())

return nil
