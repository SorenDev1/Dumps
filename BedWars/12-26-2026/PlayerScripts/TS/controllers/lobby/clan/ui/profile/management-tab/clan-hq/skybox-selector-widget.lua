-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DividerComponent, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DividerComponent, out.Empty
local ScaleComponent, WidgetComponent = out.ScaleComponent, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getClanHqSkyboxMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-skybox-meta").getClanHqSkyboxMeta
local ClanHqSkyboxType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types").ClanHqSkyboxType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), getClanHqSkyboxMeta (copy), ClanHqSkyboxType (copy), Theme (copy)
    local _ = p2.useState
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.clanHq

        if myClan ~= nil then
            myClan = myClan.allSkyboxes
        end
    end

    if myClan == nil then
        myClan = { ClanHqSkyboxType.DEFAULT }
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
        OnClose = function() -- OnClose | line: 65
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
            Text = "Select Skybox",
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

    local function v4(p3) -- line: 107
        -- upvalues: p1 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), src (copy), getClanHqSkyboxMeta (copy), ClanHqSkyboxType (copy)
        local v5 = getClanHqSkyboxMeta(p3)
        local t5 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Image = v5.iconId,
            [src.Event.MouseButton1Click] = function() -- line: 113
                -- upvalues: p3 (copy), p1 (copy), Flamework (copy), KnitClient (copy)
                if p1.store.Clans.myClanId == nil then
                    return nil
                end

                KnitClient.Controllers.ClanController:selectClanHqSkybox(p1.store.Clans.myClanId, p3):andThen(function(p4) -- line: 118
                    -- upvalues: Flamework (copy)
                    if if p4 == nil then p4 else p4.success then
                        return
                    end

                    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                    local v7 = if p4 == nil then p4 else p4.errorMessage

                    if v7 == nil then
                        v7 = "An unknown error occurred"
                    end

                    v6:sendErrorNotification({
                        message = v7
                    })
                end)
            end,
            ClipsDescendants = true
        }
        local t7 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        }
        local v8 = #t7
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.clanHq

            if myClan ~= nil then
                myClan = myClan.selectedSykbox
            end
        end

        if myClan == nil then
            myClan = ClanHqSkyboxType.DEFAULT
        end

        local v9 = myClan == p3 and src.createElement("UIStroke", {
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
            CellSize = UDim2.new(0.2, 0, 0, 80),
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
    SkyboxSelectorWidget = src2.new(src)(v1)
}
