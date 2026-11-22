-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MilestonesController"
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
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MilestonesController"
    p1.milestoneRewardsUpdateSignal = signal.new()
    p1.milestoneRewardsClaimed = nil
    p1.freeKitLevel = nil
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("MilestoneRewardUpdate"):Connect(function(p3, p4) -- line: 31
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetSome",
            data = {
                milestoneRewardsClaimed = p3,
                freeKitLevel = p4
            }
        })
        p2.milestoneRewardsUpdateSignal:Fire(p3, p4)
        p2.milestoneRewardsClaimed = p3
        p2.freeKitLevel = p4
    end)
end

function self.getMilestoneRewardsClaimed(p5) -- line: 44
    return p5.milestoneRewardsClaimed
end

function self.getFreeKitLevel(p6) -- line: 47
    return p6.freeKitLevel
end

function self.waitForMilestoneRewardsClaimed(p7) -- line: 50
    if p7.milestoneRewardsClaimed then
        return p7.milestoneRewardsClaimed
    end

    return (p7.milestoneRewardsUpdateSignal:Wait())
end

function self.waitForFreeKitLevel(p8) -- line: 57
    local freeKitLevel = p8.freeKitLevel

    if freeKitLevel ~= 0 and freeKitLevel == freeKitLevel and freeKitLevel then
        return p8.freeKitLevel
    end

    return (select(2, p8.milestoneRewardsUpdateSignal:Wait()))
end

KnitClient.CreateController(self.new())

return nil
