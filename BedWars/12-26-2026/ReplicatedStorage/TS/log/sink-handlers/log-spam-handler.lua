-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireMap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireMap
local EncodeJSON = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "Util", "TableUtil").EncodeJSON
local LogLevel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").LogLevel
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "message-templates", "out")
local MessageTemplateParser, PlainTextMessageTemplateRenderer = out.MessageTemplateParser, out.PlainTextMessageTemplateRenderer
local extractExtraLogData = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "extra-log-data").extractExtraLogData
local FailureReasonCodes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "sink-handlers", "failure-reason-codes").FailureReasonCodes
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "LogSpamHandler"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 23
    -- upvalues: ExpireMap (copy), LogLevel (copy)
    local v3 = if p3 == nil then LogLevel.Error else p3

    p1.timeoutSeconds = p2
    p1.maxLogLevel = v3
    p1.sentLogs = ExpireMap.new(p2)
end

function self.handle(p4, p5) -- line: 31
    -- upvalues: EncodeJSON (copy), MessageTemplateParser (copy), PlainTextMessageTemplateRenderer (copy), extractExtraLogData (copy), FailureReasonCodes (copy)
    if p5.Level <= p4.maxLogLevel then
        local v4 = PlainTextMessageTemplateRenderer.new(MessageTemplateParser.GetTokens(p5.Template)):Render(p5) .. EncodeJSON(extractExtraLogData(p5))

        if p4.sentLogs:has(v4) then
            return {
                success = false,
                failureReason = FailureReasonCodes.Spam
            }
        end

        p4.sentLogs:set(v4, nil)

        return {
            success = true,
            logEvent = p5
        }
    end

    return {
        success = true,
        logEvent = p5
    }
end

return {
    LogSpamHandler = self
}
