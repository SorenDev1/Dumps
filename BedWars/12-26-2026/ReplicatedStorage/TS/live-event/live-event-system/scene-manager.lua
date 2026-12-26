-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, StarterGui, Workspace = services.Players, services.RunService, services.StarterGui, services.Workspace
local match = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "variant", "out").match
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WriteableSceneState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "live-event-system", "scene-state").WriteableSceneState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "SceneManager"
    end
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: DeviceUtil (copy), make (copy), src (copy), Players (copy), RunService (copy), StarterGui (copy), Workspace (copy)
    p1.timeOffset = 0
    p1.scenes = {}

    if not RunService:IsClient() then
        p1.root = src.new(Workspace)

        return
    end

    p1.screenGui = make("ScreenGui", {
        Parent = if DeviceUtil.isHoarceKat() then StarterGui else Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    })
    p1.root = src.new(p1.screenGui)
end

function self.loadScene(p2, p3) -- line: 42
    table.insert(p2.scenes, p3)
end

function self.loadChainedScenes(p4, p5, p6) -- line: 47
    -- upvalues: WriteableSceneState (copy)
    if p5:getEndDate() ~= p6:getStartDate() then
        error("The end date of scene A and start date of scene B must be the same for them to chain")
    end

    local v3 = WriteableSceneState.new()

    p5:overrideState(v3)
    p6:overrideState(v3)
    p5:setChainInfo(0, p5:getLength(), p6:getLength())
    p6:setChainInfo(1, p5:getLength(), p6:getLength())
    p4:loadScene(p5)
    p4:loadScene(p6)
end

function self.getTimeMillis(p7) -- line: 59
    if p7.recordedServerTime == nil or p7.elaspedTimeSinceServerTimestamp == nil then
        return -1
    end

    return (p7.recordedServerTime + p7.elaspedTimeSinceServerTimestamp) * 1000
end

function self.getElapsedTimeForScene(p8, p9) -- line: 66
    -- upvalues: match (copy)
    local v4 = p8:getTimeMillis()

    if v4 < 0 then
        return 0
    end

    local function v5(p10) -- line: 71
        -- upvalues: v4 (copy)
        return (v4 - p10.startDate.UnixTimestampMillis) / 1000
    end

    return (match(p9.timeConfig, {
        betweenDates = v5,
        startDateAndLength = v5
    }))
end

function self.cleanAllState(p11) -- line: 88
    -- upvalues: src (copy), WriteableSceneState (copy)
    for _, v6 in p11.scenes do
        v6:overrideState(WriteableSceneState.new({}))
    end

    src.start(p11.root, function() -- line: 92
        -- upvalues: p11 (copy)
        for _, v7 in p11.scenes do
            v7:step(0, p11:getElapsedTimeForScene(v7), "Heartbeat")
        end
    end)
    src.start(p11.root, function() -- line: 98
    end)

    local screenGui = p11.screenGui

    if screenGui ~= nil then
        screenGui:Destroy()
    end
end

function self.begin(p12) -- line: 104
    -- upvalues: KnitClient (copy), default (copy), Maid (copy), src (copy), RunService (copy), Workspace (copy), default2 (copy)
    if RunService:IsClient() then
        task.spawn(function() -- line: 107
            -- upvalues: p12 (copy), default (copy), Workspace (copy), default2 (copy)
            local n1 = 0
            local v8 = false

            while true do
                if v8 then
                    n1 += 1
                else
                    v8 = true
                end

                if not (n1 < 3) then
                    break
                end

                local v9 = default2.Client:Get("GetServerUnixTime"):CallServer()

                if v9 then
                    p12.recordedServerTime = v9.unixTimeMillis / 1000 + (Workspace:GetServerTimeNow() - v9.serverTimeTaken)
                    p12.elaspedTimeSinceServerTimestamp = 0
                    default.Debug("Time taken to receive: ${time}ms", (Workspace:GetServerTimeNow() - v9.serverTimeTaken) * 1000)
                    default.Debug("DateTime.now() offset: {time}ms", (v9.unixTimeMillis / 1000 - (Workspace:GetServerTimeNow() - v9.serverTimeTaken) - DateTime.now().UnixTimestampMillis / 1000) * 1000)
                end

                task.wait(3)
            end
        end)
    else
        p12.recordedServerTime = DateTime.now().UnixTimestampMillis / 1000
        p12.elaspedTimeSinceServerTimestamp = 0
    end

    local v10 = Maid.new()

    for _, v11 in p12.scenes do
        v11:initBehaviors()
    end

    local elapsed = os.clock()

    v10:GiveTask(RunService.Heartbeat:Connect(function(p13) -- line: 142
        -- upvalues: p12 (copy), elapsed (ref), KnitClient (copy), src (copy), RunService (copy)
        debug.profilebegin("scene-manager heartbeat")

        if p12.elaspedTimeSinceServerTimestamp ~= nil then
            local elapsed2 = os.clock()

            p12.elaspedTimeSinceServerTimestamp += elapsed2 - elapsed
            elapsed = elapsed2
        end

        src.start(p12.root, function() -- line: 149
            -- upvalues: p13 (copy), p12 (copy), KnitClient (copy), src (copy), RunService (copy)
            for v12, v13 in pairs(p12.scenes) do
                if RunService:IsClient() and not v13.preloadRan and v13:isNearlyActive(p12:getTimeMillis(), 120) then
                    v13.preloadRan = true
                    KnitClient.Controllers.PreloadController:runPreload(v13.preloadDefinition)
                    v13.logger:Info("Running scene preload.")
                end

                if v13:isActive(p12:getTimeMillis()) then
                    local v14 = p12:getElapsedTimeForScene(v13)

                    if RunService:IsStudio() and RunService:IsClient() then
                        src.scope(function() -- line: 161
                            -- upvalues: v12 (copy), v13 (copy), p12 (copy), src (copy)
                            src.useKey(v12)

                            local v15, v16 = src.useState(0)

                            src.window(tostring((math.floor(v15))), function() -- line: 164
                                -- upvalues: v16 (copy), v13 (copy), src (copy)
                                v16((src.slider(v13:getLength())))
                            end)
                            p12.timeOffset = v15
                        end)
                    end

                    v13:step(p13, v14 + p12.timeOffset, "Heartbeat")
                end
            end
        end)
        debug.profileend()
    end))
    v10:GiveTask(RunService.Stepped:Connect(function(_, p15) -- line: 177
        -- upvalues: p12 (copy)
        for _, v19 in p12.scenes do
            if v19:isActive(p12:getTimeMillis()) then
                v19:step(p15, p12:getElapsedTimeForScene(v19) + p12.timeOffset, "Stepped")
            end
        end
    end))

    if RunService:IsClient() then
        v10:GiveTask(RunService.Heartbeat:Connect(function(p16) -- line: 186
            -- upvalues: p12 (copy)
            for _, v20 in p12.scenes do
                if v20:isActive(p12:getTimeMillis()) then
                    v20:step(p16, p12:getElapsedTimeForScene(v20) + p12.timeOffset, "Heartbeat")
                end
            end
        end))
    end

    return v10
end

return {
    SceneManager = self
}
