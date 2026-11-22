-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "TestAnalyticsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "TestAnalyticsController"
end

function self.KnitStart(_) -- line: 25
    -- upvalues: ReplicatedStorage (copy), default (copy)
    local function handleDeletion() -- line: 27
        -- upvalues: default (copy)
        task.wait(math.random(20, 60))
        default.Client:Get("DetectionTest"):SendToServer()
    end

    task.defer(function() -- line: 32
        -- upvalues: handleDeletion (copy), ReplicatedStorage (copy), default (copy)
        task.wait(20)

        local GA_Event = ReplicatedStorage:FindFirstChild("GA_Event")

        if not GA_Event then
            return handleDeletion()
        end

        ReplicatedStorage.ChildRemoved:Connect(function(p3) -- line: 38
            -- upvalues: GA_Event (copy), default (copy)
            if p3 == GA_Event then
                task.wait(math.random(20, 60))
                default.Client:Get("DetectionTest"):SendToServer()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
