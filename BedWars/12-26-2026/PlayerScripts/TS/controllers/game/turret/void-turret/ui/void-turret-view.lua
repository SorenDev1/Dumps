-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, Empty, GamepadAction, ScaleComponent = out.AudioCategory, out.Empty, out.GamepadAction, out.ScaleComponent
local AudioManager, UIUtil = out.AudioManager, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local EngineerCameraExit = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-camera-exit").EngineerCameraExit
local EngineerCameraSwitch = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-camera-switch").EngineerCameraSwitch
local EngineerCrosshair = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-crosshair").EngineerCrosshair
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local VoidTurretView = src2.Component:extend("VoidTurretView")

function VoidTurretView.init(p1, _) -- line: 25
    -- upvalues: KnitClient (copy), src (copy), Maid (copy), ClientStore (copy), TurretId (copy)
    p1.filmTransparencyMotor = src.SingleMotor.new(0.9)
    p1.filmMaid = Maid.new()
    ClientStore:dispatch({
        type = "SetSpectatedTurret",
        selectedTurret = KnitClient.Controllers.TurretController:getBackTurret(TurretId.VOID_TURRET)
    })
end

function VoidTurretView.render(_) -- line: 33
    -- upvalues: Empty (copy), GamepadAction (copy), UIUtil (copy), KnitClient (copy), src2 (copy), UserInputService (copy), EngineerCameraExit (copy), EngineerCameraSwitch (copy), EngineerCrosshair (copy), ClientStore (copy), TurretId (copy)
    return src2.createFragment({
        src2.createElement(EngineerCrosshair),
        src2.createElement(Empty, {
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, UIUtil:getActionBarPosition().Y.Scale),
            Size = UDim2.fromOffset(350, 100)
        }, {
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255895763",
                anchorPoint = Vector2.new(0, 0.5),
                position = UDim2.fromScale(0, 0.5),
                textShift = UDim2.fromScale(0.2, 0),
                iconShift = UDim2.fromScale(-0.2, 0),
                clicked = function() -- clicked | line: 47
                    -- upvalues: KnitClient (copy), ClientStore (copy), TurretId (copy)
                    ClientStore:dispatch({
                        type = "SetSpectatedTurret",
                        selectedTurret = KnitClient.Controllers.TurretController:getBackTurret(TurretId.VOID_TURRET)
                    })
                end,
                inputDisplay = #UserInputService:GetConnectedGamepads() == 0 and "D" or "",
                inputTypes = {
                    Enum.KeyCode.A,
                    Enum.KeyCode.DPadLeft
                }
            }),
            src2.createElement(EngineerCameraExit, {
                inputDisplay = "X",
                activated = function() -- activated | line: 58
                    -- upvalues: ClientStore (copy)
                    ClientStore:dispatch({
                        type = "InventorySelectHotbarSlot",
                        slot = 0
                    })
                end,
                inputTypes = {
                    Enum.KeyCode.X,
                    GamepadAction.Interact
                }
            }),
            src2.createElement(EngineerCameraSwitch, {
                imageId = "http://www.roblox.com/asset/?id=7255896830",
                anchorPoint = Vector2.new(1, 0.5),
                position = UDim2.fromScale(1, 0.5),
                textShift = UDim2.fromScale(-0.2, 0),
                iconShift = UDim2.fromScale(0.2, 0),
                clicked = function() -- clicked | line: 73
                    -- upvalues: KnitClient (copy), ClientStore (copy), TurretId (copy)
                    ClientStore:dispatch({
                        type = "SetSpectatedTurret",
                        selectedTurret = KnitClient.Controllers.TurretController:getNextTurret(TurretId.VOID_TURRET)
                    })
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

function VoidTurretView.didMount(p4) -- line: 86
    -- upvalues: UserInputService (copy), ClientStore (copy)
    UserInputService.MouseIconEnabled = false

    for _, v6 in (p4:applyVoidCameraLighting()) do
        p4.filmMaid:GiveTask(v6)
    end

    p4.filmMaid:GiveTask(function() -- line: 92
        -- upvalues: UserInputService (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "SetSpectatedTurret",
            selectedTurret = nil
        })
        UserInputService.MouseIconEnabled = true
    end)
end

function VoidTurretView.willUnmount(p5) -- line: 100
    p5.filmMaid:DoCleaning()
end

function VoidTurretView.willUpdate(p6, p7) -- line: 103
    -- upvalues: AudioCategory (copy), AudioManager (copy), src (copy), GameSound (copy)
    if p7.store.Game.selectedTurret == p6.props.store.Game.selectedTurret then
        return
    end

    AudioManager:playAudio(GameSound.VOID_PORTAL_TELEPORT, {
        volumeMultiplier = 0.15,
        category = AudioCategory.UI
    })
    p6.filmTransparencyMotor:setGoal(src.Spring.new(0, {
        frequency = 8,
        dampingRatio = 0.75
    }))
    task.delay(0.2, function() -- line: 113
        -- upvalues: p6 (copy), src (copy)
        p6.filmTransparencyMotor:setGoal(src.Spring.new(0.9, {
            frequency = 4,
            dampingRatio = 0.8
        }))
    end)
end

function VoidTurretView.applyVoidCameraLighting(_) -- line: 121
    -- upvalues: KnitClient (copy), images (copy)
    local t4 = {}

    table.insert(t4, (KnitClient.Controllers.LightingController.lightingModifier:addModifier(20, {
        Brightness = 0,
        ClockTime = 6.3,
        Ambient = Color3.fromRGB(0, 0, 0),
        OutdoorAmbient = Color3.fromRGB(100, 100, 100)
    })))

    local atmosphereModifier = KnitClient.Controllers.LightingController.atmosphereModifier

    if atmosphereModifier ~= nil then
        atmosphereModifier = atmosphereModifier:addModifier(20, {
            Density = 0.45,
            Offset = 0,
            Glare = 0,
            Haze = 0,
            Color = Color3.fromRGB(193, 193, 193)
        })
    end

    if atmosphereModifier then
        table.insert(t4, atmosphereModifier)
    end

    table.insert(t4, (KnitClient.Controllers.LightingController.sunRayModifier:addModifier(20, {
        Intensity = 0.005
    })))
    table.insert(t4, (KnitClient.Controllers.LightingController.skyModifier:addModifier(20, {
        CelestialBodiesShown = false,
        StarCount = 3000,
        SkyboxBk = images.environments.skyboxes.back_texture,
        SkyboxDn = images.environments.skyboxes.down_texture,
        SkyboxFt = images.environments.skyboxes.front_texture,
        SkyboxLf = images.environments.skyboxes.left_texture,
        SkyboxRt = images.environments.skyboxes.right_texture,
        SkyboxUp = images.environments.skyboxes.skybox_up_3
    })))

    return t4
end

return {
    VoidTurretViewWrapper = function(p9) -- VoidTurretViewWrapper | line: 162
        -- upvalues: ScaleComponent (copy), src2 (copy), VoidTurretView (copy)
        return src2.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 5,
            IgnoreGuiInset = true
        }, {
            src2.createElement(ScaleComponent, {
                MaximumSize = Vector2.new(200, 100)
            }),
            src2.createElement(VoidTurretView, {
                store = p9.store
            })
        })
    end,
    VoidTurretView = VoidTurretView
}
