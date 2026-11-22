-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local LogLevel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").LogLevel
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local FailureReasonCodes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "sink-handlers", "failure-reason-codes").FailureReasonCodes
local v1, v2

local function setOverrideMinLogLevel(p1) -- line: 12
    -- upvalues: LogLevel (copy), v1 (ref)
    if p1 >= 0 and p1 <= LogLevel.Fatal then
        v1 = p1
    end
end

local function setOverrideMaxLogLevel(p2) -- line: 17
    -- upvalues: LogLevel (copy), v2 (ref)
    if p2 >= 0 and p2 <= LogLevel.Fatal then
        v2 = p2
    end
end

local function applyLogLevelConfig() -- line: 22
    -- upvalues: LogLevel (copy), ConfigType (copy), getConfig (copy), v1 (ref)
    local v3 = getConfig(ConfigType.LogLevel)

    if v3 ~= nil and v3 >= 0 and v3 <= LogLevel.Fatal then
        v1 = v3
    end
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "LogLevelHandler"
    end
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4, p5, p6) -- line: 40
    -- upvalues: LogLevel (copy), RunService (copy), default (copy), v1 (ref), v2 (ref)
    local v6 = if p4 == nil then LogLevel.Information else p4
    local v7 = if p5 == nil then LogLevel.Fatal else p5
    local v8 = p6 ~= nil and p6

    p3.minLogLevel = v6
    p3.maxLogLevel = v7
    p3.overridable = v8

    if v8 and RunService:IsClient() then
        default.Client:Get("OverrideConsoleOutputLogLevel"):Connect(function(p7) -- line: 54
            -- upvalues: LogLevel (copy), v1 (ref), v2 (ref)
            if p7.minLogLevel ~= nil then
                local minLogLevel = p7.minLogLevel

                if minLogLevel >= 0 and minLogLevel <= LogLevel.Fatal then
                    v1 = minLogLevel
                end
            end

            if p7.maxLogLevel ~= nil then
                local maxLogLevel = p7.maxLogLevel

                if maxLogLevel >= 0 and maxLogLevel <= LogLevel.Fatal then
                    v2 = maxLogLevel
                end
            end
        end)
    end
end

function self.handle(p8, p9) -- line: 64
    -- upvalues: FailureReasonCodes (copy), v1 (ref), v2 (ref)
    if p8.overridable and p8.minLogLevel == nil and v1 ~= nil then
        p8.minLogLevel = v1
    end

    if p8.overridable and p8.maxLogLevel == nil and v2 ~= nil then
        p8.maxLogLevel = v2
    end

    local v9

    if p8.overridable then
        v9 = v1

        if v9 == nil then
            v9 = p8.minLogLevel
        end
    else
        v9 = p8.minLogLevel
    end

    local v10

    if p8.overridable then
        v10 = v2

        if v10 == nil then
            v10 = p8.maxLogLevel
        end
    else
        v10 = p8.maxLogLevel
    end

    if p9.Level < v9 then
        return {
            success = false,
            failureReason = FailureReasonCodes.MinLogLevelNotMet
        }
    end

    if v10 < p9.Level then
        return {
            success = false,
            failureReason = FailureReasonCodes.MaxLogLevelNotMet
        }
    end

    return {
        success = true,
        logEvent = p9
    }
end

return {
    setOverrideMinLogLevel = setOverrideMinLogLevel,
    setOverrideMaxLogLevel = setOverrideMaxLogLevel,
    applyLogLevelConfig = applyLogLevelConfig,
    LogLevelHandler = self
}
