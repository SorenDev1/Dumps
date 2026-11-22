-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StringUtil, WatchCollectionTag = out.StringUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "LobbyUpdateCountdownController"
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
    -- upvalues: KnitController (copy), GameReset (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyUpdateCountdownController"
    p1.weeklyUpdateReset = GameReset.resetTime
    p1.boardTag = "update-countdown-board"
    p1.boardTitle = "NEXT UPDATE"
    p1.displayThreshold = 1209600
    p1.updateResetInterval = 604800
    p1.updateTime = p1:getWeeklyUpdateTime()
    p1.updateTimeOverride = 1760738400
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchCollectionTag (copy), CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(p2.boardTag, function(p3) -- line: 37
        -- upvalues: p2 (copy), CollectionService (copy)
        local v3 = p2:getUpdateTime() - os.time() < p2.displayThreshold
        local v4 = false
        local TitlePart = p3:FindFirstChild("TitlePart")

        if TitlePart ~= nil then
            TitlePart = TitlePart:FindFirstChildWhichIsA("SurfaceGui")

            if TitlePart ~= nil then
                TitlePart = TitlePart:FindFirstChildWhichIsA("TextLabel")
            end
        end

        if TitlePart then
            TitlePart.Text = p2.boardTitle
        end

        local function v5() -- line: 54
            -- upvalues: p3 (copy), v4 (ref), p2 (copy), CollectionService (copy)
            v4 = true

            local Descendants = p3:GetDescendants()

            local function v6(p4) -- line: 58
                if p4:IsA("SurfaceGui") then
                    p4.Enabled = true
                end
            end

            for v7, v8 in Descendants do
                local _ = v7 - 1

                if v8:IsA("SurfaceGui") then
                    v8.Enabled = true
                end
            end

            for v9, v10 in (CollectionService:GetTagged("update-countdown")) do
                local _ = v9 - 1

                if v10:IsA("TextLabel") then
                    task.spawn(function() -- line: 71
                        -- upvalues: v10 (copy), p2 (copy)
                        repeat
                            v10.Text = p2:getTime(p2:getUpdateTime(), "UPDATE HYPE!!")

                            local v11 = task.wait(1)
                        until v11 == 0 or v11 ~= v11 or not v11
                    end)
                end
            end
        end

        if v3 then
            v5()
        end

        if not v4 then
            p2.weeklyUpdateReset:poll(86400, 3600, function() -- line: 89
                -- upvalues: v5 (copy)
                v5()
            end)
        end
    end)
    p2.weeklyUpdateReset:poll(p2.updateResetInterval, 300, function() -- line: 97
        -- upvalues: p2 (copy)
        p2.updateTime = p2:getWeeklyUpdateTime()
    end)
end

function self.getUpdateTime(p5) -- line: 101
    if p5.updateTimeOverride > os.time() then
        return p5.updateTimeOverride
    end

    return p5.updateTime
end

function self.getTime(_, p7, p8) -- line: 108
    -- upvalues: StringUtil (copy)
    local v13 = math.max(0, p7 - os.time())

    if v13 == 0 then
        return p8
    end

    return StringUtil.formatCountdownTime(v13, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

function self.getWeeklyUpdateTime(p9) -- line: 119
    return p9.weeklyUpdateReset:getNextWeeklyResetTime()
end

KnitClient.CreateController(self.new())

return nil
