-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "MurdererThrowingKnifeController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MurdererThrowingKnifeController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: Players (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), EntityUtil (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p3) -- line: 35
        -- upvalues: Players (copy), Workspace (copy), EntityUtil (copy), ItemType (copy)
        if p3.handItem.itemType ~= ItemType.MURDERER_THROWING_KNIFE then
            return
        end

        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if v3 ~= nil then
            v3:getInstance()
        end

        local MurdererReadyTime = Players.LocalPlayer:GetAttribute("MurdererReadyTime")

        if MurdererReadyTime == nil then
            MurdererReadyTime = 0
        end

        if Workspace:GetServerTimeNow() < MurdererReadyTime then
            p3:setCancelled(true)
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 53
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.MURDERER_THROWING_KNIFE
end

function self.onEnable(p6, _, _) -- line: 56
    -- upvalues: Flamework (copy), ColorUtil (copy), Maid (copy), CooldownId (copy)
    p6:setupYield(function() -- line: 57
        -- upvalues: Flamework (copy), ColorUtil (copy), Maid (copy), CooldownId (copy)
        local v4 = Maid.new()

        task.wait(0.2)
        v4:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.MURDERER_KILL, {
            title = {
                text = "KILL COOLDOWN",
                color = ColorUtil.WHITE
            }
        }))

        return function() -- line: 66
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 71
end

KnitClient.CreateController(self.new())

return nil
