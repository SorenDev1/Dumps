-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BrReleaseController"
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
    p1.Name = "BrReleaseController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: WatchCollectionTag (copy), Maid (copy), RunService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("br-spin", function(p3) -- line: 28
        -- upvalues: Maid (copy), RunService (copy)
        if not p3.PrimaryPart then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local PrimaryPartCFrame = p3:GetPrimaryPartCFrame()
        local n1 = 0
        local v3 = Maid.new()

        v3:GiveTask(RunService.Heartbeat:Connect(function(p4) -- line: 35
            -- upvalues: p3 (copy), PrimaryPartCFrame (copy), n1 (ref), v3 (copy)
            if p3.PrimaryPart == nil then
                v3:DoCleaning()

                return nil
            end

            n1 += p4
            p3:PivotTo(PrimaryPartCFrame * CFrame.Angles(0, 6.283185307179586 * n1 * 0.22, 0) + Vector3.new(0, math.sin(6.283185307179586 * n1 * 0.2) * 0.7 - 0.35, 0))
        end))
    end)
end

KnitClient.CreateController(self.new())

return nil
