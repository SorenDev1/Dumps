-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil = out.AutoCanvasScrollingFrame, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local SettingSlider = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "setting-slider").SettingSlider
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getSettingMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-meta").getSettingMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types")
local Setting, SettingInputType, SettingSection = v1.Setting, v1.SettingInputType, v1.SettingSection
local SettingsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-util").SettingsUtil
local StreamerModeConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "streamer-mode-config").StreamerModeConfig
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CompactSettingsRow = RuntimeLib.import(script, script.Parent, "compact-settings-row").CompactSettingsRow
local SettingsSection = RuntimeLib.import(script, script.Parent, "settings-section").SettingsSection
local t1 = {
    SettingSection.GAME,
    SettingSection.PC,
    SettingSection.MOBILE,
    SettingSection.FRIENDS,
    SettingSection.PRIVACY,
    SettingSection.AUDIO,
    SettingSection.VIDEO
}
local t2 = {
    [SettingSection.GAME] = "GAMEPLAY",
    [SettingSection.PC] = "PC SETTINGS",
    [SettingSection.MOBILE] = "MOBILE SETTINGS",
    [SettingSection.FRIENDS] = "SOCIAL",
    [SettingSection.PRIVACY] = "PRIVACY",
    [SettingSection.AUDIO] = "AUDIO",
    [SettingSection.VIDEO] = "VIDEO"
}

