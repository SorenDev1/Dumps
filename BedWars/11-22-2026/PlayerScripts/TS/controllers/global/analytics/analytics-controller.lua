-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FunnelId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "analytics", "funnel", "funnel-config").FunnelId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "AnalyticsController"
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
    p1.Name = "AnalyticsController"
end

function self.KnitStart(_) -- line: 26
    -- upvalues: ReplicatedStorage (copy), default (copy)
    local function handleDeletion() -- line: 28
        -- upvalues: default (copy)
        task.wait(math.random(20, 60))
        default.Client:Get("VapeDetectionRedundancy"):SendToServer()
    end

    task.defer(function() -- line: 33
        -- upvalues: handleDeletion (copy), ReplicatedStorage (copy), default (copy)
        task.wait(20)

        local AnalyticsReportEvent = ReplicatedStorage:FindFirstChild("AnalyticsReportEvent")

        if not AnalyticsReportEvent then
            return handleDeletion()
        end

        ReplicatedStorage.ChildRemoved:Connect(function(p3) -- line: 39
            -- upvalues: AnalyticsReportEvent (copy), default (copy)
            if p3 == AnalyticsReportEvent then
                task.wait(math.random(20, 60))
                default.Client:Get("VapeDetectionRedundancy"):SendToServer()
            end
        end)
    end)
end

function self.sendFunnelEvent(_, p5, p6, p7) -- line: 46
    -- upvalues: default (copy)
    default.Client:Get("ReportFunnelEvent"):SendToServer(p5, p6, p7)
end

function self.sendOnboardingFunnelEvent(p8, p9, p10) -- line: 49
    -- upvalues: FunnelId (copy)
    p8:sendFunnelEvent(FunnelId.ONBOARDING, p9, {
        customFields = p10
    })
end

KnitClient.CreateController(self.new())

return nil
