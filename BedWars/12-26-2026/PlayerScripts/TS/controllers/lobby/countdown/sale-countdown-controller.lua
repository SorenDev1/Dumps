-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StringUtil, WatchCollectionTag = out.StringUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "SaleCountdownController"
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
    p1.Name = "SaleCountdownController"
    p1.countdownTag = "sale-countdown"
    p1.endTime = 1767999600
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(p2.countdownTag, function(p3) -- line: 30
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 31
            -- upvalues: p3 (copy), p2 (copy)
            repeat
                p3.Text = p2:getTime(p2.endTime, "LAST CHANCE!!")

                local v3 = task.wait(1)
            until v3 == 0 or v3 ~= v3 or not v3
        end)
    end)
    WatchCollectionTag("santa-release-countdown", function(p4) -- line: 40
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 41
            -- upvalues: p4 (copy), p2 (copy)
            repeat
                p4.Text = p2:getTime(1797634800, "SANTA RELEASE!")

                local v4 = task.wait(1)
            until v4 == 0 or v4 ~= v4 or not v4
        end)
    end)
end

function self.getTime(_, p6, p7) -- line: 51
    -- upvalues: StringUtil (copy)
    local v6 = math.max(0, p6 - os.time())

    if v6 == 0 then
        return p7
    end

    return StringUtil.formatCountdownTime(v6, {
        days = true,
        hours = true,
        seperator = " : "
    })
end

KnitClient.CreateController(self.new())

return nil
