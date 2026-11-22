-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, ScaleComponent = out.ColorUtil, out.DeviceUtil, out.Empty, out.ScaleComponent
local AudioManager, StringUtil, WidgetComponent = out.AudioManager, out.StringUtil, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v2.CustomMatchRole, v2.CustomMatchRoleAttribute
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local HostPanelTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-tab").HostPanelTab
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ScriptEditorLockedAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorLockedAttribute
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelAuditLogTab = RuntimeLib.import(script, script.Parent, "audit-log-tab", "host-panel-audit-log-tab").HostPanelAuditLogTab
local CustomMatchHostPanelTab = RuntimeLib.import(script, script.Parent, "custom-match-host-panel-tabs").CustomMatchHostPanelTab
local HostPanelGeneralTab = RuntimeLib.import(script, script.Parent, "general-tab", "host-panel-general-tab").HostPanelGeneralTab
local HostPanelOreGeneratorsTab = RuntimeLib.import(script, script.Parent, "generators-tab", "host-panel-ore-generators-tab").HostPanelOreGeneratorsTab
local HostPanelItemsTab = RuntimeLib.import(script, script.Parent, "items-tab", "host-panel-items-tab").HostPanelItemsTab
local HostPanelKitsTab = RuntimeLib.import(script, script.Parent, "kits-tab", "host-panel-kits-tab").HostPanelKitsTab
local HostPanelMapTab = RuntimeLib.import(script, script.Parent, "map-tab", "host-panel-map-tab").HostPanelMapTab
local HostPanelPlayersTab = RuntimeLib.import(script, script.Parent, "players-tab", "host-panel-players-tab").HostPanelPlayersTab

