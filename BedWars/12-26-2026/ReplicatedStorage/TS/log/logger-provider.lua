-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ExtraLogDataProperties = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "extra-log-data").ExtraLogDataProperties
local t1 = {}

function t1.getLogger(p1) -- line: 14
    -- upvalues: default (copy), ExtraLogDataProperties (copy)
    return default.Default():ForProperty(ExtraLogDataProperties.Namespace, p1)
end

return {
    LoggerProvider = t1
}
