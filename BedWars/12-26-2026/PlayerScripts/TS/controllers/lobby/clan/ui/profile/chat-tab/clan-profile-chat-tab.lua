-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CalcTotalUIScale, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.CalcTotalUIScale, out.ColorUtil, out.DeviceUtil
local Empty, GetUIScaleAncestors, PlayerRender, TextInputComponent = out.Empty, out.GetUIScaleAncestors, out.PlayerRender, out.TextInputComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanChatHoarcekatMessages = RuntimeLib.import(script, script.Parent, "clan-chat-hoarcekat-messages").ClanChatHoarcekatMessages

local function v1(_, p2) -- line: 21
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), CalcTotalUIScale (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), PlayerRender (copy), TextInputComponent (copy), src (copy), ClientStore (copy), ClanMemberRank (copy), ClanUtil (copy), Theme (copy), ClanProfilePageLayout (copy), ClanChatHoarcekatMessages (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4, v5 = useState({})
    local v6, v7 = useState("")
    local v8 = src.createRef()
    local v9 = src.createRef()

    useEffect(function() -- line: 29
        -- upvalues: v3 (copy), v5 (copy), v8 (copy), v9 (copy), Flamework (copy), CalcTotalUIScale (copy), DeviceUtil (copy), GetUIScaleAncestors (copy), ClanChatHoarcekatMessages (copy)
        if DeviceUtil.isHoarceKat() then
            v5(ClanChatHoarcekatMessages)

            return nil
        end

        local v10 = v8:getValue()
        local v11 = v9:getValue()

        if not v10 or not v11 then
            return nil
        end

        task.spawn(function() -- line: 41
            -- upvalues: v5 (copy), Flamework (copy)
            local v12 = Flamework.resolveDependency("client/controllers/lobby/clan/ui/profile/chat-tab/clan-chat-controller@ClanChatController"):getClanChatMessages()

            if v12 then
                v5(v12)
            end
        end)

        local function v13() -- line: 47
            -- upvalues: v10 (copy), v3 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
            local v15 = CalcTotalUIScale((GetUIScaleAncestors(v10)))

            if math.abs((v10.AbsoluteCanvasSize.Y - v10.AbsoluteSize.Y) / v15 - v10.CanvasPosition.Y / v15) < 1 then
                v3(true)
            else
                v3(false)
            end
        end

        local connection = Flamework.resolveDependency("client/controllers/lobby/clan/ui/profile/chat-tab/clan-chat-controller@ClanChatController"):clanChatFetchedEvent():Connect(function(p3) -- line: 62
            -- upvalues: v13 (copy), v5 (copy)
            if not p3 or #p3 == 0 then
                return nil
            end

            v13()
            v5(p3)
        end)
        local connection2 = Flamework.resolveDependency("client/controllers/lobby/clan/ui/profile/chat-tab/clan-chat-controller@ClanChatController"):clanChatNewMessageEvent():Connect(function(_) -- line: 70
            -- upvalues: v13 (copy), v5 (copy)
            v13()
            v5(function(p5) -- line: 73
                return p5
            end)
        end)

        return function() -- line: 77
            -- upvalues: connection (copy), connection2 (copy)
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})

    local function v17(p6) -- line: 82
        -- upvalues: v6 (copy), v7 (copy), Flamework (copy)
        local v18 = Flamework.resolveDependency("client/controllers/lobby/clan/ui/profile/chat-tab/clan-chat-controller@ClanChatController"):sendMessage(p6)

        if if v18 == nil then v18 else v18.success then
            if v6 ~= "" then
                v7("")
            end
        else
            if v18 ~= nil then
                v18 = v18.errorMessage
            end

            if v18 == nil then
                v18 = "Your message could not be sent. Please try again."
            end

            v7(v18)
        end
    end

    local t1 = {
        Title = "CLAN CHAT",
        PaddingBottom = true
    }
    local t2 = {}
    local v19 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v20 = #t4

    if v4 ~= nil then
        local function v21(p7) -- line: 121
            -- upvalues: ColorUtil (copy), Empty (copy), PlayerRender (copy), src (copy), ClientStore (copy), ClanMemberRank (copy), ClanUtil (copy)
            local v22 = not p7

            if not v22 then
                local v23 = if p7 == nil then p7 else p7.message

                if v23 == "" then
                    v23 = false
                end

                v22 = not v23
            end

            if v22 then
                return nil
            end

            local myClan = ClientStore:getState().Clans.myClan

            if myClan ~= nil then
                myClan = myClan.members[tostring(p7.userId)]

                if myClan ~= nil then
                    myClan = myClan.rank
                end
            end

            local t5 = {
                AutomaticSize = "Y",
                Size = UDim2.new(1, 0, 0, 32)
            }
            local t6 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Top",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 10)
                }),
                MessageUserAvatar = src.createElement(PlayerRender, {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 24, 0, 24),
                    PlayerUserId = p7.userId
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                })
            }
            local _ = #t6
            local t7 = {
                AutomaticSize = "Y",
                LayoutOrder = 2,
                Size = UDim2.new(0.8, 0, 0, 32)
            }
            local t8 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Top",
                    SortOrder = "LayoutOrder"
                }),
                MessageHeader = src.createElement(Empty, {
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 16)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        HorizontalAlignment = "Left",
                        VerticalAlignment = "Bottom",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0, 3)
                    }),
                    SenderName = src.createElement("TextLabel", {
                        AutomaticSize = "X",
                        TextXAlignment = "Left",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(0, 1),
                        Text = p7.displayName,
                        TextColor3 = ColorUtil.WHITE,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 16
                        })
                    }),
                    TimeSent = src.createElement("TextLabel", {
                        TextXAlignment = "Left",
                        TextScaled = true,
                        TextTransparency = 0.3,
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Size = UDim2.fromScale(0.5, 1),
                        Text = DateTime.fromUnixTimestamp(p7.time):FormatLocalTime("L LT", "en-us"),
                        TextColor3 = ColorUtil.WHITE,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 14
                        })
                    })
                })
            }
            local v24 = #t8
            local v25 = myClan ~= nil and src.createFragment({
                ClanRank = src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    TextXAlignment = "Left",
                    TextYAlignment = "Top",
                    TextScaled = true,
                    TextTransparency = 0.3,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0),
                    Text = string.upper((tostring(ClanMemberRank[myClan]))),
                    TextColor3 = ClanUtil.getClanMemberRankColor(myClan) or ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 12
                    })
                })
            })

            if v25 then
                t8[v24 + 1] = v25
            end

            local _ = #t8

            t8.MessageText = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 0),
                Text = p7.message,
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            })
            t6.MessageWrapper = src.createElement(Empty, t7, t8)

            return src.createFragment({
                MessageContainer = src.createElement(Empty, t5, t6)
            })
        end

        local t13 = {}
        local n1 = 0

        for v27, v28 in v4 do
            local v29 = v21(v28, v27 - 1, v4)

            if v29 ~= nil then
                n1 += 1
                t13[n1] = v29
            end
        end

        v4 = t13
    end

    local t14 = {
        AdditionalSpace = 6,
        ScrollingFrameRef = v8,
        ScrollingFrameProps = {
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.9, -10)
        },
        OnCalc = function(p8) -- OnCalc | line: 288
            -- upvalues: v2 (copy)
            if v2 then
                p8.CanvasPosition = Vector2.new(0, p8.AbsoluteCanvasSize.Y)
            end
        end
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 6),
            [src.Ref] = v9
        })
    }
    local v30 = #t15

    for v31, v32 in v4 do
        t15[v30 + v31] = v32
    end

    t4[v20 + 1] = src.createElement(AutoCanvasScrollingFrame, t14, t15)
    t4[v20 + 2] = src.createElement(TextInputComponent, {
        ClearTextOnEnter = true,
        MaxCharacters = 60,
        OnEnter = function(p9) -- OnEnter | line: 307
            -- upvalues: v17 (copy)
            v17(p9)
        end,
        TextBox = {
            PlaceholderText = "Send a message",
            LayoutOrder = 2,
            ClearTextOnFocus = false,
            Size = UDim2.fromScale(1, 0.1),
            TextXAlignment = Enum.TextXAlignment.Left
        }
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    })
    t2[v19 + 1] = src.createElement(Empty, t3, t4)

    local v34 = v6 ~= "" and src.createFragment({
        ErrorMessage = src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Left",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Position = UDim2.fromScale(0, 1.01),
            Size = UDim2.new(1, 0, 0, 16),
            Text = v6,
            TextColor3 = Theme.mcRed
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    })

    if v34 then
        t2[v19 + 2] = v34
    end

    return src.createElement(ClanProfilePageLayout, t1, t2)
end

return {
    ClanProfileChatTab = src2.new(src)(v1)
}
