-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "BarrierBlockController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BarrierBlockController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 35
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.BARRIER
end

function self.onEnable(p5) -- line: 38
    p5:revealBarriers()
end

function self.onDisable(p6) -- line: 41
    -- upvalues: CollectionService (copy)
    p6.maid:DoCleaning()

    local BARRIER_BLOCK = CollectionService:GetTagged("BARRIER_BLOCK")

    local function v3(p7) -- line: 45
        local SelectionBox = p7:FindFirstChildOfClass("SelectionBox")

        if SelectionBox then
            SelectionBox.Visible = false
        end
    end

    for v4, v5 in BARRIER_BLOCK do
        local _ = v4 - 1
        local SelectionBox = v5:FindFirstChildOfClass("SelectionBox")

        if SelectionBox then
            SelectionBox.Visible = false
        end
    end
end

function self.revealBarriers(p8) -- line: 55
    -- upvalues: make (copy), CollectionService (copy), Players (copy), RunService (copy)
    local n1 = 0
    local connection = RunService.Heartbeat:Connect(function(_) -- line: 58
        -- upvalues: n1 (ref), make (copy), CollectionService (copy), Players (copy)
        if n1 > time() then
            return nil
        end

        n1 = time() + 0.1

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        if Character ~= nil then
            Character = Character:GetPivot()
        end

        local BARRIER_BLOCK = CollectionService:GetTagged("BARRIER_BLOCK")

        local function v7(p10) -- line: 74
            -- upvalues: Character (ref), make (copy)
            local v8 = (Character.Position - p10.Position).Magnitude <= 30
            local SelectionBox = p10:FindFirstChildOfClass("SelectionBox")

            if v8 then
                if SelectionBox then
                    SelectionBox.Visible = true
                else
                    make("SelectionBox", {
                        LineThickness = 0.04,
                        Transparency = 0,
                        SurfaceTransparency = 0.6,
                        Adornee = p10,
                        Parent = p10,
                        Color3 = Color3.fromRGB(255, 61, 61),
                        SurfaceColor3 = Color3.fromRGB(186, 41, 41)
                    })
                end
            elseif SelectionBox then
                SelectionBox.Visible = false
            end
        end

        for v9, v10 in BARRIER_BLOCK do
            v7(v10, v9 - 1, BARRIER_BLOCK)
        end
    end)

    p8.maid:GiveTask(connection)
end

return {
    BarrierBlockController = KnitClient.CreateController(self.new())
}
