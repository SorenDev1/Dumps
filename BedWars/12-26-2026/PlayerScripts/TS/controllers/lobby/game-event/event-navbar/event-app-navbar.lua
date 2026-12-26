-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, IconButton = out.ColorUtil, out.DeviceUtil, out.Empty, out.IconButton
local Padding, AudioManager = out.Padding, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local GlobalTeamKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamKey
local GlobalTeamsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-util").GlobalTeamsUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EventAppCurrencyPill = RuntimeLib.import(script, script.Parent, "event-app-currency-pill").EventAppCurrencyPill
local EventAppNavlink = RuntimeLib.import(script, script.Parent, "event-app-navlink").EventAppNavlink
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 27
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), AudioManager (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), EventMeta (copy), EventType (copy), GlobalTeamKey (copy), GlobalTeamsUtil (copy), BedwarsImageId (copy), EmoteMeta (copy), EmoteType (copy), GameSound (copy), Theme (copy), EventAppCurrencyPill (copy), EventAppNavlink (copy), images (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = EventMeta[p1.EventType]
    local v3 = os.time() > v2.endDate
    local v4 = #v2.shops ~= 0
    local globalTeamEventKey = v2.globalTeamEventKey
    local v5 = GlobalTeamsUtil.getGlobalTeamEventMetaFromEventType(p1.EventType)
    local v6

    if globalTeamEventKey then
        local v7 = ClientStore:getState().Event.profileData.events[p1.EventType]

        if v7 ~= nil then
            v7 = v7.globalTeamKey
        end

        v6 = v7
    end

    if DeviceUtil.isHoarceKat() then
        v6 = GlobalTeamKey.SUMMER_2025_TEAM
    end

    local t1 = {
        Size = UDim2.fromScale(1, 0.1)
    }
    local navbarImage = v2.navbarImage

    t1.Image = if navbarImage == nil then images.ui.events.event_navbar_default_image else navbarImage
    t1.ScaleType = Enum.ScaleType.Crop
    t1.BackgroundColor3 = Theme.backgroundTertiary
    t1.BorderSizePixel = 0
    t1.LayoutOrder = 1

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        })
    }
    local _ = #t2
    local t3 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t4 = {
        src.createElement("UIGradient", {
            Rotation = 45,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("#5659A4")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("#5659A4"))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.1),
                NumberSequenceKeypoint.new(1, 0.4)
            })
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        TitleContainer = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.33, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 2)
            }),
            src.createElement(Padding, {
                Padding = {
                    Left = 14,
                    Top = 8,
                    Bottom = 8
                }
            }),
            Title = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "GothamBlack",
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.65),
                Text = "<b>" .. v2.name .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            SubTitle = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.35),
                Text = "<font transparency=\".3\">Event Period:</font> <b>" .. os.date("%B %d", v2.startDate) .. " - " .. os.date("%B %d", v2.endDate) .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local _ = #t4
    local customPagesConfig = v2.customPagesConfig

    if customPagesConfig ~= nil then
        customPagesConfig = customPagesConfig.setTeamPage
    end

    if customPagesConfig then
        local v8 = not v3

        v8 = v8 and src.createElement(EventAppNavlink, {
            Text = "Team",
            Page = "team",
            Icon = BedwarsImageId.PEOPLE_GROUP_ICON,
            ActivePage = p1.Page,
            OnClick = function() -- OnClick | line: 144
                -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                if p1.Page ~= "team" then
                    p1.SetPage("team")
                end
            end
        })
        customPagesConfig = v8
    end

    local t8 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.33, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom"
        })
    }
    local v9 = #t9

    if customPagesConfig then
        t9[v9 + 1] = customPagesConfig
    end

    local v10 = #t9
    local customPagesConfig2 = v2.customPagesConfig

    if customPagesConfig2 ~= nil then
        customPagesConfig2 = customPagesConfig2.infoPage
    end

    customPagesConfig2 = customPagesConfig2 and src.createElement(EventAppNavlink, {
        Text = "Info",
        Page = "info",
        Icon = BedwarsImageId.HELP_ICON_SOLID,
        ActivePage = p1.Page,
        OnClick = function() -- OnClick | line: 176
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if p1.Page ~= "info" then
                p1.SetPage("info")
            end
        end
    })

    if customPagesConfig2 then
        t9[v10 + 1] = customPagesConfig2
    end

    local v11 = #t9
    local v12 = not v3
    local v13 = v12

    if v12 then
        v13 = #v2.missionGenerators ~= 0
        v13 = v13 and src.createElement(EventAppNavlink, {
            Text = "Missions",
            Page = "missions",
            Icon = BedwarsImageId.CLIPBOARD_SOLID,
            ActivePage = p1.Page,
            OnClick = function() -- OnClick | line: 190
                -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                if p1.Page ~= "missions" then
                    p1.SetPage("missions")
                end
            end
        })
    end

    if v13 then
        t9[v11 + 1] = v13
    end

    local v14 = #t9
    local checkInSystem = v2.checkInSystem

    if checkInSystem then
        local image = EmoteMeta[EmoteType.LUCKY_GIFT].image

        if image == nil then
            image = ""
        end

        local t12 = {
            Icon = image,
            Text = "CheckIn",
            Page = "checkin",
            ActivePage = p1.Page,
            OnClick = function() -- line: 209
                -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                if p1.Page ~= "checkin" then
                    p1.SetPage("checkin")
                end
            end
        }

        checkInSystem = src.createElement(EventAppNavlink, t12)
    end

    if checkInSystem then
        t9[v14 + 1] = checkInSystem
    end

    local v15 = #t9
    local v16 = p1.EventType == EventType.THANKSGIVING_2026 and src.createElement(EventAppNavlink, {
        Text = "Milestones",
        Page = "cornucopia-milestones",
        Icon = BedwarsImageId.THUMB_TACK_SOLID,
        ActivePage = p1.Page,
        OnClick = function() -- OnClick | line: 223
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if p1.Page ~= "cornucopia-milestones" then
                p1.SetPage("cornucopia-milestones")
            end
        end
    })

    if v16 then
        t9[v15 + 1] = v16
    end

    local v17 = #t9
    local v18 = p1.EventType == EventType.THANKSGIVING_2026 and src.createElement(EventAppNavlink, {
        Text = "Community",
        Page = "cornucopia-community",
        Icon = BedwarsImageId.THUMB_TACK_SOLID,
        ActivePage = p1.Page,
        OnClick = function() -- OnClick | line: 236
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if p1.Page ~= "cornucopia-community" then
                p1.SetPage("cornucopia-community")
            end
        end
    })

    if v18 then
        t9[v17 + 1] = v18
    end

    local v19 = #t9
    local v20 = p1.EventType ~= EventType.THANKSGIVING_2026 and v5 ~= nil and v5.sharedTeamRewards ~= nil and #v5.sharedTeamRewards > 0 and src.createElement(EventAppNavlink, {
        Text = "Global Team Milestones",
        Page = "global-team-milestones",
        Icon = BedwarsImageId.THUMB_TACK_SOLID,
        ActivePage = p1.Page,
        OnClick = function() -- OnClick | line: 249
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if p1.Page ~= "global-team-milestones" then
                p1.SetPage("global-team-milestones")
            end
        end
    })

    if v20 then
        t9[v19 + 1] = v20
    end

    local v21 = #t9
    local v22 = v6 and v5 and v5.timedGoals

    if v22 then
        local n1 = 0

        for _ in v5.timedGoals do
            n1 += 1
        end

        v22 = n1 > 0

        if v22 then
            v22 = v5.timedGoals[v6]
            v22 = v22 and src.createElement(EventAppNavlink, {
                Text = "Timed Goals",
                Page = "global-team-timed-goals",
                Icon = BedwarsImageId.HUD_TIMER_ICON,
                ActivePage = p1.Page,
                OnClick = function() -- OnClick | line: 276
                    -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)

                    if p1.Page ~= "global-team-timed-goals" then
                        p1.SetPage("global-team-timed-goals")
                    end
                end
            })
        end
    end

    if v22 then
        t9[v21 + 1] = v22
    end

    local v23 = #t9

    v4 = v4 and src.createElement(EventAppNavlink, {
        Text = "Shop",
        Page = "shop",
        Icon = BedwarsImageId.SHOPPING_CART_SOLID,
        ActivePage = p1.Page,
        OnClick = function() -- OnClick | line: 292
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)

            if p1.Page ~= "shop" then
                p1.SetPage("shop")
            end
        end,
        ThemeColor = Color3.fromRGB(255, 214, 36)
    })

    if v4 then
        t9[v23 + 1] = v4
    end

    t4.NavLinks = src.createElement(Empty, t8, t9)

    local t18 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.33, 1)
    }
    local t19 = {
        src.createElement(Padding, {
            Padding = {
                Right = 14,
                Top = 10,
                Bottom = 10
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local _ = #t19
    local currencies = v2.currencies
    local t20 = {}
    local n2 = 0

    for v24, v25 in currencies do
        local _ = v24 - 1
        local v26 = p1.EventDataProfile.currencies[v25]
        local t21 = {
            Currency = v25
        }

        if v26 ~= nil then
            v26 = v26.currAmount
        end

        t21.CurrAmount = if v26 == nil then 0 else v26

        local v27 = src.createElement(EventAppCurrencyPill, t21)

        if v27 ~= nil then
            n2 += 1
            t20[n2] = v27
        end
    end

    local t22 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.85, -6, 0.9, 0)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v28 = #t23

    for v29, v30 in t20 do
        t23[v28 + v29] = v30
    end

    t19.CurrencyList = src.createElement(Empty, t22, t23)
    t19.CloseAppButton = src.createElement(IconButton, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.15, 1),
        Image = BedwarsImageId.X,
        OnClick = function() -- OnClick | line: 369
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.EVENT_APP)
        end
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t4.HeaderRightSide = src.createElement(Empty, t18, t19)
    t2.Wrapper = src.createElement("Frame", t3, t4)

    return src.createFragment({
        NavBar = src.createElement("ImageLabel", t1, t2)
    })
end

return {
    EventAppNavbar = src2.new(src)(v1)
}
