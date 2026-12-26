-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, CircularSpinner, ColorUtil = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.CircularSpinner, out.ColorUtil
local DarkBackground, DeviceUtil, ImageId, ScaleComponent = out.DarkBackground, out.DeviceUtil, out.ImageId, out.ScaleComponent
local SlideIn, TabsComponent, WidgetComponent = out.SlideIn, out.TabsComponent, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ContextActionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ContextActionService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GiftHistoryEntry = RuntimeLib.import(script, script.Parent, "gift-history-entry").GiftHistoryEntry
local v1 = Vector2.new(620, 463)
local Gift = default.Client:GetNamespace("Gift")

local function createDirectionState() -- line: 28
    return {
        totalCount = 0,
        loaded = false,
        loadingInitial = false,
        loadingMore = false,
        entries = {}
    }
end

local function sortNewestFirst(p1) -- line: 37
    local t1 = {}
    local v2 = #t1

    table.move(p1, 1, #p1, v2 + 1, t1)

    local function v3(p2, p3) -- line: 41
        if p2.timestamp == p3.timestamp then
            return p2.id > p3.id
        end

        return p2.timestamp > p3.timestamp
    end

    table.sort(t1, v3)

    return t1
end

local function v4(p4, p5) -- line: 47
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), CircularSpinner (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), ImageId (copy), ScaleComponent (copy), SlideIn (copy), TabsComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), ContextActionService (copy), BedwarsAppIds (copy), KeybindDefaults (copy), Theme (copy), GiftHistoryEntry (copy), v1 (copy), Gift (copy), sortNewestFirst (copy)
    local useEffect, useState, useValue = p5.useEffect, p5.useState, p5.useValue
    local sent, sent2 = useState("sent")
    local v5, v6 = useState({
        sent = {
            totalCount = 0,
            loaded = false,
            loadingInitial = false,
            loadingMore = false,
            entries = {}
        },
        received = {
            totalCount = 0,
            loaded = false,
            loadingInitial = false,
            loadingMore = false,
            entries = {}
        }
    })
    local v7 = useValue({})
    local v8 = v5[sent]

    local function v9(p6, p7) -- line: 68
        -- upvalues: v6 (copy), v7 (copy), Gift (copy), sortNewestFirst (copy)
        if v7.value[p6] ~= nil then
            return nil
        end

        v7.value[p6] = true

        local v10 = p7 ~= nil

        local function v11(p8) -- line: 78
            -- upvalues: v10 (copy)
            local t2 = {}

            for v12, v13 in p8 do
                t2[v12] = v13
            end

            t2.loadingInitial = not v10
            t2.loadingMore = v10
            t2.errorMessage = nil
            t2.failedCursor = nil

            return t2
        end

        v6(function(p9) -- line: 59
            -- upvalues: p6 (copy), v11 (copy)
            local t3 = {}

            for v14, v15 in p9 do
                t3[v14] = v15
            end

            t3[p6] = v11(p9[p6])

            return t3
        end)
        Gift:WaitFor("GetGiftHistory"):andThen(function(p10) -- line: 99
            -- upvalues: p6 (copy), p7 (copy)
            return p10:CallServer({
                direction = p6,
                cursor = if p7 then {
                    timestamp = p7.timestamp,
                    id = p7.id
                } else nil
            })
        end):andThen(function(p11) -- line: 109
            -- upvalues: p6 (copy), p7 (copy), v10 (copy), v6 (copy), v7 (copy), sortNewestFirst (copy)
            if not p11 then
                error("No response from the server")
            end

            local value = v7.value

            if value[p6] == nil then
            end

            value[p6] = nil

            if p11.errorMessage ~= nil then
                if p11.errorCode == "cursor_invalidated" then
                    local function v16() -- line: 116
                        -- upvalues: p11 (copy)
                        local t5 = {}

                        for v17, v18 in {
                                totalCount = 0,
                                loaded = false,
                                loadingInitial = false,
                                loadingMore = false,
                                entries = {}
                            } do
                            t5[v17] = v18
                        end

                        t5.loaded = true
                        t5.errorMessage = p11.errorMessage

                        return t5
                    end

                    v6(function(p12) -- line: 59
                        -- upvalues: v16 (copy), p6 (copy)
                        local t6 = {}

                        for v19, v20 in p12 do
                            t6[v19] = v20
                        end

                        t6[p6] = v16(p12[p6])

                        return t6
                    end)
                else
                    local function v21(p13) -- line: 127
                        -- upvalues: p11 (copy), p7 (copy)
                        local t7 = {}

                        for v22, v23 in p13 do
                            t7[v22] = v23
                        end

                        t7.loaded = true
                        t7.loadingInitial = false
                        t7.loadingMore = false
                        t7.errorMessage = p11.errorMessage
                        t7.failedCursor = p7

                        return t7
                    end

                    v6(function(p14) -- line: 59
                        -- upvalues: v21 (copy), p6 (copy)
                        local t8 = {}

                        for v24, v25 in p14 do
                            t8[v24] = v25
                        end

                        t8[p6] = v21(p14[p6])

                        return t8
                    end)
                end

                return nil
            end

            local function v26(p15) -- line: 141
                -- upvalues: p11 (copy), v10 (copy), sortNewestFirst (copy)
                local t9 = {}
                local entries = p15.entries

                local function v27(p16) -- line: 144
                    return p16.id
                end

                local v29 = table.create(#entries)

                for v30, v31 in entries do
                    local _ = v30 - 1

                    v29[v30] = v31.id
                end

                for _, v32 in v29 do
                    t9[v32] = true
                end

                local v33

                if not v10 then
                    v33 = p11.entries

                    return {
                        loaded = true,
                        loadingInitial = false,
                        loadingMore = false,
                        entries = sortNewestFirst(v33),
                        nextCursor = p11.nextCursor,
                        totalCount = p11.totalCount
                    }
                end

                v33 = {}

                local v34 = #v33
                local entries2 = p15.entries
                local v35 = #entries2

                table.move(entries2, 1, v35, v34 + 1, v33)

                local v36 = v34 + v35
                local entries3 = p11.entries
                local t10 = {}
                local n1 = 0

                for v37, v38 in entries3 do
                    local _ = v37 - 1

                    if t9[v38.id] == nil == true then
                        n1 += 1
                        t10[n1] = v38
                    end
                end

                table.move(t10, 1, #t10, v36 + 1, v33)

                return {
                    loaded = true,
                    loadingInitial = false,
                    loadingMore = false,
                    entries = sortNewestFirst(v33),
                    nextCursor = p11.nextCursor,
                    totalCount = p11.totalCount
                }
            end

            v6(function(p17) -- line: 59
                -- upvalues: v26 (copy), p6 (copy)
                local t11 = {}

                for v39, v40 in p17 do
                    t11[v39] = v40
                end

                t11[p6] = v26(p17[p6])

                return t11
            end)
        end):catch(function() -- line: 196
            -- upvalues: p6 (copy), p7 (copy), v6 (copy), v7 (copy)
            local value = v7.value

            if value[p6] == nil then
            end

            value[p6] = nil

            local function v41(p18) -- line: 198
                -- upvalues: p7 (copy)
                local t12 = {}

                for v42, v43 in p18 do
                    t12[v42] = v43
                end

                t12.loaded = true
                t12.loadingInitial = false
                t12.loadingMore = false
                t12.errorMessage = "Unable to load gift history right now."
                t12.failedCursor = p7

                return t12
            end

            v6(function(p19) -- line: 59
                -- upvalues: v41 (copy), p6 (copy)
                local t13 = {}

                for v44, v45 in p19 do
                    t13[v44] = v45
                end

                t13[p6] = v41(p19[p6])

                return t13
            end)
        end)
    end

    local function v46() -- line: 212
        -- upvalues: p4 (copy), Flamework (copy), BedwarsAppIds (copy)
        local v47 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        v47:closeApp(p4.AppId)

        if p4.ReturnGiftType ~= nil and not v47:isAppOpen(BedwarsAppIds.GIFTING) then
            v47:openApp(BedwarsAppIds.GIFTING, {
                GiftType = p4.ReturnGiftType,
                CustomImage = p4.ReturnCustomImage
            })
        end
    end

    local function v48() -- line: 222
        -- upvalues: p4 (copy), Flamework (copy), BedwarsAppIds (copy)
        local v49 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        v49:closeApp(BedwarsAppIds.GIFTING)
        v49:closeApp(p4.AppId)
    end

    local function v50() -- line: 227
        -- upvalues: KnitClient (copy), KeybindDefaults (copy)
        local v51 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
        local keyboard

        if v51 ~= nil then
            keyboard = v51.keyboard

            if keyboard ~= nil then
                keyboard = keyboard.controlActions.CloseMenu
            end
        else
            keyboard = v51
        end

        if keyboard == nil then
            keyboard = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.CloseMenu
        end

        if v51 ~= nil then
            v51 = v51.gamepad

            if v51 ~= nil then
                v51 = v51.controlActions.CloseMenu
            end
        end

        if v51 == nil then
            v51 = KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.CloseMenu
        end

        return { keyboard, v51 }
    end

    local v52, v53 = useState(v50)

    useEffect(function() -- line: 254
        -- upvalues: v50 (copy), v53 (copy), KnitClient (copy)
        local v54 = true

        task.spawn(function() -- line: 256
            -- upvalues: v54 (ref), v50 (copy), v53 (copy), KnitClient (copy)
            KnitClient.Controllers.KeybindLoadController:waitForKeybinds()

            if v54 then
                v53((v50()))
            end
        end)

        return function() -- line: 262
            -- upvalues: v54 (ref)
            v54 = false
        end
    end, {})
    useEffect(function() -- line: 266
        -- upvalues: v46 (copy), v52 (copy), ContextActionService (copy)
        ContextActionService:BindActionAtPriority("GiftHistoryAppClose", function(_, p21) -- line: 268
            -- upvalues: v46 (copy)
            if p21 == Enum.UserInputState.Begin then
                v46()
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, v52[1], v52[2])

        return function() -- line: 274
            -- upvalues: ContextActionService (copy)
            return ContextActionService:UnbindAction("GiftHistoryAppClose")
        end
    end, {
        v52[1],
        v52[2]
    })
    useEffect(function() -- line: 278
        -- upvalues: sent (copy), v5 (copy), v6 (copy), v9 (copy), DeviceUtil (copy)
        local v55 = v5[sent]

        if v55.loaded or v55.loadingInitial then
            return nil
        end

        if DeviceUtil.isHoarceKat() then
            local function v56(p22) -- line: 284
                local t14 = {}

                for v57, v58 in p22 do
                    t14[v57] = v58
                end

                t14.loaded = true

                return t14
            end

            v6(function(p23) -- line: 59
                -- upvalues: v56 (copy), sent (copy)
                local t15 = {}

                for v59, v60 in p23 do
                    t15[v59] = v60
                end

                t15[sent] = v56(p23[sent])

                return t15
            end)

            return nil
        end

        v9(sent)
    end, { sent })

    local v61 = #v8.entries ~= 0
    local v62 = v8.loadingInitial and not v61
    local v63 = v8.errorMessage ~= nil and not v61
    local loaded = v8.loaded and not v8.loadingInitial and not v63 and not v61
    local t16 = {
        DisplayOrder = 1600,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t17 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.25,
            AppId = p4.AppId
        })
    }
    local v64 = #t17
    local t18 = {}
    local v65 = #t18
    local t19 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v1.X, v1.Y)
    }
    local t20 = {
        src.createElement(ScaleComponent, {
            MaximumSize = v1 * 1.25,
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v66 = #t20
    local t21 = {
        Title = "Gift History",
        AppId = p4.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        TitleIcon = ImageId.GIFTS_SOLID,
        OnClose = v48
    }
    local t22 = {}
    local v67 = #t22
    local t23 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t24 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4)
        }),
        Navigation = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 34)
        }, {
            src.createElement(ButtonComponent, {
                Text = "BACK",
                TextSize = 14,
                Size = UDim2.new(0, 104, 1, 0),
                BackgroundColor3 = Theme.interactionPrimary,
                OnClick = v46
            }),
            src.createElement(TabsComponent, {
                Value = sent,
                Tabs = {
                    {
                        value = "sent",
                        text = if v5.sent.loaded then "SENT (" .. tostring(v5.sent.totalCount) .. ")" else "SENT"
                    },
                    {
                        value = "received",
                        text = if v5.received.loaded then "RECEIVED (" .. tostring(v5.received.totalCount) .. ")" else "RECEIVED"
                    }
                },
                OnChange = function(p24) -- OnChange | line: 369
                    -- upvalues: sent2 (copy)
                    return sent2(p24.value)
                end,
                FrameProps = {
                    Position = UDim2.fromOffset(112, 0),
                    Size = UDim2.new(1, -112, 1, 0)
                }
            })
        })
    }
    local _ = #t24
    local v69

    if v62 then
        v69 = src.createElement(CircularSpinner, {
            Size = UDim2.fromOffset(52, 52),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.45)
        })
    elseif v63 then
        v69 = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 12)
            }),
            src.createElement("TextLabel", {
                TextSize = 16,
                TextWrapped = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(0.8, 0, 0, 44),
                Text = v8.errorMessage,
                TextColor3 = Theme.mcRed,
                TextXAlignment = Enum.TextXAlignment.Center,
                Font = Enum.Font.Roboto
            }),
            src.createElement(ButtonComponent, {
                Text = "TRY AGAIN",
                LayoutOrder = 2,
                Size = UDim2.fromOffset(150, 34),
                OnClick = function() -- OnClick | line: 414
                    -- upvalues: sent (copy), v8 (copy), v9 (copy)
                    return v9(sent, v8.failedCursor)
                end
            })
        })
    elseif loaded then
        v69 = src.createElement("TextLabel", {
            TextTransparency = 0.25,
            TextSize = 18,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = sent == "sent" and "No sent gifts yet." or "No received gifts yet.",
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    else
        local entries = v8.entries

        local function v72(p25, p26) -- line: 434
            -- upvalues: src (copy), GiftHistoryEntry (copy)
            return src.createElement(GiftHistoryEntry, {
                Entry = p25,
                LayoutOrder = p26 + 1
            })
        end

        local v74 = table.create(#entries)

        for v75, v76 in entries do
            local v77 = v75 - 1

            v74[v75] = src.createElement(GiftHistoryEntry, {
                Entry = v76,
                LayoutOrder = v77 + 1
            })
        end

        local t33 = {
            ScrollingFrameProps = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1)
            }
        }
        local t34 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 7)
            })
        }
        local v78 = #t34

        for v79, v80 in v74 do
            t34[v78 + v79] = v80
        end

        local v81 = #t34 + 1

        if v8.loadingInitial then
            t34[v81] = src.createFragment({
                Refreshing = src.createElement(ButtonComponent, {
                    Text = "REFRESHING",
                    Disabled = true,
                    Loading = true,
                    Size = UDim2.new(0.4, 0, 0, 34),
                    OnClick = function() -- OnClick | line: 470
                    end,
                    LayoutOrder = #v8.entries + 1
                })
            })
        elseif v8.errorMessage ~= nil then
            t34[v81] = src.createFragment({
                LoadMoreError = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 62),
                    LayoutOrder = #v8.entries + 1
                }, {
                    src.createElement("TextLabel", {
                        TextSize = 13,
                        TextWrapped = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0.7, -4, 1, 0),
                        Text = v8.errorMessage,
                        TextColor3 = Theme.mcRed,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Font = Enum.Font.Roboto
                    }),
                    src.createElement(ButtonComponent, {
                        Text = "TRY AGAIN",
                        Position = UDim2.new(0.7, 4, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = UDim2.new(0.3, -4, 0, 34),
                        OnClick = function() -- OnClick | line: 496
                            -- upvalues: sent (copy), v8 (copy), v9 (copy)
                            return v9(sent, v8.failedCursor)
                        end,
                        Loading = v8.loadingInitial
                    })
                })
            })
        elseif v8.nextCursor ~= nil then
            t34[v81] = src.createFragment({
                LoadMore = src.createElement(ButtonComponent, {
                    Text = "LOAD MORE (" .. tostring(#v8.entries) .. "/" .. tostring(v8.totalCount) .. ")",
                    Size = UDim2.new(0.4, 0, 0, 34),
                    OnClick = function() -- OnClick | line: 506
                        -- upvalues: sent (copy), v8 (copy), v9 (copy)
                        return v9(sent, v8.nextCursor)
                    end,
                    Disabled = v8.loadingMore,
                    Loading = v8.loadingMore,
                    LayoutOrder = #v8.entries + 1
                })
            })
        else
            t34[v81] = src.createFragment()
        end

        v69 = src.createElement(AutoCanvasScrollingFrame, t33, t34)
    end

    local t40 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 44),
        Size = UDim2.new(1, 0, 1, -44)
    }
    local t41 = {}

    t41[#t41 + 1] = v69
    t24.HistoryContent = src.createElement("Frame", t40, t41)
    t22[v67 + 1] = src.createElement("Frame", t23, t24)
    t20[v66 + 1] = src.createElement(WidgetComponent, t21, t22)
    t18[v65 + 1] = src.createElement("Frame", t19, t20)
    t17[v64 + 1] = src.createElement(SlideIn, {}, t18)

    return src.createElement("ScreenGui", t16, t17)
end

local v85 = src2.new(src)(v4)

return {
    GiftHistoryApp = src3.connect(function(_, p28) -- line: 536
        return p28
    end)(v85)
}
