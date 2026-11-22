-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StringUtil, WatchCollectionTag = out.StringUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "EventCountdownController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EventCountdownController"
    p1.shouldActive = false
    p1.countdownTag = "event-countdown"
    p1.startTime = 1760133600
    p1.endTime = 1760392800
    p1.eventActive = false
    p1.eventName = "Double Armor Trim Exp"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: WatchCollectionTag (copy), CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    if not p2.shouldActive then
        return nil
    end

    WatchCollectionTag("event-countdown-board", function(p3) -- line: 38
        -- upvalues: p2 (copy)
        local v3 = p3:WaitForChild("CountdownPart", 3)

        if v3 ~= nil then
            v3 = v3:WaitForChild("SurfaceGui", 3)

            if v3 ~= nil then
                v3 = v3:WaitForChild("CountdownText", 3)
            end
        end

        local v4 = p3:WaitForChild("TitlePart", 3)

        if v4 ~= nil then
            v4 = v4:WaitForChild("SurfaceGui", 3)

            if v4 ~= nil then
                v4 = v4:WaitForChild("TitleText", 3)
            end
        end

        local v5 = p3:WaitForChild("eventNamePart", 3)

        if v5 ~= nil then
            v5 = v5:WaitForChild("SurfaceGui", 3)

            if v5 ~= nil then
                v5 = v5:WaitForChild("TitleText", 3)
            end
        end

        if v5 then
            v5.Text = p2.eventName
        end

        if not (v3 and v4) then
            return nil
        end

        task.spawn(function() -- line: 69
            -- upvalues: v3 (ref), v4 (ref), v5 (ref), p2 (copy)
            if os.time() > p2.startTime and os.time() < p2.endTime then
                p2.eventActive = true
                v4.Text = "Event End In"
            elseif os.time() > p2.endTime then
                v3.Active = false
                v3:Destroy()

                if v5 ~= nil then
                    v5:Destroy()
                end

                v4.Active = false
                v4:Destroy()

                return nil
            end

            repeat
                if os.time() > p2.startTime and p2.eventActive == false then
                    p2.eventActive = true
                    v4.Text = "Event End In"
                end

                if os.time() > p2.endTime then
                    v3.Active = false
                    v3:Destroy()
                    v4.Active = false
                    v4:Destroy()

                    if v5 == nil then
                        break
                    end

                    v5:Destroy()

                    return
                end

                local v6 = if p2.eventActive then p2.endTime else p2.startTime

                v3.Text = p2:getTime(v6, "")

                local v7 = task.wait(1)
            until v7 == 0 or v7 ~= v7 or not v7
        end)
    end)
    WatchCollectionTag(p2.countdownTag, function(p4) -- line: 108
        -- upvalues: p2 (copy), CollectionService (copy)
        task.spawn(function() -- line: 109
            -- upvalues: p4 (copy), p2 (copy), CollectionService (copy)
            local Tagged = CollectionService:GetTagged("event-countdown-title")

            if not (os.time() > p2.startTime and os.time() < p2.endTime) then
                if os.time() > p2.endTime then
                    p4.Active = false
                    p4:Destroy()

                    local function v8(p5) -- line: 122
                        p5.Active = false
                        p5:Destroy()
                    end

                    for v9, v10 in Tagged do
                        local _ = v9 - 1

                        v10.Active = false
                        v10:Destroy()
                    end

                    return nil
                end
            else
                p2.eventActive = true

                local function v11(p6) -- line: 113
                    p6.Text = "Event End In"
                end

                for v12, v13 in Tagged do
                    local _ = v12 - 1

                    v13.Text = "Event End In"
                end
            end

            while true do
                if os.time() > p2.startTime and p2.eventActive == false then
                    p2.eventActive = true

                    local function v14(p7) -- line: 135
                        p7.Text = "Event End In"
                    end

                    for v15, v16 in Tagged do
                        local _ = v15 - 1

                        v16.Text = "Event End In"
                    end
                end

                if os.time() > p2.endTime then
                    break
                end

                p4.Text = p2:getTime(if p2.eventActive then p2.endTime else p2.startTime, "")

                local v18 = task.wait(1)

                if v18 ~= 0 and v18 == v18 and v18 then
                    continue
                end

                return
            end

            p4.Active = false
            p4:Destroy()

            local function v19(p8) -- line: 145
                p8.Active = false
                p8:Destroy()
            end

            for v20, v21 in Tagged do
                local _ = v20 - 1

                v21.Active = false
                v21:Destroy()
            end
        end)
    end)
end

function self.getTime(_, p10, p11) -- line: 162
    -- upvalues: StringUtil (copy)
    local v23 = math.max(0, p10 - os.time())

    if v23 == 0 then
        return p11
    end

    return StringUtil.formatCountdownTime(v23, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

function self.onEventStart(_) -- line: 173
end

KnitClient.CreateController(self.new())

return nil
