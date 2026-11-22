-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.DeviceUtil, out.Empty
local GameCoreClientSyncEvents = out.GameCoreClientSyncEvents
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SettingKeybindSelect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "setting-keybind-select").SettingKeybindSelect
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CommandMenuKeybinds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "chat", "command-menu-keybinds").CommandMenuKeybinds
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local KeybindValidator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-validator").KeybindValidator
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CompactSettingsRow = RuntimeLib.import(script, script.Parent.Parent, "compact-settings-row").CompactSettingsRow
local SettingsSection = RuntimeLib.import(script, script.Parent.Parent, "settings-section").SettingsSection
local SettingsKeyboardControlsSection = RuntimeLib.import(script, script.Parent, "settings-keyboard-controls-section").SettingsKeyboardControlsSection

local function v2(p1, p2) -- line: 23
    -- upvalues: AutoCanvasScrollingFrame (copy), ButtonComponent (copy), DeviceUtil (copy), Empty (copy), GameCoreClientSyncEvents (copy), KnitClient (copy), v1 (copy), src (copy), SettingKeybindSelect (copy), ClientStore (copy), CommandMenuKeybinds (copy), KeybindDefaults (copy), KeybindValidator (copy), Setting (copy), Theme (copy), CompactSettingsRow (copy), SettingsSection (copy), SettingsKeyboardControlsSection (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(v1.deepCopy(KeybindDefaults.KEYBOARD_KEYBINDS))
    local v5, v6 = useState(false)
    local v7, v8 = useState(false)
    local v9, v10 = useState(CommandMenuKeybinds.DEFAULT_KEYCODE)
    local v11 = KeybindValidator.getInvalidActions(v3)

    local function v12() -- line: 34
        -- upvalues: KnitClient (copy), v1 (copy), KeybindDefaults (copy)
        if not KnitClient.Controllers.KeybindLoadController:getKeybinds() then
            return nil
        end

        KnitClient.Controllers.KeybindLoadController:setKeyboardKeybindDraft(v1.deepCopy(KeybindDefaults.KEYBOARD_KEYBINDS))
    end

    local function v13(p3) -- line: 40
        -- upvalues: KnitClient (copy)
        if not KnitClient.Controllers.KeybindLoadController:getKeybinds() then
            return nil
        end

        KnitClient.Controllers.KeybindLoadController:updateKeyboardKeybindDraft(p3)
    end

    useEffect(function() -- line: 46
        -- upvalues: v4 (copy), v6 (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v14 = true
        local v15
        local KeybindLoadController = KnitClient.Controllers.KeybindLoadController
        local connection = KeybindLoadController.keyboardKeybindDraftChanged:Connect(function(p4, p5) -- line: 60
            -- upvalues: v14 (ref), v4 (copy), v6 (copy)
            if not v14 then
                return nil
            end

            v4(p4)
            v6(p5)
        end)
        local v16 = GameCoreClientSyncEvents.KeybindsRegistered:connect(function() -- line: 67
            -- upvalues: v14 (ref), v15 (ref), KeybindLoadController (copy), v4 (copy), v6 (copy)
            if v15 ~= nil then
                task.cancel(v15)
            end

            v15 = task.defer(function() -- line: 71
                -- upvalues: v14 (ref), v15 (ref), KeybindLoadController (copy), v4 (copy), v6 (copy)
                v15 = nil

                if not v14 or not KeybindLoadController:getKeybinds() then
                    return
                end

                v4(KeybindLoadController:getOrCreateKeyboardKeybindDraft())
                v6(KeybindLoadController:hasUnsavedKeyboardKeybindChanges())
            end)
        end)

        if v14 and KeybindLoadController:getKeybinds() then
            v4(KeybindLoadController:getOrCreateKeyboardKeybindDraft())
            v6(KeybindLoadController:hasUnsavedKeyboardKeybindChanges())
        end

        return function() -- line: 77
            -- upvalues: v14 (ref), v15 (ref), connection (copy), v16 (copy)
            v14 = false

            if v15 ~= nil then
                task.cancel(v15)
            end

            connection:Disconnect()
            v16:Destroy()
        end
    end, {})
    useEffect(function() -- line: 86
        -- upvalues: v8 (copy), v10 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), CommandMenuKeybinds (copy), Setting (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v17 = true
        local v18
        local SettingsController = KnitClient.Controllers.SettingsController
        local v19 = ClientStore.changed:connect(function(p6, p7) -- line: 103
            -- upvalues: v17 (ref), v18 (ref), SettingsController (copy), v8 (copy), v10 (copy), CommandMenuKeybinds (copy), Setting (copy)
            if p6.Settings == p7.Settings then
                return nil
            end

            if v18 ~= nil then
                task.cancel(v18)
            end

            v18 = task.defer(function() -- line: 110
                -- upvalues: v17 (ref), v18 (ref), SettingsController (copy), v8 (copy), v10 (copy), CommandMenuKeybinds (copy), Setting (copy)
                v18 = nil

                if not v17 then
                    return
                end

                local v20 = SettingsController:getSettings()

                v8(v20 ~= nil)

                if v20 then
                    v10(CommandMenuKeybinds.fromName(v20[Setting.COMMAND_MENU_KEYBIND]) or CommandMenuKeybinds.DEFAULT_KEYCODE)
                end
            end)
        end)

        if v17 then
            local v22 = SettingsController:getSettings()

            v8(v22 ~= nil)

            if v22 then
                v10(CommandMenuKeybinds.fromName(v22[Setting.COMMAND_MENU_KEYBIND]) or CommandMenuKeybinds.DEFAULT_KEYCODE)
            end
        end

        return function() -- line: 116
            -- upvalues: v17 (ref), v18 (ref), v19 (copy)
            v17 = false

            if v18 ~= nil then
                task.cancel(v18)
            end

            v19:disconnect()
        end
    end, {})

    local function v25(p8) -- line: 124
        -- upvalues: KnitClient (copy), CommandMenuKeybinds (copy), Setting (copy)
        if not KnitClient.Controllers.SettingsController:getSettings() then
            return nil
        end

        local v26 = CommandMenuKeybinds.fromName(p8.Name)

        if not v26 then
            return nil
        end

        KnitClient.Controllers.SettingsController:setSetting(Setting.COMMAND_MENU_KEYBIND, v26.Name)
    end

    local t1 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local _ = #t2
    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 36 or 30)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v27 = #t4
    local v28 = #v11 ~= 0

    v28 = v28 and src.createFragment({
        ErrorText = src.createElement("TextLabel", {
            TextXAlignment = "Right",
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.3, 1),
            Text = tostring(#v11) .. " invalid actions",
            TextColor3 = Theme.backgroundError
        })
    })

    if v28 then
        t4[v27 + 1] = v28
    end

    local v30 = #t4

    t4[v30 + 1] = src.createElement(ButtonComponent, {
        Text = "RESET",
        LayoutOrder = 2,
        OnClick = v12,
        BackgroundColor3 = Theme.backgroundError,
        Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 84 or 72, 0, DeviceUtil.isSmallScreen() and 32 or 28)
    })
    t4[v30 + 2] = src.createElement(ButtonComponent, {
        Text = "SAVE",
        LayoutOrder = 3,
        OnClick = function() -- OnClick | line: 183
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.KeybindLoadController:saveKeyboardKeybindDraft()
        end,
        Disabled = not v5,
        BackgroundColor3 = if v5 then Theme.backgroundSuccess else Theme.mcDarkGray,
        Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 84 or 72, 0, DeviceUtil.isSmallScreen() and 32 or 28)
    })
    t2.HelpSection = src.createElement(Empty, t3, t4)

    local t9 = {
        AdditionalSpace = 6,
        ScrollingFrameProps = {
            ScrollBarThickness = 4,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 1, DeviceUtil.isSmallScreen() and -40 or -34),
            ScrollingDirection = Enum.ScrollingDirection.Y
        },
        ScrollingFrameRef = p1.ScrollingFrameRef
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(SettingsKeyboardControlsSection, {
            Title = "Controls",
            Keybinds = v3.controlActions,
            UpdateProfileDataKeybind = function(p9, p10) -- UpdateProfileDataKeybind | line: 213
                -- upvalues: KnitClient (copy)
                local function v33(p11) -- line: 214
                    -- upvalues: p9 (copy), p10 (copy)
                    p11.controlActions[p9] = p10
                end

                if KnitClient.Controllers.KeybindLoadController:getKeybinds() then
                    KnitClient.Controllers.KeybindLoadController:updateKeyboardKeybindDraft(v33)
                end
            end,
            ResetKeybind = function(p12) -- ResetKeybind | line: 218
                -- upvalues: KnitClient (copy), KeybindDefaults (copy)
                local function v34(p13) -- line: 220
                    -- upvalues: p12 (copy), KeybindDefaults (copy)
                    p13.controlActions[p12] = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions[p12]
                end

                if KnitClient.Controllers.KeybindLoadController:getKeybinds() then
                    KnitClient.Controllers.KeybindLoadController:updateKeyboardKeybindDraft(v34)
                end
            end,
            InvalidActions = v11,
            FrameProps = {
                LayoutOrder = 2
            }
        }),
        src.createElement(SettingsKeyboardControlsSection, {
            Title = "Abilities",
            Keybinds = v3.abilityActions,
            UpdateProfileDataKeybind = function(p14, p15) -- UpdateProfileDataKeybind | line: 232
                -- upvalues: KnitClient (copy)
                local function v35(p16) -- line: 233
                    -- upvalues: p14 (copy), p15 (copy)
                    p16.abilityActions[p14] = p15
                end

                if KnitClient.Controllers.KeybindLoadController:getKeybinds() then
                    KnitClient.Controllers.KeybindLoadController:updateKeyboardKeybindDraft(v35)
                end
            end,
            ResetKeybind = function(p17) -- ResetKeybind | line: 237
                -- upvalues: KnitClient (copy), KeybindDefaults (copy)
                local function v36(p18) -- line: 239
                    -- upvalues: p17 (copy), KeybindDefaults (copy)
                    p18.abilityActions[p17] = KeybindDefaults.KEYBOARD_KEYBINDS.abilityActions[p17]
                end

                if KnitClient.Controllers.KeybindLoadController:getKeybinds() then
                    KnitClient.Controllers.KeybindLoadController:updateKeyboardKeybindDraft(v36)
                end
            end,
            InvalidActions = v11,
            FrameProps = {
                LayoutOrder = 3
            }
        })
    }
    local v37 = #t11

    v7 = v7 and src.createElement(SettingsSection, {
        Title = "Menus",
        FrameProps = {
            LayoutOrder = 4
        }
    }, {
        src.createElement(CompactSettingsRow, {
            Name = "Command Menu",
            Hint = "Toggle the command menu.",
            ControlWidth = UDim.new(DeviceUtil.isSmallScreen() and 0.5 or 0, DeviceUtil.isSmallScreen() and 0 or 300),
            FrameProps = {
                Size = UDim2.new(1, -8, 0, DeviceUtil.isSmallScreen() and 44 or 36)
            },
            ListLayoutPadding = UDim.new(0.05, 0)
        }, {
            src.createElement(SettingKeybindSelect, {
                Keybind = v9,
                AllowedKeycodes = CommandMenuKeybinds.KEYCODES,
                UpdateProfileDataKeybind = v25,
                ResetKeybind = function() -- ResetKeybind | line: 269
                    -- upvalues: v25 (copy), CommandMenuKeybinds (copy)
                    return v25(CommandMenuKeybinds.DEFAULT_KEYCODE)
                end
            })
        })
    })

    if v7 then
        t11[v37 + 1] = v7
    end

    t2.ControlsScroll = src.createElement(AutoCanvasScrollingFrame, t9, t11)

    return src.createFragment({
        ControlsPageContainer = src.createElement(Empty, t1, t2)
    })
end

return {
    SettingsKeyboardControlPage = src2.new(src)(v2)
}
