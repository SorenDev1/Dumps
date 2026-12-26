-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v1 = ConstantManager.registerConstants(script, {
    ReturnBackHome = true
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SmallBeeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SmallBeeController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: BlockEngine (copy), CollectionService (copy), KnitController (copy), v1 (copy)
    KnitController.KnitStart(p2)

    while true do
        local v4 = task.wait(0.5)

        if v4 ~= 0 and v4 == v4 and v4 then
            for _, v5 in CollectionService:GetTagged("flower-bee") do
                if v5.Parent then
                    local PrimaryPart = v5.Parent.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position + Vector3.new(0, 2, 0)
                    end

                    if v5.Parent.PrimaryPart and PrimaryPart then
                        local v6 = BlockEngine:getBlockPosition(v5.Root.Position + Vector3.new(0, 0, 0))
                        local v7

                        if BlockEngine:getStore():getBlockAt(v6) then
                            local Unit = (v5.Root.Position - BlockEngine:getWorldPosition(v6)).Unit

                            v7 = if Unit.Magnitude > 0 then Unit * 10 else Vector3.new(0, 0, 0)
                        else
                            v7 = Vector3.new(0, 0, 0)
                        end

                        if (v5.Root.Position - PrimaryPart).Magnitude > v5:GetAttribute("MaxDistanceFromOrigin") and v1.ReturnBackHome == true then
                            local _CFrame = CFrame
                            local RootPosition = v5.Root.Position

                            v5.Root.AlignOrientation.CFrame = _CFrame.lookAt(RootPosition, PrimaryPart + v7)
                        else
                            local v10 = v5.Root.CFrame.LookVector + Vector3.new(p2.random:NextNumber(-2, 2), p2.random:NextNumber(-2, 2), p2.random:NextNumber(-2, 2)) + v7
                            local v11 = v10.Unit:Cross((Vector3.new(0, 1, 0)))
                            local v12 = v11:Cross(v10.Unit)

                            v5.Root.AlignOrientation.CFrame = CFrame.fromMatrix(v5.Root.Position, v11, v12)
                        end

                        local v13 = v5.Root.CFrame.LookVector.Unit * 10
                        local v16 = Vector3.new(0, math.sin(time() * 6), 0)

                        v5.Root.LinearVelocity.VectorVelocity = v13 + v16
                    else
                        v5:Destroy()
                    end
                else
                    v5:Destroy()
                end
            end

            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
