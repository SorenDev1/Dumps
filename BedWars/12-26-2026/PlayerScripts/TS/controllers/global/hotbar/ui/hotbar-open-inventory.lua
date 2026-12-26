-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ImageId, AudioManager = out.ColorUtil, out.Empty, out.ImageId, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HotbarOpenInventory = src.Component:extend("HotbarOpenInventory")

function HotbarOpenInventory.init(_) -- line: 18
end

function HotbarOpenInventory.render(p2) -- line: 20
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), ImageId (copy), AudioManager (copy), KnitClient (copy), src (copy), UserInputService (copy), BedwarsAppIds (copy), KeybindDefaults (copy), GameSound (copy)
    local v1 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v1 ~= nil then
        keyboard = v1.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Inventory.Name
        end
    else
        keyboard = v1
    end

    if keyboard == nil then
        keyboard = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.Inventory.Name
    end

    local v2 = UserInputService.KeyboardEnabled or true
    local gamepad, v3

    if not UserInputService.GamepadEnabled or UserInputService.KeyboardEnabled then
        v3 = keyboard
    else
        if v1 ~= nil then
            gamepad = v1.gamepad

            if gamepad ~= nil then
                gamepad = gamepad.controlActions.Inventory.Name
            end
        else
            gamepad = v1
        end

        v3 = if gamepad ~= nil then gamepad else KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.Inventory.Name
    end

    local t1 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p2.props.LayoutOrder
    }
    local t2 = {}
    local v4 = #t2
    local t3 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 0.4,
        BorderMode = "Inset",
        BorderSizePixel = 1,
        Image = nil,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.hexColor(1909806),
        BorderColor3 = ColorUtil.hexColor(7503788),
        LayoutOrder = p2.props.LayoutOrder
    }
    local openApps = p2.props.store.AppInfo.openApps
    local INVENTORY = BedwarsAppIds.INVENTORY

    t3.Selectable = table.find(openApps, INVENTORY) ~= nil

    t3[src.Event.MouseButton1Click] = function() -- line: 70
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.INVENTORY, {})
    end

    t3[src.Event.MouseEnter] = function(_) -- line: 73
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_HOVER)
    end

    t2[v4 + 1] = src.createElement("ImageButton", t3, {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.88, 0.88),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = ColorUtil.hexColor(5331056)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.7, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = ImageId.ELLIPSIS
            })
        }),
        v2 and src.createElement("TextLabel", {
            BorderSizePixel = 0,
            TextScaled = true,
            Text = v3,
            Size = UDim2.fromScale(0.23, 0.23),
            Position = UDim2.fromScale(0, 0),
            BackgroundColor3 = ColorUtil.hexColor(7503788),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0)
            })
        })
    })

    return src.createElement(Empty, t1, t2)
end

return {
    HotbarOpenInventory = HotbarOpenInventory
}
