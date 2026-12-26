-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, DividerComponent = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.DividerComponent
local ImageId, ScaleComponent, SlideIn, WidgetComponent = out.ImageId, out.ScaleComponent, out.SlideIn, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SocialConnectionsRewardSection = RuntimeLib.import(script, script.Parent, "rewards", "social-connections-reward-section").SocialConnectionsRewardSection
local SocialConnectionsConnectInfoCard = RuntimeLib.import(script, script.Parent, "social-connections-connect-info-card").SocialConnectionsConnectInfoCard
local SocialConnectionsSectionTitle = RuntimeLib.import(script, script.Parent, "social-connections-section-title").SocialConnectionsSectionTitle
local SocialConnectionsDiscord = RuntimeLib.import(script, script.Parent, "verify-discord", "social-connections-discord").SocialConnectionsDiscord
local SocialConnectionsGroup = RuntimeLib.import(script, script.Parent, "verify-group", "social-connections-group").SocialConnectionsGroup

local function v2(p1, p2) -- line: 22
    -- upvalues: Flamework (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), DividerComponent (copy), ImageId (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), KnitClient (copy), v1 (copy), src (copy), SocialConnectionsRewardSection (copy), SocialConnectionsConnectInfoCard (copy), SocialConnectionsSectionTitle (copy), SocialConnectionsDiscord (copy), SocialConnectionsGroup (copy)
    local _, useMemo, _ = p2.useState, p2.useMemo, p2.useEffect
    local v3 = v1.values(p1.store.SocialConnections.supportTasks)

    local function v4(p3) -- line: 27
        return p3 == true
    end

    local v5 = true

    for v6, v7 in v3 do
        local _ = v6 - 1

        if v7 ~= true then
            v5 = false
            break
        end

        v5 = true
    end

    local v8 = v1.values(p1.store.SocialConnections.connections)

    local function v9(p4) -- line: 41
        return p4.validated == true
    end

    local v10 = true

    for v11, v12 in v8 do
        local _ = v11 - 1

        if v12.validated ~= true then
            v10 = false
            break
        end

        v10 = true
    end

    local function v13() -- line: 54
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    local v14 = useMemo(function() -- line: 65
        -- upvalues: v5 (ref), v10 (ref), DeviceUtil (copy), KnitClient (copy), src (copy), SocialConnectionsRewardSection (copy)
        return src.createElement(SocialConnectionsRewardSection, {
            LayoutOrder = 4,
            CompletedCount = if DeviceUtil.isHoarceKat() or KnitClient.Controllers.SocialConnectionsController.policyDiscordAllowed then (v5 and 1 or 0) + (v10 and 1 or 0) elseif v5 then 1 else 0
        })
    end, {
        v5,
        v10,
        p1.store.SocialConnections.connections.discord.verificationCode,
        p1.store.SocialConnections.connections.discord.validated
    })

    local function v15() -- line: 71
        -- upvalues: DeviceUtil (copy)
        if DeviceUtil.isHoarceKat() then
        end

        return true
    end

    local v16 = useMemo(function() -- line: 78
        -- upvalues: p1 (copy), v10 (ref), DeviceUtil (copy), src (copy), SocialConnectionsSectionTitle (copy), SocialConnectionsDiscord (copy)
        local t2 = {}
        local v17 = #t2

        if DeviceUtil.isHoarceKat() then
        end

        local v18 = src.createFragment({
            ExternalConnections = src.createElement("Frame", {
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10)
                }),
                src.createElement(SocialConnectionsSectionTitle, {
                    Title = "<b>2. Verify through the game page Social Links</b>",
                    LayoutOrder = 1,
                    Completed = v10
                }),
                src.createElement(SocialConnectionsDiscord, {
                    LayoutOrder = 2,
                    store = p1.store
                })
            })
        })

        if v18 then
            t2[v17 + 1] = v18
        end

        return src.createFragment(t2)
    end, {
        p1.store.SocialConnections.connections.discord.verificationCode,
        p1.store.SocialConnections.connections.discord.validated
    })

    local function v19() -- line: 111
        return "Support & verify for a reward"
    end

    local createFragment = src.createFragment
    local v20 = src.createElement(DarkBackground, {
        AppId = p1.AppId
    })
    local createElement = src.createElement
    local t3 = {}
    local createElement2 = src.createElement
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(440, 510)
    }
    local v21 = src.createElement(ScaleComponent, {
        MaximumSize = Vector2.new(550, 630),
        ScreenPadding = Vector2.new(24, 24)
    })
    local createElement3 = src.createElement
    local t5 = {
        ClipsDescendents = false,
        Title = "Connections",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        TitleIcon = ImageId.SATELITE,
        SubTitle = "Support & verify for a reward",
        OnClose = v13
    }
    local t6 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }))
    }
    local v22 = src.createElement("Frame", {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement(SocialConnectionsSectionTitle, {
            Title = "<b>1. Support The Game</b>",
            LayoutOrder = 1,
            Completed = v5
        }),
        src.createElement(SocialConnectionsConnectInfoCard, {
            Text = "<b>Like</b>, ⭐ <b>favorite</b>, and ",
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 46),
            ImageId = ImageId.THUMBS_UP_SOLID,
            store = p1.store,
            MiddleElementEmbed = {
                rightText = "<b>follow</b> the game",
                element = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(18, 12.65625)
                }, {
                    src.createElement("ImageLabel", {
                        Rotation = 47,
                        ScaleType = "Fit",
                        SizeConstraint = "RelativeYY",
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(18, 12.65625),
                        Image = ImageId.WIFI_SOLID,
                        ImageColor3 = ColorUtil.hexColor(16752398)
                    })
                })
            }
        }),
        src.createElement(SocialConnectionsGroup, {
            store = p1.store
        }),
        src.createElement(SocialConnectionsConnectInfoCard, {
            Text = "<b>Follow</b> our socials on our homepage.",
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0, 46),
            ImageId = ImageId.TWITTER_SOLID
        })
    })

    t6.SupportConnections = v22

    local v23 = src.createElement(DividerComponent, {
        Margin = 2,
        LayoutOrder = 3
    })

    return createFragment({
        v20,
        createElement(SlideIn, t3, {
            createElement2("Frame", t4, {
                v21,
                createElement3(WidgetComponent, t5, {
                    SupportConnections = v22,
                    t6[1],
                    v16,
                    v23,
                    v14
                })
            })
        })
    })
end

return {
    SocialConnectionsCore = src2.new(src)(v2)
}
