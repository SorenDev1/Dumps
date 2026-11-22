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

    p3.maid:GiveTask(UserInputService.InputChanged:Connect(function(_) -- line: 40
        -- upvalues: p3 (copy), Mouse (copy), EntityUtil (copy)
        if Mouse.Target then
            local v3 = EntityUtil:getEntityFromDescendant(Mouse.Target)

            if v3 then
                if p3.hoveredEntity == v3 then
                    return nil
                end

                p3.hoveredEntity = v3
                p3.hoverSignal:Fire(v3)
            else
                if p3.hoveredEntity == nil then
                    return nil
                end

                p3.unhoverSignal:Fire(p3.hoveredEntity)
                p3.hoveredEntity = nil
            end
        end
    end))
end

function self.disable(p5) -- line: 59
    p5.maid:DoCleaning()
end

function self.watchEntityMouseHover(p6, p7) -- line: 62
    local connection = p6.hoverSignal:Connect(function(p8) -- line: 63
        -- upvalues: p7 (copy)
        p7(p8)
    end)

    return function() -- line: 66
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end

function self.watchEntityMouseUnHover(p9, p10) -- line: 70
    local connection = p9.unhoverSignal:Connect(function(p11) -- line: 71
        -- upvalues: p10 (copy)
        p10(p11)
    end)

    return function() -- line: 74
        -- upvalues: connection (copy)
        connection:Disconnect()
    end
end

function self.getMouseHoverSignal(p12) -- line: 78
    return p12.hoverSignal
end

KnitClient.CreateController(self.new())

return nil
