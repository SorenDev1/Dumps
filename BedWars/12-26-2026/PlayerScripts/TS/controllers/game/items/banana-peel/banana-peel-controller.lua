-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "octo-tree", "out")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "BananaPeelController"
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
    p1.Name = "BananaPeelController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: RuntimeLib (copy), KnitClient2 (copy), out (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), BLOCK_SIZE (copy)
    KnitController.KnitStart(p2)

    local v3 = out.new()

    CollectionService:GetInstanceAddedSignal("banana_peel"):Connect(RuntimeLib.async(function(p3) -- line: 34
        -- upvalues: v3 (copy), ReplicatedStorage (copy)
        local v4 = #ReplicatedStorage.Assets.Misc.BananaPeel:GetDescendants()
        local v5 = #p3:GetDescendants()

        p3.DescendantAdded:Connect(function() -- line: 38
            -- upvalues: v5 (ref)
            v5 += 1
        end)

        while v5 < v4 do
            task.wait()
        end

        local v6 = v3:CreateNode(p3:GetPivot().Position, {})

        p3.AncestryChanged:Connect(function() -- line: 45
            -- upvalues: p3 (copy), v6 (copy), v3 (copy)
            if p3.Parent then
                return nil
            end

            v3:RemoveNode(v6)
        end)
    end))
    task.spawn(function() -- line: 52
        -- upvalues: v3 (copy), KnitClient2 (copy), Players (copy), BLOCK_SIZE (copy)
        while true do
            local v7 = task.wait(0.1)

            if v7 == 0 or v7 ~= v7 or not v7 then
                break
            end

            local Character = Players.LocalPlayer.Character

            if Character then
                local Position = Character:GetPivot().Position

                if Position and #v3:GetNearest(Position, BLOCK_SIZE, 1) ~= 0 and Character.Humanoid:GetState() ~= Enum.HumanoidStateType.Physics then
                    KnitClient2.Controllers.TaserController:taseSelf(0.5)
                end
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
