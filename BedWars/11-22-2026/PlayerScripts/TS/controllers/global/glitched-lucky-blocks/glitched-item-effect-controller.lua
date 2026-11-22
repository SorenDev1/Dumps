-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "GlitchedItemEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlitchedItemEffectController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), getItemMeta (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.EntityChangeHeldItem:connect(function(p3) -- line: 31
        -- upvalues: p2 (copy), getItemMeta (copy)
        if not p3.entity then
            return nil
        end

        local item = p3.item

        if item ~= nil then
            item = item.Name
        end

        if not item then
            return nil
        end

        if getItemMeta(item).glitched then
            p2:playGlitchParticlesOnHand(p3.entity:getInstance())
        end
    end)
end

function self.playGlitchParticlesOnHand(_, p5, _, _) -- line: 49
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    task.spawn(function() -- line: 50
        -- upvalues: p5 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.GlitchedItemEffect:Clone()

        clone.Name = "GlitchEffectHand"
        clone.Parent = Workspace
        clone.Transparency = 1
        task.wait(0.3)

        local RightHandPosition = p5.RightHand.Position

        clone.CFrame = CFrame.new(RightHandPosition)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1.5
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
