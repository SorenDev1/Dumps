-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local Tween = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").Tween
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "ParachuteDropController"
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
    p1.Name = "ParachuteDropController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: Linear (copy), Workspace (copy), Tween (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("ParachuteDrop", function(p3) -- line: 29
        -- upvalues: Linear (copy), Workspace (copy), Tween (copy)
        for _, v3 in p3 do
            task.spawn(function() -- line: 31
                -- upvalues: v3 (copy), Linear (copy), Workspace (copy), Tween (copy)
                if v3.model.PrimaryPart == nil then
                    v3.model:GetPropertyChangedSignal("PrimaryPart"):Wait()
                end

                Tween(v3.arriveTime - 0.1 - Workspace:GetServerTimeNow(), Linear, function(p4) -- line: 35
                    -- upvalues: v3 (copy)
                    if v3.model.PrimaryPart then
                        v3.model:PivotTo(CFrame.new(p4))
                    end
                end, v3.model:GetPrimaryPartCFrame().Position, v3.position)
            end)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
