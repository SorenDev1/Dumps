-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "StatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StatusEffectController"
    p1.handlerClassDefinitionsMap = {}
    p1.handlerClassInstancesMap = {}
    p1.statusEffectMaids = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchCollectionTag (copy), v1 (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    Players.PlayerRemoving:Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), ClientSyncEvents (copy), EntityUtil (copy), StatusEffectUtil (copy)
        local v4 = EntityUtil:getEntity(p3)

        if v4 ~= nil then
            v4 = v4:getInstance()
        end

        if not v4 then
            return nil
        end

        for _, v5 in (StatusEffectUtil:getAllActive(v4)) do
            ClientSyncEvents.StatusEffectRemoved:fire(v4, v5.statusEffect)

            local v6 = p2.statusEffectMaids[v5.statusEffect]

            if v6 ~= nil then
                local v7 = v6[v4]

                if v7 ~= nil then
                    v7:DoCleaning()
                end
            end
        end
    end)
    WatchCollectionTag("entity", function(p4) -- line: 61
        -- upvalues: p2 (copy), v1 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        local t4 = {}

        for v8, v9 in (StatusEffectUtil:getAllActive(p4)) do
            local _ = v8 - 1

            p2:setupStatusEffect(p4, v9.statusEffect, t4)
        end

        for v10, v11 in (v1.values(StatusEffectType)) do
            local _ = v10 - 1
            local v12 = StatusEffectUtil:getAttributeName(v11)

            p4:GetAttributeChangedSignal(v12):Connect(function() -- line: 76
                -- upvalues: p4 (copy), t4 (copy), v11 (copy), v12 (copy), p2 (copy)
                local Attribute = p4:GetAttribute(v12)

                if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
                    p2:setupStatusEffect(p4, v11, t4)
                else
                    local v13 = p2.statusEffectMaids[v11]

                    if v13 ~= nil then
                        local v14 = v13[p4]

                        if v14 ~= nil then
                            v14:DoCleaning()
                        end
                    end
                end
            end)
        end
    end)
end

function self.setHandler(p5, p6, p7) -- line: 100
    p5.handlerClassDefinitionsMap[p6] = p7
end

function self.setupStatusEffect(p8, p9, p10, p11) -- line: 106
    -- upvalues: MapUtil (copy), Maid (copy), ClientSyncEvents (copy), EntityUtil (copy), StatusEffectUtil (copy)
    local v15 = StatusEffectUtil:getAttributeName(p10)
    local v16 = MapUtil.getOrCreate(p8.statusEffectMaids, p10, {})
    local v17 = MapUtil.getOrCreate(v16, p9, Maid.new())
    local Attribute = p9:GetAttribute(v15)

    if Attribute == 0 or Attribute ~= Attribute or not Attribute then
        v17:DoCleaning()

        return nil
    end

    if not EntityUtil:getEntity(p9) then
        return nil
    end

    if p11[p10] ~= nil then
        ClientSyncEvents.StatusEffectReapplied:fire(p9, p10)

        return nil
    end

    p11[p10] = true
    ClientSyncEvents.StatusEffectAdded:fire(p9, p10)

    local v18 = p8.handlerClassInstancesMap[p10]
    local v19 = v18

    if v18 then
        v18:apply(p9, p10)
    else
        local v20 = p8.handlerClassDefinitionsMap[p10]

        if v20 then
            local v21 = v20.new()

            v19 = v21
            p8.handlerClassInstancesMap[p10] = v21
            v21:apply(p9, p10)
        end
    end

    v17:GiveTask(p9:GetAttributeChangedSignal(v15 .. "_stacks"):Connect(function() -- line: 154
        -- upvalues: p9 (copy), p10 (copy), v15 (copy), ClientSyncEvents (copy)
        if p9:GetAttribute(v15 .. "_stacks") ~= nil then
            ClientSyncEvents.StatusEffectChanged:fire(p9, p10)
        end
    end))
    v17:GiveTask(p9:GetAttributeChangedSignal(v15):Connect(function() -- line: 161
        -- upvalues: p9 (copy), p10 (copy), v15 (copy), ClientSyncEvents (copy)
        if p9:GetAttribute(v15) ~= nil then
            ClientSyncEvents.StatusEffectChanged:fire(p9, p10)
        end
    end))
    v17:GiveTask(function() -- line: 168
        -- upvalues: p9 (copy), p10 (copy), p11 (copy), v16 (copy), v17 (copy), v19 (ref), ClientSyncEvents (copy)
        ClientSyncEvents.StatusEffectRemoved:fire(p9, p10)
        p11[p10] = nil

        local v22 = v19

        if v22 ~= nil then
            v22:remove(p9, p10)
        end

        v16[p9] = nil
        v17:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
