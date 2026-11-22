-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local FRIENDLY_BLOCK_COLOR = RuntimeLib.import(script, script.Parent, "gum-block-controller").FRIENDLY_BLOCK_COLOR
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "GumballLauncherEquippedController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GumballLauncherEquippedController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: Flamework (copy), ClientSyncEvents (copy), HandKnitController (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), FRIENDLY_BLOCK_COLOR (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 32
        -- upvalues: Flamework (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), FRIENDLY_BLOCK_COLOR (copy)
        if p3:isLocalShooter() and p3.projectileType == "gumball" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.GUMBALL_LAUNCHER, getItemMeta(ItemType.GUMBALL_LAUNCHER).projectileSource.fireDelaySec, {
                cooldownBar = {
                    color = FRIENDLY_BLOCK_COLOR
                }
            })
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 42
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.GUMBALL_LAUNCHER
end

function self.onEnable(p6, _, _) -- line: 45
    -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
    p6:setupYield(function() -- line: 46
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v3 = Maid.new()

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.GUMBALL_LAUNCHER))

        return function() -- line: 49
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 54
end

KnitClient.CreateController(self.new())

return nil
