-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Disambiguator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Disambiguator
local FailureReasonCodes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "sink-handlers", "failure-reason-codes").FailureReasonCodes
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "LogSampleHandler"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 17
    -- upvalues: Disambiguator (copy)
    p1.sampleRate = p2
    p1.minOverrideLogLevel = p3

    local v3 = Disambiguator.hashDisambiguators({ game.JobId })

    p1.shouldSend = Random.new(v3):NextNumber() < p1.sampleRate
end

function self.handle(p4, p5) -- line: 27
    -- upvalues: FailureReasonCodes (copy)
    local shouldSend = p4.shouldSend

    if not shouldSend then
        local minOverrideLogLevel = p4.minOverrideLogLevel

        if minOverrideLogLevel ~= 0 and minOverrideLogLevel == minOverrideLogLevel then
            minOverrideLogLevel = minOverrideLogLevel and p5.Level >= p4.minOverrideLogLevel
        end

        shouldSend = minOverrideLogLevel
    end

    if shouldSend ~= 0 and shouldSend == shouldSend and shouldSend then
        return {
            success = true,
            logEvent = p5
        }
    end

    return {
        success = false,
        failureReason = FailureReasonCodes.SampleRate
    }
end

return {
    LogSampleHandler = self
}
