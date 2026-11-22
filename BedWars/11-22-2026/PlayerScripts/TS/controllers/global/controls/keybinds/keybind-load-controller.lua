-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local Action = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Action
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Promise = src.KnitClient, src.Promise
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ProfileDataKeybindLoader = RuntimeLib.import(script, script.Parent, "profile-data-keybind-loader").ProfileDataKeybindLoader
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "KeybindLoadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: signal (copy), KnitController (copy), ProfileDataKeybindLoader (copy)
    KnitController.constructor(p1)
    p1.Name = "KeybindLoadController"
    p1.keybindLoaders = { ProfileDataKeybindLoader.new() }
    p1.loadedKeybindsSignal = signal.new()
    p1.keyboardKeybindDraftChanged = signal.new()
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
    p2:loadKeybinds()
end

function self.getKeybinds(p3) -- line: 39
    return p3.loadedKeybinds
end

function self.waitForKeybinds(p4) -- line: 42
    if p4.loadedKeybinds then
        return p4.loadedKeybinds
    end

    return (p4.loadedKeybindsSignal:Wait())
end

function self.getOrCreateKeyboardKeybindDraft(p5) -- line: 48
    -- upvalues: v1 (copy), KeybindDefaults (copy)
    if not p5.keyboardKeybindDraft then
        p5.keyboardKeybindDraft = v1.deepCopy(p5:waitForKeybinds().keyboard or KeybindDefaults.KEYBOARD_KEYBINDS)
    end

    return v1.deepCopy(p5.keyboardKeybindDraft)
end

function self.setKeyboardKeybindDraft(p6, p7) -- line: 54
    -- upvalues: v1 (copy)
    p6.keyboardKeybindDraft = v1.deepCopy(p7)
    p6.keyboardKeybindDraftChanged:Fire(v1.deepCopy(p6.keyboardKeybindDraft), p6:hasUnsavedKeyboardKeybindChanges())
end

function self.updateKeyboardKeybindDraft(p8, p9) -- line: 58
    local v4 = p8:getOrCreateKeyboardKeybindDraft()

    p9(v4)
    p8:setKeyboardKeybindDraft(v4)
end

function self.hasUnsavedKeyboardKeybindChanges(p10) -- line: 63
    -- upvalues: KeybindDefaults (copy)
    if not p10.keyboardKeybindDraft then
        return false
    end

    local v5 = p10:waitForKeybinds().keyboard or KeybindDefaults.KEYBOARD_KEYBINDS

    return not p10:areKeyboardKeybindsEqual(p10.keyboardKeybindDraft, v5)
end

function self.discardKeyboardKeybindDraft(p11) -- line: 70
    -- upvalues: v1 (copy), KeybindDefaults (copy)
    p11.keyboardKeybindDraft = v1.deepCopy(p11:waitForKeybinds().keyboard or KeybindDefaults.KEYBOARD_KEYBINDS)
    p11.keyboardKeybindDraftChanged:Fire(v1.deepCopy(p11.keyboardKeybindDraft), false)
end

function self.saveKeyboardKeybindDraft(p12) -- line: 74
    -- upvalues: v1 (copy), default (copy)
    local v6 = p12:getOrCreateKeyboardKeybindDraft()
    local gamepad = p12:waitForKeybinds().gamepad

    if not gamepad then
        warn("Cannot save keyboard keybinds before gamepad keybinds are loaded")

        return false
    end

    local v7 = p12:registerKeybinds({
        keyboard = v1.deepCopy(v6),
        gamepad = gamepad
    })

    if v7.success then
        default.Client:Get("UpdateProfileDataKeybinds"):SendToServer({
            keyboardKeybindDefinition = v6
        })
        p12.keyboardKeybindDraft = v1.deepCopy(v6)
        p12.keyboardKeybindDraftChanged:Fire(v1.deepCopy(p12.keyboardKeybindDraft), false)

        return true
    end

    warn(v7.errorMessage)

    return false
end

function self.loadKeybinds(p13) -- line: 96
    -- upvalues: Promise (copy), v1 (copy), KeybindDefaults (copy)
    local v8 = Promise.new(function(p14, p15) -- line: 97
        -- upvalues: p13 (copy), v1 (copy), KeybindDefaults (copy)
        local v9 = p13.loadedKeybinds or {
            keyboard = v1.deepCopy(KeybindDefaults.KEYBOARD_KEYBINDS),
            gamepad = v1.deepCopy(KeybindDefaults.GAMEPAD_KEYBINDS)
        }

        if not v9.gamepad then
            p15("Initially loaded keybinds must provide gamepad keybinds")
        end

        p14(v9)
    end)

    for v10, v11 in p13.keybindLoaders do
        local _ = v10 - 1

        v8 = v8:andThen(function(p16) -- line: 111
            -- upvalues: v11 (copy)
            local v12 = v11:loadKeybinds()

            if v12 then
                p16.keyboard = v12.keyboard or p16.keyboard
                p16.gamepad = v12.gamepad or p16.gamepad
            end

            return p16
        end)
    end

    v8:andThen(function(p17) -- line: 124
        -- upvalues: p13 (copy), v1 (copy), KeybindDefaults (copy)
        local v13 = p13:registerKeybinds(p17)

        if not v13.success then
            error(v13.errorMessage)
        end

        p13.loadedKeybinds = p17

        if not p13.keyboardKeybindDraft then
            p13.keyboardKeybindDraft = v1.deepCopy(p17.keyboard or KeybindDefaults.KEYBOARD_KEYBINDS)
        end

        p13.loadedKeybindsSignal:Fire(p17)
    end):catch(function(p18) -- line: 134
        if p18 ~= "" and p18 then
            warn(p18)
        end
    end)
end

function self.registerKeybinds(p19, p20) -- line: 140
    -- upvalues: RuntimeLib (copy), Flamework (copy)
    local v15, v16 = RuntimeLib.try(function() -- line: 141
        -- upvalues: p19 (copy), p20 (copy), RuntimeLib (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):registerKeybindDefinitions(p20.keyboard, p20.gamepad)
        p19.loadedKeybinds = p20

        return RuntimeLib.TRY_RETURN, {
            {
                success = true
            }
        }
    end, function(p21) -- line: 147
        -- upvalues: RuntimeLib (copy)
        return RuntimeLib.TRY_RETURN, {
            {
                success = false,
                errorMessage = "Failed to register keybinds with error " .. tostring(p21)
            }
        }
    end)

    if v15 then
        return unpack(v16)
    end
end

function self.areKeyboardKeybindsEqual(_, p23, p24) -- line: 157
    -- upvalues: Action (copy)
    local v17 = true

    for v18, v19 in Action.KeyboardControlActions do
        local _ = v18 - 1

        if p23.controlActions[v19] ~= p24.controlActions[v19] then
            v17 = false
            break
        end
    end

    if v17 then
        v17 = true

        for v20, v21 in Action.AbilityActions do
            local _ = v20 - 1

            if p23.abilityActions[v21] ~= p24.abilityActions[v21] then
                v17 = false
                break
            end

            v17 = true
        end
    end

    return v17
end

KnitClient.CreateController(self.new())

return nil
