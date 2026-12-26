-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent, "match-end-screen-meta").MatchEndScreensMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "MatchEndController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "MatchEndController"
    p1.currDisplayOrder = 1e999
    p1.matchEndScreens = {}
    p1.currPlayingMatchEndScreens = {}
    p1.reachedMaxDisplayOrder = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitClient2 (copy), ClientStore (copy), MatchState (copy), default (copy)
    p2:setupIMatchEndScreens()
    default.Client:OnEvent("MatchEndEvent", function(p3) -- line: 39
        -- upvalues: p2 (copy), KnitClient2 (copy), ClientStore (copy), MatchState (copy)
        if p3.cancelled then
            p2.currDisplayOrder = 1
            p2.matchEndScreens = {
                { 0, 1 }
            }
        end

        p2:startCurrDisplayOrder()
        ClientStore:dispatch({
            type = "GameSetMatchState",
            matchState = MatchState.POST
        })
        KnitClient2.Controllers.HotbarController:hideHotbar("MatchEnd")
    end)
end

function self.waitUntilDisplay(p4, p5) -- line: 56
    -- upvalues: KnitClient2 (copy), getQueueMeta (copy)
    local v4 = KnitClient2.Controllers.MatchController:getQueueType()

    if v4 then
        local disabledMatchEndScreens = getQueueMeta(v4).disabledMatchEndScreens

        if disabledMatchEndScreens ~= nil then
            disabledMatchEndScreens = table.find(disabledMatchEndScreens, p5) ~= nil
        end

        if disabledMatchEndScreens then
            return false
        end
    end

    while true do
        local currPlayingMatchEndScreens = p4.currPlayingMatchEndScreens

        if table.find(currPlayingMatchEndScreens, p5) == nil then
            wait(0.5)
            continue
        end

        break
    end

    return true
end

function self.getMatchScreensInDisplayOrder(p6, p7) -- line: 79
    -- upvalues: MatchEndScreensMeta (copy)
    local v5 = p6.matchEndScreens[p7]

    if v5 ~= nil then
        local t4 = {}
        local n1 = 0

        for v6, v7 in v5 do
            local _ = v6 - 1

            if MatchEndScreensMeta[v7].displayOrder == p7 == true then
                n1 += 1
                t4[n1] = v7
            end
        end

        v5 = t4
    end

    return v5
end

function self.startCurrDisplayOrder(p8) -- line: 102
    p8:startDisplayOrder(p8.currDisplayOrder)
end

function self.startDisplayOrder(p9, p10, p11) -- line: 105
    -- upvalues: ClientSyncEvents (copy), MatchEndScreensMeta (copy)
    local v8 = p9:getMatchScreensInDisplayOrder(p10)

    p9:stopDisplayAllMatchEndScreens()
    p9.currDisplayOrder = p10

    local v9 = p9:getMaxDisplayOrder()

    if v9 <= p9.currDisplayOrder then
        p9.reachedMaxDisplayOrder = true
    end

    if not v8 then
        if not p11 and p9.currDisplayOrder < v9 then
            p9.currDisplayOrder += 1
            p9:startCurrDisplayOrder()
        end

        return nil
    end

    local function v10(p12) -- line: 121
        -- upvalues: p9 (copy), p10 (copy), p11 (copy), ClientSyncEvents (copy), MatchEndScreensMeta (copy)
        local v11 = MatchEndScreensMeta[p12]

        table.insert(p9.currPlayingMatchEndScreens, p12)
        ClientSyncEvents.MatchEndScreenStart:fire(p12)

        if p11 or v11.persistent then
            return
        end

        local _task = task
        local displaySecs = v11.displaySecs

        if displaySecs == nil then
            displaySecs = 30
        end

        _task.delay(displaySecs, function() -- line: 133
            -- upvalues: p12 (copy), p9 (copy), p10 (copy)
            if p9.currDisplayOrder ~= p10 then
                return nil
            end

            if p9:isMatchEndScreensComplete() or p9.reachedMaxDisplayOrder then
                p9:stopDisplayMatchEndScreen(p12)
            else
                p9:stopDisplayMatchEndScreen(p12)
                p9.currDisplayOrder += 1
                p9:startCurrDisplayOrder()
            end
        end)
    end

    for v12, v13 in v8 do
        v10(v13, v12 - 1, v8)
    end
