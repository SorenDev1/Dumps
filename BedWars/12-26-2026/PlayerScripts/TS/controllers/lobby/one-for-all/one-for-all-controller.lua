-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local OneForAllUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "one-for-all", "one-for-all-util").OneForAllUtil
local OneForAllBoard = RuntimeLib.import(script, script.Parent, "ui", "one-for-all-board").OneForAllBoard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "OneForAllController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "OneForAllController"
    p1.board = nil
    p1.activeKit = nil
    p1.nextEndTime = 0
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: ResetTime (copy), Workspace (copy), KnitController (copy), getQueueMeta (copy), OneForAllUtil (copy), self (copy)
    KnitController.KnitStart(p2)

    local QueueTypes = self.QueueTypes

    local function v3(p3) -- line: 36
        -- upvalues: getQueueMeta (copy)
        return not getQueueMeta(p3).disabled
    end

    local v4 = true

    for v5, v6 in QueueTypes do
        local _ = v5 - 1

        if getQueueMeta(v6).disabled then
            v4 = false
            break
        end
    end

    if not v4 then
        return nil
    end

    task.spawn(function() -- line: 52
        -- upvalues: p2 (copy), ResetTime (copy), Workspace (copy), OneForAllUtil (copy), self (copy)
        local v7 = Workspace:WaitForChild("Lobby", 10)

        if v7 ~= nil then
            v7 = v7:WaitForChild("Queues", 5)
        end

        if v7 == nil then
            return
        end

        local Children = v7:GetChildren()

        local function v8(p4) -- line: 62
            -- upvalues: p2 (copy), ResetTime (copy), OneForAllUtil (copy), self (copy)
            local Name = p4.Name

            if table.find(self.QueueTypes, Name) == nil then
                return nil
            end

            if not p4:IsA("BasePart") then
                return
            end

            local v9 = ResetTime.new(OneForAllUtil.getCurrTimestamp() - OneForAllUtil.pickInterval)

            p2.activeKit = OneForAllUtil.pickRandomKit()
            p2.nextEndTime = v9:getNextResetTime(OneForAllUtil.pickInterval)
            p2:mountBoard(p4, p2.activeKit, p2.nextEndTime)
            v9:poll(OneForAllUtil.pickInterval, OneForAllUtil.pickInterval, function() -- line: 74
                -- upvalues: p4 (copy), p2 (copy), OneForAllUtil (copy)
                p2.activeKit = OneForAllUtil.pickRandomKit()
                p2.nextEndTime = os.time() - os.time() % OneForAllUtil.pickInterval + OneForAllUtil.pickInterval
                p2:mountBoard(p4, p2.activeKit, p2.nextEndTime)
            end)
        end

        for v10, v11 in Children do
            v8(v11, v10 - 1, Children)
        end
    end)
end

function self.mountBoard(p5, p6, p7, p8) -- line: 87
    -- upvalues: src (copy), OneForAllBoard (copy)
    if p5.board then
        src.update(p5.board, src.createElement(OneForAllBoard, {
            Adornee = p6,
            BedwarsKit = p7,
            EndTime = p8
        }))
    else
        p5.board = src.mount(src.createElement(OneForAllBoard, {
            Adornee = p6,
            BedwarsKit = p7,
            EndTime = p8
        }), p6)
    end
end

function self.getActiveKit(p9) -- line: 102
    return p9.activeKit
end

function self.getNextEndTime(p10) -- line: 105
    return p10.nextEndTime
end

self.QueueTypes = {
    QueueType.ALL_SAME_KIT_TO4
}
KnitClient.CreateController(self.new())

return nil
