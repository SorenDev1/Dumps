-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StringUtil, WatchCollectionTag = out.StringUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "NewRankedSeasonCountdownController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy), getQueueMeta (copy), RankUtil (copy)
    KnitController.constructor(p1)
    p1.Name = "NewRankedSeasonCountdownController"
    p1.countdownTag = "ranked-countdown"
    p1.endTime = getQueueMeta(RankUtil.activeRankMeta.queueType).endTime
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(p2.countdownTag, function(p3) -- line: 32
        -- upvalues: p2 (copy)
        local endTime = p2.endTime

        if endTime == 0 or endTime ~= endTime or not endTime then
            return nil
        end

        p3.RichText = false

        if os.time() > p2.endTime then
            p3:Destroy()

            return nil
        end

        task.spawn(function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy)
            while true do
                local endTime = p2.endTime

                if endTime ~= 0 and endTime == endTime and endTime then
                    p3.Text = p2:getTime(p2.endTime, "Ranked Season Ending")

                    local v3 = task.wait(1)

                    if v3 ~= 0 and v3 == v3 and v3 then
                        continue
                    end

                    return
                end

                break
            end

            return nil
        end)
    end)
end

function self.getTime(_, p5, p6) -- line: 56
    -- upvalues: StringUtil (copy)
    local v5 = math.max(0, p5 - os.time())

    if v5 == 0 then
        return p6
    end

    return StringUtil.formatCountdownTime(v5, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

KnitClient.CreateController(self.new())

return nil
