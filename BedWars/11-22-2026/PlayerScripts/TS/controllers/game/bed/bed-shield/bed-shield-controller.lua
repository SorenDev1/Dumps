-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCollectionTag = out.GameQueryUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuint, OutExpo = v1.InQuint, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "BedShieldController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedShieldController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: WatchCollectionTag (copy), Workspace (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("bed", function(p3) -- line: 39
        -- upvalues: p2 (copy), Workspace (copy)
        local BedShieldEndTime = p3:GetAttribute("BedShieldEndTime")

        if BedShieldEndTime ~= nil and Workspace:GetServerTimeNow() < BedShieldEndTime then
            p2:hookBedShield(p3)
        end

        p3:GetAttributeChangedSignal("BedShieldEndTime"):Connect(function() -- line: 46
            -- upvalues: p3 (copy), p2 (copy), Workspace (copy)
            local BedShieldEndTime = p3:GetAttribute("BedShieldEndTime")

            if BedShieldEndTime ~= nil and Workspace:GetServerTimeNow() < BedShieldEndTime then
                p2:hookBedShield(p3)
            end
        end)
    end)
end

function self.hookBedShield(_, p5) -- line: 51
    -- upvalues: GameQueryUtil (copy), InQuint (copy), OutExpo (copy), Maid (copy), scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), ModelUtil (copy)
    local v4 = Maid.new()

    p5:GetAttribute("BedShieldEndTime")
    p5:GetAttributeChangedSignal("BedShieldEndTime"):Connect(function() -- line: 54
        -- upvalues: p5 (copy), v4 (copy)
        if p5:GetAttribute("BedShieldEndTime") == nil then
            v4:DoCleaning()
        end
    end)
    p5.Destroying:Connect(function() -- line: 60
        -- upvalues: v4 (copy)
        v4:DoCleaning()
    end)

    local v5 = p5.CFrame * CFrame.new(0, 1, 1.5)
    local clone = ReplicatedStorage.Assets.Effects.BedShield:Clone()
    local Shields = clone:FindFirstChild("Shields")

    if not (if Shields == nil then Shields else Shields:IsA("BasePart")) then
        Shields = nil
    end

    clone:PivotTo(v5)
    scaleModel(clone, 0.1)
    clone.Parent = Workspace

    if Shields then
        local Shields2 = Shields

        default(1.1, OutExpo, function(p6) -- line: 77
            -- upvalues: Shields2 (copy)
            if Shields2.Parent then
                Shields2.Transparency = p6
            end
        end, 1, 0)
    end

    ModelUtil.tweenModelSize(clone, 1.1, OutExpo, 10)

    for _, child in clone:GetChildren() do
        if child:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(child, true)
        end
    end

    if Shields then
        local n1 = 0
        local Heartbeat = RunService.Heartbeat
        local Shields2 = Shields

        v4:GiveTask(Heartbeat:Connect(function(p7) -- line: 91
            -- upvalues: v5 (copy), n1 (ref), Shields2 (copy)
            n1 += p7

            if not Shields2.Parent then
                return nil
            end

            Shields2.CFrame = v5 * CFrame.Angles(0, n1 * 0.8, 0)
        end))
    end

    v4:GiveTask(function() -- line: 100
        -- upvalues: clone (copy), InQuint (copy), ModelUtil (copy)
        ModelUtil.tweenModelSize(clone, 0.75, InQuint, 0):andThen(function() -- line: 102
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
