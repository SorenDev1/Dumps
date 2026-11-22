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
                cursor = p7
            })
        end):andThen(function(p11) -- line: 106
            -- upvalues: p6 (copy), p7 (copy), v10 (copy), v6 (copy), v7 (copy), sortNewestFirst (copy)
            local value = v7.value

            if value[p6] == nil then
            end

            value[p6] = nil

            if p11.errorMessage ~= nil then
                if p11.errorCode == "cursor_invalidated" then
                    local function v16() -- line: 110
                        -- upvalues: p11 (copy)
                        local t4 = {}

                        for v17, v18 in {
                                totalCount = 0,
                                loaded = false,
                                loadingInitial = false,
                                loadingMore = false,
                                entries = {}
                            } do
                            t4[v17] = v18
                        end

                        t4.loaded = true
                        t4.errorMessage = p11.errorMessage

                        return t4
                    end

                    v6(function(p12) -- line: 59
                        -- upvalues: v16 (copy), p6 (copy)
                        local t5 = {}

                        for v19, v20 in p12 do
                            t5[v19] = v20
                        end

                        t5[p6] = v16(p12[p6])

                        return t5
                    end)
                else
                    local function v21(p13) -- line: 121
                        -- upvalues: p11 (copy), p7 (copy)
                        local t6 = {}

                        for v22, v23 in p13 do
                            t6[v22] = v23
                        end

                        t6.loaded = true
                        t6.loadingInitial = false
                        t6.loadingMore = false
                        t6.errorMessage = p11.errorMessage
                        t6.failedCursor = p7

                        return t6
                    end

                    v6(function(p14) -- line: 59
                        -- upvalues: v21 (copy), p6 (copy)
                        local t7 = {}

                        for v24, v25 in p14 do
                            t7[v24] = v25
                        end

                        t7[p6] = v21(p14[p6])

                        return t7
                    end)
                end

                return nil
            end

            local function v26(p15) -- line: 135
                -- upvalues: p11 (copy), v10 (copy), sortNewestFirst (copy)
                local t8 = {}
                local entries = p15.entries

                local function v27(p16) -- line: 138
                    return p16.id
                end

                local v28 = table.create(#entries)

                for v29, v30 in entries do
                    local _ = v29 - 1

                    v28[v29] = v30.id
                end

                for _, v31 in v28 do
                    t8[v31] = true
                end

                local v32

                if not v10 then
                    v32 = p11.entries

                    return {
                        loaded = true,
                        loadingInitial = false,
                        loadingMore = false,
                        entries = sortNewestFirst(v32),
                        nextCursor = p11.nextCursor,
                        totalCount = p11.totalCount
                    }
                end

                v32 = {}

                local v33 = #v32
                local entries2 = p15.entries
                local v34 = #entries2

                table.move(entries2, 1, v34, v33 + 1, v32)

                local v35 = v33 + v34
                local entries3 = p11.entries
                local t9 = {}
                local n1 = 0

                for v36, v37 in entries3 do
                    local _ = v36 - 1

                    if t8[v37.id] == nil == true then
                        n1 += 1
                        t9[n1] = v37
                    end
                end

                table.move(t9, 1, #t9, v35 + 1, v32)

                return {
                    loaded = true,
                    loadingInitial = false,
                    loadingMore = false,
                    entries = sortNewestFirst(v32),
                    nextCursor = p11.nextCursor,
                    totalCount = p11.totalCount
                }
            end

            v6(function(p17) -- line: 59
                -- upvalues: v26 (copy), p6 (copy)
                local t10 = {}

                for v38, v39 in p17 do
                    t10[v38] = v39
                end

                t10[p6] = v26(p17[p6])

                return t10
            end)
        end):catch(function() -- line: 190
            -- upvalues: p6 (copy), p7 (copy), v6 (copy), v7 (copy)
            local value = v7.value

            if value[p6] == nil then
            end

            value[p6] = nil

            local function v40(p18) -- line: 192
                -- upvalues: p7 (copy)
                local t11 = {}

                for v41, v42 in p18 do
                    t11[v41] = v42
                end

                t11.loaded = true
                t11.loadingInitial = false
                t11.loadingMore = false
                t11.errorMessage = "Unable to load gift history right now."
                t11.failedCursor = p7

                return t11
            end

            v6(function(p19) -- line: 59
                -- upvalues: v40 (copy), p6 (copy)
                local t12 = {}

                for v43, v44 in p19 do
                    t12[v43] = v44
                end

                t12[p6] = v40(p19[p6])

                return t12
            end)
        end)
    end

    local function v45() -- line: 206
        -- upvalues: p4 (copy), Flamework (copy), BedwarsAppIds (copy)
        local v46 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        v46:closeApp(p4.AppId)

        if p4.ReturnGiftType ~= nil and not v46:isAppOpen(BedwarsAppIds.GIFTING) then
            v46:openApp(BedwarsAppIds.GIFTING, {
                GiftType = p4.ReturnGiftType,
                CustomImage = p4.ReturnCustomImage
            })
        end
    end

    local function v47() -- line: 216
        -- upvalues: p4 (copy), Flamework (copy), BedwarsAppIds (copy)
        local v48 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

        v48:closeApp(BedwarsAppIds.GIFTING)
        v48:closeApp(p4.AppId)
    end

    local function v49() -- line: 221
        -- upvalues: KnitClient (copy), KeybindDefaults (copy)
        local v50 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
        local keyboard

        if v50 ~= nil then
            keyboard = v50.keyboard

            if keyboard ~= nil then
                keyboard = keyboard.controlActions.CloseMenu
            end
        else
            keyboard = v50
        end

        if keyboard == nil then
            keyboard = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.CloseMenu
        end

        if v50 ~= nil then
            v50 = v50.gamepad

            if v50 ~= nil then
                v50 = v50.controlActions.CloseMenu
            end
        end

        if v50 == nil then
            v50 = KeybindDefaults.GAMEPAD_KEYBINDS.controlActions.CloseMenu
        end

        return { keyboard, v50 }
    end

    local v51, v52 = useState(v49)

    useEffect(function() -- line: 248
        -- upvalues: v49 (copy), v52 (copy), KnitClient (copy)
        local v53 = true

        task.spawn(function() -- line: 250
            -- upvalues: v53 (ref), v49 (copy), v52 (copy), KnitClient (copy)
            KnitClient.Controllers.KeybindLoadController:waitForKeybinds()

            if v53 then
                v52((v49()))
            end
        end)

        return function() -- line: 256
            -- upvalues: v53 (ref)
            v53 = false
        end
    end, {})
    useEffect(function() -- line: 260
        -- upvalues: v45 (copy), v51 (copy), ContextActionService (copy)
        ContextActionService:BindActionAtPriority("GiftHistoryAppClose", function(_, p21) -- line: 262
            -- upvalues: v45 (copy)
            if p21 == Enum.UserInputState.Begin then
                v45()
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, v51[1], v51[2])

        return function() -- line: 268
            -- upvalues: ContextActionService (copy)
            return ContextActionService:UnbindAction("GiftHistoryAppClose")
        end
    end, {
        v51[1],
        v51[2]
    })
    useEffect(function() -- line: 272
        -- upvalues: sent (copy), v5 (copy), v6 (copy), v9 (copy), DeviceUtil (copy)
        local v54 = v5[sent]

        if v54.loaded or v54.loadingInitial then
            return nil
        end

        if DeviceUtil.isHoarceKat() then
            local function v55(p22) -- line: 278
                local t13 = {}

                for v56, v57 in p22 do
                    t13[v56] = v57
                end

                t13.loaded = true

                return t13
            end

            v6(function(p23) -- line: 59
                -- upvalues: v55 (copy), sent (copy)
                local t14 = {}

                for v58, v59 in p23 do
                    t14[v58] = v59
                end

                t14[sent] = v55(p23[sent])

                return t14
            end)

            return nil
        end

        v9(sent)
    end, { sent })

    local v60 = #v8.entries ~= 0
    local v61 = v8.loadingInitial and not v60
    local v62 = v8.errorMessage ~= nil and not v60
    local loaded = v8.loaded and not v8.loadingInitial and not v62 and not v60
    local t15 = {
        DisplayOrder = 1600,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t16 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.25,
            AppId = p4.AppId
        })
    }
    local v63 = #t16
    local t17 = {}
    local v64 = #t17
    local t18 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v1.X, v1.Y)
    }
    local t19 = {
        src.createElement(ScaleComponent, {
            MaximumSize = v1 * 1.25,
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v65 = #t19
    local t20 = {
        Title = "Gift History",
        AppId = p4.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        TitleIcon = ImageId.GIFTS_SOLID,
        OnClose = v47
    }
    local t21 = {}
    local v66 = #t21
    local t22 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t23 = {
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
                OnClick = v45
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
                OnChange = function(p24) -- OnChange | line: 363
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
    local _ = #t23
    local v68

    if v61 then
        v68 = src.createElement(CircularSpinner, {
            Size = UDim2.fromOffset(52, 52),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.45)
        })
    elseif v62 then
        v68 = src.createElement("Frame", {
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
                OnClick = function() -- OnClick | line: 408
                    -- upvalues: sent (copy), v8 (copy), v9 (copy)
                    return v9(sent, v8.failedCursor)
                end
            })
        })
    elseif loaded then
        v68 = src.createElement("TextLabel", {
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

        local function v71(p25, p26) -- line: 428
            -- upvalues: src (copy), GiftHistoryEntry (copy)
            return src.createElement(GiftHistoryEntry, {
                Entry = p25,
                LayoutOrder = p26 + 1
            })
        end

        local v72 = table.create(#entries)

        for v73, v74 in entries do
            local v75 = v73 - 1

            v72[v73] = src.createElement(GiftHistoryEntry, {
                Entry = v74,
                LayoutOrder = v75 + 1
            })
        end

        local t32 = {
            ScrollingFrameProps = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1)
            }
        }
        local t33 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 7)
            })
        }
        local v76 = #t33

        for v77, v78 in v72 do
            t33[v76 + v77] = v78
        end

        local v79 = #t33 + 1

        if v8.loadingInitial then
            t33[v79] = src.createFragment({
                Refreshing = src.createElement(ButtonComponent, {
                    Text = "REFRESHING",
                    Disabled = true,
                    Loading = true,
                    Size = UDim2.new(0.4, 0, 0, 34),
                    OnClick = function() -- OnClick | line: 464
                    end,
                    LayoutOrder = #v8.entries + 1
                })
            })
        elseif v8.errorMessage ~= nil then
            t33[v79] = src.createFragment({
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
                        OnClick = function() -- OnClick | line: 490
                            -- upvalues: sent (copy), v8 (copy), v9 (copy)
                            return v9(sent, v8.failedCursor)
                        end,
                        Loading = v8.loadingInitial
                    })
                })
            })
        elseif v8.nextCursor ~= nil then
            t33[v79] = src.createFragment({
                LoadMore = src.createElement(ButtonComponent, {
                    Text = "LOAD MORE (" .. tostring(#v8.entries) .. "/" .. tostring(v8.totalCount) .. ")",
                    Size = UDim2.new(0.4, 0, 0, 34),
                    OnClick = function() -- OnClick | line: 500
                        -- upvalues: sent (copy), v8 (copy), v9 (copy)
                        return v9(sent, v8.nextCursor)
                    end,
                    Disabled = v8.loadingMore,
                    Loading = v8.loadingMore,
                    LayoutOrder = #v8.entries + 1
                })
            })
        else
            t33[v79] = src.createFragment()
        end

        v68 = src.createElement(AutoCanvasScrollingFrame, t32, t33)
    end

    local t39 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 44),
        Size = UDim2.new(1, 0, 1, -44)
    }
    local t40 = {}

    t40[#t40 + 1] = v68
    t23.HistoryContent = src.createElement("Frame", t39, t40)
    t21[v66 + 1] = src.createElement("Frame", t22, t23)
    t19[v65 + 1] = src.createElement(WidgetComponent, t20, t21)
    t17[v64 + 1] = src.createElement("Frame", t18, t19)
    t16[v63 + 1] = src.createElement(SlideIn, {}, t17)

    return src.createElement("ScreenGui", t15, t16)
end

local v83 = src2.new(src)(v4)

return {
    GiftHistoryApp = src3.connect(function(_, p28) -- line: 530
        return p28
    end)(v83)
}
