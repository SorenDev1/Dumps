-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, RandomUtil = out.DeviceUtil, out.RandomUtil
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local MissionContext = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-context").MissionContext
local t1 = {}

function t1.constructor(p1, p2, p3, p4, p5, p6) -- line: 14
    -- upvalues: DeviceUtil (copy), KnitServer (copy), RunService (copy), MissionContext (copy)
    p1.missionGenerator = p2
    p1.dailyPool = p3
    p1.weeklyPool = p4
    p1.config = p5
    p1.disabled = false
    p1.startingResetTime = DateTime.fromUniversalTime(2021, 8, 27, 23)
    p1.registeredDay = 0
    p1.registeredWeek = 0
    p1.dailyMissions = {}
    p1.weeklyMissions = {}
    p1.dailyMissionRewardAmount = p5.dailyMissionAmount
    p1.weeklyMissionRewardAmount = p5.weeklyMissionAmount

    if p6 then
        p1.disabled = p6
    end

    if #p3 < p5.numDailyMissions or #p4 < p5.numWeeklyMissions then
        p1.disabled = true
        warn("[MISSIONS] Mission pool for " .. p1.missionGenerator .. " doesn't have a large enough mission pool for the amount of missions required to be chosen")
    end

    if p1.disabled then
        return
    end

    p1.dailyMissions = p1:generateDailyMissions(p3)
    p1.weeklyMissions = p1:generateWeeklyMissions(p4)
    p1:registerDailyMissions()
    p1:registerWeeklyMissions()

    if RunService:IsServer() and not DeviceUtil.isHoarceKat() then
        KnitServer.Services.MissionService:addMissionGenerator(p1.missionGenerator, p1)
    end

    MissionContext.registerGeneratorClass(p1)
end

function t1.getDailyMissions(p7) -- line: 45
    if p7:getDay() == p7.registeredDay then
        return p7.dailyMissions
    end

    p7:unregisterDailyMissions()
    p7.dailyMissions = p7:generateDailyMissions(p7.dailyPool)
    p7:registerDailyMissions()

    return p7.dailyMissions
end

function t1.getWeeklyMissions(p8) -- line: 54
    if p8:getWeek() == p8.registeredWeek then
        return p8.weeklyMissions
    end

    p8:unregisterWeeklyMissions()
    p8.weeklyMissions = p8:generateWeeklyMissions(p8.weeklyPool)
    p8:registerWeeklyMissions()

    return p8.weeklyMissions
end

function t1.getDailyMissionRewardAmount(p9) -- line: 63
    local dailyMissionRewardAmount = p9.dailyMissionRewardAmount
    local multiplierEvent = p9.config.multiplierEvent

    if multiplierEvent then
        local v1 = os.time()
        local multiplierEvent2 = p9.config.multiplierEvent

        if multiplierEvent2 ~= nil then
            multiplierEvent2 = multiplierEvent2.eventEndTime
        end

        multiplierEvent = v1 < multiplierEvent2
    end

    if multiplierEvent then
        dailyMissionRewardAmount *= p9.config.multiplierEvent.multiplier
    end

    return dailyMissionRewardAmount
end

function t1.getWeeklyMissionRewardAmount(p10) -- line: 79
    local weeklyMissionRewardAmount = p10.weeklyMissionRewardAmount
    local multiplierEvent = p10.config.multiplierEvent

    if multiplierEvent then
        local v2 = os.time()
        local multiplierEvent2 = p10.config.multiplierEvent

        if multiplierEvent2 ~= nil then
            multiplierEvent2 = multiplierEvent2.eventEndTime
        end

        multiplierEvent = v2 < multiplierEvent2
    end

    if multiplierEvent then
        weeklyMissionRewardAmount *= p10.config.multiplierEvent.multiplier
    end

    return weeklyMissionRewardAmount
end

function t1.getDay(p11) -- line: 95
    return (math.ceil(math.max(DateTime.now().UnixTimestamp - p11.startingResetTime.UnixTimestamp, 0) / 86400))
end

function t1.getWeek(p12) -- line: 99
    return (math.ceil(p12:getDay() / 7))
end

