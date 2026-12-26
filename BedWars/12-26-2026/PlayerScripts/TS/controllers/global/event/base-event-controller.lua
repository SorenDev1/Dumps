-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "BaseEventController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2) -- line: 15
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.eventTypes = p2
    p1.Name = "BaseEventController"
end

function self.KnitStart(p3) -- line: 20
    -- upvalues: KnitController (copy), EventMeta (copy)
    KnitController.KnitStart(p3)

    local eventTypes = p3.eventTypes

    local function v2(p4) -- line: 23
        -- upvalues: EventMeta (copy)
        local v3 = EventMeta[p4]

        return v3.active and os.time() < v3.endDate
    end

    local v4 = false

    for v5, v6 in eventTypes do
        local _ = v5 - 1
        local v7 = EventMeta[v6]

        if v7.active and os.time() < v7.endDate then
            v4 = true
            break
        end
    end

    if v4 then
        p3:onEventInit()
    end
end

return {
    BaseEventController = self
}
