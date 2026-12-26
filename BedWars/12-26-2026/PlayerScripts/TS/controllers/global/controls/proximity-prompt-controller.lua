-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, GamepadKeycodes, KeyboardKeycodes = out.DeviceUtil, out.GameCoreClientSyncEvents, out.GamepadKeycodes, out.KeyboardKeycodes
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "ProximityPromptController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ProximityPromptController"
    p1.proximityPromptDefinitions = {}
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameCoreClientSyncEvents (copy), GamepadKeycodes (copy), KeyboardKeycodes (copy), WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), KnitController (copy), KeybindDefaults (copy)
    KnitController.KnitStart(p2)
    GameCoreClientSyncEvents.KeybindsRegistered:connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), GamepadKeycodes (copy), KeyboardKeycodes (copy), KnitClient (copy), CollectionService (copy), KeybindDefaults (copy)
        local v3 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
        local v4 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.Interact
        local v5 = KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.Interact
        local Interact = p3.actionKeybindDefinitions.Interact

        if Interact ~= nil then
            local function v6(p4) -- line: 46
                -- upvalues: v4 (ref), v5 (ref), GamepadKeycodes (copy), KeyboardKeycodes (copy)
                if not p4:IsA("KeyCode") then
                    return nil
                end

                if table.find(KeyboardKeycodes, p4) ~= nil then
                    v4 = p4
                elseif table.find(GamepadKeycodes, p4) ~= nil then
                    v5 = p4
                end
            end

            for v7, v8 in Interact do
                v6(v8, v7 - 1, Interact)
            end
        end

        local v9

        if v3 then
            local keyboard = v3.keyboard

            if keyboard ~= nil then
                keyboard = keyboard.controlActions.Interact
            end

            local v10 = keyboard == v4

            if v10 then
                local gamepad = v3.gamepad

                if gamepad ~= nil then
                    gamepad = gamepad.controlActions.Interact
                end

                v9 = gamepad == v5
            else
                v9 = v10
            end
        else
            v9 = v3
        end

        if v9 then
            return nil
        end

        for v11, v12 in (CollectionService:GetTagged("ProximityPrompt")) do
            local _ = v11 - 1

            if v12:IsA("ProximityPrompt") then
                if not p2:isCustomKeyboardKeybind(v12) then
                    v12.KeyboardKeyCode = v4
                end

                if not p2:isCustomGamepadKeybind(v12) then
                    v12.GamepadKeyCode = v5
                end
            end
        end
    end)
    WatchCollectionTag("ProximityPrompt", function(p5) -- line: 103
        -- upvalues: p2 (copy)
        if not p5:IsA("ProximityPrompt") then
            return nil
        end

        p2:setupProximityPromptKeybind(p5)
    end)
end

function self.createProximityPrompt(_, p7) -- line: 110
    -- upvalues: DeviceUtil (copy), make (copy), CollectionService (copy)
    local t4 = {
        HoldDuration = 0,
        RequiresLineOfSight = false,
        MaxActivationDistance = 7.5,
        ClickablePrompt = DeviceUtil.isMobileControls()
    }

    for v13, v14 in p7 do
        t4[v13] = v14
    end

    local v15 = make("ProximityPrompt", t4)

    if p7.KeyboardKeyCode then
        v15:SetAttribute("CustomKeyboardKeyCode", true)
    end

    if p7.GamepadKeyCode then
        v15:SetAttribute("CustomGamepadKeyCode", true)
    end

    CollectionService:AddTag(v15, "ProximityPrompt")

    return v15
end

function self.isCustomKeyboardKeybind(_, p9) -- line: 131
    return p9:GetAttribute("CustomKeyboardKeyCode") == true
end

function self.isCustomGamepadKeybind(_, p11) -- line: 134
    return p11:GetAttribute("CustomGamepadKeyCode") == true
end

function self.setupProximityPromptKeybind(p12, p13) -- line: 137
    -- upvalues: KnitClient2 (copy)
    local v16 = KnitClient2.Controllers.KeybindLoadController:waitForKeybinds()
    local keyboard = v16.keyboard

    if keyboard ~= nil then
        keyboard = keyboard.controlActions.Interact
    end

    if not p12:isCustomKeyboardKeybind(p13) and (if keyboard == nil then keyboard else keyboard:IsA("KeyCode")) then
        p13.KeyboardKeyCode = keyboard
    end

    local gamepad = v16.gamepad

    if gamepad ~= nil then
        gamepad = gamepad.controlActions.Interact
    end

    if not p12:isCustomGamepadKeybind(p13) and (if gamepad == nil then gamepad else gamepad:IsA("KeyCode")) then
        p13.GamepadKeyCode = gamepad
    end
end

KnitClient.CreateController(self.new())

return nil
