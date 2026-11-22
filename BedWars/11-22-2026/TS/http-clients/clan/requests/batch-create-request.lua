-- https://lua.expert

local services = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Workspace = services.HttpService, services.Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "BatchCreateRequest"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 19
    p1.creates = p2
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BatchCreateRequestBuilder"
    end
})

self2.__index = self2

function self2.new(...) -- line: 31
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p3) -- line: 35
    p3.creates = {}
end

function self2.appendClanCreate(p4, p5, p6) -- line: 38
    -- upvalues: HttpService (copy), Workspace (copy)
    local n1 = -1

    for v5, v6 in p4.creates do
        local _ = v5 - 1

        if v6.clanId == p5.clanId == true then
            n1 = v5 - 1
            break
        end
    end

    if n1 >= 0 then
        table.remove(p4.creates, n1 + 1)
    end

    local t7 = {
        actionId = "CreateClan",
        performedByUserId = p6,
        timestamp = DateTime.fromUnixTimestamp(Workspace:GetServerTimeNow()):ToIsoDate(),
        uuid = HttpService:GenerateGUID(false),
        data = {
            createClan = {
                name = p5.name,
                description = p5.desc,
                tag = p5.tag
            }
        }
    }
    local creates = p4.creates
    local t8 = {}

    for v7, v8 in p5 do
        t8[v7] = v8
    end

    t8.auditLogs = { t7 }
    table.insert(creates, t8)

    return p4
end

function self2.build(p7) -- line: 79
    -- upvalues: self (copy)
    return self.new(p7.creates)
end

function self2.getCreates(p8) -- line: 82
    return p8.creates
end

function self2.clear(p9) -- line: 85
    table.clear(p9.creates)
end

function self2.clearAllExcept(p10, p11) -- line: 88
    local creates = p10.creates
    local t9 = {}
    local n2 = 0

    for v9, v10 in creates do
        local _ = v9 - 1
        local clanId = v10.clanId

        if table.find(p11, clanId) ~= nil == true then
            n2 += 1
            t9[n2] = v10
        end
    end

    p10.creates = t9
end

return {
    BatchCreateRequest = self,
    BatchCreateRequestBuilder = self2
}
