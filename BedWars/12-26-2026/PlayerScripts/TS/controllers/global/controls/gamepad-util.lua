-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local GamepadKeycodes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GamepadKeycodes
local v1, getActionBinderController
local t1 = {}

function t1.getGamepadKeybind(p1) -- line: 16
    -- upvalues: GamepadKeycodes (copy), getActionBinderController (ref)
    local v2 = getActionBinderController():getActionKeycodes(p1)

    if v2 ~= nil then
        local function v3(p2) -- line: 20
            -- upvalues: GamepadKeycodes (copy)
            return table.find(GamepadKeycodes, p2) ~= nil
        end

        local t2 = {}
        local n1 = 0

        for v4, v5 in v2 do
            local _ = v4 - 1

            if table.find(GamepadKeycodes, v5) ~= nil == true then
                n1 += 1
                t2[n1] = v5
            end
        end

        v2 = table.remove(t2, 1)
    end

    return v2
end

function getActionBinderController() -- line: 39
    -- upvalues: Flamework (copy), v1 (ref)
    v1 = v1 or Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController")

    return v1
end

return {
    GamepadUtil = t1
}
