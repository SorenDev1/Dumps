-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService = services.CollectionService, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "DodoBirdSittingController"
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
    p1.Name = "DodoBirdSittingController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: CollectionService (copy), RunService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    RunService.Stepped:Connect(function() -- line: 32
        -- upvalues: CollectionService (copy)
        for _, v3 in CollectionService:GetTagged("dodo-bird-mount") do
            local Parent = v3.Parent

            if Parent then
                local LowerTorso = Parent:FindFirstChild("LowerTorso")
                local HumanoidRootPart = Parent:FindFirstChild("HumanoidRootPart")

                if LowerTorso ~= nil then
                    LowerTorso = LowerTorso:FindFirstChild("Root")
                end

                local v4 = not (if HumanoidRootPart == nil then HumanoidRootPart else HumanoidRootPart:IsA("BasePart"))

                if not v4 then
                    v4 = not (if LowerTorso == nil then LowerTorso else LowerTorso:IsA("Motor6D"))
                end

                if not v4 then
                    LowerTorso.Transform = (HumanoidRootPart.CFrame * CFrame.new(0, -1.3, 0)):ToObjectSpace(v3.RootPart.master.torso["torso.001"].TransformedWorldCFrame) * CFrame.Angles(1.2217304763960306, 0, 0)
                end
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
