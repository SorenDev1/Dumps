-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "EntityHoverController"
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
    -- upvalues: Maid (copy), signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EntityHoverController"
    p1.hoverSignal = signal.new()
    p1.unhoverSignal = signal.new()
    p1.maid = Maid.new()
    p1.hoveredEntity = nil
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.enable(p3) -- line: 36
    -- upvalues: Players (copy), UserInputService (copy), EntityUtil (copy)
    p3.maid:DoCleaning()

    local Mouse = Players.LocalPlayer:GetMouse()

    p3.maid:GiveTask(UserInputService.InputChanged:Connect(function() -- line: 40
        -- upvalues: p3 (copy), Mouse (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntityFromDescendant(Mouse.Target)

        if p3.hoveredEntity == v3 then
            return nil
        end

        if p3.hoveredEntity then
            p3.unhoverSignal:Fire(p3.hoveredEntity)
        end

        p3.hoveredEntity = v3

        if v3 then
            p3.hoverSignal:Fire(v3)
        end
    end))
end

function self.disable(p4) -- line: 54
    p4.maid:DoCleaning()
end

function self.watchEntityMouseHover(p5, p6) -- line: 57
    local connection = p5.hoverSignal:Connect(function(p7) -- line: 58
        -- upvalues: p6 (copy)
        p6(p7)
    end)

    return function() -- line: 61
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end

function self.watchEntityMouseUnHover(p8, p9) -- line: 65
    local connection = p8.unhoverSignal:Connect(function(p10) -- line: 66
        -- upvalues: p9 (copy)
        p9(p10)
    end)

    return function() -- line: 69
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end

function self.getMouseHoverSignal(p11) -- line: 73
    return p11.hoverSignal
end

KnitClient.CreateController(self.new())

return nil
