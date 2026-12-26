-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, DividerComponent = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.DividerComponent
local Empty, ScaleComponent, StringUtil, WidgetComponent = out.Empty, out.ScaleComponent, out.StringUtil, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getClanHqBackgroundMusicMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-background-music-meta").getClanHqBackgroundMusicMeta
local ClanHqBackgroundMusicType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types").ClanHqBackgroundMusicType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), StringUtil (copy), WidgetComponent (copy), KnitClient (copy), Maid (copy), src (copy), getClanHqBackgroundMusicMeta (copy), ClanHqBackgroundMusicType (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)
    local v6, v7 = useState("")
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.clanHq

        if myClan ~= nil then
            myClan = myClan.allLobbyMusic
        end
    end

    if myClan == nil then
        myClan = { ClanHqBackgroundMusicType.DEFAULT }
    end

    local function v8() -- line: 52
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy)
        local v9 = if DeviceUtil.isHoarceKat() then nil else KnitClient.Controllers.BackgroundMusicController:getActiveTrack()

        if not v9 then
            return nil
        end

        local v10 = Maid.new()

        task.defer(function() -- line: 58
            -- upvalues: v9 (copy), v10 (copy), v3 (copy), v5 (copy), v7 (copy)
            if not v9.IsReady then
                v9:GetPropertyChangedSignal("IsReady"):Wait()
            end

            v5(v9.TimeLength)
            v7(v9.Name)
            v10:GiveTask(task.spawn(function() -- line: 64
                -- upvalues: v9 (copy), v10 (copy), v3 (copy)
                local v11 = true

                v10:GiveTask(function() -- line: 66
                    -- upvalues: v11 (ref)
                    v11 = false
                end)

                repeat
                    local v12 = v11 and task.wait(1)
                    local v13 = true

                    if v12 == 0 then
                    elseif v12 == v12 and v12 then
                        if v9.IsPlaying then
                            v3(v9.TimePosition)
                        end

                        v13 = false
                    end
                until v13
            end))
        end)

        return function() -- line: 81
            -- upvalues: v10 (copy)
            v10:DoCleaning()
        end
    end

    local myClan2 = p1.store.Clans.myClan

    if myClan2 ~= nil then
        myClan2 = myClan2.clanHq

        if myClan2 ~= nil then
            myClan2 = myClan2.selectedLobbyMusic
        end
    end

    useEffect(v8, { myClan2 })

    local t1 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(Theme.widgetSize.X.Offset / 2, Theme.widgetSize.Y.Offset)
    }
    local t2 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(Theme.widgetSize.X.Offset * 1.3 / 2, Theme.widgetSize.Y.Offset * 1.3),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v14 = #t2
    local t3 = {
        ClipsDescendents = false,
        Title = "Clan Profile",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 113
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
            Text = "Select Background Music",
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
    local v15 = #t4

    local function v16(p3) -- line: 155
        -- upvalues: p1 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), src (copy), getClanHqBackgroundMusicMeta (copy), ClanHqBackgroundMusicType (copy), Theme (copy)
        local v17 = getClanHqBackgroundMusicMeta(p3)
        local t5 = {
            BorderSizePixel = 0
        }
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.clanHq

            if myClan ~= nil then
                myClan = myClan.selectedLobbyMusic
            end
        end

        if myClan == nil then
            myClan = ClanHqBackgroundMusicType.DEFAULT
        end

        t5.BackgroundColor3 = if myClan == p3 then ColorUtil.brighten(Theme.backgroundTertiary, 0.1) else Theme.backgroundTertiary

        t5[src.Event.MouseButton1Click] = function() -- line: 160
            -- upvalues: p3 (copy), p1 (copy), Flamework (copy), KnitClient (copy)
            if p1.store.Clans.myClanId == nil then
                return nil
            end

            KnitClient.Controllers.ClanController:selectClanHqBackgroundMusic(p1.store.Clans.myClanId, p3):andThen(function(p4) -- line: 165
                -- upvalues: Flamework (copy)
                if if p4 == nil then p4 else p4.success then
                    return
                end

                local v18 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local v19 = if p4 == nil then p4 else p4.errorMessage

                if v19 == nil then
                    v19 = "An unknown error occurred"
                end

                v18:sendErrorNotification({
                    message = v19
                })
            end)
        end

        local t7 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.25, 0)
            })
        }
        local v20 = #t7
        local myClan2 = p1.store.Clans.myClan

        if myClan2 ~= nil then
            myClan2 = myClan2.clanHq

            if myClan2 ~= nil then
                myClan2 = myClan2.selectedLobbyMusic
            end
        end

        if myClan2 == nil then
            myClan2 = ClanHqBackgroundMusicType.DEFAULT
        end

        local v21 = myClan2 == p3 and src.createElement("UIStroke", {
            Thickness = 3,
            Color = ColorUtil.WHITE
        })

        if v21 then
            t7[v20 + 1] = v21
        end

        t7[#t7 + 1] = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            TextColor3 = ColorUtil.WHITE,
            Text = v17.title,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 8,
                MaxTextSize = 16
            })
        })

        return src.createElement("ImageButton", t5, t7)
    end

    local v23 = table.create(#myClan)

    for v24, v25 in myClan do
        v23[v24] = v16(v25, v24 - 1, myClan)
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
            CellSize = UDim2.new(0.6, 0, 0, 30),
            CellPadding = UDim2.new(0, 0, 0, 3)
        })
    }
    local v26 = #t9

    for v27, v28 in v23 do
        t9[v26 + v27] = v28
    end

    t4[v15 + 1] = src.createElement(AutoCanvasScrollingFrame, t8, t9)
    t4[v15 + 2] = src.createElement(Empty, {
        LayoutOrder = 4,
        Size = UDim2.new(0.85, 0, 0, 6)
    }, { src.createElement(DividerComponent) })
    t4[v15 + 3] = src.createElement(Empty, {
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.8, 0.125)
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.2, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0),
            Text = "Playing " .. v6,
            TextYAlignment = Enum.TextYAlignment.Top,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 14
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 3),
            Position = UDim2.fromScale(0.5, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement(Empty, {
                Size = UDim2.new(0.825, 0, 0, 3)
            }, {
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.new(v2 / v4, 0, 0, 3),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                }),
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                }),
                src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 5, 0, 10),
                    Position = UDim2.fromScale(v2 / v4, 0.5),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                })
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0.85, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(0.15, 0, 0, 15),
                TextColor3 = ColorUtil.WHITE,
                Text = StringUtil.formatCountdownTime(v2) .. " / " .. StringUtil.formatCountdownTime(v4),
                TextYAlignment = Enum.TextYAlignment.Center,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MinTextSize = 8,
                    MaxTextSize = 10
                })
            })
        })
    })
    t2[v14 + 1] = src.createElement(WidgetComponent, t3, t4)

    return src.createElement("Frame", t1, t2)
end

return {
    BackgroundMusicSelectorWidget = src2.new(src)(v1)
}
