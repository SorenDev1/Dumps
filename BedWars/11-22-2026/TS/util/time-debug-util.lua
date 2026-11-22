-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, RunService = services.HttpService, services.RunService
local t1 = {}

function t1.startDebugTimer() -- line: 12
    -- upvalues: KnitClient (copy), KnitServer (copy), HttpService (copy), RunService (copy)
    local v1 = HttpService:GenerateGUID()

    if RunService:IsServer() then
        KnitServer.Services.DebugService.debugTimers[v1] = {
            endTime = nil,
            key = v1,
            startTime = os.clock()
        }
    else
        KnitClient.Controllers.DebugController.debugTimers[v1] = {
            endTime = nil,
            key = v1,
            startTime = os.clock()
        }
    end

    return v1
end

function t1.getDebugTimerResult(p1) -- line: 34
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v2 = if RunService:IsServer() then KnitServer.Services.DebugService.debugTimers[p1] else KnitClient.Controllers.DebugController.debugTimers[p1]

    if not v2 then
        return nil
    end

    v2.endTime = os.clock()

    return os.clock()
end

function t1.startDebugTimerArray() -- line: 52
    -- upvalues: KnitClient (copy), KnitServer (copy), HttpService (copy), RunService (copy)
    local v3 = HttpService:GenerateGUID()

    if RunService:IsServer() then
        KnitServer.Services.DebugService.debugTimerArrays[v3] = {}
    else
        KnitClient.Controllers.DebugController.debugTimerArrays[v3] = {}
    end

    return v3
end

function t1.getDebugTimerArrayResults(p2) -- line: 62
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v4 = if RunService:IsServer() then KnitServer.Services.DebugService.debugTimerArrays[p2] else KnitClient.Controllers.DebugController.debugTimerArrays[p2]

    if not v4 then
        return nil
    end

    local t2 = {}

    for v5, v6 in v4 do
        local _ = v5 - 1
        local endTime = v6.endTime

        if endTime ~= 0 and endTime == endTime and endTime then
            table.insert(t2, v6.endTime - v6.startTime)
        end
    end

    local _ = math.min(unpack(t2)) * 1000
    local _ = math.max(unpack(t2)) * 1000

    local function v8(p3, p4) -- line: 90
        return p3 + p4
    end

    if #t2 == 0 then
        error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
    end

    local v9 = t2[1]

    for i = 2, #t2 do
        local v10 = t2[i]
        local _ = i - 1

        v9 += v10
    end

    local _ = v9 / #t2 * 1000

    return t2
end

function t1.startDebugTimerInArray(p5) -- line: 107
    -- upvalues: KnitClient (copy), KnitServer (copy), HttpService (copy), RunService (copy)
    local v11 = if RunService:IsServer() then KnitServer.Services.DebugService.debugTimerArrays[p5] or {} else KnitClient.Controllers.DebugController.debugTimerArrays[p5] or {}

    if not v11 then
        return ""
    end

    local v12 = HttpService:GenerateGUID()

    table.insert(v11, {
        endTime = nil,
        key = v12,
        startTime = os.clock()
    })

    if RunService:IsServer() then
        KnitServer.Services.DebugService.debugTimerArrays[p5] = v11
    else
        KnitClient.Controllers.DebugController.debugTimerArrays[p5] = v11
    end

    return v12
end

function t1.endDebugTimerInArray(p6, p7) -- line: 151
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v13 = if RunService:IsServer() then KnitServer.Services.DebugService.debugTimerArrays[p6] or {} else KnitClient.Controllers.DebugController.debugTimerArrays[p6] or {}
    local v14

    for v15, v16 in v13 do
        local _ = v15 - 1

        if v16.key == p7 == true then
            v14 = v16
            break
        end

        v14 = nil
    end

    if not v14 or v14.endTime ~= nil then
        return nil
    end

    v14.endTime = os.clock()

    return v14.endTime - v14.startTime
end

return {
    TimeDebugUtil = t1
}