local function v3(p1, p2) -- line: 36
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), AudioManager (copy), StringUtil (copy), WidgetComponent (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), StudioQueueType (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), getQueueMeta (copy), HostPanelTab (copy), BedwarsImageId (copy), default (copy), ScriptEditorLockedAttribute (copy), GameSound (copy), Theme (copy), HostPanelAuditLogTab (copy), CustomMatchHostPanelTab (copy), HostPanelGeneralTab (copy), HostPanelOreGeneratorsTab (copy), HostPanelItemsTab (copy), HostPanelKitsTab (copy), HostPanelMapTab (copy), HostPanelPlayersTab (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(HostPanelTab.GENERAL)
    local v6, v7 = useState(false)
    local v8, v9 = useState(false)
    local v10

    if DeviceUtil.isHoarceKat() then
        v10 = getQueueMeta(StudioQueueType)
    else
        local v11 = KnitClient.Controllers.MatchController:getCustomMatchConfig()

        if if v11 == nil then v11 else v11.queueType then
            v10 = getQueueMeta(v11.queueType)
        end
    end

    useEffect(function() -- line: 53
        -- upvalues: AudioManager (copy), GameSound (copy)
        return function() -- line: 54
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})
    useEffect(function() -- line: 58
        -- upvalues: v7 (copy), KnitClient (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
        local v12 = KnitClient.Controllers.PermissionController:hasAnyPermissions({ "admin" })

        local function v13() -- line: 60
            -- upvalues: v12 (copy), v7 (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)
            local v14 = v12

            if not v12 then
                v14 = Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST
            end

            v7(v14)
        end

        local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)

        v7(v12 or Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST)

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(v13)

        return function() -- line: 66
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 70
        -- upvalues: v9 (copy), KnitClient (copy), Players (copy), ScriptEditorLockedAttribute (copy)
        local function v16() -- line: 71
            -- upvalues: v9 (copy), KnitClient (copy)
            return v9(KnitClient.Controllers.ScriptEditorController:isScriptAccessLocked())
        end

        v9(KnitClient.Controllers.ScriptEditorController:isScriptAccessLocked())

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(ScriptEditorLockedAttribute):Connect(v16)

        return function() -- line: 76
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 80
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), KnitClient (copy), HostPanelTab (copy)
        if v4 == HostPanelTab.SCRIPTS and v6 and not v8 then
            KnitClient.Controllers.ScriptEditorController:openScriptEditor()
        end
    end, { v4, v6, v8 })

    local t1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t2 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Theme.widgetScaleComponentMaxSize,
            ScreenPadding = Theme.widgetScaleComponentScreenPadding
        })
    }
    local v17 = #t2
    local t3 = {
        ClipsDescendents = false,
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1)
    }
    local customMatch = p1.store.Game.customMatch

    if customMatch ~= nil then
        customMatch = customMatch.joinCode
    end

    t3.Title = "Host Panel: " .. tostring(customMatch)

    t3.OnClose = function() -- line: 111
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    t3.ContentUIPadding = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, 0),
        PaddingBottom = UDim.new(0, 0),
        PaddingLeft = UDim.new(0, 0),
        PaddingRight = UDim.new(0, 0)
    })

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        })
    }
    local v18 = #t4
    local v19 = v1.entries(HostPanelTab)

    local function v20(p3) -- line: 128
        -- upvalues: v4 (copy), v5 (copy), v6 (copy), StringUtil (copy), src (copy), HostPanelTab (copy), CustomMatchHostPanelTab (copy)
        local v21 = p3[1]
        local v22 = p3[2]

        if v22 == HostPanelTab.SCRIPTS and not v6 then
            return nil
        end

        local t5 = {}
        local _ = string.split(v21, "_")

        local function v23(p4) -- line: 136
            -- upvalues: StringUtil (copy)
            return StringUtil.capitalizeFirstLetter(p4)
        end

        local v24 = table.create(#_)

        for v25, v26 in _ do
            local v27 = v25 - 1

            v24[v25] = StringUtil.capitalizeFirstLetter(v26)
        end

        t5.Name = table.concat(v24, " ")
        t5.Tab = v22
        t5.ActiveTab = v4
        t5.SetTab = v5
        t5.LayoutOrder = v22

        return src.createElement(CustomMatchHostPanelTab, t5)
    end

    local t6 = {}
    local n1 = 0

    for v28, v29 in v19 do
        local v30 = v20(v29, v28 - 1, v19)

        if v30 ~= nil then
            n1 += 1
            t6[n1] = v30
        end
    end

    local t7 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.15, 1),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 15)
        })
    }
    local v31 = #t8

    for v32, v33 in t6 do
        t8[v31 + v32] = v33
    end

    t8[#t8 + 1] = src.createElement("TextButton", {
        Size = UDim2.new(0.8, 0, 0, 30),
        BackgroundColor3 = Color3.fromRGB(255, 0, 0),
        BackgroundTransparency = 0.9,
        Font = "Roboto",
        Text = "<b>Restart</b>",
        TextColor3 = ColorUtil.WHITE,
        TextScaled = true,
        RichText = true,
        TextTransparency = 0,
        TextXAlignment = "Center",
        TextYAlignment = "Center",
        [src.Event.Activated] = function() -- line: 197
            -- upvalues: Flamework (copy), AudioManager (copy), default (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            default.Client:GetNamespace("CustomMatches"):Get("RestartCustomMatch"):CallServerAsync():expect()
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "Restarting match..."
            })
        end,
        LayoutOrder = 99
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.15, 0),
            PaddingRight = UDim.new(0.15, 0)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t4[v18 + 1] = src.createElement("Frame", t7, t8)

    local v34 = v4 == HostPanelTab.GENERAL

    if v34 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local GENERAL = HostPanelTab.GENERAL

                    customMatchConfig = table.find(disabledPanelTabs, GENERAL) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v34 = not customMatchConfig and src.createElement(HostPanelGeneralTab, {
            store = p1.store
        })
    end

    local t9 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 1)
    }
    local t10 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            PaddingLeft = UDim.new(0.075, 0),
            PaddingRight = UDim.new(0.075, 0)
        })
    }
    local v35 = #t10

    if v34 then
        t10[v35 + 1] = v34
    end

    local v36 = #t10
    local v37 = v4 == HostPanelTab.KITS

    if v37 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local KITS = HostPanelTab.KITS

                    customMatchConfig = table.find(disabledPanelTabs, KITS) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v37 = not customMatchConfig and src.createElement(HostPanelKitsTab, {
            store = p1.store
        })
    end

    if v37 then
        t10[v36 + 1] = v37
    end

    local v38 = #t10
    local v39 = v4 == HostPanelTab.ITEMS

    if v39 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local ITEMS = HostPanelTab.ITEMS

                    customMatchConfig = table.find(disabledPanelTabs, ITEMS) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v39 = not customMatchConfig and src.createElement(HostPanelItemsTab, {
            store = p1.store
        })
    end

    if v39 then
        t10[v38 + 1] = v39
    end

    local v40 = #t10
    local v41 = v4 == HostPanelTab.PLAYERS

    if v41 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local PLAYERS = HostPanelTab.PLAYERS

                    customMatchConfig = table.find(disabledPanelTabs, PLAYERS) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v41 = not customMatchConfig and src.createElement(HostPanelPlayersTab, {
            store = p1.store
        })
    end

    if v41 then
        t10[v40 + 1] = v41
    end

    local v42 = #t10
    local v43 = v4 == HostPanelTab.GENERATORS

    if v43 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local GENERATORS = HostPanelTab.GENERATORS

                    customMatchConfig = table.find(disabledPanelTabs, GENERATORS) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v43 = not customMatchConfig and src.createElement(HostPanelOreGeneratorsTab, {
            store = p1.store
        })
    end

    if v43 then
        t10[v42 + 1] = v43
    end

    local v44 = #t10
    local v45 = v4 == HostPanelTab.MAP

    if v45 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local MAP = HostPanelTab.MAP

                    customMatchConfig = table.find(disabledPanelTabs, MAP) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v45 = not customMatchConfig and src.createElement(HostPanelMapTab, {
            store = p1.store
        })
    end

    if v45 then
        t10[v44 + 1] = v45
    end

    local v46 = #t10
    local v47 = v4 == HostPanelTab.AUDIT_LOG

    if v47 then
        local customMatchConfig

        if v10 ~= nil then
            customMatchConfig = v10.customMatchConfig

            if customMatchConfig ~= nil then
                customMatchConfig = customMatchConfig.hostPanel

                if customMatchConfig ~= nil then
                    local disabledPanelTabs = customMatchConfig.disabledPanelTabs
                    local AUDIT_LOG = HostPanelTab.AUDIT_LOG

                    customMatchConfig = table.find(disabledPanelTabs, AUDIT_LOG) ~= nil
                end
            end
        else
            customMatchConfig = v10
        end

        v47 = not customMatchConfig and src.createElement(HostPanelAuditLogTab, {
            AppId = "HostPanelAuditLogTab"
        })
    end

    if v47 then
        t10[v46 + 1] = v47
    end

    local v48 = #t10
    local v49 = v4 == HostPanelTab.SCRIPTS and v6 and v8 and src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Image = BedwarsImageId.LOCK_SOLID,
            Size = UDim2.new(0, 48, 0, 48)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            Font = "Roboto",
            RichText = true,
            TextSize = 18,
            TextWrapped = true,
            TextXAlignment = "Center",
            LayoutOrder = 2,
            Size = UDim2.new(0.9, 0, 0, 0),
            Text = "<b>Scripts are locked</b>\n" .. KnitClient.Controllers.ScriptEditorController:getScriptAccessDeniedMessage("copylocked"),
            TextColor3 = ColorUtil.WHITE
        })
    })

    if v49 then
        t10[v48 + 1] = v49
    end

    t4[v18 + 2] = src.createElement(Empty, t9, t10)
    t2[v17 + 1] = src.createElement(WidgetComponent, t3, t4)

    return src.createElement("Frame", t1, t2)
end

return {
    CustomMatchHostPanel = src2.new(src)(v3)
}
