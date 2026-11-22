-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local SyncEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEvent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local TrainingRoomEntityDpsBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "training-room", "ui", "training-room-entity-dps-billboard").TrainingRoomEntityDpsBillboard
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "PlayerDpsUpdatedEvent"
    end
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 26
    p1.player = p2
    p1.dpsData = p3
    p1.clear = p4
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "TrainingRoomDpsCounterController"
    end,
    __index = GameKnitController
})

self2.__index = self2

function self2.new(...) -- line: 42
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p5) -- line: 46
    -- upvalues: SyncEvent (copy), GameKnitController (copy), GameType (copy), self (copy)
    GameKnitController.constructor(p5, { GameType.TRAINING_ROOM })
    p5.Name = "TrainingRoomDpsCounterController"
    p5.syncEvents = {
        PlayerDpsUpdatedEvent = SyncEvent.new(self)
    }
    p5.playerDpsMap = {}
    p5.dpsTrackingEnabled = true
end

function self2.onGameInit(p6) -- line: 55
    -- upvalues: Players (copy), EntityDamageEventZap (copy), EntityUtil (copy)
    EntityDamageEventZap.On(function(p7, p8, _, _, p11, _, _, _, _, _, _, _, _, _) -- line: 56
        -- upvalues: p6 (copy), Players (copy), EntityUtil (copy)
        if not p6.dpsTrackingEnabled or p11 ~= Players.LocalPlayer.Character then
            return nil
        end

        local v6 = p6:getDpsData(Players.LocalPlayer)

        if not v6.isRecording then
            p6:startRecordingDps(Players.LocalPlayer)
        end

        v6.totalDamage += p8

        local v7 = EntityUtil:getEntity(p7)

        if v7 ~= nil then
            v7 = v7:getInstance()
        end

        if v7 then
            local v8 = p6:getTargetDpsData(Players.LocalPlayer, v7)

            if not v8.isRecording then
                v8.isRecording = true
                v8.damageRecordingStartTime = tick()
                v8.totalDamage = 0
            end

            v8.totalDamage += p8
        end

        p6:fireUpdateDpsDataEvent(Players.LocalPlayer)
    end)
    p6:getDpsData(Players.LocalPlayer)
    p6:fireUpdateDpsDataEvent(Players.LocalPlayer)
end

function self2.getDpsData(p21, p22) -- line: 97
    -- upvalues: MapUtil (copy)
    return MapUtil.getOrCreate(p21.playerDpsMap, p22, {
        totalDamage = 0,
        isRecording = false,
        damageRecordingStartTime = tick(),
        targetDamageDataMap = {}
    })
end

function self2.getTargetDpsData(p23, p24, p25) -- line: 105
    -- upvalues: MapUtil (copy)
    local v9 = p23:getDpsData(p24)
    local v10 = MapUtil.getOrCreate(v9.targetDamageDataMap, p25, {
        isRecording = false,
        totalDamage = 0,
        billboardUI = nil,
        damageRecordingStartTime = tick(),
        entityInstance = p25
    })

    if not v10.billboardUI then
        p23:setupBillboardDpsGuiForEntity(p24, v9, v10)
    end

    return v10
end

function self2.resetTotalDps(p26, p27, p28) -- line: 119
    local v11 = p28 == nil or p28
    local v12 = p26:getDpsData(p27)

    v12.damageRecordingStartTime = tick()
    v12.totalDamage = 0
    v12.isRecording = false

    if v11 then
        p26:fireUpdateDpsDataEvent(p27)
    end
end

function self2.resetAllTargetDps(p29, p30, p31) -- line: 131
    -- upvalues: v1 (copy), src (copy)
    local v13 = p31 == nil or p31
    local v14 = p29:getDpsData(p30)
    local v15 = v1.values(v14.targetDamageDataMap)

    local function v16(p32) -- line: 137
        -- upvalues: src (copy)
        p32.damageRecordingStartTime = tick()
        p32.totalDamage = 0

        if p32.billboardUI then
            src.unmount(p32.billboardUI)
            p32.billboardUI = nil
        end
    end

    for v17, v18 in v15 do
        local _ = v17 - 1

        v18.damageRecordingStartTime = tick()
        v18.totalDamage = 0

        if v18.billboardUI then
            src.unmount(v18.billboardUI)
            v18.billboardUI = nil
        end
    end

    table.clear(v14.targetDamageDataMap)

    if v13 then
        p29:fireUpdateDpsDataEvent(p30)
    end
end

function self2.resetAll(p33, p34) -- line: 153
    p33:resetTotalDps(p34, false)
    p33:resetAllTargetDps(p34, false)
    p33:fireUpdateDpsDataEvent(p34, true)
end

function self2.getDamagePerSecond(p35, p36, _) -- line: 158
    local v19 = p35:getDpsData(p36)
    local v20 = tick() - v19.damageRecordingStartTime
    local totalDamage = v19.totalDamage

    if v20 == 0 then
        return 0
    end

    return totalDamage / v20
end

function self2.fireUpdateDpsDataEvent(p38, p39, p40) -- line: 168
    local v21 = p40 ~= nil and p40
    local v22 = p38:getDpsData(p39)

    p38.syncEvents.PlayerDpsUpdatedEvent:fire(p39, v22, v21)
end

function self2.startRecordingDps(p41, p42) -- line: 175
    p41:resetAll(p42)
    p41:getDpsData(p42).isRecording = true
    p41:fireUpdateDpsDataEvent(p42)
end

function self2.stopRecordingDps(p43, p44) -- line: 181
    -- upvalues: v1 (copy)
    local v23 = p43:getDpsData(p44)

    v23.isRecording = false

    local v24 = v1.values(v23.targetDamageDataMap)

    local function v25(p45) -- line: 186
        p45.isRecording = false
    end

    for v26, v27 in v24 do
        local _ = v26 - 1

        v27.isRecording = false
    end

    p43:fireUpdateDpsDataEvent(p44)
end

function self2.setupBillboardDpsGuiForEntity(_, p47, p48, p49) -- line: 194
    -- upvalues: src (copy), TrainingRoomEntityDpsBillboard (copy)
    if p49.billboardUI then
        return nil
    end

    p49.billboardUI = src.mount(src.createElement(TrainingRoomEntityDpsBillboard, {
        player = p47,
        entityInstance = p49.entityInstance,
        initialPlayerDpsData = p48,
        initialTargetDpsData = p49
    }), p49.entityInstance, "TrainingRoomEntityDpsBillboard_" .. p49.entityInstance.Name)
end

function self2.setDpsTrackingEnabled(p50, p51) -- line: 206
    -- upvalues: v1 (copy), Players (copy)
    p50.dpsTrackingEnabled = p51

    if p51 then
        p50:resetAll(Players.LocalPlayer)
    else
        local v28 = p50:getDpsData(Players.LocalPlayer)

        v28.isRecording = false

        local v29 = v1.values(v28.targetDamageDataMap)

        local function v30(p52) -- line: 212
            p52.isRecording = false
        end

        for v31, v32 in v29 do
            local _ = v31 - 1

            v32.isRecording = false
        end
    end

    p50:fireUpdateDpsDataEvent(Players.LocalPlayer)
end

KnitClient.CreateController(self2.new())

return {
    PlayerDpsUpdatedEvent = self
}
