-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local OfflinePlayerUtil, Padding, UILayers = out.OfflinePlayerUtil, out.Padding, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v1.BWPlayerRender, v1.PlayerRenderFallbackMode
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local getKitArrayFromCommaSeparatedString = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitArrayFromCommaSeparatedString
local PlayerName = RuntimeLib.import(script, script.Parent, "player-name").PlayerName
local PlayerStats = RuntimeLib.import(script, script.Parent, "player-stats").PlayerStats

local function v2(p1, p2) -- line: 31
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), Padding (copy), UILayers (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), BedwarsAppIds (copy), GameType (copy), getQueueMeta (copy), GamePlayerUtil (copy), default (copy), tabListLayout (copy), Theme (copy), getKitArrayFromCommaSeparatedString (copy), PlayerName (copy), PlayerStats (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5, v6 = useState(nil)
    local PlayerByUserId = Players:GetPlayerByUserId(p1.Player.userId)
    local v7 = if Players.LocalPlayer then p1.Player.userId == Players.LocalPlayer.UserId else p1.Player.userId == OfflinePlayerUtil.Dummy.oiogy.userId

    local function v8(p3) -- line: 39
        -- upvalues: src (copy)
        local BackgroundTransparency, BackgroundColor3 = p3.BackgroundTransparency, p3.BackgroundColor3

        return src.createFragment({
            RowOverlay = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = BackgroundTransparency,
                BackgroundColor3 = BackgroundColor3
            })
        })
    end

    local function v9() -- line: 51
        -- upvalues: ColorUtil (copy), src (copy), tabListLayout (copy)
        return src.createFragment({
            BottomDivider = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, tabListLayout.rows.cards.card.playerRow.bottomBorderHeight),
                Position = UDim2.new(0, 0, 1, -1),
                AnchorPoint = Vector2.new(0, 0),
                BackgroundTransparency = tabListLayout.bgTransparency.playerRow,
                BackgroundColor3 = ColorUtil.hexColor(8159178)
            })
        })
    end

    local function v10(p4) -- line: 63
        -- upvalues: Flamework (copy), UILayers (copy), BedwarsAppIds (copy), default (copy), Theme (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Ban Player?",
            Body = "Are you sure you want to permanantly ban this player?",
            PrimaryBtnProps = {
                Text = "BAN",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "CANCEL"
            },
            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 74
                -- upvalues: p4 (copy), Flamework (copy), default (copy)
                default.Client:Get("BanPlayer"):CallServerAsync(p4)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Banned " .. p4.DisplayName
                })
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 80
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    useEffect(function() -- line: 85
        -- upvalues: p1 (copy), v6 (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy), Players (copy), GameType (copy), getQueueMeta (copy), getKitArrayFromCommaSeparatedString (copy)
        local v12 = Maid.new()

        v12:GiveTask(task.spawn(function() -- line: 87
            -- upvalues: v12 (copy), p1 (copy), v6 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), GameType (copy), getQueueMeta (copy), getKitArrayFromCommaSeparatedString (copy)
            local t2 = if DeviceUtil.isHoarceKat() then { false, nil } else { KnitClient.Controllers.MatchController:getQueueTypeAsync():await() }
            local v13 = t2[1]
            local v14 = t2[2]

            if not v13 or not v14 then
                return nil
            end

            if getQueueMeta(v14).game == GameType.COMBINED_KIT then
                local PlayerByUserId = Players:GetPlayerByUserId(p1.Player.userId)

                if not PlayerByUserId then
                    return nil
                end

                local PlayingAsKits = PlayerByUserId:GetAttribute("PlayingAsKits")

                if PlayingAsKits ~= "" and PlayingAsKits then
                    v6((getKitArrayFromCommaSeparatedString(PlayingAsKits)))
                end

                v12:GiveTask(PlayerByUserId:GetAttributeChangedSignal("PlayingAsKits"):Connect(function() -- line: 108
                    -- upvalues: PlayerByUserId (copy), v6 (copy), getKitArrayFromCommaSeparatedString (copy)
                    local PlayingAsKits = PlayerByUserId:GetAttribute("PlayingAsKits")

                    if PlayingAsKits ~= "" and PlayingAsKits then
                        v6((getKitArrayFromCommaSeparatedString(PlayingAsKits)))
                    end
                end))
            else
                v6(if p1.PlayerKit then { p1.PlayerKit } else nil)
            end
        end))
    end, { p1.PlayerKit })

    local function v17() -- line: 116
        -- upvalues: p1 (copy), PlayerByUserId (copy), v10 (copy), v7 (copy), Flamework (copy), ButtonComponent (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), Padding (copy), KnitClient (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), GamePlayerUtil (copy), default (copy), Theme (copy)
        local v18 = not v7

        if v18 then
            local t4 = {
                AutomaticSize = "Y",
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 30)
            }
            local t5 = {
                src.createElement("UIListLayout", {
                    SortOrder = "LayoutOrder",
                    VerticalAlignment = "Center",
                    FillDirection = DeviceUtil.isSmallScreen() and "Vertical" or "Horizontal",
                    Padding = UDim.new(0, 4)
                }),
                ReportPlayerButton = src.createElement(ButtonComponent, {
                    Text = "<b>REPORT</b>",
                    ZIndex = 20,
                    LayoutOrder = 1,
                    Size = UDim2.new(DeviceUtil.isSmallScreen() and 1 or 0.5, -4, 0, 30),
                    OnClick = function() -- OnClick | line: 134
                        -- upvalues: p1 (copy), Flamework (copy), OfflinePlayerUtil (copy), GamePlayerUtil (copy)
                        if not Flamework.resolveDependency("client/controllers/global/report/report-controller@ReportController"):reportPlayer(p1.Player.userId) then
                            return
                        end

                        local v19 = OfflinePlayerUtil.getPlayer(p1.Player)

                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                            message = "Reported " .. (if v19 then GamePlayerUtil.getGamePlayer(v19):getDisplayName() else p1.Player.displayName)
                        })
                    end,
                    BackgroundColor3 = Theme.backgroundSecondary,
                    CornerRadius = UDim.new(0, 0)
                })
            }
            local v21 = #t5
            local v22 = not DeviceUtil.isHoarceKat()
            local createFragment, t9, createFragment2, t10, createElement3, ButtonComponent2, t11, new, v23, v24

            if v22 then
                local v25 = KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin", "artist" })

                if v25 then
                    createFragment = src.createFragment
                    t9 = {}
                    createFragment2 = src.createFragment
                    t10 = {}
                    createElement3 = src.createElement
                    ButtonComponent2 = ButtonComponent
                    t11 = {
                        Text = "<b>BAN</b>",
                        ZIndex = 20,
                        LayoutOrder = 2
                    }
                    new = UDim2.new
                    v23 = if DeviceUtil.isSmallScreen() then 1 else 0.25
                    t11.Size = new(v23, -4, 0, 30)

                    function t11.OnClick() -- line: 155
                        -- upvalues: p1 (copy), v10 (copy), OfflinePlayerUtil (copy)
                        local v26 = OfflinePlayerUtil.getPlayer(p1.Player)

                        if v26 then
                            v10(v26)
                        end
                    end

                    t11.BackgroundColor3 = Theme.mcRed
                    t11.CornerRadius = UDim.new(0, 0)
                    t10.BanPlayerButton = createElement3(ButtonComponent2, t11)
                    t9.BanPlayerButton = createFragment2(t10)
                    t9.KickPlayerButton = src.createFragment({
                        KickPlayerButton = src.createElement(ButtonComponent, {
                            Text = "<b>KICK</b>",
                            ZIndex = 20,
                            LayoutOrder = 3,
                            Size = UDim2.new(DeviceUtil.isSmallScreen() and 1 or 0.25, -4, 0, 30),
                            OnClick = function() -- OnClick | line: 171
                                -- upvalues: p1 (copy), OfflinePlayerUtil (copy), default (copy)
                                local v27 = OfflinePlayerUtil.getPlayer(p1.Player)

                                if v27 then
                                    default.Client:Get("KickPlayer"):CallServerAsync(v27)
                                end
                            end,
                            BackgroundColor3 = Theme.mcGold,
                            CornerRadius = UDim.new(0, 0)
                        })
                    })
                    v24 = createFragment(t9)
                else
                    v24 = v25
                end
            else
                v24 = v22
            end

            if v24 then
                t5[v21 + 1] = v24
            end

            v18 = src.createFragment({
                ActionButtonsRow = src.createElement(Empty, t4, t5)
            })
        end

        local t14 = {
            AutomaticSize = "Y",
            BorderSizePixel = 0,
            ZIndex = 20,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.fromScale(0, 1),
            BackgroundColor3 = Theme.backgroundTertiary
        }
        local t15 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 8)
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0, 8)
            }),
            PlayerInfo = src.createElement(Empty, {
                ZIndex = 20,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 30)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    SortOrder = "LayoutOrder",
                    VerticalAlignment = "Center",
                    Padding = UDim.new(0, 6)
                }),
                src.createElement(BWPlayerRender, {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    ZIndex = 20,
                    FallbackMode = PlayerRenderFallbackMode.NONE,
                    Size = UDim2.new(1, 0, 1, 0),
                    PlayerUserId = p1.Player.userId
                }),
                PlayerNames = src.createElement(Empty, {
                    LayoutOrder = 2,
                    ZIndex = 20,
                    Size = UDim2.new(0.5, 0, 1, 0)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.15, 0)
                    }),
                    PlayerUsername = src.createElement(Empty, {
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0.65, 0)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Horizontal",
                            SortOrder = "LayoutOrder"
                        }),
                        ["@"] = src.createElement("TextLabel", {
                            Text = "@",
                            BackgroundTransparency = 1,
                            AutomaticSize = "X",
                            BorderSizePixel = 0,
                            AutoLocalize = false,
                            TextSize = 16,
                            LayoutOrder = 1,
                            ZIndex = 20,
                            Size = UDim2.new(0, 0, 1, 0),
                            Font = Enum.Font.SourceSansBold,
                            TextColor3 = Color3.fromRGB(0, 217, 255)
                        }),
                        PlayerUsername = src.createElement("TextBox", {
                            PlaceholderText = "",
                            Text = if PlayerByUserId then GamePlayerUtil.getGamePlayer(PlayerByUserId):getUsername() else p1.Player.name,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            BorderSizePixel = 0,
                            AutoLocalize = false,
                            TextScaled = true,
                            Font = Enum.Font.SourceSansBold,
                            TextColor3 = Color3.fromRGB(0, 217, 255),
                            TextXAlignment = "Left",
                            LayoutOrder = 2,
                            TextEditable = false,
                            ClearTextOnFocus = false,
                            ZIndex = 20,
                            [src.Change.Text] = function(p5) -- line: 279
                                -- upvalues: p1 (copy), PlayerByUserId (copy), GamePlayerUtil (copy)
                                if PlayerByUserId then
                                    p5.Text = GamePlayerUtil.getGamePlayer(PlayerByUserId):getUsername()
                                else
                                    p5.Text = p1.Player.name
                                end
                            end
                        })
                    })
                })
            })
        }
        local v28 = #t15

        if v18 then
            t15[v28 + 1] = v18
        end

        return src.createFragment({
            PlayerDropdown = src.createElement("Frame", t14, t15)
        })
    end

    local t23 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = if p1.IsEliminated then p1.LayoutOrder + 100 else p1.LayoutOrder
    }
    local t24 = {}
    local v29 = #t24
    local v30 = if p1.IsEliminated then src.createElement(v8, {
        BackgroundTransparency = 0.3,
        BackgroundColor3 = ColorUtil.BLACK
    })
        elseif v7 then src.createElement(v8, {
            BackgroundTransparency = 0.3,
            BackgroundColor3 = ColorUtil.WHITE
        })
        else nil

    if v30 then
        t24[v29 + 1] = v30
    end

    local v31 = #t24
    local t25 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 0)
    }
    local t26 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        PlayerRow = src.createElement("ImageButton", {
            Size = UDim2.new(1, 0, 0, p1.LastRow and 0 or -1),
            AutomaticSize = "Y",
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            [src.Event.Activated] = function(_) -- line: 329
                -- upvalues: v3 (copy), v4 (copy)
                v4(not v3)
            end,
            LayoutOrder = 1
        }, {
            src.createElement("UISizeConstraint", {
                MaxSize = tabListLayout.maxRowSize,
                MinSize = Vector2.new(0, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0)
            }),
            src.createElement(PlayerName, {
                Player = p1.Player,
                Kits = v5,
                IsEarlyLeave = p1.IsLeave,
                ContentTransparency = if p1.IsEliminated then 0.6 else nil
            }),
            src.createElement(PlayerStats, {
                Player = p1.Player,
                Team = p1.Team,
                Kills = p1.Kills,
                Eliminated = p1.IsEliminated,
                ShowStats = p1.GameType == GameType.BEDWARS
            })
        })
    }
    local v34 = #t26
    local v35 = v3 and src.createElement(v17)

    if v35 then
        t26[v34 + 1] = v35
    end

    t24.Content = src.createElement(Empty, t25, t26)

    local v36 = not p1.LastRow and src.createElement(v9)

    if v36 then
        t24[v31 + 1] = v36
    end

    return src.createFragment({
        PlayerRowContainer = src.createElement(Empty, t23, t24)
    })
