-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DividerComponent, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DividerComponent, out.Empty
local ScaleComponent, WidgetComponent = out.ScaleComponent, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getClanPodiumBannerMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-meta").getClanPodiumBannerMeta
local ClanPodiumBannerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types").ClanPodiumBannerType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 17
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), getClanPodiumBannerMeta (copy), ClanPodiumBannerType (copy), Theme (copy)
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.clanLobby

        if myClan ~= nil then
            myClan = myClan.allPodiumBanners
        end
    end

    if myClan == nil or not (#myClan > 0) then
        myClan = { ClanPodiumBannerType.DEFAULT }
    end

    local t1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t2 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(Theme.widgetSize.X.Offset * 1.3, Theme.widgetSize.Y.Offset * 1.3),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v2 = #t2
    local t3 = {
        ClipsDescendents = false,
        Title = "Clan Profile",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 61
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        })
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("TextLabel", {
            Text = "Select Lobby Podium Banner",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 0),
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(0.85, 0, 0, 6)
        }, {
            src.createElement(DividerComponent, {
                Position = UDim2.fromOffset(0, -10)
            })
        })
    }
    local v3 = #t4

    local function v4(p2) -- line: 103
        -- upvalues: p1 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), src (copy), getClanPodiumBannerMeta (copy), ClanPodiumBannerType (copy), Theme (copy)
        local v5 = getClanPodiumBannerMeta(p2)
        local t5 = {
            BorderSizePixel = 0
        }
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.clanLobby

            if myClan ~= nil then
                myClan = myClan.selectedPodiumBanner
            end
        end

        if myClan == nil then
            myClan = ClanPodiumBannerType.DEFAULT
        end

        t5.BackgroundColor3 = if myClan == p2 then ColorUtil.brighten(Theme.backgroundTertiary, 0.1) else Theme.backgroundTertiary
        t5.Image = v5.iconId

        t5[src.Event.MouseButton1Click] = function() -- line: 109
            -- upvalues: p2 (copy), p1 (copy), Flamework (copy), KnitClient (copy)
            if p1.store.Clans.myClanId == nil then
                return nil
            end

            KnitClient.Controllers.ClanController:selectClanPodiumBanner(p1.store.Clans.myClanId, p2):andThen(function(p3) -- line: 114
                -- upvalues: Flamework (copy)
                if if p3 == nil then p3 else p3.success then
                    return
                end

                local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local v7 = if p3 == nil then p3 else p3.errorMessage

                if v7 == nil then
                    v7 = "An unknown error occurred"
                end

                v6:sendErrorNotification({
                    message = v7
                })
            end)
        end

        t5.ClipsDescendants = true

        local t7 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        }
        local v8 = #t7
        local myClan2 = p1.store.Clans.myClan

        if myClan2 ~= nil then
            myClan2 = myClan2.clanLobby

            if myClan2 ~= nil then
                myClan2 = myClan2.selectedPodiumBanner
            end
        end

        if myClan2 == nil then
            myClan2 = ClanPodiumBannerType.DEFAULT
        end

        local v9 = myClan2 == p2 and src.createElement("UIStroke", {
            Thickness = 3,
            Color = ColorUtil.WHITE
        })

        if v9 then
            t7[v8 + 1] = v9
        end

        t7[#t7 + 1] = src.createElement("Frame", {
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.fromScale(1, 0.2),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                TextColor3 = ColorUtil.WHITE,
                Text = v5.title,
                TextYAlignment = Enum.TextYAlignment.Center,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MinTextSize = 8,
                    MaxTextSize = 16
                })
            })
        })

        return src.createElement("ImageButton", t5, t7)
    end

    local v11 = table.create(#myClan)

    for v12, v13 in myClan do
        v11[v12] = v4(v13, v12 - 1, myClan)
    end

    local t8 = {
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.9, 0.75)
        }
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4)
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 10,
            HorizontalAlignment = "Center",
            CellSize = UDim2.new(0.2, 0, 0, 128),
            CellPadding = UDim2.new(0, 10, 0, 10)
        })
    }
    local v14 = #t9

    for v15, v16 in v11 do
        t9[v14 + v15] = v16
    end

    t4[v3 + 1] = src.createElement(AutoCanvasScrollingFrame, t8, t9)
    t2[v2 + 1] = src.createElement(WidgetComponent, t3, t4)

    return src.createElement("Frame", t1, t2)
end

return {
    PodiumBannerSelectorWidget = src2.new(src)(v1)
}
