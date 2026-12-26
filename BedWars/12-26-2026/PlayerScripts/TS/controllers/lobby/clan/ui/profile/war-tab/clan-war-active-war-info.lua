-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, Empty = out.ColorUtil, out.Countdown, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanWarActiveBanner = RuntimeLib.import(script, script.Parent, "clan-war-active-banner").ClanWarActiveBanner
local PillCounter = RuntimeLib.import(script, script.Parent, "pill-counter").PillCounter
local PillText = RuntimeLib.import(script, script.Parent, "pill-text").PillText

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Countdown (copy), Empty (copy), KnitClient (copy), src (copy), ClanWarUtils (copy), BedwarsImageId (copy), default (copy), Theme (copy), ClanWarActiveBanner (copy), PillCounter (copy), PillText (copy)
    local _ = p2.useState
    local v2 = if p1.ActiveClanWar then ClanWarUtils.getDivisionMultipliers(p1.ActiveClanWar.division).matchScore else 1

    local function v3() -- line: 20
        -- upvalues: default (copy)
        default.Client:GetNamespace("Clans"):Get("GoToClanHQ"):SendToServer()
    end

    local function v4() -- line: 23
        -- upvalues: KnitClient (copy), ClanWarUtils (copy)
        KnitClient.Controllers.QueueController:joinQueue(ClanWarUtils.activeQueue)
    end

    local function v5(p3) -- line: 26
        -- upvalues: ColorUtil (copy), src (copy), Theme (copy)
        local t1 = {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.15),
            BackgroundColor3 = Theme.backgroundTertiary
        }
        local LayoutOrder = p3.LayoutOrder

        t1.LayoutOrder = if LayoutOrder == nil then 5 else LayoutOrder

        return src.createElement("Frame", t1, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            }),
            Label = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromScale(0.7, 0.7),
                Text = p3.Label,
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            Value = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                TextXAlignment = "Right",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                Size = UDim2.fromScale(0.3, 0.7),
                Text = tostring(p3.Value),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    end

    local function v6(p4) -- line: 84
        -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
        return src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 20)
        }, {
            Left = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.3, 1),
                BackgroundColor3 = ColorUtil.hexColor(8948973)
            }, {
                src.createElement("TextLabel", {
                    TextScaled = true,
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = string.upper(p4.LeftText),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                })
            }),
            Right = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.7, 1),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("TextLabel", {
                    TextScaled = true,
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    Text = p4.RightText,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = Theme.textPrimary
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                })
            })
        })
    end

    local v7 = ClanWarUtils.isClanWarsQueueLive()
    local t4 = {}
    local _ = #t4
    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.85)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local _ = #t6
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(ClanWarActiveBanner)
    }
    local v8 = #t8
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.52)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.02, 0)
        })
    }
    local _ = #t10
    local t11 = {
        Size = UDim2.fromScale(1, 0.6)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            Padding = UDim.new(0.02, 0)
        })
    }
    local _ = #t12
    local v9 = ClanWarUtils.getClanWarUTCTimeRanges()

    local function v10(p5) -- line: 187
        -- upvalues: v6 (copy), src (copy)
        local v11 = p5[1]
        local v12 = p5[2]

        return src.createElement(v6, {
            LeftText = os.date("%x", v11),
            RightText = os.date("%I:%M %p", v11) .. " - " .. os.date("%I:%M %p", v12)
        })
    end

    local v14 = table.create(#v9)

    for v15, v16 in v9 do
        v14[v15] = v10(v16, v15 - 1, v9)
    end

    local t13 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 0.49)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        }),
        SectionTitle = src.createElement("TextLabel", {
            Text = "TIME SLOTS",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 18),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local v17 = #t14

    for v18, v19 in v14 do
        t14[v17 + v18] = v19
    end

    t12.TimeSlotsTableContainer = src.createElement(Empty, t13, t14)
    t12.ScoreGuideTableContainer = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 0.49)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        }),
        SectionTitle = src.createElement("TextLabel", {
            Text = "SCORE GUIDE",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 18),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 20)
        }, {
            src.createElement(v6, {
                LeftText = "Win",
                RightText = "+" .. tostring(150 * v2)
            })
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 20)
        }, {
            src.createElement(v6, {
                LeftText = "Loss",
                RightText = "+" .. tostring(30 * v2)
            })
        })
    })
    t10.TableRow = src.createElement(Empty, t11, t12)
    t10.TableRow2 = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.36)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            Padding = UDim.new(0.02, 0)
        }),
        ScoreGuideTableContainer = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.5, 0.49)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            SectionTitle = src.createElement("TextLabel", {
                Text = "MISSIONS SCORE GUIDE",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 18),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 20)
            }, {
                src.createElement(v6, {
                    LeftText = "ALL MISSIONS",
                    RightText = "+20"
                })
            })
        }),
        ScoreGuideTableContainer2 = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.5, 0.49)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            SectionTitle = src.createElement("TextLabel", {
                Text = "War Crystals Guide",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 18),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 20)
            }, {
                src.createElement(v6, {
                    LeftText = "Clan War Crystals",
                    RightText = "War Points * 10"
                })
            })
        })
    })
    t8.TableList = src.createElement(Empty, t9, t10)

    local t32 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.2)
    }
    local t33 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.04, 0)
        }),
        src.createElement("ImageButton", {
            Size = UDim2.fromScale(0.48, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            BorderSizePixel = 0,
            [src.Event.Activated] = function() -- line: 363
                -- upvalues: default (copy)
                default.Client:GetNamespace("Clans"):Get("GoToClanHQ"):SendToServer()
            end,
            LayoutOrder = 1
        }, {
            src.createElement("UIGradient", {
                Rotation = 45,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHex("#33355E")),
                    ColorSequenceKeypoint.new(1, Color3.fromHex("#6165B3"))
                })
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIStroke", {
                Color = Color3.fromHex("#585BA3")
            }),
            src.createElement(Empty, {
                Position = UDim2.fromScale(0.1, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.fromScale(0.5, 0.75)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center"
                }),
                src.createElement("TextLabel", {
                    Text = "GO TO CLAN HQ",
                    TextScaled = true,
                    TextXAlignment = "Left",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.6),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                })
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ImageTransparency = 0.7,
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.925, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.ANNIVERSARY_BALLOON_LOBBY_GADGET,
                ScaleType = Enum.ScaleType.Crop
            })
        })
    }
    local v26 = #t33
    local t34 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.48, 1)
    }
    local t35 = {}
    local v27 = #t35
    local v28 = not v7 and src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 0.6),
        Position = UDim2.fromScale(0, -0.35),
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.fromHex("#2B2B2B")
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement(Countdown, {
            PreText = "OPENS IN: ",
            EndTime = ClanWarUtils.getNextQueueOpenTime(),
            TextLabel = {
                TextTransparency = 0.3,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                ZIndex = 1,
                Size = UDim2.fromScale(1, 0.7),
                Position = UDim2.fromScale(0.1, -0.1),
                AnchorPoint = Vector2.new(0, 0)
            }
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    if v28 then
        t35[v27 + 1] = v28
    end

    t35[#t35 + 1] = src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 459
            -- upvalues: KnitClient (copy), ClanWarUtils (copy)
            KnitClient.Controllers.QueueController:joinQueue(ClanWarUtils.activeQueue)
        end,
        ZIndex = 2
    }, {
        src.createElement("UIGradient", {
            Rotation = 45,
            Color = if v7 then ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("#48a878")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("#6AC4A4"))
            }) else ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("#8D8D8D")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("#333333"))
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIStroke", {
            Color = if v7 then Color3.fromHex("#63FF8F") else Color3.fromHex("#717171")
        }),
        src.createElement(Empty, {
            ZIndex = 2,
            Position = UDim2.fromScale(0.1, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(0.5, 0.75)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center"
            }),
            src.createElement("TextLabel", {
                Text = "QUEUE FOR CLAN WAR",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(1, 0.6),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = if v7 then Color3.fromHex("#63FF8F") else ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24
                })
            }),
            src.createElement("TextLabel", {
                Text = "4v4",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(1, 0.4),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ImageTransparency = 0.7,
            BackgroundTransparency = 1,
            ZIndex = 3,
            Position = UDim2.fromScale(0.925, 0.5),
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.NOOB_RAGEBLADE,
            ScaleType = Enum.ScaleType.Crop
        })
    })
    t33[v26 + 1] = src.createElement(Empty, t34, t35)
    t8[v8 + 1] = src.createElement(Empty, t32, t33)
    t6.Left = src.createElement(Empty, t7, t8)

    local t41 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.37, 1)
    }
    local t42 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local _ = #t42
    local t43 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.22),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t44 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.075, 0),
            PaddingBottom = UDim.new(0.075, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v34 = #t44
    local t45 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.45, 1)
    }
    local t46 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        Title = src.createElement("TextLabel", {
            Text = "MATCHES PLAYED",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.25),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local v35 = #t46
    local t47 = {
        Icon = BedwarsImageId.BATTLE_ICON
    }
    local ActiveClanWar = p1.ActiveClanWar

    if ActiveClanWar ~= nil then
        ActiveClanWar = #ActiveClanWar.matches
    end

    if ActiveClanWar == nil then
        ActiveClanWar = 0
    end

    t47.Text = "<b>" .. tostring(ActiveClanWar) .. " / " .. tostring(ClanWarUtils.maxMatchesPerClan) .. "</b>"
    t47.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0.9, 0, 0, 25)
    }
    t47.Tooltip = "The total matches counts for the whole clan"
    t46[v35 + 1] = src.createElement(PillText, t47)
    t44[v34 + 1] = src.createElement(Empty, t45, t46)

    local t48 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.45, 1)
    }
    local t49 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        DivisionTitle = src.createElement("TextLabel", {
            Text = "DIVISION",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.25),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local v37 = #t49
    local t50 = {
        Icon = BedwarsImageId.CLAN_CASTLE_ICON
    }
    local ActiveClanWar2 = p1.ActiveClanWar

    if ActiveClanWar2 ~= nil then
        ActiveClanWar2 = ActiveClanWar2.division
    end

    if ActiveClanWar2 == nil then
        ActiveClanWar2 = ""
    end

    t50.Text = "<b>" .. tostring(ActiveClanWar2) .. "</b>"
    t50.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0.9, 0, 0, 25)
    }
    t50.Tooltip = "Clan War Division determines your clan war matchmaking"
    t49[v37 + 1] = src.createElement(PillText, t50)
    t44[v34 + 2] = src.createElement(Empty, t48, t49)
    t42.MatchesPlayedInfo = src.createElement("Frame", t43, t44)

    local t51 = {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.75),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t52 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t52
    local t53 = {
        Size = UDim2.fromScale(1, 0.7)
    }
    local t54 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.035, 0),
            PaddingBottom = UDim.new(0.035, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        }),
        SectionTitle = src.createElement("TextLabel", {
            Text = "CLAN STATS",
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.1),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local v38 = #t54
    local t55 = {
        Label = "Wins"
    }
    local ActiveClanWar3 = p1.ActiveClanWar

    if ActiveClanWar3 ~= nil then
        ActiveClanWar3 = ActiveClanWar3.stats.generic.wins
    end

    t55.Value = if ActiveClanWar3 == nil then 0 else ActiveClanWar3
    t54[v38 + 1] = src.createElement(v5, t55)

    local t56 = {
        Label = "Losses"
    }
    local ActiveClanWar4 = p1.ActiveClanWar

    if ActiveClanWar4 ~= nil then
        ActiveClanWar4 = ActiveClanWar4.stats.generic.losses
    end

    t56.Value = if ActiveClanWar4 == nil then 0 else ActiveClanWar4
    t54[v38 + 2] = src.createElement(v5, t56)
    t52.StatInfo = src.createElement(Empty, t53, t54)

    local t57 = {
        BorderSizePixel = 0,
        ImageTransparency = 0.95,
        Size = UDim2.fromScale(1, 0.35),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        BackgroundColor3 = Theme.backgroundTertiaryCard,
        Image = BedwarsImageId.TROPHY_ICON,
        ScaleType = Enum.ScaleType.Crop,
        TileSize = UDim2.fromOffset(30, 30)
    }
    local t58 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        SectionTitle = src.createElement("TextLabel", {
            Text = "CLAN WAR POINTS",
            TextScaled = true,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.3),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v39 = #t58
    local t59 = {
        Icon = BedwarsImageId.TROPHY_ICON
    }
    local ActiveClanWar5 = p1.ActiveClanWar

    if ActiveClanWar5 ~= nil then
        ActiveClanWar5 = ActiveClanWar5.score
    end

    t59.Amount = if ActiveClanWar5 == nil then 0 else ActiveClanWar5
    t59.Tooltip = "Clan War Points"
    t59.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0.6, 0, 0, 25)
    }
    t58[v39 + 1] = src.createElement(PillCounter, t59)
    t52.ClanWarScoreContainer = src.createElement("ImageLabel", t57, t58)
    t42.StatContainer = src.createElement("Frame", t51, t52)
    t6.Right = src.createElement(Empty, t41, t42)
    t4.WAR_INFO = src.createFragment({
        WAR_INFO = src.createElement(Empty, t5, t6)
    })

    return src.createFragment(t4)
end

return {
    ClanWarActiveWarInfo = src2.new(src)(v1)
}
