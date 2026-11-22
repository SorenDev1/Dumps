-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "message-templates", "out")
local MessageTemplateParser, PlainTextMessageTemplateRenderer = out.MessageTemplateParser, out.PlainTextMessageTemplateRenderer
local ExtraLogDataProperties = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "extra-log-data").ExtraLogDataProperties
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ServerLogEventSink"
    end
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    p1.defaultNamespace = "ClientUnknown"
end

function self.Emit(p2, p3) -- line: 27
    -- upvalues: MessageTemplateParser (copy), PlainTextMessageTemplateRenderer (copy), ExtraLogDataProperties (copy), default (copy)
    local v3 = p3[ExtraLogDataProperties.Namespace]

    if v3 == nil then
        v3 = p2.defaultNamespace
    end

    local v4 = tostring(v3)
    local v5 = PlainTextMessageTemplateRenderer.new(MessageTemplateParser.GetTokens(p3.Template)):Render(p3)

    default.Client:Get("LogMessage"):CallServerAsync(v5, v4, p3.Level)
end

return {
    ServerLogEventSink = self
}
