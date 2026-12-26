-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, Empty, RandomUtil = out.ColorUtil, out.Countdown, out.Empty, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TournamentQueueUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-queue-util").TournamentQueueUtil

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), Countdown (copy), Empty (copy), RandomUtil (copy), KnitClient (copy), src (copy), getMapMeta (copy), getQueueMeta (copy), BedwarsImageId (copy), TournamentQueueUtil (copy)
    local _ = p2.useState
    local v2 = TournamentQueueUtil.isTournamentQueueOpen(p1.region)

    local function v3() -- line: 18
        -- upvalues: KnitClient (copy), TournamentQueueUtil (copy)
        KnitClient.Controllers.QueueController:joinQueue(TournamentQueueUtil.ActiveQueue)
    end

    local maps = getQueueMeta(TournamentQueueUtil.ActiveQueue).maps

    local function v4(p3) -- line: 23
        return p3.mapName
    end

    local v6 = table.create(#maps)

    for v7, v8 in maps do
        local _ = v7 - 1

        v6[v7] = v8.mapName
    end

    table.sort(v6)

    local function v9(p4) -- line: 35
        -- upvalues: getMapMeta (copy)
        local v10 = string.split(p4, "_")[1]
        local v11 = getMapMeta(p4)

        if v11 ~= nil then
            v11 = v11.mapImage
        end

        local v12 = if v10 == "" then v10 else v10 and v11

        return if v12 ~= "" and v12 then v11[v10] else nil
    end

    local t1 = {}
    local n1 = 0

    for v13, v14 in v6 do
        local _ = v13 - 1
        local v15 = string.split(v14, "_")[1]
        local v16 = getMapMeta(v14)

        if v16 ~= nil then
            v16 = v16.mapImage
        end

        local v17 = if v15 == "" then v15 else v15 and v16
        local v18 = if v17 ~= "" and v17 then v16[v15] else nil

        if v18 ~= nil then
            n1 += 1
            t1[n1] = v18
        end
    end

    local t2 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.4, 1)
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        LayoutOrder = 2,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromHex("6467A7")
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(0.9, 0.95),
        Position = UDim2.fromScale(0.05, 0.025)
    }
    local t7 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.01, 0)
        }))
    }
    local v19 = src.createElement("ImageLabel", {
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Image = RandomUtil.fromList(unpack(t1)),
        Size = UDim2.fromScale(1, 0.3),
        ScaleType = Enum.ScaleType.Fit
    })

    t7.MapImage = v19

    local v20 = src.createElement("TextLabel", {
        Text = "<b>Tournament BETA</b>",
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.07),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    t7.Title = v20

    local v21 = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.05),
        Text = "<b>Next Tournament (" .. TournamentQueueUtil.convertRegionToText(p1.region) .. ")</b>",
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    t7["Schedule Title"] = v21

    local v22 = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.07),
        Text = TournamentQueueUtil.getTournamentTimeRangesFormatted(p1.region),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    t7["Schedule Content"] = v22

    local v23 = src.createElement(Empty, {
        LayoutOrder = 5,
        Size = UDim2.fromScale(1, 0.09)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        }),
        ["Queue Text"] = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            ["Queue Title"] = src.createElement("TextLabel", {
                Text = "<b>Queue</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            ["Queue Content"] = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.5),
                Text = getQueueMeta(TournamentQueueUtil.ActiveQueue).title,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }),
        ["Matches Text"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.4, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            }),
            ["Matches Title"] = src.createElement("TextLabel", {
                Text = "<b>Matches</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            ["Matches Content"] = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.5),
                Text = tostring(TournamentQueueUtil.TotalMatchesForBracket),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })

    t7.QueueMatchesText = v23

    local v24 = src.createElement(Empty, {
        LayoutOrder = 6,
        Size = UDim2.fromScale(1, 0.05)
    })

    t7.Spacer1 = v24

    local v25 = src.createElement("Frame", {
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
        LayoutOrder = 7,
        Size = UDim2.fromScale(1, 0.004),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    })

    t7 = {
        MapImage = v19,
        Title = v20,
        ["Schedule Title"] = v21,
        ["Schedule Content"] = v22,
        QueueMatchesText = v23,
        Spacer1 = v24,
        t7[1],
        v25
    }
    t7.Spacer2 = src.createElement(Empty, {
        LayoutOrder = 8,
        Size = UDim2.fromScale(1, 0.03)
    })

    local _ = #t7
    local t15 = {
        LayoutOrder = 9,
        Size = UDim2.fromScale(1, 0.25)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v26 = #t16
    local v27 = not v2 and src.createElement(Countdown, {
        PreText = "Next Tournament In: ",
        EndTime = TournamentQueueUtil.getNextQueueOpenTime(p1.region),
        TextLabel = {
            TextTransparency = 0.3,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            ZIndex = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.2),
            Position = UDim2.fromScale(0.1, 0),
            AnchorPoint = Vector2.new(0, 0)
        }
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })

    if v27 then
        t16[v26 + 1] = v27
    end

    t16[#t16 + 1] = src.createElement("ImageButton", {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.65, 0.6),
        BackgroundColor3 = ColorUtil.WHITE,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 266
            -- upvalues: KnitClient (copy), TournamentQueueUtil (copy)
            KnitClient.Controllers.QueueController:joinQueue(TournamentQueueUtil.ActiveQueue)
        end,
        ZIndex = 2
    }, {
        src.createElement("UIGradient", {
            Rotation = 45,
            Color = if v2 then ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("#48a878")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("#6AC4A4"))
            }) else ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("#8D8D8D")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("#333333"))
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.04, 0)
        }),
        src.createElement("UIStroke", {
            Color = if v2 then Color3.fromHex("#63FF8F") else Color3.fromHex("#717171")
        }),
        src.createElement(Empty, {
            ZIndex = 2,
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(1, 0.75)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center"
            }),
            src.createElement("TextLabel", {
                Text = "QUEUE",
                TextScaled = true,
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(1, 0.6),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 36
                })
            })
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ImageTransparency = 0.7,
            BackgroundTransparency = 1,
            ZIndex = 2,
            Position = UDim2.fromScale(0.925, 0.5),
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.TOURNAMENT_QUEUE_ICON,
            ScaleType = Enum.ScaleType.Crop
        })
    })
    t7["Tournament Queue Button"] = src.createElement(Empty, t15, t16)
    t5.Content = src.createElement(Empty, t6, t7)
    t3.TournamentScheduleBG = src.createElement("Frame", t4, t5)

    return src.createFragment({
        ["Right Side - Tournament Schedule"] = src.createElement(Empty, t2, t3)
    })
end

return {
    TournamentTeamSchedule = src2.new(src)(v1)
}
