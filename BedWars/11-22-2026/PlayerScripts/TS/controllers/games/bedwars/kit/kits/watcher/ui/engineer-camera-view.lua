-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, GamepadAction, ScaleComponent, AudioManager = out.Empty, out.GamepadAction, out.ScaleComponent, out.AudioManager
local UIUtil = out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EngineerCameraExit = RuntimeLib.import(script, script.Parent, "engineer-camera-exit").EngineerCameraExit
local EngineerCameraSwitch = RuntimeLib.import(script, script.Parent, "engineer-camera-switch").EngineerCameraSwitch
local EngineerCrosshair = RuntimeLib.import(script, script.Parent, "engineer-crosshair").EngineerCrosshair
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent, "engineer-film-effect").EngineerFilmEffect
local EngineerCameraView = src2.Component:extend("EngineerCameraView")

function EngineerCameraView.init(p1, _) -- line: 23
    -- upvalues: KnitClient (copy), src (copy), src2 (copy), ClientStore (copy), TurretId (copy)
    p1.filmTransparencyMotor = src.SingleMotor.new(0.9)

    local v1, v2 = src2.createBinding(0.9)

    p1.filmTransparency = v1
    p1.setFilmTransparency = v2
    p1.filmTransparencyMotor:onStep(p1.setFilmTransparency)
    ClientStore:dispatch({
        type = "SetSpectatedTurret",
        selectedTurret = KnitClient.Controllers.TurretController:getBackTurret(TurretId.VULCAN_TURRET)
    })
end

function EngineerCameraView.render(p3) -- line: 32
    -- upvalues: Empty (copy), GamepadAction (copy), UIUtil (copy), KnitClient (copy), src2 (copy), ClientStore (copy), TurretId (copy), EngineerCameraExit (copy), EngineerCameraSwitch (copy), EngineerCrosshair (copy), EngineerFilmEffect (copy)
    return src2.createFragment({
        src2.createElement(EngineerFilmEffect, {
            transparency = p3.filmTransparency
        }),
        src2.createElement(EngineerCrosshair),
        src2.createElement(Empty, {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, UIUtil:getActionBarPosition().Y.Scale),
            Size = UDim2.fromOffset(350, 100)
        }, {
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255895763",
                inputDisplay = "A",
                anchorPoint = Vector2.new(0, 0.5),
                position = UDim2.fromScale(0, 0.5),
                textShift = UDim2.fromScale(0.2, 0),
                iconShift = UDim2.fromScale(-0.2, 0),
                clicked = function() -- clicked | line: 49
                    -- upvalues: KnitClient (copy), ClientStore (copy), TurretId (copy)
                    ClientStore:dispatch({
                        type = "SetSpectatedTurret",
                        selectedTurret = KnitClient.Controllers.TurretController:getBackTurret(TurretId.VULCAN_TURRET)
                    })
                end,
                inputTypes = {
                    Enum.KeyCode.A,
                    GamepadAction.HotbarLeft
                }
            }),
            src2.createElement(EngineerCameraExit, {
                inputDisplay = "X",
                activated = function() -- activated | line: 60
                    -- upvalues: KnitClient (copy)
                    KnitClient.Controllers.EngineerTabletController:closeTurretCameraView()
                end,
                inputTypes = {
                    Enum.KeyCode.X,
                    GamepadAction.Interact
                }
            }),
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255896830",
                inputDisplay = "D",
                anchorPoint = Vector2.new(1, 0.5),
                position = UDim2.fromScale(1, 0.5),
                textShift = UDim2.fromScale(-0.2, 0),
                iconShift = UDim2.fromScale(0.2, 0),
                clicked = function() -- clicked | line: 72
                    -- upvalues: KnitClient (copy), ClientStore (copy), TurretId (copy)
                    ClientStore:dispatch({
                        type = "SetSpectatedTurret",
                        selectedTurret = KnitClient.Controllers.TurretController:getNextTurret(TurretId.VULCAN_TURRET)
                    })
                end,
                inputTypes = {
                    Enum.KeyCode.D,
                    GamepadAction.HotbarRight
                }
            })
        })
    })
end

function EngineerCameraView.didMount(_) -- line: 85
    -- upvalues: UserInputService (copy)
    UserInputService.MouseIconEnabled = false
end

function EngineerCameraView.willUnmount(_) -- line: 88
    -- upvalues: UserInputService (copy), ClientStore (copy)
    ClientStore:dispatch({
        type = "SetSpectatedTurret",
        selectedTurret = nil
    })
    UserInputService.MouseIconEnabled = true
end

function EngineerCameraView.willUpdate(p6, p7) -- line: 95
    -- upvalues: AudioManager (copy), src (copy), GameSound (copy)
    if p7.store.Game.selectedTurret == p6.props.store.Game.selectedTurret then
        return
    end

    AudioManager:playAudio(GameSound.TV_STATIC)
    p6.filmTransparencyMotor:setGoal(src.Spring.new(0, {
        frequency = 8,
        dampingRatio = 0.75
    }))
    task.delay(0.2, function() -- line: 102
        -- upvalues: p6 (copy), src (copy)
        p6.filmTransparencyMotor:setGoal(src.Spring.new(0.9, {
            frequency = 4,
            dampingRatio = 0.8
        }))
    end)
end

return {
    EngineerCameraViewWrapper = function(p8) -- EngineerCameraViewWrapper | line: 111
        -- upvalues: ScaleComponent (copy), src2 (copy), EngineerCameraView (copy)
        return src2.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 5,
            IgnoreGuiInset = true
        }, {
            src2.createElement(ScaleComponent, {
                MaximumSize = Vector2.new(200, 100)
            }),
            src2.createElement(EngineerCameraView, {
                store = p8.store
            })
        })
    end,
    EngineerCameraView = EngineerCameraView
}
