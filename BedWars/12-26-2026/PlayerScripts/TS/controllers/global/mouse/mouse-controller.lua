-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "MouseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MouseController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.hookToMouseMovement(_, p4) -- line: 30
    -- upvalues: Maid (copy), UserInputService (copy)
    local v3 = Maid.new()

    v3:GiveTask(UserInputService.InputChanged:Connect(function(p5) -- line: 32
        -- upvalues: p4 (copy)
        if p5.UserInputType == Enum.UserInputType.MouseMovement then
            p4(p5.Position, p5)
        end
    end))

    return v3
end

function self.hookToMouseClick(_, p7) -- line: 40
    -- upvalues: Maid (copy), Players (copy)
    local v4 = Maid.new()
    local Mouse = Players.LocalPlayer:GetMouse()
    local n1 = 0

    v4:GiveTask(Mouse.Button1Down:Connect(function() -- line: 45
        -- upvalues: p7 (copy), Mouse (copy), n1 (ref)
        n1 += 1

        if n1 % 2 == 0 then
            p7(Mouse, true)
        else
            p7(Mouse, false)
        end

        task.delay(0.5, function() -- line: 52
            -- upvalues: n1 (ref)
            n1 -= 1
        end)
    end))

    return v4
end

KnitClient.CreateController(self.new())

return nil
