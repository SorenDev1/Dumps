-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local RadialWheel = RuntimeLib.import(script, script.Parent, "radial-wheel").RadialWheel
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "RadialWheelController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RadialWheelController"
    p1.radialWheelMaid = Maid.new()
    p1.opened = false
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.openRadialWheel(p3, p4, p5, p6, p7, p8, p9, p10) -- line: 32
    -- upvalues: src (copy), Players (copy), RadialWheel (copy)
    p3:closeRadialWheel()

    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local v3 = src.mount(src.createElement("ScreenGui", {
        IgnoreGuiInset = true
    }, {
        src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = 1,
            BackgroundTransparency = 1,
            Modal = true,
            [src.Event.Activated] = function() -- line: 46
                -- upvalues: p3 (copy), p7 (copy)
                if p7 then
                    p3:closeRadialWheel()
                end
            end
        }, {
            src.createElement(RadialWheel, {
                angleOffset = 270,
                entries = p4,
                numSlices = p5,
                Position = p8,
                Size = p9 or UDim2.fromScale(0.4, 0.4),
                inputObject = p6,
                limitHoverDistance = p6 == nil,
                enableClickToSelect = p6 == nil,
                onClose = function() -- onClose | line: 61
                    -- upvalues: p10 (copy)
                    if p10 ~= nil then
                        p10()
                    end
                end
            })
        })
    }), PlayerGui)

    p3.opened = true
    p3.radialWheelMaid:GiveTask(function() -- line: 71
        -- upvalues: p3 (copy), v3 (copy), src (copy)
        src.unmount(v3)
        p3.opened = false
    end)
end

function self.closeRadialWheel(p11) -- line: 76
    p11.radialWheelMaid:DoCleaning()
end

function self.isRadialWheelOpen(p12) -- line: 79
    return p12.opened
end

KnitClient.CreateController(self.new())

return nil