end

function self.stopDisplayAllMatchEndScreens(p13) -- line: 151
    -- upvalues: MatchEndScreensMeta (copy)
    local currPlayingMatchEndScreens = p13.currPlayingMatchEndScreens

    local function v14(p14) -- line: 153
        -- upvalues: MatchEndScreensMeta (copy)
        return not MatchEndScreensMeta[p14].persistent
    end

    local t5 = {}
    local n2 = 0

    for v15, v16 in currPlayingMatchEndScreens do
        local _ = v15 - 1

        if not MatchEndScreensMeta[v16].persistent == true then
            n2 += 1
            t5[n2] = v16
        end
    end

    for v17, v18 in t5 do
        local _ = v17 - 1

        p13:stopDisplayMatchEndScreen(v18)
    end
end

function self.stopDisplayMatchEndScreen(p15, p16) -- line: 174
    -- upvalues: ClientSyncEvents (copy)
    local currPlayingMatchEndScreens = p15.currPlayingMatchEndScreens
    local n3 = -1

    for v19, v20 in p15.currPlayingMatchEndScreens do
        local _ = v19 - 1

        if v20 == p16 == true then
            n3 = v19 - 1
            break
        end
    end

    table.remove(currPlayingMatchEndScreens, n3 + 1)
    ClientSyncEvents.MatchEndScreenEnd:fire(p16)
end

function self.skipCurrDisplay(p17) -- line: 192
    if not p17:getMatchScreensInDisplayOrder(p17.currDisplayOrder) then
        return nil
    end

    p17:stopDisplayAllMatchEndScreens()
    p17.currDisplayOrder += 1
    p17:startCurrDisplayOrder()
end

function self.getMaxDisplayOrder(p18) -- line: 202
    -- upvalues: v1 (copy)
    local v21 = v1.keys(p18.matchEndScreens)

    if not (#v21 > 0) then
        return 0
    end

    return (math.max(unpack(v21)))
end

function self.isReachedMaxDisplayOrder(p19) -- line: 206
    return p19.reachedMaxDisplayOrder
end

function self.isMatchEndScreensComplete(p20) -- line: 209
    -- upvalues: MatchEndScreensMeta (copy)
    local v22 = true

    for v23, v24 in p20.currPlayingMatchEndScreens do
        local _ = v23 - 1

        if not MatchEndScreensMeta[v24].persistent then
            v22 = false
        end
    end

    return v22
end

function self.setupIMatchEndScreens(p21) -- line: 223
    -- upvalues: MapUtil (copy), KnitClient2 (copy), v1 (copy), getQueueMeta (copy), MatchEndScreensMeta (copy)
    task.spawn(function() -- line: 224
        -- upvalues: p21 (copy), MapUtil (copy), KnitClient2 (copy), v1 (copy), getQueueMeta (copy), MatchEndScreensMeta (copy)
        local v25, v26 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():await()

        if not v25 then
            return
        end

        local v27 = getQueueMeta(v26)
        local t6 = {}
        local v28 = #t6
        local v29 = v1.entries(MatchEndScreensMeta)

        table.move(v29, 1, #v29, v28 + 1, t6)

        local function v30(p22) -- line: 232
            -- upvalues: v26 (copy), v27 (copy), p21 (copy), MapUtil (copy)
            local v31 = p22[1]
            local v32 = p22[2]

            if v32.enabledQueues and table.find(v32.enabledQueues, v26) == nil or v32.rankedOnly and not v27.rankCategory then
                return nil
            end

            local disabledMatchEndScreens = v27.disabledMatchEndScreens

            if disabledMatchEndScreens ~= nil then
                disabledMatchEndScreens = table.find(disabledMatchEndScreens, v31) ~= nil
            end

            if disabledMatchEndScreens then
                return nil
            end

            if v32.displayOrder < p21.currDisplayOrder then
                p21.currDisplayOrder = v32.displayOrder
            end

            table.insert(MapUtil.getOrCreate(p21.matchEndScreens, v32.displayOrder, {}), v31)
        end

        for v34, v35 in t6 do
            v30(v35, v34 - 1, t6)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
