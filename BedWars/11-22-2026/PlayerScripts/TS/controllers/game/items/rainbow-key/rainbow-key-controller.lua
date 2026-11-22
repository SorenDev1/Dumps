-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "RainbowKeyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RainbowKeyController"
    p1.currentKeyHoldingPlayer = nil
    p1.keyMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 36
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local UserId = PlayerFromCharacter.UserId
        local currentKeyHoldingPlayer = p2.currentKeyHoldingPlayer

        if currentKeyHoldingPlayer ~= nil then
            currentKeyHoldingPlayer = currentKeyHoldingPlayer.UserId
        end

        if UserId == currentKeyHoldingPlayer then
            p2:refreshKeyStatus(nil)
        end
    end)
    default.Client:OnEvent("RainbowKeyHolderUpdated", function(p4) -- line: 50
        -- upvalues: p2 (copy)
        p2:refreshKeyStatus(p4.updatedKeyHoldingPlayer)
    end)
end

function self.refreshKeyStatus(p5, p6) -- line: 54
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy)
    p5.currentKeyHoldingPlayer = p6
    p5.keyMaid:DoCleaning()

    if not p6 then
        return nil
    end

    local v3 = EntityUtil:getEntity(p6)
    local Character = p6.Character

    if not (v3 and Character and Character:IsDescendantOf(Workspace)) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.RainbowKey:Clone()

    clone.Parent = Character
    p5.keyMaid:GiveTask(clone)
    p5:addHighlight(clone)

    local n1 = 0

    p5.keyMaid:GiveTask(RunService.Heartbeat:Connect(function(p7) -- line: 71
        -- upvalues: p5 (copy), p6 (copy), v3 (copy), Character (copy), clone (copy), n1 (ref), Workspace (copy)
        local v4 = v3:getHealth()

        if p5.currentKeyHoldingPlayer ~= p6
            or p6.Character ~= Character
            or not Character:IsDescendantOf(Workspace)
            or v4 == nil
            or v4 <= 0
            or p6:GetAttribute("KeyStatus") ~= true then
            p5.keyMaid:DoCleaning()

            return nil
        end

        n1 += p7

        local v5 = Character:GetPivot().Position + Vector3.new(0, 7, 0)

        clone:PivotTo(CFrame.new(v5) * CFrame.Angles(0, n1 * 3.141592653589793 / 2, 0))
    end))
end

function self.addHighlight(_, p9) -- line: 85
    -- upvalues: make (copy)
    make("Highlight", {
        FillTransparency = 0.7,
        OutlineTransparency = 0.2,
        FillColor = Color3.fromRGB(255, 237, 0),
        OutlineColor = Color3.fromRGB(255, 255, 255),
        Parent = p9
    })
end

KnitClient.CreateController(self.new())

return nil
