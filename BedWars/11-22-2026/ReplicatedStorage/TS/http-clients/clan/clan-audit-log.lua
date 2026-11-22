-- https://lua.expert

local services = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Workspace = services.HttpService, services.Workspace
local auditJoinClan, auditLeaveClan, auditInfoUpdate, toLogs
local t1 = {}

function t1.getClanUpdateAuditLogs(p1, p2) -- line: 10
    -- upvalues: Workspace (copy), auditJoinClan (ref), auditLeaveClan (ref), auditInfoUpdate (ref), toLogs (ref)
    local v1 = DateTime.fromUnixTimestamp(Workspace:GetServerTimeNow()):ToIsoDate()
    local t2 = {}
    local t3 = {
        auditJoinClan(p1, p2),
        auditLeaveClan(p1, p2),
        auditInfoUpdate(p1)
    }

    local function v2(p3) -- line: 14
        return p3[1] ~= "None"
    end

    local t4 = {}
    local n1 = 0

    for v3, v4 in t3 do
        local _ = v3 - 1

        if v4[1] ~= "None" == true then
            n1 += 1
            t4[n1] = v4
        end
    end

    local function v5(p4) -- line: 27
        -- upvalues: p2 (copy), v1 (copy), t2 (copy), toLogs (ref)
        for v6, v7 in (toLogs(v1, p2, p4)) do
            local _ = v6 - 1

            table.insert(t2, v7)

            local _ = #t2
        end
    end

    for v8, v9 in t4 do
        v5(v9, v8 - 1, t4)
    end

    return t2
end

function toLogs(p5, p6, p7) -- line: 46
    -- upvalues: HttpService (copy)
    local v10 = p7[1]
    local v11 = p7[2]
    local v12 = table.create(#v11)

    for v13, v14 in v11 do
        local _ = v13 - 1

        v12[v13] = {
            timestamp = p5,
            actionId = v10,
            performedByUserId = p6,
            uuid = HttpService:GenerateGUID(false),
            data = v14
        }
    end

    return v12
end

function auditJoinClan(p8, p9) -- line: 66
    local members = p8.members

    if members ~= nil then
        local function v15(p10) -- line: 69
            return p10.action == "ADD"
        end

        local t5 = {}
        local n2 = 0

        for v16, v17 in members do
            local _ = v16 - 1

            if v17.action == "ADD" == true then
                n2 += 1
                t5[n2] = v17
            end
        end

        members = t5
    end

    if not members or #members == 0 then
        return {
            "None",
            {}
        }
    end

    local v18 = table.create(#members)

    for v19, _ in members do
        local _ = v19 - 1

        v18[v19] = {
            joinClan = {
                acceptedByUserId = p9
            }
        }
    end

    return { "JoinClan", v18 }
end

function auditLeaveClan(p11, p12) -- line: 107
    local members = p11.members

    if members ~= nil then
        local function v20(p13) -- line: 110
            return p13.action == "REMOVE"
        end

        local t6 = {}
        local n3 = 0

        for v21, v22 in members do
            local _ = v21 - 1

            if v22.action == "REMOVE" == true then
                n3 += 1
                t6[n3] = v22
            end
        end

        members = t6
    end

    if not members or #members == 0 then
        return {
            "None",
            {}
        }
    end

    local v23 = table.create(#members)

    for v24, v25 in members do
        local _ = v24 - 1

        v23[v24] = {
            leaveClan = {
                userIdLeft = v25.memberId,
                kickedByUserId = p12
            }
        }
    end

    return { "LeaveClan", v23 }
end

function auditInfoUpdate(p14) -- line: 146
    if p14.name == nil and p14.tag == nil and p14.desc == nil then
        return {
            "None",
            {}
        }
    end

    return {
        "InfoChange",
        {
            {
                infoChange = {
                    name = p14.name,
                    tag = p14.tag,
                    description = p14.desc
                }
            }
        }
    }
end

return {
    ClanAuditLog = t1
}
