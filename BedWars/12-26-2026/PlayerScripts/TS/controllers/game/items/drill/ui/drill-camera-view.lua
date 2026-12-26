-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ScaleComponent, UIUtil = out.Empty, out.ScaleComponent, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local EngineerCameraSwitch = RuntimeLib.import(script, script.Parent, "drill-camera-switch").EngineerCameraSwitch
local DrillCameraView = src2.Component:extend("DrillCameraView")

function DrillCameraView.init(p1, _) -- line: 15
    -- upvalues: src (copy)
    p1.filmTransparencyMotor = src.SingleMotor.new(0.9)
end

function DrillCameraView.render(_) -- line: 18
    -- upvalues: Empty (copy), UIUtil (copy), src2 (copy), UserInputService (copy), ClientSyncEvents (copy), EngineerCameraSwitch (copy)
    return src2.createFragment({
        src2.createElement(Empty, {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, UIUtil:getActionBarPosition().Y.Scale),
            Size = UDim2.fromOffset(350, 100)
        }, {
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255895763",
                anchorPoint = Vector2.new(0, 0.25),
                position = UDim2.fromScale(0, 0.5),
                textShift = UDim2.fromScale(0.2, 0),
                iconShift = UDim2.fromScale(-0.2, 0),
                clicked = function() -- clicked | line: 31
                    -- upvalues: ClientSyncEvents (copy)
                    ClientSyncEvents.SwitchDrill:fire(-1)
                end,
                inputDisplay = #UserInputService:GetConnectedGamepads() == 0 and "A" or "",
                inputTypes = {
                    Enum.KeyCode.A,
                    Enum.KeyCode.DPadLeft
                }
            }),
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255896830",
                anchorPoint = Vector2.new(1, 0.25),
                position = UDim2.fromScale(1, 0.5),
                textShift = UDim2.fromScale(-0.2, 0),
                iconShift = UDim2.fromScale(0.2, 0),
                clicked = function() -- clicked | line: 43
                    -- upvalues: ClientSyncEvents (copy)
                    ClientSyncEvents.SwitchDrill:fire(1)
                end,
                inputDisplay = #UserInputService:GetConnectedGamepads() == 0 and "D" or "",
                inputTypes = {
                    Enum.KeyCode.D,
                    Enum.KeyCode.DPadRight
                }
            })
        })
    })
end

return {
    DrillCameraViewWrapper = function(p4) -- DrillCameraViewWrapper | line: 53
        -- upvalues: ScaleComponent (copy), src2 (copy), DrillCameraView (copy)
        return src2.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 5,
            IgnoreGuiInset = true
        }, {
            src2.createElement(ScaleComponent, {
                MaximumSize = Vector2.new(200, 100)
            }),
            src2.createElement(DrillCameraView, {
                store = p4.store
            })
        })
    end,
    DrillCameraView = DrillCameraView
}
