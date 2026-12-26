-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, preloadImages, ScaleComponent = out.DeviceUtil, out.Empty, out.preloadImages, out.ScaleComponent
local ShineEffect = out.ShineEffect
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local getEmoteAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "emote", "emote-assets").getEmoteAsset
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local countUnclaimedMilestones = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").countUnclaimedMilestones
local UgcConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-config").UgcConfig
local UgcMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-meta").UgcMeta
local UgcType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-type").UgcType
local Badge = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "badge").Badge
local NewPlayerBundleClientUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "store", "ui", "new-player-bundle-util-client").NewPlayerBundleClientUtil
local BundleSideButton = RuntimeLib.import(script, script.Parent, "bundle", "bundle-lobby-side-button").BundleSideButton
local LobbyHudCurrency = RuntimeLib.import(script, script.Parent, "lobby-hud-currency").LobbyHudCurrency
local v1 = RuntimeLib.import(script, script.Parent, "lobby-hud-side-button")
local LobbyHudSideButton, LobbyHudSideButtonVariant = v1.LobbyHudSideButton, v1.LobbyHudSideButtonVariant
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local _ = {
    UgcType.VOID_KNIGHT_KIT_SHOULDER_BUDDY,
    UgcType.YUZI_KIT_SHOULDER_BUDDY
}