local function v2(p1) -- line: 33
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ToggleButton (copy), ToggleButtonGroup (copy), SettingSlider (copy), ClientStore (copy), getSettingMeta (copy), Setting (copy), SettingInputType (copy), SettingsUtil (copy), StreamerModeConfig (copy), Theme (copy), CompactSettingsRow (copy), SettingsSection (copy), t1 (copy), t2 (copy)
    local Settings = p1.Settings

    local function v3(p2, p3) -- line: 35
        -- upvalues: getSettingMeta (copy)
        local v4 = getSettingMeta(p3)
        local v5 = p2[v4.section]

        if v5 then
            table.insert(v5, p3)
        else
            p2[v4.section] = { p3 }
        end

        return p2
    end

    local t3 = {}

    for i = 1, #Settings do
        local v6 = Settings[i]
        local _ = i - 1
        local v7 = getSettingMeta(v6)
        local v8 = t3[v7.section]

        if v8 then
            table.insert(v8, v6)
        else
            t3[v7.section] = { v6 }
        end
    end

    local v9 = DeviceUtil.isMobileControls()
    local v10 = DeviceUtil.isSmallScreen()
    local t4 = {
        Size = UDim2.new(1, -8, 0, v10 and 44 or 36)
    }
    local v11 = Theme.buttonPrimary:Lerp(Theme.backgroundTertiary, 0.22)

    local function v12(p4, p5) -- line: 68
        -- upvalues: v11 (copy), src (copy), ToggleButton (copy)
        if not p4.toggleOptionsOverride then
            return {
                src.createElement(ToggleButton, {
                    Value = "true",
                    Text = "On",
                    ActiveColor = v11,
                    FrameProps = {
                        LayoutOrder = 1,
                        BackgroundTransparency = 0.26
                    },
                    disabled = p5
                }),
                src.createElement(ToggleButton, {
                    Value = "false",
                    Text = "Off",
                    ActiveColor = v11,
                    FrameProps = {
                        LayoutOrder = 1,
                        BackgroundTransparency = 0.26
                    },
                    disabled = p5
                })
            }
        end

        local toggleOptionsOverride = p4.toggleOptionsOverride

        local function v13(p6) -- line: 72
            -- upvalues: p5 (copy), v11 (copy), src (copy), ToggleButton (copy)
            local v14 = p6.activeColor ~= nil

            return src.createElement(ToggleButton, {
                Value = p6.value,
                Text = p6.text,
                ActiveColor = p6.activeColor or v11,
                disabled = p5,
                FrameProps = {
                    LayoutOrder = 1,
                    BackgroundTransparency = v14 and 0.18 or 0.26
                }
            })
        end

        local v16 = table.create(#toggleOptionsOverride)

        for v17, v18 in toggleOptionsOverride do
            v16[v17] = v13(v18, v17 - 1, toggleOptionsOverride)
        end

        return v16
    end

    local function v19(p7) -- line: 115
        -- upvalues: p1 (copy), t3 (copy), v9 (copy), v10 (copy), t4 (copy), v12 (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ToggleButtonGroup (copy), SettingSlider (copy), ClientStore (copy), getSettingMeta (copy), Setting (copy), SettingInputType (copy), SettingsUtil (copy), StreamerModeConfig (copy), CompactSettingsRow (copy), SettingsSection (copy), t2 (copy)
        local v20 = t3[p7]

        if not v20 then
            return nil
        end

        local function v21(p8) -- line: 121
            -- upvalues: p1 (copy), v9 (copy), v10 (copy), t4 (copy), v12 (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ToggleButtonGroup (copy), SettingSlider (copy), ClientStore (copy), getSettingMeta (copy), Setting (copy), SettingInputType (copy), SettingsUtil (copy), StreamerModeConfig (copy), CompactSettingsRow (copy)
            local v22 = getSettingMeta(p8)
            local v23 = not SettingsUtil.canChangeInCurrentServer(v22.allowedServerTypes)
            local v24 = if v22.allowedServerTypes then SettingsUtil.getServerRestrictionDescription(v22.allowedServerTypes) else nil

            if v23 then
                if v22.description ~= nil then
                    v24 = v22.description .. "\n\n" .. v24
                end
            else
                v24 = v22.description
            end

            if v22.mobileOnly and not v9 or v22.permissionRoles and not KnitClient.Controllers.PermissionController:hasAnyPermissions(v22.permissionRoles) then
                return nil
            end

            local toggleOptionsOverride

            if v22.inputType == SettingInputType.TOGGLE then
                toggleOptionsOverride = v22.toggleOptionsOverride

                if toggleOptionsOverride ~= nil then
                    local v25

                    for v26, v27 in toggleOptionsOverride do
                        local _ = v26 - 1

                        if v27.value == tostring(v22.defaultValue) == true then
                            v25 = v27
                            break
                        end

                        v25 = nil
                    end

                    toggleOptionsOverride = v25
                end
            end

            local v28 = if toggleOptionsOverride then toggleOptionsOverride.text
                elseif type(v22.defaultValue) == "boolean" then if v22.defaultValue then "On" else "Off"
                elseif v22.inputType == SettingInputType.SLIDER and v22.min == 0 and v22.max == 1 then tostring((math.round(v22.defaultValue * 100))) .. "%"
                else tostring(v22.defaultValue)
            local v31 = v23

            if p8 == Setting.STREAMER_MODE then
                local v32 = KnitClient.Controllers.PermissionController:hasAnyPermissions(StreamerModeConfig.StreamerModePlayerLevelBypassPermissions)
                local profileData = ClientStore:getState().Lobby.profileData

                if profileData ~= nil then
                    profileData = profileData.level
                end

                if profileData == nil then
                    profileData = 1
                end

                if profileData < StreamerModeConfig.StreamerModePlayerLevelReq and not v32 then
                    v31 = true
                end
            end

            local inputType = v22.inputType

            if inputType == SettingInputType.TOGGLE then
                local t7 = {
                    Name = v22.name,
                    Hint = v24,
                    DefaultValue = v28
                }
                local toggleOptionsOverride = v22.toggleOptionsOverride

                if toggleOptionsOverride ~= nil then
                    toggleOptionsOverride = #toggleOptionsOverride
                end

                if toggleOptionsOverride == nil then
                    toggleOptionsOverride = 2
                end

                local v33 = if toggleOptionsOverride > 2 then 280 else 220
                local toggleOptionsOverride2 = v22.toggleOptionsOverride

                if toggleOptionsOverride2 ~= nil then
                    toggleOptionsOverride2 = #toggleOptionsOverride2
                end

                if toggleOptionsOverride2 == nil then
                    toggleOptionsOverride2 = 2
                end

                local v34 = if toggleOptionsOverride2 > 2 then 0.5 else 0.42
                local new = UDim.new

                if not v10 then
                    v34 = 0
                end

                if v10 then
                    v33 = 0
                end

                t7.ControlWidth = new(v34, v33)
                t7.FrameProps = t4

                local t8 = {}
                local v35 = #t8
                local t9 = {
                    Value = tostring(p1.PlayerSettings[p8]),
                    FrameProps = {
                        BackgroundTransparency = 1
                    },
                    OnChange = function(p9) -- OnChange | line: 213
                        -- upvalues: p8 (copy), DeviceUtil (copy), KnitClient (copy), SettingsUtil (copy)
                        if DeviceUtil.isHoarceKat() then
                            return nil
                        end

                        local v37 = SettingsUtil.getBoolean(p9)
                        local SettingsController = KnitClient.Controllers.SettingsController

                        if v37 == nil then
                            v37 = p9
                        end

                        SettingsController:setSetting(p8, v37)
                    end
                }
                local t10 = {}
                local v38 = #t10

                for v39, v40 in v12(v22, v31) do
                    t10[v38 + v39] = v40
                end

                t8[v35 + 1] = src.createElement(ToggleButtonGroup, t9, t10)

                return src.createFragment({
                    ["SettingRow_" .. p8] = src.createElement(CompactSettingsRow, t7, t8)
                })
            end

            if inputType ~= SettingInputType.SLIDER then
                return nil
            end

            local t11 = {
                Name = v22.name,
                Hint = v24,
                DefaultValue = v28,
                ControlWidth = UDim.new(v10 and 0.5 or 0, v10 and 0 or 280),
                FrameProps = t4
            }
            local t12 = {}
            local v41 = #t12
            local v43 = tonumber(p1.PlayerSettings[p8])

            if v43 == nil then
                v43 = 0
            end

            local t13 = {
                Value = v43,
                SetValue = function(p10) -- line: 247
                    -- upvalues: p8 (copy), DeviceUtil (copy), KnitClient (copy)
                    if DeviceUtil.isHoarceKat() then
                        return nil
                    end

                    KnitClient.Controllers.SettingsController:setSetting(p8, p10)
                end,
                Min = v22.min,
                Max = v22.max,
                StepSize = v22.stepSize,
                IsPercentage = v22.min == 0 and v22.max == 1,
                FrameProps = {
                    BackgroundTransparency = 1
                }
            }

            t12[v41 + 1] = src.createElement(SettingSlider, t13)

            return src.createFragment({
                ["SettingRow_" .. p8] = src.createElement(CompactSettingsRow, t11, t12)
            })
        end

        local t14 = {}
        local n1 = 0

        for v44, v45 in v20 do
            local v46 = v21(v45, v44 - 1, v20)

            if v46 ~= nil then
                n1 += 1
                t14[n1] = v46
            end
        end

        local t15 = {
            Title = t2[p7],
            FrameProps = {
                LayoutOrder = 2
            }
        }
        local t16 = {}
        local v47 = #t16

        for v48, v49 in t14 do
            t16[v47 + v48] = v49
        end

        local v50 = #t16
        local ExtraSettings = p1.ExtraSettings

        if ExtraSettings ~= nil then
            ExtraSettings = ExtraSettings(p7)
        end

        if ExtraSettings then
            t16[v50 + 1] = ExtraSettings
        end

        return src.createFragment({
            ["SettingsSection_" .. p7] = src.createElement(SettingsSection, t15, t16)
        })
    end

    local t17 = {}
    local n2 = 0

    for v51, v52 in t1 do
        local v53 = v19(v52, v51 - 1, t1)

        if v53 ~= nil then
            n2 += 1
            t17[n2] = v53
        end
    end

    local t18 = {
        AdditionalSpace = 6,
        ScrollingFrameProps = {
            ScrollBarThickness = 4,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.Y
        },
        ScrollingFrameRef = p1.ScrollingFrameRef
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
    }
    local v54 = #t19

    for v55, v56 in t17 do
        t19[v54 + v55] = v56
    end

    return src.createFragment({
        SettingsPageScroll = src.createElement(AutoCanvasScrollingFrame, t18, t19)
    })
end

return {
    SettingsTabPage = src2.new(src)(v2)
}
