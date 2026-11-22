-- https://lua.expert

local KeyboardKeycodes = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").KeyboardKeycodes
local t1 = {
    DEFAULT_KEYCODE = Enum.KeyCode.F6
}
local t2 = {}
local v1 = #t2
local EnumItems = Enum.KeyCode:GetEnumItems()

local function v2(p1) -- line: 12
    -- upvalues: KeyboardKeycodes (copy)
    local v3 = table.find(KeyboardKeycodes, p1) ~= nil

    if not v3 then
        return v3
    end

    if p1 == Enum.KeyCode.Return then
        return false
    end

    return p1 ~= Enum.KeyCode.Tab
end

local t3 = {}
local n1 = 0

for v4, v5 in EnumItems do
    local _ = v4 - 1
    local v6 = table.find(KeyboardKeycodes, v5) ~= nil and v5 ~= Enum.KeyCode.Return and v5 ~= Enum.KeyCode.Tab

    if v6 == true then
        n1 += 1
        t3[n1] = v5
    end
end

local v7 = #t3

table.move(t3, 1, v7, v1 + 1, t2)

local v8 = v1 + v7

t2[v8 + 1] = Enum.KeyCode.F1
t2[v8 + 2] = Enum.KeyCode.F2
t2[v8 + 3] = Enum.KeyCode.F3
t2[v8 + 4] = Enum.KeyCode.F4
t2[v8 + 5] = Enum.KeyCode.F5
t2[v8 + 6] = Enum.KeyCode.F6
t2[v8 + 7] = Enum.KeyCode.F7
t2[v8 + 8] = Enum.KeyCode.F8
t2[v8 + 9] = Enum.KeyCode.F9
t2[v8 + 10] = Enum.KeyCode.F10
t2[v8 + 11] = Enum.KeyCode.F11
t2[v8 + 12] = Enum.KeyCode.F12
t1.KEYCODES = t2

function t1.fromName(p2) -- line: 47
    -- upvalues: t2 (copy)
    if type(p2) ~= "string" then
        return nil
    end

    local v9

    for v10, v11 in t2 do
        local _ = v10 - 1

        if v11.Name == p2 == true then
            v9 = v11
            break
        end

        v9 = nil
    end

    return v9
end

return {
    CommandMenuKeybinds = t1
}
