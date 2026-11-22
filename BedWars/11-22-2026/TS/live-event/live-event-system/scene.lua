-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MinPriorityQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").MinPriorityQueue
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out")
local default, Logger = out.default, out.Logger
local match = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "variant", "out").match
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "live-event-system", "scene-state")
local SceneState, WriteableSceneState = v1.SceneState, v1.WriteableSceneState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "Scene"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 23
    -- upvalues: MinPriorityQueue (copy), default (copy), Logger (copy), match (copy), WriteableSceneState (copy)
    p1.preloadRan = false
    p1.state = WriteableSceneState.new()
    p1.recentErrors = {}
    p1.heartbeatBehaviors = MinPriorityQueue.new()
    p1.steppedBehaviors = MinPriorityQueue.new()
    p1.rendersteppedBehaviors = MinPriorityQueue.new()
    p1.behaviorStateHistory = {}
    p1.logger = Logger:configure():WriteTo(default.RobloxOutput({
        Prefix = p2.sceneName
    })):Create()
    p1.timeConfig = p2.timeConfig
    p1.preloadDefinition = p2.preload or {}
    p1.length = match(p2.timeConfig, {
        betweenDates = function(p3) -- betweenDates | line: 37
            return p3.endDate.UnixTimestamp - p3.startDate.UnixTimestamp
        end,
        startDateAndLength = function(p4) -- startDateAndLength | line: 40
            return p4.length
        end
    })
end

function self.registerBehavior(p5, p6, p7) -- line: 45
    if p6.event == "RenderStepped" then
        local rendersteppedBehaviors = p5.rendersteppedBehaviors
        local t4 = {
            name = p6.name,
            func = p7,
            init = p6.init
        }
        local priority = p6.priority

        if priority == nil then
            priority = 0
        end

        rendersteppedBehaviors:InsertWithPriority(t4, priority)
    elseif p6.event == "Heartbeat" then
        local heartbeatBehaviors = p5.heartbeatBehaviors
        local t5 = {
            name = p6.name,
            func = p7,
            init = p6.init
        }
        local priority = p6.priority

        if priority == nil then
            priority = 0
        end

        heartbeatBehaviors:InsertWithPriority(t5, priority)
    elseif p6.event == "Stepped" then
        local steppedBehaviors = p5.steppedBehaviors
        local t6 = {
            name = p6.name,
            func = p7,
            init = p6.init
        }
        local priority = p6.priority

        if priority == nil then
            priority = 0
        end

        steppedBehaviors:InsertWithPriority(t6, priority)
    end
end

function self.registerBehaviorTable(p8, p9) -- line: 84
    p8:registerBehavior({
        name = p9.name,
        event = p9.event,
        priority = p9.priority,
        init = p9.init
    }, p9.func)
end

function self.isActive(p10, p11) -- line: 92
    return p10:isNearlyActive(p11, 0)
end

function self.isNearlyActive(p12, p13, p14) -- line: 95
    -- upvalues: match (copy)
    return match(p12.timeConfig, {
        betweenDates = function(p15) -- betweenDates | line: 97
            -- upvalues: p13 (copy), p14 (copy)
            return p13 > p15.startDate.UnixTimestampMillis - p14 * 1000 and p13 < p15.endDate.UnixTimestampMillis
        end,
        startDateAndLength = function(p16) -- startDateAndLength | line: 104
            -- upvalues: p13 (copy), p14 (copy)
            return p13 > p16.startDate.UnixTimestampMillis - p14 * 1000 and p13 < p16.startDate.UnixTimestampMillis + p16.length * 1000
        end
    })
end

function self.getStartDate(p17) -- line: 113
    -- upvalues: match (copy)
    return match(p17.timeConfig, {
        betweenDates = function(p18) -- betweenDates | line: 115
            return p18.startDate.UnixTimestamp
        end,
        startDateAndLength = function(p19) -- startDateAndLength | line: 118
            return p19.startDate.UnixTimestamp
        end
    })
end

function self.getEndDate(p20) -- line: 123
    -- upvalues: match (copy)
    return match(p20.timeConfig, {
        betweenDates = function(p21) -- betweenDates | line: 125
            return p21.endDate.UnixTimestamp
        end,
        startDateAndLength = function(p22) -- startDateAndLength | line: 128
            return p22.startDate.UnixTimestamp + p22.length
        end
    })