function t1.generateMissions(p13, p14, p15, p16, p17, p18, p19, p20) -- line: 103
    -- upvalues: MapUtil (copy), RandomUtil (copy)
    local t2 = {}

    if p13.disabled or #p14 == 0 then
        return {}
    end

    local v6 = Random.new(p17)
    local t3 = {}

    for v7, v8 in p14 do
        local _ = v7 - 1

        table.insert(MapUtil.getOrCreate(t3, v8.stages[1].type, {}), v8)
    end

    local v10 = RandomUtil.shuffleArray(MapUtil.keys(t3), v6)
    local n1 = 0
    local v11 = false

    while true do
        if v11 then
            n1 += 1
        else
            v11 = true
        end

        if not (n1 < p18 and n1 < #v10) then
            break
        end

        local v12 = v10[n1 + 1]
        local v13 = RandomUtil.shuffleArray(t3[v12], v6)[1]
        local missionIdPrefix = p13.config.missionIdPrefix

        if missionIdPrefix == nil then
            missionIdPrefix = string.upper(p13.missionGenerator)
        end

        local t4 = {}

        t4.id = missionIdPrefix .. "_" .. string.upper(p15) .. "_" .. tostring(p16) .. "_MISSION_" .. tostring(n1)
        t4.generator = p13.missionGenerator

        for v14, v15 in v13 do
            t4[v14] = v15
        end

        t4.rewardAmount = p19
        t4.intervalType = p20
        table.insert(t2, t4)
    end

    return t2
end

function t1.generateDailyMissions(p21, p22) -- line: 153
    -- upvalues: MissionIntervalType (copy)
    local v16 = p21:getDay()

    return p21:onGenerateDailyMissions((p21:generateMissions(p22, "daily", v16, v16, p21.config.numDailyMissions, p21:getDailyMissionRewardAmount(), MissionIntervalType.DAILY)))
end

function t1.generateWeeklyMissions(p23, p24) -- line: 158
    -- upvalues: MissionIntervalType (copy)
    local v17 = p23:getWeek()

    return p23:onGenerateWeeklyMissions((p23:generateMissions(p24, "weekly", v17, v17 * 100, p23.config.numWeeklyMissions, p23:getWeeklyMissionRewardAmount(), MissionIntervalType.WEEKLY)))
end

function t1.registerDailyMissions(p25) -- line: 163
    -- upvalues: MissionContext (copy)
    if p25.disabled then
        return nil
    end

    p25.registeredDay = p25:getDay()

    local dailyMissions = p25.dailyMissions

    local function v18(p26) -- line: 170
        -- upvalues: MissionContext (copy)
        MissionContext.register(p26)
    end

    for v19, v20 in dailyMissions do
        local _ = v19 - 1

        MissionContext.register(v20)
    end
end

function t1.registerWeeklyMissions(p27) -- line: 177
    -- upvalues: MissionContext (copy)
    if p27.disabled then
        return nil
    end

    p27.registeredWeek = p27:getWeek()

    local weeklyMissions = p27.weeklyMissions

    local function v21(p28) -- line: 184
        -- upvalues: MissionContext (copy)
        MissionContext.register(p28)
    end

    for v22, v23 in weeklyMissions do
        local _ = v22 - 1

        MissionContext.register(v23)
    end
end

function t1.unregisterDailyMissions(p29) -- line: 191
    -- upvalues: MissionContext (copy)
    if p29.disabled then
        return nil
    end

    local dailyMissions = p29.dailyMissions

    local function v24(p30) -- line: 197
        -- upvalues: MissionContext (copy)
        MissionContext.unregister(p30.id)
    end

    for v25, v26 in dailyMissions do
        local _ = v25 - 1

        MissionContext.unregister(v26.id)
    end
end

function t1.unregisterWeeklyMissions(p31) -- line: 204
    -- upvalues: MissionContext (copy)
    if p31.disabled then
        return nil
    end

    local weeklyMissions = p31.weeklyMissions

    local function v27(p32) -- line: 210
        -- upvalues: MissionContext (copy)
        MissionContext.unregister(p32.id)
    end

    for v28, v29 in weeklyMissions do
        local _ = v28 - 1

        MissionContext.unregister(v29.id)
    end
end

function t1.getConfig(p33) -- line: 217
    return p33.config
end

return {
    BaseMissionsGenerator = t1
}
