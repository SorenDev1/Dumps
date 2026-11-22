-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Action = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Action
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local toKeyboardProfileData, toGamepadProfileData
local t1 = {}

function t1.toProfileData(p1) -- line: 11
    -- upvalues: toKeyboardProfileData (ref), toGamepadProfileData (ref)
    return {
        keyboard = if p1.keyboardKeybindDefinition then toKeyboardProfileData(p1.keyboardKeybindDefinition) else nil,
        gamepad = if p1.gamepadKeybindDefinition then toGamepadProfileData(p1.gamepadKeybindDefinition) else nil
    }
end

local toKeyboardKeybindDefinition, toGamepadKeybindDefinition

function t1.toKeybindDefinition(p2) -- line: 19
    -- upvalues: toKeyboardKeybindDefinition (ref), toGamepadKeybindDefinition (ref)
    return {
        keyboardKeybindDefinition = if p2.keyboard then toKeyboardKeybindDefinition(p2.keyboard) else nil,
        gamepadKeybindDefinition = if p2.gamepad then toGamepadKeybindDefinition(p2.gamepad) else nil
    }
end

local getInputName

function toKeyboardProfileData(p3) -- line: 29
    -- upvalues: Action (copy), getInputName (ref)
    local t3 = {}

    for v3, v4 in Action.KeyboardControlActions do
        local _ = v3 - 1

        t3[v4] = getInputName(p3.controlActions[v4])
    end

    for v5, v6 in Action.AbilityActions do
        local _ = v5 - 1

        t3[v6] = getInputName(p3.abilityActions[v6])
    end

    return t3
end

t1.toKeyboardProfileData = toKeyboardProfileData

function toGamepadProfileData(p4) -- line: 52
    -- upvalues: Action (copy), getInputName (ref)
    local t4 = {
        abilityKeybind = {},
        abilityPositionActions = {},
        controls = {}
    }

    for v7, v8 in Action.GamepadControlActions do
        local _ = v7 - 1
        local v9 = getInputName(p4.controlActions[v8])

        t4.controls[v8] = v9
    end

    for v10, v11 in Action.GamepadAbilityPositions do
        local _ = v10 - 1
        local v12 = getInputName(p4.abilityKeybind[v11])

        t4.abilityKeybind[v11] = v12
    end

    for v13, v14 in Action.GamepadAbilityPositions do
        local _ = v13 - 1
        local v15 = p4.abilityPositionActions[v14]

        t4.abilityPositionActions[v14] = v15
    end

    return t4
end

t1.toGamepadProfileData = toGamepadProfileData

function toGamepadKeybindDefinition(p5) -- line: 89
    -- upvalues: Action (copy), v1 (copy), KeybindDefaults (copy)
    local v16 = v1.deepCopy(KeybindDefaults.GAMEPAD_KEYBINDS)

    if p5 ~= nil then
        local controls = p5.controls

        local function v17(p6, p7) -- line: 94
            -- upvalues: v16 (copy), Action (copy)
            local v18

            for v19, v20 in Action.GamepadControlActions do
                local _ = v19 - 1

                if v20 == p7 == true then
                    v18 = v20
                    break
                end

                v18 = nil
            end

            local keycodeName = p6.keycodeName

            if keycodeName == "" then
                keycodeName = false
            end

            local v21 = not not keycodeName

            if not v18 then
                return
            end

            local controlActions = v16.controlActions

            if v21 then
                controlActions[p7] = Enum.KeyCode[p6.keycodeName]
            else
                controlActions[p7] = Enum.UserInputType[p6.userInputTypeName]
            end
        end

        for v22, v23 in controls do
            v17(v23, v22, controls)
        end
    end

    if p5 ~= nil then
        local abilityKeybind = p5.abilityKeybind

        local function v24(p8, p9) -- line: 122
            -- upvalues: v16 (copy), Action (copy)
            local v25

            for v26, v27 in Action.GamepadControlActions do
                local _ = v26 - 1

                if v27 == p9 == true then
                    v25 = v27
                    break
                end

                v25 = nil
            end

            local keycodeName = p8.keycodeName

            if keycodeName == "" then
                keycodeName = false
            end

            local v28 = not not keycodeName

            if not v25 then
                return
            end

            local controlActions = v16.controlActions

            if v28 then
                controlActions[p9] = Enum.KeyCode[p8.keycodeName]
            else
                controlActions[p9] = Enum.UserInputType[p8.userInputTypeName]
            end
        end

        for v29, v30 in abilityKeybind do
            v24(v30, v29, abilityKeybind)
        end
    end

    return v16
end

t1.toGamepadKeybindDefinition = toGamepadKeybindDefinition

function toKeyboardKeybindDefinition(p10) -- line: 150
    -- upvalues: Action (copy), v1 (copy), KeybindDefaults (copy)
    local v31 = v1.deepCopy(KeybindDefaults.KEYBOARD_KEYBINDS)

    local function v32(p11, p12) -- line: 153
        -- upvalues: v31 (copy), Action (copy)
        local v33

        for v34, v35 in Action.KeyboardControlActions do
            local _ = v34 - 1

            if v35 == p12 == true then
                v33 = v35
                break
            end

            v33 = nil
        end

        local keycodeName = p11.keycodeName

        if keycodeName == "" then
            keycodeName = false
        end

        local v36 = not not keycodeName

        if v33 then
            local controlActions = v31.controlActions

            if v36 then
                controlActions[p12] = Enum.KeyCode[p11.keycodeName]
            else
                controlActions[p12] = Enum.UserInputType[p11.userInputTypeName]
            end
        else
            local abilityActions = v31.abilityActions

            if v36 then
                abilityActions[p12] = Enum.KeyCode[p11.keycodeName]
            else
                abilityActions[p12] = Enum.UserInputType[p11.userInputTypeName]
            end
        end
    end

    for v37, v38 in p10 do
        v32(v38, v37, p10)
    end

    return v31
end

t1.toKeyboardKeybindDefinition = toKeyboardKeybindDefinition

function getInputName(p13) -- line: 182
    -- upvalues: v2 (copy)
    local Name = p13.Name
    local v39 = false

    for v40, v41 in (Enum.KeyCode:GetEnumItems()) do
        local _ = v40 - 1

        if v2.includes(v41.Name, Name) then
            v39 = true
            break
        end
    end

    if v39 then
        return {
            keycodeName = Name
        }
    end

    return {
        userInputTypeName = Name
    }
end

return {
    KeybindDefinitionConverter = t1
}
