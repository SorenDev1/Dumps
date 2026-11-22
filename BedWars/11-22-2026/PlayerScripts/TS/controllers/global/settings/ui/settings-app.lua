-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, SlideIn = out.AudioManager, out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ContextActionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ContextActionService
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SettingsCore = RuntimeLib.import(script, script.Parent, "settings-core").SettingsCore

local function v1(p1, p2) -- line: 16
    -- upvalues: AudioManager (copy), SlideIn (copy), KnitClient (copy), src (copy), ContextActionService (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), KeybindDefaults (copy), GameSound (copy), SettingsCore (copy)
    local useState, useEffect = p2.useState, p2.useEffect

    local function v2() -- line: 19
        -- upvalues: KnitClient (copy), KeybindDefaults (copy)
        local v3 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
        local keyboard

        if v3 ~= nil then
            keyboard = v3.keyboard

            if keyboard ~= nil then
                keyboard = keyboard.controlActions.CloseMenu
            end
        else
            keyboard = v3
        end

        if keyboard == nil then
            keyboard = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.CloseMenu
        end

        if v3 ~= nil then
            v3 = v3.gamepad

            if v3 ~= nil then
                v3 = v3.controlActions.CloseMenu
            end
        end

        if v3 == nil then
            v3 = KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.CloseMenu
        end

        return { keyboard, v3 }
    end

    local v4, v5 = useState(v2)

    useEffect(function() -- line: 46
        -- upvalues: AudioManager (copy), GameSound (copy)
        return function() -- line: 47
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})
    useEffect(function() -- line: 51
        -- upvalues: v2 (copy), v5 (copy), KnitClient (copy)
        local v6 = true
        local KeybindLoadController = KnitClient.Controllers.KeybindLoadController
        local connection = KeybindLoadController.keyboardKeybindDraftChanged:Connect(function() -- line: 54
            -- upvalues: v2 (copy), v5 (copy)
            v5((v2()))
        end)

        task.spawn(function() -- line: 57
            -- upvalues: v6 (ref), KeybindLoadController (copy), v2 (copy), v5 (copy)
            KeybindLoadController:waitForKeybinds()

            if v6 then
                v5((v2()))
            end
        end)

        return function() -- line: 63
            -- upvalues: v6 (ref), connection (copy)
            v6 = false
            connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 68
        -- upvalues: v4 (copy), KnitClient (copy), ContextActionService (copy)
        ContextActionService:BindActionAtPriority("SettingsAppCloseGuard", function(_, p4) -- line: 70
            -- upvalues: KnitClient (copy)
            if p4 == Enum.UserInputState.Begin then
                KnitClient.Controllers.SettingsController:requestCloseSettingsApp()
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, v4[1], v4[2])

        return function() -- line: 76
            -- upvalues: ContextActionService (copy)
            return ContextActionService:UnbindAction("SettingsAppCloseGuard")
        end
    end, {
        v4[1],
        v4[2]
    })

    local function v7() -- line: 80
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.SettingsController:requestCloseSettingsApp()
    end

    local t1 = {}
    local t2 = {}

    for v8, v9 in FullScreenMenuBackgroundPresets.BACKGROUND_BLUR_PRESET do
        t2[v8] = v9
    end

    t2.OnClick = v7
    t1.Background = t2
    t1.ExitButton = {
        OnClick = v7
    }
    t1.ScreenGuiProps = {
        DisplayOrder = 50
    }

    return src.createElement(FullScreenMenu, t1, {
        src.createElement(SlideIn, {}, {
            src.createElement(SettingsCore, {
                Settings = p1.Settings
            })
        })
    })
end

local v10 = src2.new(src)(v1)

return {
    SettingsApp = src3.connect(function(p5, p6) -- line: 105
        local t3 = {}

        for v11, v12 in p6 do
            t3[v11] = v12
        end

        t3.Settings = p5.Settings

        return t3
    end)(v10)
}
