-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, AudioManager = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.AudioManager
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local GuiService, Players = services.GuiService, services.Players
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local MissionsApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "missions", "ui", "missions-app").MissionsApp
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v3.CustomMatchRole, v3.CustomMatchRoleAttribute
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ScriptEditorLockedAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorLockedAttribute
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local RateMapModal = RuntimeLib.import(script, script.Parent.Parent.Parent, "map", "published-maps", "rate-map-modal").RateMapModal
local SettingsApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "settings", "ui", "settings-app").SettingsApp
local getTeamBedWidth = RuntimeLib.import(script, script.Parent, "game", "hud-teams", "hud-beds").getTeamBedWidth
local v4 = RuntimeLib.import(script, script.Parent, "game", "top-bar-game-app")
local isBedHudEnabled, TopBarGameApp = v4.isBedHudEnabled, v4.TopBarGameApp
local v5 = RuntimeLib.import(script, script.Parent, "top-bar-button")
local TopBarButton, TOP_BAR_BUTTON_SIZE = v5.TopBarButton, v5.TOP_BAR_BUTTON_SIZE
local TopBarDropdownItem = RuntimeLib.import(script, script.Parent, "top-bar-dropdown-item").TopBarDropdownItem

local function v6(p1, p2) -- line: 47
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), GuiService (copy), Players (copy), v2 (copy), ClientSyncEvents (copy), MissionsApp (copy), BedwarsAppIds (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), QueueMeta (copy), QueueType (copy), BedwarsImageId (copy), EmoteMeta (copy), EmoteType (copy), MatchState (copy), default (copy), ScriptEditorLockedAttribute (copy), GameSound (copy), Theme (copy), PlaceUtil (copy), EmoteShowcase (copy), RateMapModal (copy), SettingsApp (copy), getTeamBedWidth (copy), isBedHudEnabled (copy), TopBarGameApp (copy), TopBarButton (copy), TOP_BAR_BUTTON_SIZE (copy), TopBarDropdownItem (copy)
    local useState, useEffect, v7 = p2.useState, p2.useEffect, p2.useMemo
    local v8 = DeviceUtil.isMobileControls()
    local v9 = PlaceUtil.isLobbyServer()
    local v10 = PlaceUtil.isGameServer() or p1.ForceGameApp
    local v11 = if DeviceUtil.isHoarceKat() then QueueType.SKYWARS_TO2 else p1.QueueType or QueueType.BEDWARS_TEST
    local v12 = if DeviceUtil.isHoarceKat() then QueueMeta[v11] else Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(v11)
    local v13, v14 = useState(false)
    local v15, v16 = useState(false)
    local v17, v18 = useState(false)
    local v19, v20 = useState(false)
    local v21, v22 = useState(false)
    local v23, v24 = useState(false)
    local v25, v26 = useState(GuiService.TopbarInset.Width)
    local v27, v28 = useState(0)
    local v29, v30 = useState(0)
    local v31, v32 = useState(0)
    local v33 = v7(function() -- line: 68
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v34 = v7(function() -- line: 71
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v35 = v7(function() -- line: 74
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v36 = v25 - 24
    local v37 = math.max(0, v36)

    if v27 > 0 then
        v36 = math.max(1, v37) / v27
        v25 = math.min(1, v36)
    else
        v25 = 1
    end

    local v38 = v27 * v25
    local v40 = math.max(0, v37 - v38 - 8)

    v7 = #v12.teams > 4 and v40 < v31

    local v41 = math.min(v29, v40)

    v40 = v40 < v29

    v27 = function(p3) -- line: 84
        -- upvalues: v28 (copy), v34 (copy)
        local _math = math
        local X = p3.AbsoluteSize.X
        local v42 = v34:getValue()

        if v42 ~= nil then
            v42 = v42.Scale
        end

        if v42 == nil then
            v42 = 1
        end

        local v43 = X / v42

        v28((_math.round(v43)))
    end

    local function v44(p4) -- line: 97
        -- upvalues: v30 (copy), v32 (copy), v12 (copy), v7 (ref), DeviceUtil (copy), KnitClient (copy), MatchState (copy), getTeamBedWidth (copy), isBedHudEnabled (copy)
        local v45 = math.round(p4.AbsoluteSize.X)
        local v46 = if v7 and isBedHudEnabled(v12) and (DeviceUtil.isHoarceKat() or KnitClient.Controllers.MatchController:getMatchState() ~= MatchState.POST) then getTeamBedWidth(#v12.teams) - getTeamBedWidth(#v12.teams, true) else 0

        v30(v45)
        v32(v45 + v46)
    end

    useEffect(function() -- line: 103
        -- upvalues: v26 (copy), v28 (copy), v33 (copy), v34 (copy), v35 (copy), v44 (copy), GuiService (copy)
        local connection = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- line: 104
            -- upvalues: v26 (copy), GuiService (copy)
            v26(GuiService.TopbarInset.Width)
        end)

        v26(GuiService.TopbarInset.Width)

        local v47 = v33:getValue()
        local v48 = v35:getValue()

        if v47 then
            local _math = math
            local X = v47.AbsoluteSize.X
            local v49 = v34:getValue()

            if v49 ~= nil then
                v49 = v49.Scale
            end

            if v49 == nil then
                v49 = 1
            end

            local v50 = X / v49

            v28((_math.round(v50)))
        end

        if v48 then
            v44(v48)
        end

        return function() -- line: 116
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local v39 = p1.IsCustom == true
    local v51 = v10 == true and v39
    local v52 = v23 and v51
    local v53 = v23 and not v51

    v23 = v10 == true and not v12.disableMissionProgress and not v39

    local v54 = v51 or (if v10 and (v11 == QueueType.TRAINING_ROOM or v11 == QueueType.BEGINNER_TUTORIAL) then true else PlaceUtil.isAfkServer())
    local v55 = v10 or v53 or v54
    local v57 = (if v23 then 1 else 0) + 2
    local v56 = if v53 then 1 else 0
    local v58 = v57 + v56

    v57 = if v17 then 1 else 0

    local v59 = v58 + v57

    v58 = if v19 then 1 else 0

    local v60 = v59 + v58

    v59 = if v54 then 1 else 0

    local v61 = v60 + v59

    v60 = if v12.rankCategory then 1 else 0
    v11 = v61 + v60
    v61 = p1.CustomMatchMapSaveInfoDto

    if v61 ~= nil then
        v61 = v61.isMapPublished
    end

    v59 = if v61 then 1 else 0
    v60 = v11 + v59
    v61 = v60 * 32 + (v60 - 1) * 8
    useEffect(function() -- line: 134
        -- upvalues: v24 (copy), KnitClient (copy)
        local ChatController = KnitClient.Controllers.ChatController

        local function v62() -- line: 136
            -- upvalues: ChatController (copy), v24 (copy)
            local v63 = ChatController:getCommandCatalogLoadState()
            local v64 = ChatController:hasAccessibleCommands()

            if not v64 then
                v64 = v63 == "failed" or v63 == "retrying"
            end

            v24(v64)
        end

        local connection = ChatController.commandCatalogUpdated:Connect(v62)
        local connection2 = ChatController.commandCatalogLoadStateUpdated:Connect(v62)
        local v65 = ChatController:getCommandCatalogLoadState()
        local v66 = ChatController:hasAccessibleCommands()

        if not v66 then
            v66 = v65 == "failed" or v65 == "retrying"
        end

        v24(v66)

        return function() -- line: 143
            -- upvalues: connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 148
        -- upvalues: v18 (copy), v20 (copy), v10 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), PlaceUtil (copy)
        local t1, v67

        if DeviceUtil.isHoarceKat() then
            v67 = true
        elseif v10 then
            t1 = {
                "anticheat_mod",
                "admin",
                "artist"
            }

            if PlaceUtil.isStaging() then
                table.insert(t1, "tester")
            end

            v67 = false
        else
            v67 = true
        end

        if v67 then
            return nil
        end

        local v68 = KnitClient.Controllers.PermissionController:hasAnyPermissions(t1)
        local v69 = KnitClient.Controllers.PermissionController:hasAnyPermissions({ "admin" })

        local function v70() -- line: 158
            -- upvalues: v68 (copy), v69 (copy), v18 (copy), v20 (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)
            local v71 = Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST

            v18(v68 or v71)
            v20(v69 or v71)
        end

        local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)
        local v72 = Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST

        v18(v68 or v72)
        v20(v69 or v72)

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(v70)

        return function() -- line: 166
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 170
        -- upvalues: v22 (copy), Players (copy), ScriptEditorLockedAttribute (copy)
        local function v73() -- line: 172
            -- upvalues: v22 (copy), Players (copy), ScriptEditorLockedAttribute (copy)
            return v22(Players.LocalPlayer:GetAttribute(ScriptEditorLockedAttribute) == true)
        end

        v22(Players.LocalPlayer:GetAttribute(ScriptEditorLockedAttribute) == true)

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(ScriptEditorLockedAttribute):Connect(v73)

        return function() -- line: 177
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 181
        -- upvalues: p1 (copy), v18 (copy), v20 (copy), Players (copy)
        local LocalPlayerId = p1.LocalPlayerId

        if LocalPlayerId == nil then
            LocalPlayerId = Players.LocalPlayer.UserId
        end

        if LocalPlayerId == p1.CustomHostUserId then
            v18(true)
            v20(true)
        end
    end, { p1.CustomHostUserId })

    local function v74() -- line: 193
        -- upvalues: v13 (copy), v14 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), v2 (copy), EmoteMeta (copy), EmoteType (copy), EmoteShowcase (copy)
        if not (v13 and KnitClient.Controllers.RadialWheelController:isRadialWheelOpen()) then
            local LocalPlayer = Players.LocalPlayer
            local t2 = {}

            for v75, v76 in LocalPlayer:GetAttributes() do
                if v2.startsWith(v75, "EmoteTypeSlot") and v76 ~= nil then
                    local v78 = tonumber(v2.slice(v75, #v75 - 1))
                    local t3 = {
                        element = src.createElement(EmoteShowcase, {
                            Emote = v76
                        })
                    }
                    local v79 = EmoteMeta[v76]

                    if v79 ~= nil then
                        v79 = v79.name
                    end

                    t3.title = if v79 == nil then "Slot " .. tostring((if v78 == nil then 0 else v78) + 1) else v79

                    t3.onSelect = function() -- line: 226
                        -- upvalues: v76 (copy), KnitClient (copy)
                        KnitClient.Controllers.EmoteController:emote(v76)
                        KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                    end

                    t2[v78] = t3
                end
            end

            local n1 = 1
            local v81 = false

            while true do
                if v81 then
                    n1 += 1
                else
                    v81 = true
                end

                if not (n1 <= 8) then
                    break
                end

                if t2[n1] == nil then
                    t2[n1] = {
                        title = "",
                        element = src.createElement(EmoteShowcase, {
                            Emote = EmoteType.NONE
                        }),
                        onSelect = function() -- onSelect | line: 252
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
                        end
                    }
                end
            end

            local v82 = DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls()

            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.RadialWheelController:openRadialWheel(v1.values(t2), 8, nil, not v82, UDim2.fromScale(0.5, 0.5), if v82 then UDim2.fromScale(0.6, 0.6) else nil)
            end
        else
            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
        end

        v14(not v13)
    end

    local function v83() -- line: 269
        -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), SettingsApp (copy)
        local v84 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        if v84:isAppOpen("SettingsApp") then
            KnitClient.Controllers.SettingsController:requestCloseSettingsApp()

            return nil
        end

        v84:openApp({
            appId = "SettingsApp",
            app = SettingsApp
        }, {}, UILayers.MAIN)
    end

    useEffect = {}
    v59 = #useEffect
    v58 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        ScreenInsets = Enum.ScreenInsets.TopbarSafeInsets
    }
    v57 = {}
    v56 = #v57

    local v85 = {
        [src.Ref] = v33,
        Size = UDim2.fromOffset(0, TOP_BAR_BUTTON_SIZE),
        AnchorPoint = Vector2.new(1, 0),
        AutomaticSize = Enum.AutomaticSize.X,
        Position = UDim2.new(1, -12, 1, -TOP_BAR_BUTTON_SIZE * v25 - 2),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        [src.Change.AbsoluteSize] = v27
    }
    local t4 = {
        src.createElement("UIScale", {
            [src.Ref] = v34,
            Scale = v25
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }

    v25 = #t4

    local v86 = v52 and src.createElement(TopBarButton, {
        Text = "COMMANDS",
        LayoutOrder = 49,
        OnClick = function() -- OnClick | line: 315
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.ChatController:openCommandMenu()
        end
    })

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4
    v86 = v9 and src.createFragment({
        src.createElement(TopBarButton, {
            Text = "Patch Notes",
            LayoutOrder = 0,
            OnClick = function() -- OnClick | line: 327
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.GameUpdatesController:openGameUpdateApp()
            end
        }),
        src.createElement(TopBarButton, {
            ImageScale = 0.9,
            LayoutOrder = 1,
            ToolTip = "PROFILE",
            Image = BedwarsImageId.TOPBAR_PROFILE_ICON,
            OnClick = function() -- OnClick | line: 335
                -- upvalues: KnitClient (copy), Players (copy)
                KnitClient.Controllers.PlayerProfileUIController:openPlayerProfile(Players.LocalPlayer)
            end
        })
    })

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4
    v86 = v8 and src.createElement(TopBarButton, {
        LayoutOrder = 50,
        ToolTip = "SHIFT LOCK",
        Image = BedwarsImageId.HUD_MOBILE_SHIFT_LOCK,
        OnClick = function(_, p6) -- OnClick | line: 349
            -- upvalues: KnitClient (copy)
            if KnitClient.Controllers.MobileShiftLockController:isEnabled() then
                KnitClient.Controllers.MobileShiftLockController:disable()
                p6(false)
            else
                KnitClient.Controllers.MobileShiftLockController:enable()
                p6(true)
            end
        end
    })

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4
    v86 = v10 and v8 and src.createElement(TopBarButton, {
        LayoutOrder = 52,
        ToolTip = "OPEN TABLIST",
        Image = BedwarsImageId.TabListMobileIcon,
        OnClick = function(_, p8) -- OnClick | line: 367
            -- upvalues: KnitClient (copy)
            local TablistController = KnitClient.Controllers.TablistController

            TablistController.toggleTablist()
            p8(TablistController.tablistOpen)
        end,
        SelectedState = {
            BackgroundColor = ColorUtil.WHITE
        }
    })

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4
    v86 = not v55

    local t5

    if v86 then
        v86 = src.createElement
        t5 = {
            LayoutOrder = 51,
            ToolTip = "EMOTE",
            Image = BedwarsImageId.TOPBAR_EMOTE_ICON
        }

        function t5.OnClick() -- line: 384
            -- upvalues: v74 (copy)
            v74()
        end

        v86 = v86(TopBarButton, t5)
    end

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4
    v86 = not v55

    if v86 then
        v86 = src.createElement
        t5 = {
            ToolTip = "SETTINGS",
            LayoutOrder = 53,
            Image = BedwarsImageId.GEAR_OULTINE_ICON,
            SelectedState = {
                Image = BedwarsImageId.GEAR_FILLED_ICON
            }
        }

        function t5.OnClick(p9, p10) -- line: 398
            -- upvalues: v83 (copy), Flamework (copy), ClientSyncEvents (copy)
            v83()

            local SettingsApp = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("SettingsApp")

            p10(SettingsApp)

            if p9 or not SettingsApp then
                return
            end

            local v87

            v87 = ClientSyncEvents.AppClose:connect(function(p11) -- line: 405
                -- upvalues: p10 (copy), v87 (ref)
                if p11.appId == "SettingsApp" then
                    p10(false)
                    v87:Destroy()
                end
            end)
        end

        v86 = v86(TopBarButton, t5)
    end

    if v86 then
        t4[v25 + 1] = v86
    end

    v25 = #t4

    if v55 then
        v55 = src.createElement
        t5 = {
            LayoutOrder = 100,
            Image = BedwarsImageId.ELLIPSIS
        }

        function t5.OnClick(p12, p13) -- line: 422
            -- upvalues: v16 (copy)
            p13(not p12)
            v16(not p12)
        end

        v55 = v55(TopBarButton, t5)
    end

    if v55 then
        t4[v25 + 1] = v55
    end

    v57.TopBarApp = src.createElement("Frame", v85, t4)
    v55 = {
        BackgroundTransparency = 0.4,
        Size = UDim2.new(0, 136, 0, v61 + 10),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 1, 8),
        BackgroundColor3 = ColorUtil.BLACK,
        Visible = v15
    }
    t4 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1e999, 300)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    v85 = #t4
    v52 = {}
    v51 = {
        Size = UDim2.new(1, 0, 0, v61) - UDim2.fromOffset(10, 0),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    v51.Position = UDim2.fromScale(0.5, 0.5)
    v52.ScrollingFrameProps = v51
    v61 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(TopBarDropdownItem, {
            Text = "Settings",
            LayoutOrder = 0,
            Image = BedwarsImageId.GEAR_OULTINE_ICON,
            OnClick = v83
        }),
        src.createElement(TopBarDropdownItem, {
            Text = "Emote",
            LayoutOrder = 2,
            Image = BedwarsImageId.TOPBAR_EMOTE_ICON,
            OnClick = v74
        })
    }
    v51 = #v61
    v25 = v23 and src.createElement(TopBarDropdownItem, {
        Text = "Missions",
        LayoutOrder = 1,
        Image = BedwarsImageId.TOPBAR_MISSIONS_ICON,
        OnClick = function() -- OnClick | line: 483
            -- upvalues: Flamework (copy), MissionsApp (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                app = MissionsApp,
                appId = BedwarsAppIds.MISSIONS
            }, {
                HideSidebar = true
            })
        end
    })

    if v25 then
        v61[v51 + 1] = v25
    end

    v51 = #v61
    v25 = v53 and src.createElement(TopBarDropdownItem, {
        Text = "Commands",
        LayoutOrder = 3,
        OnClick = function() -- OnClick | line: 499
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.ChatController:openCommandMenu()
        end
    })

    if v25 then
        v61[v51 + 1] = v25
    end

    v51 = #v61
    v53 = v17 and src.createElement(TopBarDropdownItem, {
        Text = "Host Panel",
        LayoutOrder = 10,
        OnClick = function() -- OnClick | line: 510
            -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CUSTOM_MATCH_HOST_PANEL, {})
            AudioManager:playAudio(GameSound.UI_OPEN_2)
        end
    })

    if v53 then
        v61[v51 + 1] = v53
    end

    v51 = #v61

    local createElement, t6

    if v19 then
        createElement = src.createElement
        t6 = {
            LayoutOrder = 11
        }

        if v21 then
            t6.Image = BedwarsImageId.LOCK_SOLID
        else
            t6.Image = nil
        end

        t6.Text = v21 and "Scripts (Locked)" or "Scripts"

        function t6.OnClick() -- line: 523
            -- upvalues: v21 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
            KnitClient.Controllers.ScriptEditorController:openScriptEditor()

            if not v21 then
                AudioManager:playAudio(GameSound.UI_OPEN_2)
            end
        end

        t6.Disabled = not v19
        v19 = createElement(TopBarDropdownItem, t6)
    end

    if v19 then
        v61[v51 + 1] = v19
    end

    v51 = #v61
    v53 = v54 and src.createElement(TopBarDropdownItem, {
        Text = "Lobby",
        LayoutOrder = 12,
        Image = BedwarsImageId.HOME,
        OnClick = function() -- OnClick | line: 540
            -- upvalues: default (copy)
            default.Client:Get("TeleportToLobby"):SendToServer()
        end
    })

    if v53 then
        v61[v51 + 1] = v53
    end

    v51 = #v61
    v53 = v12.rankCategory and src.createElement(TopBarDropdownItem, {
        Text = "Report",
        LayoutOrder = 21,
        OnClick = function() -- OnClick | line: 551
            -- upvalues: Flamework (copy), ColorUtil (copy), Theme (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                message = "Report a user with video proof at: <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">easy.gg/report</font>"
            })
        end,
        Disabled = not v12.rankCategory
    })

    if v53 then
        v61[v51 + 1] = v53
    end

    v51 = #v61
    v53 = p1.CustomMatchMapSaveInfoDto

    if v53 ~= nil then
        v53 = v53.isMapPublished
    end

    if v53 then
        createElement = src.createElement
        t6 = {
            Text = "Rate Map",
            LayoutOrder = 20
        }

        function t6.OnClick() -- line: 571
            -- upvalues: p1 (copy), Flamework (copy), RateMapModal (copy)
            if not p1.CustomMatchMapSaveInfoDto then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "RateMapModal",
                app = RateMapModal
            }, {
                mapData = {
                    mapId = p1.CustomMatchMapSaveInfoDto.mapId,
                    mapTitle = p1.CustomMatchMapSaveInfoDto.mapTitle,
                    creatorUserId = p1.CustomMatchMapSaveInfoDto.creatorUserId,
                    thumbnailImage = p1.CustomMatchMapSaveInfoDto.thumbnailImage
                }
            })
        end

        v53 = createElement(TopBarDropdownItem, t6)
    end

    if v53 then
        v61[v51 + 1] = v53
    end

    t4[v85 + 1] = src.createElement(AutoCanvasScrollingFrame, v52, v61)
    v57[v56 + 1] = src.createElement("Frame", v55, t4)
    useEffect.TopBarAppGui = src.createFragment({
        TopBarAppGui = src.createElement("ScreenGui", v58, v57)
    })
    v55 = v10 and src.createFragment({
        TopBarStatsGui = src.createElement("ScreenGui", {
            DisplayOrder = 19,
            ResetOnSpawn = false,
            ScreenInsets = Enum.ScreenInsets.TopbarSafeInsets
        }, {
            TopBarStatsScroller = src.createElement("ScrollingFrame", {
                ScrollBarThickness = 0,
                Selectable = false,
                ClipsDescendants = true,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(v41, TOP_BAR_BUTTON_SIZE),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -12 - v38 - 8, 1, -TOP_BAR_BUTTON_SIZE - 2),
                CanvasSize = UDim2.fromOffset(v29, TOP_BAR_BUTTON_SIZE),
                ScrollingDirection = Enum.ScrollingDirection.X,
                ScrollingEnabled = v40,
                ElasticBehavior = Enum.ElasticBehavior.Never,
                Active = v40
            }, {
                TopBarStats = src.createElement("Frame", {
                    [src.Ref] = v35,
                    Size = UDim2.fromOffset(0, TOP_BAR_BUTTON_SIZE),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    [src.Change.AbsoluteSize] = v44
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 8)
                    }),
                    src.createElement(TopBarGameApp, {
                        AppId = "TopBarGameApp",
                        LocalPlayerId = p1.LocalPlayerId,
                        TwoTeamRows = v7
                    })
                })
            })
        })
    })

    if v55 then
        useEffect[v59 + 1] = v55
    end

    return src.createFragment(useEffect)
end

local v88 = src2.new(src)(v6)

return {
    TopBarApp = src3.connect(function(p14, p15) -- line: 648
        local t7 = {}

        for v89, v90 in p15 do
            t7[v89] = v90
        end

        t7.QueueType = p14.Game.queueType
        t7.CustomMatchMapSaveInfoDto = p14.CustomMatch.mapSaveData

        local customMatch = p14.Game.customMatch

        t7.CustomHostUserId = if customMatch ~= nil then customMatch.hostUserId else customMatch
        t7.IsCustom = p14.Game.customMatch ~= nil

        return t7
    end)(v88)
}
