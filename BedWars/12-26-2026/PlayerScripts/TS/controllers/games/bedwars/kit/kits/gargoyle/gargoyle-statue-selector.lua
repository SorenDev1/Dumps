-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local GargoyleBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gargoyle-balance").GargoyleBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-type")
local BODY_STATUE_OWNER_ATTRIBUTE, GargoyleTypeUtil = v1.BODY_STATUE_OWNER_ATTRIBUTE, v1.GargoyleTypeUtil
local v2 = Color3.fromRGB(0, 255, 13)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "GargoyleStatueSelector"
    end
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
end

function self.enable(p2) -- line: 38
    -- upvalues: Players (copy), ReplicatedStorage (copy), RunService (copy), v2 (copy)
    p2.maid:DoCleaning()

    local clone = ReplicatedStorage.Assets.Misc.TargetSelectorBillboard:Clone()

    clone.ImageLabel.ImageColor3 = v2
    clone.Enabled = false
    clone.ResetOnSpawn = false
    clone.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    p2.billboard = clone
    p2.maid:GiveTask(clone)
    p2.maid:GiveTask(function() -- line: 50
        -- upvalues: p2 (copy)
        p2.target = nil
        p2.billboard = nil
    end)
    p2.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 54
        -- upvalues: p2 (copy)
        return p2:updateTarget()
    end))
end

function self.disable(p3) -- line: 58
    p3.maid:DoCleaning()
end

function self.getTargetExtraData(p4) -- line: 61
    -- upvalues: Players (copy), BODY_STATUE_OWNER_ATTRIBUTE (copy)
    local target = p4.target

    if target ~= nil then
        target = target.Parent
    end

    if not target then
        return {}
    end

    if p4.target:GetAttribute(BODY_STATUE_OWNER_ATTRIBUTE) == Players.LocalPlayer.UserId then
        return {
            returnToBody = true
        }
    end

    return {
        gargoyleId = p4.target:GetAttribute("GargoyleId")
    }
end

function self.updateTarget(p5) -- line: 78
    -- upvalues: CollectionService (copy), Workspace (copy), GargoyleBalance (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not (CurrentCamera and p5.billboard) then
        return nil
    end

    local Unit = Ray.new(CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector).Unit
    local n1 = 1e999
    local v5

    for _, v6 in CollectionService:GetTagged("gargoyle_statue") do
        if p5:isOwnStatue(v6) then
            local v7 = v6.Position - Unit.Origin

            if not (v7:Dot(Unit.Direction) <= 0 or v7.Magnitude > GargoyleBalance.STATUE_SELECT_MAX_DISTANCE) then
                local v8 = Unit:ClosestPoint(v6.Position)
                local Magnitude = (v6.Position - v8).Magnitude

                if not (GargoyleBalance.STATUE_SELECT_MAX_RAY_DISTANCE < Magnitude) then
                    local v9 = Magnitude + (Unit.Origin - v8).Magnitude / 3

                    if v9 < n1 then
                        v5 = v6
                        n1 = v9
                    end
                end
            end
        end
    end

    local v10 = v5 == p5.target

    if v10 then
        local target = p5.target

        if target ~= nil then
            target = target.Parent
        end

        v10 = target
    end

    if v10 then
        return nil
    end

    p5.target = v5
    p5.billboard.Adornee = v5
    p5.billboard.Enabled = v5 ~= nil
end

function self.isOwnStatue(_, p7) -- line: 128
    -- upvalues: Players (copy), Workspace (copy), BODY_STATUE_OWNER_ATTRIBUTE (copy), GargoyleTypeUtil (copy)
    if p7:IsA("BasePart") and p7:IsDescendantOf(Workspace) then
        if p7:GetAttribute(BODY_STATUE_OWNER_ATTRIBUTE) == Players.LocalPlayer.UserId then
            return true
        end

        if GargoyleTypeUtil.getTypeFromStatue(p7.Name) == nil or p7:GetAttribute("GargoyleId") == nil then
            return false
        end

        return p7:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    return false
end

return {
    GargoyleStatueSelector = self
}
