-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FunnelId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "analytics", "funnel", "funnel-config").FunnelId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "AnalyticsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AnalyticsController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.sendFunnelEvent(_, p4, p5, p6) -- line: 28
    -- upvalues: default (copy)
    default.Client:Get("ReportFunnelEvent"):SendToServer(p4, p5, p6)
end

function self.sendOnboardingFunnelEvent(p7, p8, p9) -- line: 31
    -- upvalues: FunnelId (copy)
    p7:sendFunnelEvent(FunnelId.ONBOARDING, p8, {
        customFields = p9
    })
end

KnitClient.CreateController(self.new())

return nil