local function v2(p1, p2) -- line: 40
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), preloadImages (copy), ScaleComponent (copy), ShineEffect (copy), Maid (copy), src (copy), TweenService (copy), Workspace (copy), BedwarsAppIds (copy), AchievementUtil (copy), BattlePassUtils (copy), BundleType (copy), getEmoteAsset (copy), EventMeta (copy), EventUtil (copy), BedwarsImageId (copy), EmoteType (copy), countUnclaimedMilestones (copy), UgcConfig (copy), UgcMeta (copy), Badge (copy), NewPlayerBundleClientUtil (copy), BundleSideButton (copy), LobbyHudCurrency (copy), LobbyHudSideButton (copy), LobbyHudSideButtonVariant (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = useState(false)
    local _, v4 = useState(UgcConfig.UGC_TO_CYCLE[math.random(0, #UgcConfig.UGC_TO_CYCLE - 1) + 1])
    local v5, v6 = useState((NewPlayerBundleClientUtil.shouldShowNewPlayerBundle()))
    local v7 = countUnclaimedMilestones(p1.playerLevel, p1.milestoneRewardsClaimed)

    if v7 == nil then
        v7 = 0
    end

    local v8 = if p1.achievements then AchievementUtil.countUnclaimedRewards(p1.achievements) else 0
    local v9 = if DeviceUtil.isSmallScreen() then 175 else 185

    if DeviceUtil.isSmallScreen() then
    end

    local n1 = 0.03

    if DeviceUtil.isSmallScreen() then
    end

    local n2 = 3
    local v10 = if DeviceUtil.isSmallScreen() then 1.5 else 1
    local v11 = if DeviceUtil.isSmallScreen() then 0.8 else 0.95

    if DeviceUtil.isSmallScreen() then
    end

    local n3 = 0.9
    local v12 = src.createRef()
    local v13 = EventUtil.getActiveEvents()

    local function v14(p3) -- line: 63
        -- upvalues: EventUtil (copy)
        return EventUtil.isEventRunning(p3)
    end

    local t1 = {}
    local n4 = 0

    for v15, v16 in v13 do
        local _ = v15 - 1

        if EventUtil.isEventRunning(v16) == true then
            n4 += 1
            t1[n4] = v16
        end
    end

    local v17 = t1[1]

    useEffect(function() -- line: 78
        -- upvalues: p1 (copy), v6 (copy), Workspace (copy), NewPlayerBundleClientUtil (copy)
        v6(NewPlayerBundleClientUtil.shouldShowNewPlayerBundle())

        local v18
        local newPlayerBundleData = p1.newPlayerBundleData

        if newPlayerBundleData ~= nil then
            newPlayerBundleData = newPlayerBundleData.expiresAt
        end

        if newPlayerBundleData ~= nil then
            local v19 = newPlayerBundleData - Workspace:GetServerTimeNow()

            if v19 > 0 then
                v18 = task.delay(v19, function() -- line: 89
                    -- upvalues: v18 (ref), v6 (copy)
                    v18 = nil
                    v6(false)
                end)
            end
        end

        return function() -- line: 95
            -- upvalues: v18 (ref)
            if v18 ~= nil then
                task.cancel(v18)
            end
        end
    end, { p1.newPlayerBundleData })
    useEffect(function() -- line: 115
        -- upvalues: v4 (copy), v5 (copy), v6 (copy), v12 (copy), preloadImages (copy), Maid (copy), TweenService (copy), UgcConfig (copy), UgcMeta (copy), NewPlayerBundleClientUtil (copy)
        local v20 = v12:getValue()

        if not v20 then
            return nil
        end

        local v21 = v5
        local t2 = {}
        local UGC_TO_CYCLE = UgcConfig.UGC_TO_CYCLE

        local function v22(p4) -- line: 123
            -- upvalues: UgcMeta (copy)
            return UgcMeta[p4].image
        end

        local v24 = table.create(#UGC_TO_CYCLE)

        for v25, v26 in UGC_TO_CYCLE do
            local _ = v25 - 1

            v24[v25] = UgcMeta[v26].image
        end

        for v27, v28 in v24 do
            local _ = v27 - 1

            table.insert(t2, v28.render)

            local stroke = v28.stroke

            if stroke ~= "" and stroke then
                table.insert(t2, v28.stroke)
            end
        end

        preloadImages(t2)

        local v29 = Maid.new()
        local v30 = true

        v29:GiveTask(function() -- line: 147
            -- upvalues: v30 (ref)
            v30 = false
        end)

        local t3 = {}

        t3[1] = 0
        task.spawn(function() -- line: 151
            -- upvalues: v20 (copy), v21 (ref), v29 (copy), v30 (ref), t3 (copy), v4 (copy), v6 (copy), TweenService (copy), UgcConfig (copy), NewPlayerBundleClientUtil (copy)
            while true do
                local v31 = task.wait(UgcConfig.CYCLE_TIME_SECONDS)

                if v31 == 0 or v31 ~= v31 or not v31 or not v30 then
                    break
                end

                if v21 then
                    local v32 = NewPlayerBundleClientUtil.shouldShowNewPlayerBundle()

                    v6(v32)

                    if not v32 then
                        v21 = false
                    end
                else
                    local v33 = TweenService:Create(v20, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Size = UDim2.fromScale(0, 0)
                    })

                    v33:Play()
                    v29:GiveTask(v33.Completed:Once(function() -- line: 172
                        -- upvalues: v20 (copy), t3 (copy), v4 (copy), TweenService (copy), UgcConfig (copy)
                        local UGC_TO_CYCLE = UgcConfig.UGC_TO_CYCLE

                        t3[1] += 1
                        v4(UGC_TO_CYCLE[t3[1] % #UgcConfig.UGC_TO_CYCLE + 1])
                        TweenService:Create(v20, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                            Size = UDim2.fromScale(1, 1)
                        }):Play()
                    end))
                end
            end
        end)

        return function() -- line: 183
            -- upvalues: v29 (copy)
            v29:DoCleaning()
        end
    end, { v5 })

    local t4 = {
        ResetOnSpawn = false,
        Enabled = not v3
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        Size = UDim2.fromOffset(v9, 600),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0.01, DeviceUtil.isSmallScreen() and 0.39 or 0.43)
    }
    local t7 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(v9, 600)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        }),
        src.createElement(Empty, {
            LayoutOrder = 2
        }),
        LobbyHudCurrency = src.createElement(Empty, {
            AutomaticSize = "Y",
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0)
        }, {
            src.createElement(LobbyHudCurrency, {
                FrameProps = {
                    LayoutOrder = 2
                },
                BedCoins = p1.bedCoins
            })
        })
    }
    local _ = #t7
    local v34

    if v5 then
        local t8 = {
            Size = UDim2.new(DeviceUtil.isSmallScreen() and 0.9 or 1, 0, 0, 80),
            LayoutOrder = DeviceUtil.isSmallScreen() and 2 or 1
        }
        local t9 = {}
        local v35 = #t9
        local t10 = {
            [src.Ref] = v12,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local t11 = {}
        local v36 = #t11
        local t12 = {
            BundleType = BundleType.NEW_PLAYER_BUNDLE
        }
        local newPlayerBundleData = p1.newPlayerBundleData

        if newPlayerBundleData ~= nil then
            newPlayerBundleData = newPlayerBundleData.expiresAt
        end

        t12.EndTime = if newPlayerBundleData == nil then NewPlayerBundleClientUtil.getNewPlayerBundleExpireTime() else newPlayerBundleData
        t11[v36 + 1] = src.createElement(BundleSideButton, t12)
        t9[v35 + 1] = src.createElement(Empty, t10, t11)
        v34 = src.createFragment({
            BundleWrapper = src.createElement(Empty, t8, t9)
        })
    else
        v34 = src.createFragment()
    end

    local t13 = {
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 70 or 145)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            FillDirection = DeviceUtil.isSmallScreen() and "Horizontal" or "Vertical",
            VerticalAlignment = DeviceUtil.isSmallScreen() and "Center" or "Bottom",
            Padding = UDim.new(0, 8)
        })
    }

    t15[#t15 + 1] = v34

    local v37 = #t15
    local v38

    if v17 then
        local lobbyButtonConfig = EventMeta[v17].lobbyButtonConfig

        if lobbyButtonConfig ~= nil then
            lobbyButtonConfig = lobbyButtonConfig.icon
        end

        if lobbyButtonConfig == nil then
            lobbyButtonConfig = EventMeta[v17].navbarImage

            if lobbyButtonConfig == nil then
                lobbyButtonConfig = ""
            end
        end

        local t16 = {}

        t16.Icon = lobbyButtonConfig

        local lobbyButtonConfig2 = EventMeta[v17].lobbyButtonConfig

        if lobbyButtonConfig2 ~= nil then
            lobbyButtonConfig2 = lobbyButtonConfig2.bannerImage
        end

        t16.BackgroundImage = if lobbyButtonConfig2 == nil then "" else lobbyButtonConfig2
        t16.Text = EventMeta[v17].name

        t16.OnClick = function() -- line: 302
            -- upvalues: v17 (copy), Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.EVENT_APP, {
                event = v17
            })
        end

        local lobbyButtonConfig3 = EventMeta[v17].lobbyButtonConfig

        if lobbyButtonConfig3 ~= nil then
            lobbyButtonConfig3 = lobbyButtonConfig3.backgroundGradient
        end

        t16.BackgroundGradient = if lobbyButtonConfig3 == nil then ColorSequence.new(Color3.fromRGB(0, 251, 255), Color3.fromRGB(0, 119, 245)) else lobbyButtonConfig3
        t16.FrameProps = {
            LayoutOrder = 1,
            ImageTransparency = 0.6,
            Size = UDim2.new(0.9, 0, 0, 60)
        }
        t16.TextLabelProps = {
            TextSize = 18,
            Size = UDim2.fromScale(1, 0.4)
        }
        t16.IconProps = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.8, 0.75)
        }
        v38 = src.createElement(LobbyHudSideButton, t16, {
            src.createElement("UIStroke", {
                Transparency = 0.3,
                Thickness = 4,
                Color = Color3.fromRGB(255, 255, 255)
            }),
            src.createElement(ShineEffect, {
                Loop = true
            })
        })
    else
        v38 = v17
    end

    t15[v37 + 1] = v38
    t7.ExtraButtons = src.createElement(Empty, t13, t15)

    local t17 = {
        AutomaticSize = "Y",
        LayoutOrder = 3,
        Size = UDim2.fromScale(v10 * 1, 0)
    }
    local t18 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.fromOffset(v9 * v10 / n2 * v11, v9 * v10 / n2 * v11),
            CellPadding = UDim2.new(0, v9 * v10 / n2 * (1 - (1 - n1)) * n2, 0, v9 * v10 / n2 * (1 - (1 - n1)) * n2),
            FillDirectionMaxCells = n2
        })
    }
    local v39 = #t18
    local v40 = BattlePassUtils.isActiveBattlePass() and src.createElement(LobbyHudSideButton, {
        Text = "BattlePass",
        Icon = BattlePassUtils.BATTLE_PASS_SEASON_ICON,
        OnClick = function() -- OnClick | line: 362
            -- upvalues: Flamework (copy), BedwarsAppIds (copy), BattlePassUtils (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {
                battlepass = BattlePassUtils.BATTLE_PASS_SEASON
            })
        end,
        FrameProps = {
            LayoutOrder = 2
        },
        BackgroundGradient = ColorSequence.new(Color3.fromRGB(247, 209, 89), Color3.fromRGB(245, 143, 8))
    }, {
        src.createElement("UISizeConstraint", {
            MinSize = Vector2.new(v9 * v10 / n2 * v11 * 1.85, v9 * v10 / n2 * v11 * 0.9)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 230, 138)
        })
    })

    if v40 then
        t18[v39 + 1] = v40
    end

    local v41 = #t18

    t18[v41 + 1] = src.createElement(LobbyHudSideButton, {
        Text = "Missions",
        Icon = BedwarsImageId.MISSION,
        OnClick = function() -- OnClick | line: 387
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MISSIONS, {})
        end,
        FrameProps = {
            LayoutOrder = 3
        }
    })
    t18[v41 + 2] = src.createElement(LobbyHudSideButton, {
        Text = "Locker",
        LevelLocked = 2,
        Icon = BedwarsImageId.MIRROR_KILL_EFFECT,
        PlayerLevel = p1.playerLevel,
        OnClick = function() -- OnClick | line: 399
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LOCKER, {})
        end,
        FrameProps = {
            LayoutOrder = 4
        }
    })
    t18[v41 + 3] = src.createElement(LobbyHudSideButton, {
        Text = "Clan",
        LevelLocked = 2,
        Icon = BedwarsImageId.CLAN,
        PlayerLevel = p1.playerLevel,
        OnClick = function() -- OnClick | line: 411
            -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
            local myClanId = p1.myClanId

            if myClanId == "" or not myClanId then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {})
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                    ClanId = p1.myClanId
                })
            end
        end,
        FrameProps = {
            LayoutOrder = 5
        }
    })

    local v43 = getEmoteAsset(EmoteType.LUCKY_GIFT)

    if v43 == nil then
        v43 = ""
    end

    local t20 = {
        Icon = v43,
        Text = "Store",
        PlayerLevel = p1.playerLevel,
        OnClick = function() -- line: 433
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.STORE_MENU_APP, {
                AppId = BedwarsAppIds.STORE_MENU_APP
            })
        end,
        FrameProps = {
            LayoutOrder = 6
        }
    }

    t18[v41 + 4] = src.createElement(LobbyHudSideButton, t20, { src.createElement(ShineEffect) })
    t7.SquareButtons = src.createElement(Empty, t17, t18)

    local t21 = {
        AutomaticSize = "Y",
        LayoutOrder = 6,
        Size = UDim2.fromScale(1, 0)
    }
    local t23 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 2,
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.fromOffset(v9 / 2 * n3, v9 / 2 * (DeviceUtil.isSmallScreen() and 0.45 or 0.42)),
            CellPadding = UDim2.new(0, v9 / 2 * 0.050000000000000044 * 2, 0, v9 / 2 * 0.050000000000000044 * 2)
        })
    }
    local v44 = #t23
    local t24 = {
        Text = "Milestones",
        Icon = images.ui.milestones.lobby_milestones_icon,
        OnClick = function() -- OnClick | line: 465
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MILESTONES, {})
        end,
        FrameProps = {
            LayoutOrder = 6
        }
    }
    local t25 = {}
    local v45 = #t25
    local v46 = v7 > 0 and src.createElement(Badge, {
        Text = tostring(v7)
    })

    if v46 then
        t25[v45 + 1] = v46
    end

    t23[v44 + 1] = src.createElement(LobbyHudSideButton, t24, t25)
    t23[v44 + 2] = src.createElement(LobbyHudSideButton, {
        Text = "Tournament",
        LevelLocked = 2,
        Icon = BedwarsImageId.TOURNAMENT_QUEUE_ICON,
        PlayerLevel = p1.playerLevel,
        Variant = LobbyHudSideButtonVariant.SHORT,
        OnClick = function() -- OnClick | line: 487
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.TOURNAMENT_APP, {})
        end,
        FrameProps = {
            LayoutOrder = 7
        }
    })
    t23[v44 + 3] = src.createElement(LobbyHudSideButton, {
        Text = "Social",
        Icon = BedwarsImageId.FRIENDS_ICON_SOLID,
        Variant = LobbyHudSideButtonVariant.SHORT,
        OnClick = function() -- OnClick | line: 498
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.SOCIAL_APP, {})
        end,
        FrameProps = {
            LayoutOrder = 8
        }
    })

    local t26 = {
        Text = "Achievements",
        Icon = BedwarsImageId.ACHIEVEMENT_DEFAULT_ICON,
        Variant = LobbyHudSideButtonVariant.SHORT,
        OnClick = function() -- OnClick | line: 509
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ACHIEVEMENTS, {})
        end,
        FrameProps = {
            LayoutOrder = 1
        }
    }
    local t27 = {}
    local v47 = #t27
    local v48 = v8 > 0 and src.createElement(Badge, {
        Text = tostring(v8)
    })

    if v48 then
        t27[v47 + 1] = v48
    end

    t23[v44 + 4] = src.createElement(LobbyHudSideButton, t26, t27)
    t7.ShortButtons = src.createElement(Empty, t21, t23)
    t5.LobbyHudSide = src.createElement(Empty, t6, t7)

    return src.createFragment({
        LobbyHudSideGui = src.createElement("ScreenGui", t4, t5)
    })
end

local v49 = src2.new(src)(v2)

return {
    LobbyHudSide = src3.connect(function(p5, p6) -- line: 532
        local t28 = {}

        for v50, v51 in p6 do
            t28[v50] = v51
        end

        t28.myClanId = p5.Clans.myClanId
        t28.playerLevel = p5.Bedwars.playerLevel
        t28.milestoneRewardsClaimed = p5.Bedwars.milestoneRewardsClaimed
        t28.bedCoins = p5.Bedwars.bedCoins
        t28.achievements = p5.Lobby.achievements
        t28.newPlayerBundleData = p5.Lobby.robuxStore.newPlayerBundleData

        return t28
    end)(v49)
}