end

local v37 = src2.new(src)(v2)

return {
    PlayerRow = src3.connect(function(p7, p8) -- line: 375
        -- upvalues: Players (copy), GameType (copy), getQueueMeta (copy)
        local v38 = p7.Bedwars.finalDeaths[p8.Player.userId]
        local v39 = p7.Bedwars.kills[p8.Player.userId]
        local BEDWARS = GameType.BEDWARS
        local queueType = p7.Game.queueType
        local v40, v41, v42

        if queueType then
            local v43, v44

            if getQueueMeta(queueType).disableTablistStats then
                v43 = false
                v44 = 0
            else
                v44 = v39
                v43 = v38
            end

            v40 = v43
            v41 = v44
            v42 = getQueueMeta(queueType).game
        else
            v42 = BEDWARS
            v40 = v38
            v41 = v39
        end

        local t29 = {}

        for v45, v46 in p8 do
            t29[v45] = v46
        end

        t29.IsEliminated = v40
        t29.IsLeave = not Players:GetPlayerByUserId(p8.Player.userId)
        t29.PlayerKit = p7.Bedwars.kits[p8.Player.userId]
        t29.Kills = v41
        t29.BedStatus = p7.Bedwars.teamBedStatus[p8.Team.id]
        t29.GameType = v42

        return t29
    end)(v37)
}
