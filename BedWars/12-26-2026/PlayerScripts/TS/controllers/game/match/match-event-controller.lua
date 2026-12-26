-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AddMatchEventCountdownZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").AddMatchEventCountdownZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MatchEventController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MatchEventController"
    p1.activeCountdowns = {}
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitController (copy), AddMatchEventCountdownZap (copy)
    KnitController.KnitStart(p2)
    AddMatchEventCountdownZap.On(function(p3, p4, p5, p6, p7, p8, p9, p10) -- line: 29
        -- upvalues: p2 (copy)
        p2:addMatchEventCountdown({
            id = p3,
            image = p4,
            name = p5,
            time = p6,
            isOnTopHud = p7,
            themeColor = p8,
            textColor = p9,
            textTransparency = p10
        })
    end)
end

function self.addMatchEventCountdown(p11, p12) -- line: 43
    -- upvalues: Workspace (copy), ClientStore (copy)
    ClientStore:dispatch({
        type = "GameAddMatchEvent",
        matchEvent = p12
    })
    table.insert(p11.activeCountdowns, p12.id)

    local v3 = p12.time - Workspace:GetServerTimeNow()

    task.delay(v3, function() -- line: 53
        -- upvalues: p11 (copy), p12 (copy), ClientStore (copy)
        local v4 = ClientStore:getState().Game.matchEvents[p12.id]

        if v4 ~= nil then
            v4 = v4.time
        end

        if v4 == p12.time then
            p11:removeMatchEventCountdown(p12.id)
        end
    end)

    return nil
end

function self.removeMatchEventCountdown(p13, p14) -- line: 67
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "GameRemoveMatchEvent",
        matchEventId = p14
    })

    local n1 = -1

    for v5, v6 in p13.activeCountdowns do
        local _ = v5 - 1

        if v6 == p14 == true then
            n1 = v5 - 1
            break
        end
    end

    table.remove(p13.activeCountdowns, n1 + 1)
end

function self.removeAllMatchEventCountdowns(p15) -- line: 88
    for v7, v8 in p15.activeCountdowns do
        local _ = v7 - 1

        p15:removeMatchEventCountdown(v8)
    end
end

KnitClient.CreateController(self.new())

return nil