end

function self.getLength(p23) -- line: 133
    -- upvalues: match (copy)
    return match(p23.timeConfig, {
        betweenDates = function(p24) -- betweenDates | line: 135
            return p24.endDate.UnixTimestamp - p24.startDate.UnixTimestamp
        end,
        startDateAndLength = function(p25) -- startDateAndLength | line: 138
            return p25.length
        end
    })
end

function self.overrideState(p26, p27) -- line: 143
    p26.state = p27
end

function self.overrideTimeConfig(p28, p29) -- line: 146
    -- upvalues: match (copy)
    p28.timeConfig = p29
    p28.length = match(p29, {
        betweenDates = function(p30) -- betweenDates | line: 149
            return p30.endDate.UnixTimestamp - p30.startDate.UnixTimestamp
        end,
        startDateAndLength = function(p31) -- startDateAndLength | line: 152
            return p31.length
        end
    })
end

function self.setChainInfo(p32, p33, p34, p35) -- line: 157
    p32.chainInfo = {
        stageInChain = p33,
        length1 = p34,
        length2 = p35
    }
end

function self.initBehaviors(p36) -- line: 164
    for _, v4 in p36.heartbeatBehaviors:Iterate() do
        if v4.Value.init ~= nil then
            task.spawn(function() -- line: 167
                -- upvalues: p36 (copy), v4 (copy)
                return v4.Value.init(p36.state)
            end)
        end
    end

    for _, v5 in p36.rendersteppedBehaviors:Iterate() do
        if v5.Value.init ~= nil then
            task.spawn(function() -- line: 174
                -- upvalues: p36 (copy), v5 (copy)
                return v5.Value.init(p36.state)
            end)
        end
    end

    for _, v6 in p36.steppedBehaviors:Iterate() do
        if v6.Value.init ~= nil then
            task.spawn(function() -- line: 181
                -- upvalues: p36 (copy), v6 (copy)
                return v6.Value.init(p36.state)
            end)
        end
    end
end

function self.step(p37, p38, p39, p40) -- line: 187
    -- upvalues: SceneState (copy)
    local v7

    if p40 == "Heartbeat" then
        v7 = p37.heartbeatBehaviors
    elseif p40 == "Stepped" then
        v7 = p37.steppedBehaviors
    else
        if p40 ~= "RenderStepped" then
            p37.logger:Error("{eventName} is not a valid event name", p40)

            return nil
        end

        v7 = p37.rendersteppedBehaviors
    end

    debug.profilebegin("Clean recent errors")

    for v8, v9 in p37.recentErrors do
        if os.clock() - v9.timestamp > 10 then
            p37.recentErrors[v8] = nil
        end
    end

    debug.profileend()

    for _, v10 in v7:Iterate() do
        local Value = v10.Value

        debug.profilebegin(Value.name)

        local v11 = coroutine.create(Value.func)
        local _coroutine = coroutine
        local t8 = {
            elapsedEventTime = p39,
            frameDeltaTime = p38,
            totalLength = p37:getLength(),
            chainInfo = p37.chainInfo
        }
        local state = p37.state
        local v12 = p37.behaviorStateHistory[Value.name]

        if v12 ~= nil then
            v12 = v12.oldState
        end

        local v13, v14 = _coroutine.resume(v11, t8, state, v12)

        if coroutine.status(v11) ~= "dead" then
            coroutine.close(v11)
            task.spawn(function() -- line: 228
                -- upvalues: p37 (copy), Value (copy)
                p37.logger:Error("Live event behavior " .. Value.name .. " yielded. Yielding in live event behaviors is forbidden")
            end)
        end

        if not v13 and type(v14) == "string" and p37.recentErrors[v14] == nil then
            p37.recentErrors[v14] = {
                timestamp = os.clock()
            }
            task.spawn(error, v14)
            p37.logger:Warn("The above error will be suppressed for 10 seconds")
        end

        debug.profilebegin("cloning state")

        local v15 = p37.state:getRaw()

        p37.behaviorStateHistory[Value.name] = {
            oldState = SceneState.new(v15)
        }
        debug.profileend()
        debug.profileend()
    end
end

return {
    Scene = self
}
