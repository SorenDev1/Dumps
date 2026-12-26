-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local TimedProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").TimedProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutBounce = v1.Linear, v1.OutBounce
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PitItemController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PitItemController"
    p1.pitItemDatas = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("PitItemPlaced"):Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy)
        task.spawn(function() -- line: 39
            -- upvalues: p3 (copy), p2 (copy)
            p2:pitItemPlaced(p3.pitItemData)
        end)
    end)
end

function self.pitItemPlaced(p4, p5) -- line: 44
    -- upvalues: TimedProgressBar (copy), Maid (copy), src (copy), Players (copy), Workspace (copy)
    table.insert(p4.pitItemDatas, p5)
    p5.maid = Maid.new()

    local v4 = src.mount(src.createElement("BillboardGui", {
        ResetOnSpawn = false,
        MaxDistance = 200,
        StudsOffsetWorldSpace = Vector3.new(0, 5, 0),
        Adornee = p5.pitModel.Pivot.GUIParent,
        Size = UDim2.fromScale(8, 0.8)
    }, {
        src.createElement(TimedProgressBar, {
            HideOnComplete = true,
            Size = UDim2.fromScale(1, 1),
            StartTime = p5.timePlaced,
            EndTime = p5.activationTime,
            ProgressBarConfig = {
                Flip = true,
                BarGradient = ColorSequence.new(Color3.fromRGB(232, 33, 33), Color3.fromRGB(181, 97, 56)),
                Title = {
                    text = "Danger!"
                }
            }
        })
    }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

    p5.maid:GiveTask(function() -- line: 72
        -- upvalues: v4 (copy), src (copy)
        return src.unmount(v4)
    end)

    local v5 = p5.activationTime - Workspace:GetServerTimeNow()

    if v5 > 0 then
        task.wait(v5 + 0.1)
    end

    p4:openDoor(p5.pitModel.Pivot.Door, p5.pitModel.Pivot.TrafficCone)
end

function self.openDoor(_, p7, _) -- line: 83
    -- upvalues: OutBounce (copy), default (copy)
    local Pivot = p7:GetPivot()
    local Position = p7:GetPivot().Position
    local v6 = CFrame.new(Position - Vector3.new(0, 0.25, 0)) * CFrame.Angles(0.17453292519943295, 0, 0)

    default(2, OutBounce, function(p9) -- line: 96
        -- upvalues: p7 (copy), Pivot (copy), v6 (copy)
        p7:PivotTo((Pivot:Lerp(v6, p9)))
    end):Play():Wait()
    p7.CanCollide = false
end

function self.closeDoor(_, p11) -- line: 103
    -- upvalues: Linear (copy), default (copy)
    local Door = p11.Door
    local Pivot = Door:GetPivot()
    local v8 = CFrame.new(Door:GetPivot().Position) * CFrame.Angles(0, 0, 0)

    default(0.5, Linear, function(p12) -- line: 109
        -- upvalues: Door (copy), Pivot (copy), v8 (copy)
        Door:PivotTo((Pivot:Lerp(v8, p12)))
    end):Play()
end

KnitClient.CreateController(self.new())

return nil
