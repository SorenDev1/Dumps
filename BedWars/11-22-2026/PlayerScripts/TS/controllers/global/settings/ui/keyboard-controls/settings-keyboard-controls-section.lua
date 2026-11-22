-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SettingKeybindSelect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "setting-keybind-select").SettingKeybindSelect
local CompactSettingsRow = RuntimeLib.import(script, script.Parent.Parent, "compact-settings-row").CompactSettingsRow
local SettingsSection = RuntimeLib.import(script, script.Parent.Parent, "settings-section").SettingsSection

local function v2(p1, p2) -- line: 10
    -- upvalues: DeviceUtil (copy), v1 (copy), src (copy), SettingKeybindSelect (copy), CompactSettingsRow (copy), SettingsSection (copy)
    local _, useMemo = p2.useState, p2.useMemo
    local v3 = v1.entries(p1.Keybinds)

    local function v4(p3, p4) -- line: 14
        return tostring(p3[1]) < tostring(p4[1])
    end

    table.sort(v3, v4)

    local function v8(p5) -- line: 18
        -- upvalues: p1 (copy), useMemo (copy), DeviceUtil (copy), src (copy), SettingKeybindSelect (copy), CompactSettingsRow (copy)
        local v9 = p5[1]
        local v10 = p5[2]
        local v11

        for v12, v13 in p1.InvalidActions do
            local _ = v12 - 1

            if v13.inputAction == v9 == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        return useMemo(function() -- line: 35
            -- upvalues: v9 (copy), v10 (copy), v11 (ref), p1 (copy), DeviceUtil (copy), src (copy), SettingKeybindSelect (copy), CompactSettingsRow (copy)
            return src.createFragment({
                ["SettingRow_" .. tostring(v9)] = src.createElement(CompactSettingsRow, {
                    Name = tostring(v9),
                    ControlWidth = UDim.new(DeviceUtil.isSmallScreen() and 0.5 or 0, DeviceUtil.isSmallScreen() and 0 or 300),
                    FrameProps = {
                        Size = UDim2.new(1, -8, 0, DeviceUtil.isSmallScreen() and 44 or 36)
                    },
                    ListLayoutPadding = UDim.new(0.05, 0)
                }, {
                    ["SettingKeybindSelect_" .. tostring(v9)] = src.createElement(SettingKeybindSelect, {
                        Keybind = v10,
                        IsInvalid = if v11 then {
                            overlappedActions = v11.overlappingActions
                        } else nil,
                        UpdateProfileDataKeybind = function(p6) -- UpdateProfileDataKeybind | line: 50
                            -- upvalues: v9 (copy), p1 (copy)
                            p1.UpdateProfileDataKeybind(v9, p6)
                        end,
                        ResetKeybind = function() -- ResetKeybind | line: 53
                            -- upvalues: v9 (copy), p1 (copy)
                            return p1.ResetKeybind(v9)
                        end
                    })
                })
            })
        end, { v10 })
    end

    local v16 = table.create(#v3)

    for v17, v18 in v3 do
        v16[v17] = v8(v18, v17 - 1, v3)
    end

    local t6 = {
        Title = p1.Title,
        FrameProps = p1.FrameProps
    }
    local t7 = {}
    local v19 = #t7

    for v20, v21 in v16 do
        t7[v19 + v20] = v21
    end

    return src.createElement(SettingsSection, t6, t7)
end

return {
    SettingsKeyboardControlsSection = src2.new(src)(v2)
}
