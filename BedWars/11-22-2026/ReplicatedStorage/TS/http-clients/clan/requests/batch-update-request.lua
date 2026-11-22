-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local ClanAuditLog = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "http-clients", "clan", "clan-audit-log").ClanAuditLog
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BatchUpdateRequest"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 17
    p1.updates = p2
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BatchUpdateRequestBuilder"
    end
})

self2.__index = self2

function self2.new(...) -- line: 29
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p3) -- line: 33
    p3.updates = {}
end

function self2.appendClanUpdate(p4, p5, p6) -- line: 36
    local n1 = -1

    for v5, v6 in p4.updates do
        local _ = v5 - 1

        if v6.clanId == p5.clanId == true then
            n1 = v5 - 1
            break
        end
    end

    local v7

    if n1 >= 0 then
        v7 = p4:mergeDuplicateUpdates(p4.updates[n1 + 1], p5, p6)
        table.remove(p4.updates, n1 + 1)
    else
        v7 = p4:createClanUpdate(p5, p6)
    end

    table.insert(p4.updates, v7)

    return p4
end

function self2.appendAuditLogOnly(p7, p8, p9) -- line: 64
    local v8

    for v9, v10 in p7.updates do
        local _ = v9 - 1

        if v10.clanId == p8 == true then
            v8 = v10
            break
        end

        v8 = nil
    end

    if v8 then
        local auditLogs = v8.auditLogs

        if auditLogs ~= nil then
            table.insert(auditLogs, p9)
        end
    else
        table.insert(p7.updates, {
            clanId = p8,
            members = {},
            auditLogs = { p9 }
        })
    end

    return p7
end

function self2.build(p10) -- line: 96
    -- upvalues: self (copy)
    return self.new(p10.updates)
end

function self2.getUpdates(p11) -- line: 99
    return p11.updates
end

function self2.clear(p12) -- line: 102
    table.clear(p12.updates)
end

function self2.clearAllExcept(p13, p14) -- line: 105
    local updates = p13.updates
    local t8 = {}
    local n2 = 0

    for v11, v12 in updates do
        local _ = v11 - 1
        local clanId = v12.clanId

        if table.find(p14, clanId) ~= nil == true then
            n2 += 1
            t8[n2] = v12
        end
    end

    p13.updates = t8
end

function self2.mergeDuplicateUpdates(p15, p16, p17, p18) -- line: 124
    -- upvalues: ClanAuditLog (copy)
    local t9 = {}

    for v13, v14 in p16 do
        t9[v13] = v14
    end

    for v15, v16 in p17 do
        t9[v15] = v16
    end

    t9.members = p15:mergeClanMembersUpdates(p16, p17)

    local v17 = ClanAuditLog.getClanUpdateAuditLogs(p17, p18)
    local t10 = {}
    local v18 = #t10
    local v19 = t9.auditLogs or {}
    local v20 = #v19

    table.move(v19, 1, v20, v18 + 1, t10)

    local v21 = v18 + v20

    table.move(v17, 1, #v17, v21 + 1, t10)
    t9.auditLogs = t10

    return t9
end

function self2.mergeClanMembersUpdates(_, p20, p21) -- line: 146
    -- upvalues: MapUtil (copy)
    local t11 = {}
    local t12 = {}
    local v22 = #t12
    local v23 = p20.members or {}
    local v24 = #v23

    table.move(v23, 1, v24, v22 + 1, t12)

    local v25 = v22 + v24
    local v26 = p21.members or {}

    table.move(v26, 1, #v26, v25 + 1, t12)

    for v27, v28 in t12 do
        local _ = v27 - 1

        t11[v28.memberId] = v28.action
    end

    local v29 = MapUtil.entries(t11)

    local function v30(p22) -- line: 168
        return {
            memberId = p22[1],
            action = p22[2]
        }
    end

    local v31 = table.create(#v29)

    for v32, v33 in v29 do
        local _ = v32 - 1

        v31[v32] = {
            memberId = v33[1],
            action = v33[2]
        }
    end

    return v31
end

function self2.createClanUpdate(_, p24, p25) -- line: 184
    -- upvalues: ClanAuditLog (copy)
    local t13 = {}

    for v34, v35 in p24 do
        t13[v34] = v35
    end

    t13.auditLogs = ClanAuditLog.getClanUpdateAuditLogs(p24, p25)

    return t13
end

return {
    BatchUpdateRequest = self,
    BatchUpdateRequestBuilder = self2
}
