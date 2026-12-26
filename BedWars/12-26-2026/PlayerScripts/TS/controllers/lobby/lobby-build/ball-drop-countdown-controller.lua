-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StringUtil, WatchCollectionTag = out.StringUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BallDropUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "new-years", "ball-drop-util").BallDropUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "BallDropCountdownController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BallDropCountdownController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("NewYearCountdownBoard", function(p3) -- line: 30
        -- upvalues: p2 (copy)
        local SurfaceGui = p3:FindFirstChildOfClass("SurfaceGui")

        if SurfaceGui ~= nil then
            SurfaceGui = SurfaceGui:FindFirstChildOfClass("TextLabel")
        end

        if SurfaceGui then
            p2:countdown(SurfaceGui)
        end
    end)
    WatchCollectionTag("BallDropCountdownTimer", function(p4) -- line: 40
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 41
            -- upvalues: p4 (copy), p2 (copy)
            p2:countdown(p4, "JOIN GAME!", -120)
        end)
    end)
end

function self.countdown(_, p6, p7, p8) -- line: 47
    -- upvalues: StringUtil (copy), Workspace (copy), BallDropUtil (copy)
    local Parent

    while true do
        local v3 = BallDropUtil:getTimeToNextBallDropSec() + (if p8 == nil then 0 else p8)

        if v3 ~= nil then
            if v3 < 0 then
                if p7 ~= nil then
                    p6.Text = p7
                else
                    p6.Text = ""
                end
            else
                p6.Text = StringUtil.fromNow(Workspace:GetServerTimeNow() + v3, {
                    long = false,
                    seconds = true,
                    minutes = true,
                    hours = false,
                    days = false,
                    weeks = false
                })
            end

            local v4 = task.wait(1)

            if v4 ~= 0 and v4 == v4 and v4 then
                continue
            end

            return
        end

        Parent = p6.Parent

        while Parent and not Parent:IsA("Model") do
            Parent = Parent.Parent
        end

        break
    end

    if Parent ~= nil then
        Parent:Destroy()
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
