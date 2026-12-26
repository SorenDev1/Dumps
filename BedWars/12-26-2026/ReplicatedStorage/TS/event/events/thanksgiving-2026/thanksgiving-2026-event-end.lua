-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local t1 = {}

function t1.hasEnded() -- line: 13
    -- upvalues: EventMeta (copy), Thanksgiving2026Constants (copy)
    return os.time() > EventMeta[Thanksgiving2026Constants.EVENT_TYPE].endDate
end

return {
    Thanksgiving2026EventEnd = t1
}
