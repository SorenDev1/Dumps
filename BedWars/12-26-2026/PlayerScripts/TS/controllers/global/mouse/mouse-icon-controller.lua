-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "MouseIconController"
    end
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: Maid (copy)
    p1.mouseMaid = Maid.new()
end

function self.onStart(_) -- line: 24
end

function self.setMouseIcon(p3, p4) -- line: 26
    -- upvalues: default (copy), make (copy), Players (copy)
    local Mouse = Players.LocalPlayer:GetMouse()
    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("[MouseIconController] Timed out waiting for LocalPlayer.PlayerGui; skipping mouse icon")

        return nil
    end

    local v4 = make("ScreenGui", {
        Name = "MouseIcon",
        DisplayOrder = 10000,
        Children = {
            make("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 10000,
                Size = UDim2.new(0, 48, 0, 48),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(Mouse.X, Mouse.Y),
                Image = p4,
                ScaleType = Enum.ScaleType.Fit
            })
        },
        Parent = v3
    })
    local connection = Mouse.Move:Connect(function() -- line: 47
        -- upvalues: Mouse (copy), v4 (copy)
        local ImageLabel = v4:FindFirstChildWhichIsA("ImageLabel")

        if ImageLabel then
            ImageLabel.Position = UDim2.fromOffset(Mouse.X, Mouse.Y)
        end
    end)

    p3.mouseMaid:GiveTask(connection)
    p3.mouseMaid:GiveTask(function() -- line: 54
        -- upvalues: v4 (copy)
        v4:Destroy()
    end)
end

function self.clearMouseIcon(p5) -- line: 58
    p5.mouseMaid:DoCleaning()
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/mouse/mouse-icon-controller@MouseIconController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    MouseIconController = self
}
