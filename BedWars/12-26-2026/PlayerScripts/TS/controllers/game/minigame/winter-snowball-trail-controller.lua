-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "WinterSnowballTrailController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "WinterSnowballTrailController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitClient (copy), Workspace (copy), KnitController (copy), QueueType (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 33
        -- upvalues: p2 (copy), Workspace (copy), QueueType (copy)
        if p3 ~= QueueType.WINTER_EVENT then
            return nil
        end

        Workspace.ChildAdded:Connect(function(p4) -- line: 37
            -- upvalues: p2 (copy)
            if p4:IsA("Model") and p4.Name == "snowball" then
                p2:addTrail(p4)
            end
        end)
    end)
end

function self.addTrail(_, p6) -- line: 46
    local v3 = p6.PrimaryPart or p6:FindFirstChildWhichIsA("BasePart", true)

    if not v3 then
        return nil
    end

    local Attachment = Instance.new("Attachment")

    Attachment.Position = Vector3.new(0, 0.3, 0)
    Attachment.Parent = v3

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Position = Vector3.new(0, -0.3, 0)
    Attachment2.Parent = v3

    local Trail = Instance.new("Trail")

    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment2
    Trail.FaceCamera = true
    Trail.Lifetime = 0.15
    Trail.Color = ColorSequence.new(Color3.fromRGB(235, 248, 255))
    Trail.Transparency = NumberSequence.new(0.3, 1)
    Trail.WidthScale = NumberSequence.new(1, 0)
    Trail.LightEmission = 0.3
    Trail.Parent = v3
end

KnitClient.CreateController(self.new())

return nil
