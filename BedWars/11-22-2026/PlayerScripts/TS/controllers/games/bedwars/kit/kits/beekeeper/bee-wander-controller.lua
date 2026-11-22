-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService = services.CollectionService, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = ConstantManager.registerConstants(script, {
    ReturnBackHome = true
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "BeeWanderController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeeWanderController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BlockEngine (copy), CollectionService (copy), RunService (copy), KnitController (copy), v1 (copy)
    KnitController.KnitStart(p2)
    RunService.Heartbeat:Connect(function() -- line: 34
        -- upvalues: p2 (copy), BlockEngine (copy), CollectionService (copy), v1 (copy)
        for _, v4 in CollectionService:GetTagged("bee") do
            local BeeOrigin = v4:GetAttribute("BeeOrigin")

            if v4:GetAttribute("NextUpdateDirection") < time() then
                v4:SetAttribute("NextUpdateDirection", time() + 0.5)

                local v5 = BlockEngine:getBlockPosition(v4.Root.Position + Vector3.new(0, 0, 0))
                local v6

                if BlockEngine:getStore():getBlockAt(v5) then
                    local Unit = (v4.Root.Position - BlockEngine:getWorldPosition(v5)).Unit

                    v6 = if Unit.Magnitude > 0 then Unit * 10 else Vector3.new(0, 0, 0)
                else
                    v6 = Vector3.new(0, 0, 0)
                end

                if (v4.Root.Position - BeeOrigin).Magnitude > v4:GetAttribute("MaxDistanceFromOrigin") and v1.ReturnBackHome == true then
                    local _CFrame = CFrame
                    local RootPosition = v4.Root.Position

                    v4.Root.AlignOrientation.CFrame = _CFrame.lookAt(RootPosition, BeeOrigin + v6)
                else
                    local v9 = v4.Root.CFrame.LookVector + Vector3.new(p2.random:NextNumber(-2, 2), p2.random:NextNumber(-2, 2), p2.random:NextNumber(-2, 2)) + v6
                    local v10 = v9.Unit:Cross((Vector3.new(0, 1, 0)))
                    local v11 = v10:Cross(v9.Unit)

                    v4.Root.AlignOrientation.CFrame = CFrame.fromMatrix(v4.Root.Position, v10, v11)
                end
            end

            local v12 = v4.Root.CFrame.LookVector.Unit * 5
            local v15 = Vector3.new(0, math.sin(time() * 6) / 1.5, 0)

            v4.Root.LinearVelocity.VectorVelocity = v12 + v15
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
