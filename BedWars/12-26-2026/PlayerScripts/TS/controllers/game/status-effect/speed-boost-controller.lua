-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SpeedBoostController"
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
    p1.Name = "SpeedBoostController"
    p1.playerSpeedMaids = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), KnitClient (copy), Maid (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3.statusEffect ~= StatusEffectType.GENERIC_SPEED_BOOST then
            return nil
        end

        local entityInstance = p3.entityInstance
        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3:getInstance()
        end

        if entityInstance ~= v3 then
            return nil
        end

        local v4 = p2.playerSpeedMaids[Players.LocalPlayer]

        if v4 then
            v4:DoCleaning()
        end

        local v5 = Maid.new()

        p2.playerSpeedMaids[Players.LocalPlayer] = v5

        local v6 = StatusEffectUtil:getActive(p3.entityInstance, StatusEffectType.GENERIC_SPEED_BOOST)

        if v6 ~= nil then
            v6 = v6.extraNumbers
        end

        local v7 = if v6 == nil then 1 elseif #v6 >= 1 then v6[1] else 1

        v5:GiveTask((KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = v7
        })))
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 69
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.GENERIC_SPEED_BOOST then
            return nil
        end

        local entityInstance = p4.entityInstance
        local v8 = EntityUtil:getEntity(Players.LocalPlayer)

        if v8 ~= nil then
            v8 = v8:getInstance()
        end

        if entityInstance ~= v8 then
            return nil
        end

        local v9 = p2.playerSpeedMaids[Players.LocalPlayer]

        if v9 then
            v9:DoCleaning()
            p2.playerSpeedMaids[Players.LocalPlayer] = nil
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
