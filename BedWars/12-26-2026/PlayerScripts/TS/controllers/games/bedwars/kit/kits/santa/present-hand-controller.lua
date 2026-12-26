-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local SantaConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "santa", "santa-constants").SantaConstants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PresentHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PresentHandController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 29
    -- upvalues: SantaConstants (copy)
    local PresentTypes = SantaConstants.PresentTypes
    local itemType = p4.itemType

    return table.find(PresentTypes, itemType) ~= nil
end

function self.onEnable(p5, _, _) -- line: 34
    -- upvalues: KnitClient (copy)
    if not KnitClient.Controllers.SantaController.localPlayerPresentsThrowable then
        KnitClient.Controllers.ProjectileController:disableTargeting()
    end

    p5.maid:GiveTask(KnitClient.Controllers.SantaController.localPlayerPresentsThrowableUpdate:Connect(function(p8) -- line: 38
        -- upvalues: KnitClient (copy)
        if not p8 then
            KnitClient.Controllers.ProjectileController:disableTargeting()
        end
    end))
end

function self.onDisable(_) -- line: 45
end

KnitClient.CreateController(self.new())

return nil
