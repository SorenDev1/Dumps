-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Countdown, DeviceUtil = out.AutoSizedText, out.ColorUtil, out.Countdown, out.DeviceUtil
local Empty, EmptyButton, Padding, ResetTime = out.Empty, out.EmptyButton, out.Padding, out.ResetTime
local SlideIn, AudioManager = out.SlideIn, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local RewardList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-list").RewardList
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local getQueueGroupMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-meta").getQueueGroupMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta")
local getQueueMeta, QueueMeta = v1.getQueueMeta, v1.QueueMeta
local playlist = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-playlist", "playlist")
local PLAYLIST_QUEUES_ENABLED, queuePlaylistManager = playlist.PLAYLIST_QUEUES_ENABLED, playlist.queuePlaylistManager
local KeyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keys", "key-meta").KeyMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v2 = RuntimeLib.import(script, script.Parent, "lobby-play-menu-pages")
local getFilteredQueueVariant, getLobbyPlayMenuPage, getLobbyPlayMenuPageMeta, LobbyPlayMenuPage = v2.getFilteredQueueVariant, v2.getLobbyPlayMenuPage, v2.getLobbyPlayMenuPageMeta, v2.LobbyPlayMenuPage
local mapQueueVariants, QueueVariantType = v2.mapQueueVariants, v2.QueueVariantType
local PlayMenuCardContainer = RuntimeLib.import(script, script.Parent, "play-menu-card-container").PlayMenuCardContainer
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v3(p1, p2) -- line: 47
    -- upvalues: Flamework (copy), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), Padding (copy), ResetTime (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src (copy), TweenService (copy), RewardList (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), BedwarsAppIds (copy), ConsumableType (copy), getQueueGroupMeta (copy), getQueueMeta (copy), QueueMeta (copy), PLAYLIST_QUEUES_ENABLED (copy), queuePlaylistManager (copy), KeyMeta (copy), TitleType (copy), RankUtil (copy), default (copy), GameSound (copy), getFilteredQueueVariant (copy), getLobbyPlayMenuPage (copy), getLobbyPlayMenuPageMeta (copy), LobbyPlayMenuPage (copy), mapQueueVariants (copy), QueueVariantType (copy), PlayMenuCardContainer (copy), images (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v4, v5 = useState(nil)
    local v6, v7 = useState(p1.Page or LobbyPlayMenuPage.GAME_SELECT)
    local v8 = src.createRef()
    local v9 = src.createRef()

    useEffect(function() -- line: 56
        -- upvalues: v5 (copy)
        v5(nil)
    end, { v6 })
    useEffect(function() -- line: 59
        -- upvalues: v8 (copy), v9 (copy), Maid (copy), TweenService (copy)
        local v10 = v8:getValue()
        local v11 = v9:getValue()
        local v12 = Maid.new()

        if v10 then
            v10.Position = UDim2.fromScale(0.3, 0.6)
            v10.TextTransparency = 1
            task.delay(0.1, function() -- line: 66
                -- upvalues: v10 (copy), v12 (copy), TweenService (copy)
                local v13 = UDim2.fromScale(0.5, 0.6)
                local v14 = TweenService:Create(v10, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                    TextTransparency = 0,
                    Position = v13
                })

                v14:Play()
                v12:GiveTask(function() -- line: 73
                    -- upvalues: v13 (copy), v14 (copy), v10 (copy)
                    v14:Cancel()
                    v14:Destroy()
                    v10.Position = v13
                end)
            end)
        end

        if v11 then
            v11.Position = UDim2.fromScale(0.3, 1)
            v11.TextTransparency = 1

            local v15 = UDim2.fromScale(0.5, 1)
            local v16 = TweenService:Create(v11, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                TextTransparency = 0,
                Position = v15
            })

            v16:Play()
            v12:GiveTask(function() -- line: 89
                -- upvalues: v11 (copy), v15 (copy), v16 (copy)
                v16:Cancel()
                v16:Destroy()
                v11.Position = v15
            end)
        end

        return function() -- line: 95
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end
    end, { v6 })

    local v17

    local function v18() -- line: 100
        -- upvalues: v7 (copy), v17 (ref), AudioManager (copy), GameSound (copy)
        if v17.parentPage then
            v7(v17.parentPage)
        end

        AudioManager:playAudio(GameSound.UI_CLOSE_2)
    end

    local function v19() -- line: 106
        -- upvalues: v6 (copy), Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), default (copy), GameSound (copy), LobbyPlayMenuPage (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP)
        AudioManager:playAudio(GameSound.UI_CLOSE_2)

        if v6 == LobbyPlayMenuPage.WELCOME then
            default.Client:Get("RespondedToTutorialPrompt"):CallServer(false)
        end
    end

    v17 = getLobbyPlayMenuPageMeta(v6)

    local v20 = v17.HorizontalAlignment or Enum.HorizontalAlignment.Left
    local maxCellCount = v17.maxCellCount

    if maxCellCount == nil then
        maxCellCount = 5
    end

    local v21 = DeviceUtil.isSmallScreen()
    local t1 = {}
    local t2 = {}

    for v22, v23 in FullScreenMenuBackgroundPresets.BACKGROUND_BLUR_PRESET do
        t2[v22] = v23
    end

    t2.OnClick = v19
    t1.Background = t2
    t1.ExitButton = {
        OnClick = v19
    }
    t1.BackButton = {
        ShouldShow = v17.parentPage ~= nil,
        OnClick = v18
    }

    local t3 = {}
    local v24 = #t3
    local t4 = {}
    local _ = #t4
    local t5 = {
        Size = UDim2.fromScale(0.9, 0.85),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t6 = {}
    local _ = #t6
    local t7 = {
        Size = UDim2.fromScale(1, v21 and 0.25 or 0.2)
    }
    local t8 = {}
    local v25 = #t8
    local v26 = v17.subtitle ~= nil and src.createFragment({
        HeaderSubtitle = src.createElement("TextLabel", {
            [src.Ref] = v8,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 0.6),
            Size = UDim2.fromScale(1, 0.65),
            Text = v17.subtitle.Text,
            TextScaled = true,
            TextColor3 = v17.subtitle.Color3 or ColorUtil.WHITE,
            TextXAlignment = if v20 == Enum.HorizontalAlignment.Left then Enum.TextXAlignment.Left elseif v20 == Enum.HorizontalAlignment.Center then Enum.TextXAlignment.Center else Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            BackgroundTransparency = 1,
            TextTransparency = 0
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 0.75)
                })
            })
        })
    })

    if v26 then
        t8[v25 + 1] = v26
    end

    local _ = #t8

    t8.HeaderTitle = src.createElement("TextLabel", {
        [src.Ref] = v9,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromScale(1, 0.75),
        Text = v17.title,
        TextScaled = true,
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = if v20 == Enum.HorizontalAlignment.Left then Enum.TextXAlignment.Left elseif v20 == Enum.HorizontalAlignment.Center then Enum.TextXAlignment.Center else Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        BackgroundTransparency = 1,
        TextTransparency = 0
    }, {
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.WHITE),
                ColorSequenceKeypoint.new(1, ColorUtil.darken(ColorUtil.WHITE, 0.6))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 0.75)
            })
        })
    })
    t6.Header = src.createElement(Empty, t7, t8)

    local t12 = {
        Size = UDim2.fromScale(1, 0.775),
        Position = UDim2.fromScale(0, v21 and 0.25 or 0.2)
    }
    local t13 = {}
    local v27 = #t13
    local t14 = {
        Size = UDim2.fromScale(1, v21 and 0.9 or 0.7)
    }
    local t15 = {}
    local v28 = #t15
    local v29 = v6 == LobbyPlayMenuPage.WELCOME and src.createElement("Frame", {
        BorderSizePixel = 0,
        Transparency = 0.5,
        Size = UDim2.fromScale(0.25, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 2)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0)
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center
            }),
            src.createElement("TextLabel", {
                RichText = true,
                LineHeight = 1.05,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.45),
                Text = "Complete Tutorial for <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 222, 64)) .. "\"><b>FREE</b></font> rewards!",
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.Arial,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5)
            }, {
                src.createElement(RewardList, {
                    CellSize = UDim2.new(0, 68, 0, 68),
                    CellPadding = UDim2.new(0, 12, 0, 12),
                    Rewards = {
                        {
                            title = TitleType.SCHOLAR
                        },
                        {
                            consumable = {
                                amount = 1,
                                consumableType = ConsumableType.KIT_RENTAL_BEGINNER
                            }
                        }
                    }
                })
            })
        })
    })

    if v29 then
        t15[v28 + 1] = v29
    end

    local _ = #t15
    local t16 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t17 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05),
            PaddingBottom = UDim.new(0.05)
        }),
        src.createElement("UIGridLayout", {
            CellSize = UDim2.fromScale((1 - 0.015 * (maxCellCount - 1)) / maxCellCount, 1),
            CellPadding = UDim2.fromScale(0.015, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            FillDirectionMaxCells = maxCellCount,
            HorizontalAlignment = v20
        })
    }
    local v30 = #t17

    for v105, v106 in useMemo(function() -- line: 286
            -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), v17 (ref), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Padding (copy), ResetTime (copy), AudioManager (copy), KnitClient (copy), src (copy), getQueueGroupMeta (copy), getQueueMeta (copy), QueueMeta (copy), PLAYLIST_QUEUES_ENABLED (copy), queuePlaylistManager (copy), KeyMeta (copy), RankUtil (copy), GameSound (copy), getFilteredQueueVariant (copy), getLobbyPlayMenuPage (copy), getLobbyPlayMenuPageMeta (copy), mapQueueVariants (copy), QueueVariantType (copy), PlayMenuCardContainer (copy), images (copy)
            local n1 = 0
            local v31 = mapQueueVariants(v17.queueCardVariants)

            local function v32(p3) -- line: 289
                -- upvalues: n1 (ref), p1 (copy), v5 (copy), v6 (copy), v7 (copy), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Padding (copy), ResetTime (copy), AudioManager (copy), KnitClient (copy), src (copy), getQueueGroupMeta (copy), getQueueMeta (copy), QueueMeta (copy), PLAYLIST_QUEUES_ENABLED (copy), queuePlaylistManager (copy), KeyMeta (copy), RankUtil (copy), GameSound (copy), getFilteredQueueVariant (copy), getLobbyPlayMenuPage (copy), getLobbyPlayMenuPageMeta (copy), QueueVariantType (copy), PlayMenuCardContainer (copy), images (copy)
                local t18 = {}

                local function v33(p4, _) -- line: 292
                    -- upvalues: n1 (ref), p1 (copy), v5 (copy), v7 (copy), AutoSizedText (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Padding (copy), ResetTime (copy), AudioManager (copy), KnitClient (copy), src (copy), getQueueGroupMeta (copy), getQueueMeta (copy), QueueMeta (copy), PLAYLIST_QUEUES_ENABLED (copy), queuePlaylistManager (copy), KeyMeta (copy), RankUtil (copy), GameSound (copy), getFilteredQueueVariant (copy), getLobbyPlayMenuPage (copy), getLobbyPlayMenuPageMeta (copy), QueueVariantType (copy), images (copy)
                    local t19 = {}
                    local t20 = {
                        CardData = t19
                    }

                    local function v34(p6) -- line: 299
                        -- upvalues: ColorUtil (copy)
                        local description = p6.description

                        if description ~= nil then
                            description = description.overridePlayMenuDescription
                        end

                        if description then
                            return p6.description.text
                        end

                        local function v35(p7) -- line: 307
                            -- upvalues: ColorUtil (copy)
                            return "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. p7 .. "</font>"
                        end

                        local maxPlayers = if #p6.teams > 0 then p6.teams[1].maxPlayers else nil
                        local v37 = tostring(#p6.teams)
                        local v38 = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. v37 .. "</font>"
                        local v39 = maxPlayers ~= nil

                        if v39 then
                            local teams = p6.teams

                            v39 = true;
                            ({})[1] = maxPlayers

                            for v40, v41 in teams do
                                local _ = v40 - 1

                                if v41.maxPlayers ~= maxPlayers then
                                    v39 = false
                                    break
                                end

                                v39 = true
                            end
                        end

                        local v42

                        if v39 then
                            local v43 = tostring(p6.teams[1].maxPlayers)

                            v42 = "\n🙍‍♂️ Players Per Team: " .. "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. v43 .. "</font>"
                        else
                            v42 = ""
                        end

                        local v44 = tostring(p6.queueSize.max)
                        local v45 = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. v44 .. "</font>"
                        local teams = p6.teams

                        local function v46(p8, p9) -- line: 332
                            return p8 + p9.maxPlayers
                        end

                        local n2 = 0

                        for i = 1, #teams do
                            local v48 = teams[i]
                            local _ = i - 1

                            n2 += v48.maxPlayers
                        end

                        local v49 = tostring(n2)

                        return "🥊 Teams: " .. v38 .. v42 .. "\n🎉 Max Party Size: " .. v45 .. "\n🏘️ Max Players: " .. ("<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">" .. v49 .. "</font>") .. (if p6.description == nil then "" else "\n" .. p6.description.text)
                    end

                    local helperIcons, playerLevelReq

                    if p4.queueVariantType == QueueVariantType.QUEUE_GROUP_TYPE then
                        local v50 = getQueueGroupMeta(p4.queueGroupType)

                        helperIcons = v50.helperIcons

                        local queueCardVariants = getLobbyPlayMenuPageMeta((getLobbyPlayMenuPage(p4.queueGroupType))).queueCardVariants

                        local function v52(p10) -- line: 354
                            -- upvalues: getFilteredQueueVariant (copy)
                            return getFilteredQueueVariant(p10)
                        end

                        local t21 = {}
                        local n3 = 0

                        for v53, v54 in queueCardVariants do
                            local _ = v53 - 1
                            local v55 = getFilteredQueueVariant(v54)

                            if v55 ~= nil then
                                n3 += 1
                                t21[n3] = v55
                            end
                        end

                        local function v56(p11, p12) -- line: 369
                            -- upvalues: getQueueMeta (copy), queuePlaylistManager (copy)
                            local v57 = if p12.queueType then p12.queueType elseif p12.queuePlaylistId then queuePlaylistManager:getPlaylists()[p12.queuePlaylistId]:getCurrQueue() else nil

                            if v57 then
                                local backgroundImageRender = getQueueMeta(v57).backgroundImageRender

                                if backgroundImageRender ~= nil then
                                    ({})[1] = p11

                                    for v58, v59 in backgroundImageRender do
                                        local _ = v58 - 1

                                        if table.find(p11, v59) == nil then
                                            table.insert(p11, v59)
                                        end
                                    end
                                end
                            end

                            return p11
                        end

                        local v60 = {}

                        for i = 1, #t21 do
                            v60 = v56(v60, t21[i], i - 1, t21)
                        end

                        t19.title = v50.title
                        t19.subtitle = tostring(#t21) .. " QUEUES"
                        t19.description = v50.description
                        t19.backgroundImages = v60
                        playerLevelReq = nil

                        t20.OnClick = function(p13, _) -- line: 411
                            -- upvalues: v7 (copy), getLobbyPlayMenuPage (copy)
                            local v62 = getLobbyPlayMenuPage(p13.queueGroupType)

                            if v62 then
                                v7(v62)
                            end
                        end
                    elseif p4.queueVariantType == QueueVariantType.QUEUE_TYPE then
                        local v63 = getQueueMeta(p4.queueType)

                        playerLevelReq = v63.playerLevelReq

                        local helperIcons2 = v63.helperIcons

                        t19.title = string.upper(v63.title)
                        t19.description = v34(v63)
                        t19.backgroundImages = v63.backgroundImageRender

                        t20.OnClick = function(p15, _) -- line: 429
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.QueueController:joinQueue(p15.queueType)
                        end

                        local requiredKeys = v63.requiredKeys

                        if requiredKeys ~= nil then
                            requiredKeys = requiredKeys[1]
                        end

                        if requiredKeys then
                            local v64 = KeyMeta[requiredKeys.keyType]
                            local v65 = p1.KeysData[requiredKeys.keyType]
                            local v66 = if v65 == nil then v65 else v65.keyRegenStartTime
                            local v67 = if v66 == 0 then v66 elseif v66 == v66 then v66 and v64.keyRegen else v66
                            local v68 = if v67 ~= 0 and v67 == v67 and v67 then ResetTime.new(v66):getNextResetTime(v64.keyRegen.cooldown) else nil

                            helperIcons = {}

                            if type(helperIcons2) == "table" then
                                for v69, v70 in helperIcons2 do
                                    helperIcons[v69] = v70
                                end
                            end

                            if helperIcons2 ~= nil then
                                helperIcons2 = helperIcons2.text

                                if helperIcons2 ~= nil then
                                    local function v71(p17) -- line: 468
                                        return p17[1] ~= "🔑"
                                    end

                                    local t22 = {}
                                    local n4 = 0

                                    for v72, v73 in helperIcons2 do
                                        local _ = v72 - 1

                                        if v73[1] ~= "🔑" == true then
                                            n4 += 1
                                            t22[n4] = v73
                                        end
                                    end

                                    helperIcons2 = t22
                                end
                            end

                            helperIcons.text = helperIcons2

                            local t23 = {
                                BackgroundTransparency = 0.25,
                                BorderSizePixel = 0,
                                ZIndex = 10,
                                Size = UDim2.new(0, 0, 0, 22),
                                AutomaticSize = Enum.AutomaticSize.X,
                                BackgroundColor3 = ColorUtil.BLACK
                            }
                            local t24 = {
                                src.createElement("UICorner", {
                                    CornerRadius = UDim.new(1, 0)
                                }),
                                src.createElement("UIPadding", {
                                    PaddingLeft = UDim.new(0, 6),
                                    PaddingRight = UDim.new(0, 6)
                                }),
                                src.createElement("UIListLayout", {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, 6)
                                })
                            }
                            local v74 = #t24

                            if v65 ~= nil then
                                v65 = v65.amount
                            end

                            if v65 == nil then
                                v65 = 0
                            end

                            local maxAmount = v64.maxAmount
                            local t25 = {
                                Text = "🔑 " .. tostring(v65) .. (if maxAmount ~= 0 and maxAmount == maxAmount and maxAmount then "/" .. tostring(v64.maxAmount) else ""),
                                TextSize = 16,
                                Font = Enum.Font.SourceSansBold,
                                TextColor3 = Color3.fromRGB(250, 254, 16),
                                LayoutOrder = 1,
                                ZIndex = 12
                            }

                            t24[v74 + 1] = src.createElement(AutoSizedText, t25)

                            local v77 = v68 ~= nil and src.createElement(Countdown, {
                                PreText = "⏳ ",
                                EndTime = v68,
                                TextLabel = {
                                    TextScaled = false,
                                    TextSize = 16,
                                    LayoutOrder = 2,
                                    ZIndex = 12,
                                    Size = UDim2.new(0, 0, 1, 0),
                                    AutomaticSize = Enum.AutomaticSize.X
                                },
                                CountdownConfig = {
                                    days = false
                                }
                            })

                            if v77 then
                                t24[v74 + 2] = v77
                            end

                            t19.helperElements = {
                                src.createFragment({
                                    Keys = src.createElement("Frame", t23, t24)
                                })
                            }
                        else
                            helperIcons = helperIcons2
                        end

                        local endTime = v63.endTime

                        if endTime ~= 0 and endTime == endTime and endTime then
                            t19.AbsolutePosElements = {
                                src.createFragment({
                                    NextQueue = src.createElement("Frame", {
                                        BackgroundTransparency = 0.2,
                                        BorderSizePixel = 0,
                                        ZIndex = 10,
                                        Size = UDim2.new(1, 0, 0, 20),
                                        Position = UDim2.fromScale(0.5, 0.1),
                                        AnchorPoint = Vector2.new(0.5, 0),
                                        BackgroundColor3 = ColorUtil.BLACK
                                    }, {
                                        src.createElement(Padding, {
                                            Padding = UDim.new(0, 3)
                                        }),
                                        src.createElement(Countdown, {
                                            PreText = "<font transparency=\".3\">Closes in: </font>",
                                            OnCompleteText = "Queue Closed",
                                            EndTime = v63.endTime,
                                            CountdownConfig = {
                                                seperator = ":",
                                                days = true,
                                                hours = true,
                                                minutes = true,
                                                seconds = true
                                            },
                                            TextLabel = {
                                                ZIndex = 12,
                                                Size = UDim2.fromScale(1, 1)
                                            }
                                        })
                                    })
                                })
                            }
                        end
                    elseif p4.queueVariantType == QueueVariantType.QUEUE_PLAYLIST then
                        if not PLAYLIST_QUEUES_ENABLED then
                            return nil
                        end

                        local v78 = queuePlaylistManager:getPlaylists()[p4.queuePlaylistId]
                        local v79 = v78:getCurrQueue()
                        local v80 = v78:getConfig()

                        if v80 ~= nil then
                            v80 = v80.name
                        end

                        local v81 = QueueMeta[v79]
                        local v82 = ""

                        for v83, v84 in (v78:getQueues()) do
                            local _ = v83 - 1

                            v82 ..= QueueMeta[v84].title .. "\n"

                            local _ = {
                                v82
                            }
                        end

                        playerLevelReq = v81.playerLevelReq
                        helperIcons = v81.helperIcons
                        t19.title = v81.title
                        t19.subtitle = if v80 == nil then "LTM" else v80
                        t19.description = v34(v81)
                        t19.backgroundImages = v81.backgroundImageRender

                        t20.OnClick = function(p18, _) -- line: 622
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.QueuePlaylistController:queueForPlaylist(p18.queuePlaylistId)
                        end

                        t19.AbsolutePosElements = {
                            src.createFragment({
                                NextQueue = src.createElement("Frame", {
                                    BackgroundTransparency = 0.2,
                                    BorderSizePixel = 0,
                                    ZIndex = 10,
                                    Size = UDim2.new(1, 0, 0, 20),
                                    Position = UDim2.fromScale(0.5, 0.98),
                                    AnchorPoint = Vector2.new(0.5, 0),
                                    BackgroundColor3 = ColorUtil.BLACK
                                }, {
                                    src.createElement("UICorner", {
                                        CornerRadius = UDim.new(0, 10)
                                    }),
                                    src.createElement(Padding, {
                                        Padding = UDim.new(0, 4)
                                    }),
                                    src.createElement("UIListLayout", {
                                        FillDirection = "Horizontal",
                                        HorizontalAlignment = "Center",
                                        VerticalAlignment = "Center",
                                        Padding = UDim.new(0, 0)
                                    }),
                                    src.createElement(Countdown, {
                                        EndTime = v78:getNextRotationTime(),
                                        TextLabel = {
                                            ZIndex = 12,
                                            Size = UDim2.fromScale(0.9, 1)
                                        },
                                        PreText = QueueMeta[v78:getNextQueue()].title .. " in: ",
                                        CountdownConfig = {
                                            days = false,
                                            hours = true,
                                            minutes = true,
                                            seconds = true
                                        }
                                    })
                                })
                            })
                        }
                    end

                    local v85 = p4.cardProps or {}
                    local v86 = if v85 == nil then v85 else v85.CardData

                    if v86 == nil then
                        v86 = {}
                    end

                    local playerLevelReq2

                    if playerLevelReq ~= nil then
                        local v87

                        if DeviceUtil.isHoarceKat() then
                            v87 = 0
                        else
                            v87 = KnitClient.Controllers.PlayerLevelController:getPlayerLevel()

                            if v87 == nil then
                                v87 = 0
                            end
                        end

                        if v87 < playerLevelReq then
                            playerLevelReq2 = playerLevelReq

                            if p4.queueType ~= RankUtil.activeRankMeta.queueType then
                                v85.OnClick = function(_) -- line: 690
                                    -- upvalues: AudioManager (copy), GameSound (copy)
                                    AudioManager:playAudio(GameSound.UI_ERROR)

                                    return nil
                                end
                            end
                        end
                    else
                        playerLevelReq2 = playerLevelReq
                    end

                    t20.OnHover = function(_, p22) -- line: 700
                        -- upvalues: v5 (copy), ColorUtil (copy)
                        local v88 = if p22 == nil then p22 else p22.description

                        if v88 == "" then
                            v88 = false
                        end

                        local v89 = not v88

                        if not v89 then
                            local title = p22.title

                            if title == "" then
                                title = false
                            end

                            v89 = not title
                        end

                        if v89 then
                            v5(nil)

                            return nil
                        end

                        v5("<b><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 222, 64)) .. "\">" .. p22.title .. "</font></b>\n" .. p22.description)
                    end

                    local v90 = if v86 == nil then v86 else v86.backgroundImages

                    if v90 == nil then
                        v90 = t19.backgroundImages
                    end

                    local t26 = {}
                    local t27 = {}
                    local v91 = if v86 == nil then v86 else v86.title

                    if v91 == nil then
                        v91 = t19.title
                    end

                    local t28 = {}

                    t28.title = v91

                    local v92 = if v86 == nil then v86 else v86.subtitle

                    t28.subtitle = if v92 == nil then t19.subtitle else v92

                    local v93 = if v86 == nil then v86 else v86.description

                    t28.description = if v93 == nil then t19.description else v93
                    t28.backgroundImages = if v90 == nil or not (#v90 >= 1) then { images.queue.backgrounds.queue_bedwars_to4_background_render } else v90
                    t28.helperIcons = helperIcons

                    local v94 = if v86 == nil then v86 else v86.helperElements

                    t28.helperElements = if v94 == nil then t19.helperElements else v94

                    if v86 ~= nil then
                        v86 = v86.AbsolutePosElements
                    end

                    t28.AbsolutePosElements = if v86 == nil then t19.AbsolutePosElements else v86
                    t27.CardData = t28
                    t27.Tag = p4.Tag
                    t27.PlayerLevelReq = playerLevelReq2

                    t27.OnClick = function(p23, p24) -- line: 785
                        -- upvalues: t20 (copy), v85 (copy)
                        local v95 = v85

                        if v95 ~= nil then
                            v95 = v95.OnClick
                        end

                        if v95 then
                            if v85 ~= nil then
                                v85.OnClick(p23, p24)
                            end

                            return nil
                        end

                        if t20.OnClick then
                            t20.OnClick(p23, p24)

                            return nil
                        end
                    end

                    t27.OnHover = function(p25, p26) -- line: 802
                        -- upvalues: t20 (copy), v85 (copy)
                        local v96 = v85

                        if v96 ~= nil then
                            v96 = v96.OnHover
                        end

                        if v96 then
                            if v85 ~= nil then
                                v85.OnHover(p25, p26)
                            end

                            return nil
                        end

                        if t20.OnHover then
                            t20.OnHover(p25, p26)

                            return nil
                        end
                    end

                    t26.props = t27

                    local v97 = n1

                    n1 += 1
                    t26.Index = v97
                    t26.QueueVariant = p4

                    return t26
                end

                local t29 = {}
                local n5 = 0

                for v98, v99 in p3 do
                    local v100 = v33(v99, v98 - 1, p3)

                    if v100 ~= nil then
                        n5 += 1
                        t29[n5] = v100
                    end
                end

                t18.Cards = t29
                t18.Page = v6

                return src.createElement(PlayMenuCardContainer, t18)
            end

            local v102 = table.create(#v31)

            for v103, v104 in v31 do
                v102[v103] = v32(v104, v103 - 1, v31)
            end

            return v102
        end, { v6 }) do
        t17[v30 + v105] = v106
    end

    t15.CardContainerInner = src.createElement(Empty, t16, t17)
    t13.CardContainer = src.createElement(EmptyButton, t14, t15)

    local v107 = not v21 and v4 ~= nil and src.createFragment({
        Description = src.createElement("ImageButton", {
            BorderSizePixel = 0,
            Transparency = 0.5,
            AutoButtonColor = false,
            Selectable = false,
            Size = UDim2.fromScale(0.4, 0.25),
            Position = UDim2.fromScale(0.5, 0.725),
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0),
                PaddingTop = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.05, 0)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                TextTransparency = 0,
                Size = UDim2.fromScale(1, 1),
                Text = v4,
                TextColor3 = ColorUtil.darken(ColorUtil.WHITE, 0.8),
                TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
            })
        })
    })

    if v107 then
        t13[v27 + 1] = v107
    end

    t6.Body = src.createElement(Empty, t12, t13)
    t4.LobbyPlayMenuAppContainer = src.createElement(Empty, t5, t6)
    t3[v24 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement(FullScreenMenu, t1, t3)
end

local v108 = src2.new(src)(v3)

return {
    LobbyPlayMenuApp = src3.connect(function(p27, p28) -- line: 893
        local t30 = {}

        for v109, v110 in p28 do
            t30[v109] = v110
        end

        t30.KeysData = p27.Keys.keysData

        return t30
    end)(v108)
}
