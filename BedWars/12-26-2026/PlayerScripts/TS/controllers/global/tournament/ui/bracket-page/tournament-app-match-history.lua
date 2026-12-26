-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local RegionValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").RegionValues
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TournamentQueueUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-queue-util").TournamentQueueUtil
local TournamentTeamUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-team-util").TournamentTeamUtil
local TournamentAppMatchPanel = RuntimeLib.import(script, script.Parent, "tournament-app-match-panel").TournamentAppMatchPanel

local function v1(p1, p2) -- line: 14
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), KnitClient (copy), RegionValues (copy), src (copy), ClientStore (copy), EmoteMeta (copy), EmoteType (copy), TournamentQueueUtil (copy), TournamentTeamUtil (copy), TournamentAppMatchPanel (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4, v5 = useState(false)
    local v6, v7 = useState({})
    local myTeamDivision, myTeamRegion, myTeamIcon = ClientStore:getState().Tournament.myTeamDivision, ClientStore:getState().Tournament.myTeamRegion, ClientStore:getState().Tournament.myTeamIcon
    local v8 = myTeamIcon or EmoteType.AGNI_ANGRY
    local myTeamName = ClientStore:getState().Tournament.myTeamName
    local v9 = if myTeamName == "" or not myTeamName then "" else TournamentTeamUtil.convertNameToTag(myTeamName)
    local v10 = if myTeamDivision then TournamentTeamUtil.convertDivisionToText(myTeamDivision) else ""
    local v11 = (if myTeamRegion then TournamentQueueUtil.convertRegionToText(myTeamRegion) else "") .. " Tournament Division - " .. v10

    if not p1.inATeam then
        v11 = "Tournament"
    end

    local v12 = TournamentQueueUtil.getFormattedTournamentDate(myTeamRegion or RegionValues.NA)

    useEffect(function() -- line: 39
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), RuntimeLib (copy), KnitClient (copy), ClientStore (copy)
        if not p1.inATeam then
            v3(false)
        end

        RuntimeLib.async(function() -- line: 43
            -- upvalues: v3 (copy), v5 (copy), v7 (copy), KnitClient (copy), ClientStore (copy)
            local myTeamId = ClientStore:getState().Tournament.myTeamId

            if myTeamId == "" or not myTeamId then
                return nil
            end

            local t1 = { KnitClient.Controllers.TournamentTeamController:requestTournamentTeamData(myTeamId):await() }

            if t1[1] and t1[2] then
                v7(t1[2].matches)
                v3(false)
            elseif t1[2] == nil then
                v5(true)
                v3(false)
            end
        end)()
    end, {})

    local v13 = #v6 > 0
    local t2 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1),
        BackgroundColor3 = Color3.fromHex("403E74")
    }
    local t3 = {
        TeamIconBackground = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ImageTransparency = 0.96,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            Image = if myTeamIcon then EmoteMeta[myTeamIcon].image else EmoteMeta[EmoteType.AFK_TEAMMATE].image,
            ScaleType = Enum.ScaleType.Crop
        }),
        Gradient = src.createElement("UIGradient", {
            Rotation = 60,
            Transparency = NumberSequence.new(0.6, 1),
            Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromHex("585497"))
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        DivisionInformation = src.createElement("Frame", {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.9, 0.18),
            Position = UDim2.fromScale(0.03, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 2)
            }),
            MatchHistoryTitle = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                Text = "<b>Match History</b>",
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.9, 0.35),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            DivisionName = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                TextTransparency = 0.3,
                Size = UDim2.fromScale(0.9, 0.2),
                Text = "<b>" .. v11 .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }),
            ["Tournament Date"] = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                Font = "Roboto",
                TextTransparency = 0.3,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.9, 0.15),
                Text = "<b>" .. v12 .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        }),
        Line = src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.18),
            Size = UDim2.fromScale(0.85, 0.003),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local _ = #t3
    local t7 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.94, 0.78),
        Position = UDim2.fromScale(0.03, 0.2)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v14 = #t8
    local v15 = v2 and src.createFragment({
        Loading = src.createElement("Frame", {
            LayoutOrder = 1,
            BorderSizePixel = 0,
            BackgroundTransparency = 0.8,
            Size = UDim2.fromScale(1, 0.15),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 2)
            }),
            NoMatchesText = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                Text = "<b>Loading Match Data</b>",
                Font = "Roboto",
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                TextTransparency = 0.2,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 0.2),
                TextColor3 = ColorUtil.WHITE
            })
        })
    })

    if v15 then
        t8[v14 + 1] = v15
    end

    local v16 = #t8
    local v17 = not p1.inATeam

    v17 = v17 and src.createFragment({
        Loading = src.createElement("Frame", {
            LayoutOrder = 1,
            BorderSizePixel = 0,
            BackgroundTransparency = 0.8,
            Size = UDim2.fromScale(1, 0.15),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 2)
            }),
            NoTeamText = src.createElement("TextLabel", {
                RichText = true,
                TextScaled = true,
                Text = "<b>No Matches To Display\n- Join Or Create A Team -</b>",
                Font = "Roboto",
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                TextTransparency = 0.2,
                LayoutOrder = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 0.4),
                TextColor3 = ColorUtil.WHITE
            })
        })
    })

    if v17 then
        t8[v16 + 1] = v17
    end

    local v18 = #t8
    local v19 = v13 and not v2

    if v19 then
        v19 = table.create(#v6)

        for v21, v22 in v6 do
            local v23 = v21 - 1

            v19[v21] = src.createElement(TournamentAppMatchPanel, {
                LayoutOrder = v23,
                WonMatch = v22.won,
                team1Icon = v8,
                team1Tag = v9,
                tournamentMatch = v22
            })
        end
    end

    if v19 then
        for v24, v25 in v19 do
            t8[v18 + v24] = v25
        end
    end

    local v26 = #t8
    local v27 = not v13

    if v27 then
        v27 = not v2

        if v27 then
            v27 = p1.inATeam

            if v27 then
                v27 = not v4
                v27 = v27 and src.createFragment({
                    NoMatches = src.createElement("Frame", {
                        LayoutOrder = 1,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.8,
                        Size = UDim2.fromScale(1, 0.15),
                        BackgroundColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0, 2)
                        }),
                        NoMatchesText = src.createElement("TextLabel", {
                            RichText = true,
                            TextScaled = true,
                            Text = "<b>No Matches To Display</b>",
                            Font = "Roboto",
                            TextXAlignment = "Center",
                            TextYAlignment = "Center",
                            BackgroundTransparency = 1,
                            TextTransparency = 0.2,
                            LayoutOrder = 1,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(1, 0.2),
                            TextColor3 = ColorUtil.WHITE
                        })
                    })
                })
            end
        end
    end

    if v27 then
        t8[v26 + 1] = v27
    end

    local v28 = #t8

    if v4 then
        v4 = p1.inATeam
        v4 = v4 and src.createFragment({
            NoMatches = src.createElement("Frame", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 0.8,
                Size = UDim2.fromScale(1, 0.15),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 2)
                }),
                NoMatchesText = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    Text = "<b>No Matches To Display</b>",
                    Font = "Roboto",
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    TextTransparency = 0.2,
                    LayoutOrder = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 0.2),
                    TextColor3 = ColorUtil.WHITE
                })
            })
        })
    end

    if v4 then
        t8[v28 + 1] = v4
    end

    t3.MatchHistory = src.createElement("Frame", t7, t8)

    return src.createFragment({
        ["Left Side - Match History"] = src.createElement("Frame", t2, t3)
    })
end

return {
    TournamentAppMatchHistory = src2.new(src)(v1)
}
