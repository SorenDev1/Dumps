-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty, OfflinePlayerUtil, AudioManager = out.AutoCanvasScrollingFrame, out.Empty, out.OfflinePlayerUtil, out.AudioManager
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 25
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), Empty (copy), OfflinePlayerUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = not not (RunService:IsStudio() or Players.LocalPlayer.UserId == p1.TeamLeader)
    local v3, v4 = useState(nil)
    local v5, v6 = useState({})

    if RunService:IsStudio() then
        local t1 = {}

        for v7, v8 in OfflinePlayerUtil.Dummy.oiogy do
            t1[v7] = v8
        end

        t1.InPartyWithLeader = true
        v4(t1)

        local t2 = {}

        for v9, v10 in OfflinePlayerUtil.Dummy.Midciel do
            t2[v9] = v10
        end

        t2.InPartyWithLeader = false

        local t3 = {}

        for v11, v12 in OfflinePlayerUtil.Dummy.spleenhook do
            t3[v11] = v12
        end

        t3.InPartyWithLeader = false
        v6({ t2, t3 })
    end

    useEffect(function() -- line: 50
        -- upvalues: p1 (copy), v4 (copy), OfflinePlayerUtil (copy), ClientStore (copy)
        OfflinePlayerUtil.getOfflinePlayersByUserIds({ p1.TeamLeader }):andThen(function(p3) -- line: 52
            -- upvalues: p1 (copy), v4 (copy), ClientStore (copy)
            local t4 = {}

            for v13, v14 in p3[1] do
                t4[v13] = v14
            end

            t4.InPartyWithLeader = ClientStore:getState().Party.leader.userId == p1.TeamLeader
            v4(t4)
        end)
    end, { p1.TeamLeader })
    useEffect(function() -- line: 62
        -- upvalues: p1 (copy), v6 (copy), OfflinePlayerUtil (copy), ClientStore (copy)
        if p1.TeamMembers and #p1.TeamMembers ~= 0 then
            OfflinePlayerUtil.getOfflinePlayersByUserIds(p1.TeamMembers):andThen(function(p4) -- line: 64
                -- upvalues: v6 (copy), ClientStore (copy)
                local function v15(p5) -- line: 66
                    -- upvalues: ClientStore (copy)
                    local t5 = {}

                    for v16, v17 in p5 do
                        t5[v16] = v17
                    end

                    local leaderPartyMembers = ClientStore:getState().Tournament.leaderPartyMembers
                    local userId = p5.userId

                    t5.InPartyWithLeader = table.find(leaderPartyMembers, userId) ~= nil

                    return t5
                end

                local v18 = table.create(#p4)

                for v19, v20 in p4 do
                    v18[v19] = v15(v20, v19 - 1, p4)
                end

                v6(v18)
            end)
        end
    end, { p1.TeamMembers })

    local function v21(p6, p7) -- line: 88
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Kick " .. p6 .. "?",
            Body = "Are you sure you want to kick " .. p6 .. " from your tournament team? They cannot rejoin this team without a new invitation.",
            PrimaryBtnProps = {
                Text = "Kick Member",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.Gray
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 101
                -- upvalues: p7 (copy), p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if ({ KnitClient.Controllers.TournamentTeamController:requestKickTournamentTeamMember(p1.TeamId, p7):await() })[1] then
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 110
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v23(p9, p10, p11) -- line: 115
        -- upvalues: v21 (copy), v2 (copy), Flamework (copy), Empty (copy), src (copy), Players (copy), BedwarsImageId (copy)
        local v24, v25

        if not v2 or p9.InPartyWithLeader then
            v25 = "IN PARTY"
            v24 = "CFB15A"
        else
            v25 = "NOT IN PARTY"
            v24 = "A86464"
        end

        local t7 = {
            ZIndex = 3,
            Size = UDim2.fromScale(0.74, 0.17),
            LayoutOrder = p10
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.015, 0)
            })
        }
        local v26 = #t8
        local v27 = not p11

        if v27 then
            v27 = v2

            if v2 then
                v27 = src.createFragment({
                    KickMember = src.createElement("ImageButton", {
                        Image = BedwarsImageId.KICK_MEMBER_ICON,
                        ImageColor3 = Color3.fromHex("DE4A4A"),
                        ImageTransparency = 0,
                        Size = UDim2.fromScale(0.55, 0.6),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        LayoutOrder = 2,
                        ScaleType = Enum.ScaleType.Fit,
                        SizeConstraint = Enum.SizeConstraint.RelativeYY,
                        [src.Event.Activated] = function() -- line: 152
                            -- upvalues: p9 (copy), v21 (copy)
                            v21(p9.name, p9.userId)
                        end
                    })
                })
            end
        end

        if v27 then
            t8[v26 + 1] = v27
        end

        local _ = #t8
        local t11 = {
            BorderSizePixel = 0,
            ZIndex = 3,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }
        local t12 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.45, 0)
            }),
            src.createElement("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHex("6467A7")),
                    ColorSequenceKeypoint.new(0.38, Color3.fromHex("6467A7")),
                    ColorSequenceKeypoint.new(1, Color3.fromHex(v24))
                })
            })
        }
        local v28 = #t12
        local t13 = {
            Size = UDim2.fromScale(0.95, 1),
            Position = UDim2.fromScale(0.025, 0)
        }
        local t14 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0.03, 0)
            })
        }
        local v29 = #t14
        local t15 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.1, 1)
        }
        local t16 = {}
        local v30 = #t16
        local v31 = p11 and src.createFragment({
            LeaderCrownIcon = src.createElement("ImageLabel", {
                Rotation = -15,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 4,
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(-0.2, -0.15),
                Image = BedwarsImageId.LEADER_CROWN_ICON,
                ImageColor3 = Color3.fromHex("#FFA800"),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY
            })
        })

        if v31 then
            t16[v30 + 1] = v31
        end

        local _ = #t16

        t16.MemberImage = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 1),
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p9.userId) .. "&w=150&h=150",
            ScaleType = Enum.ScaleType.Fit
        })
        t14["Member Image and Name"] = src.createElement(Empty, t15, t16)
        t14["Member Name and Status"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.6, 0.95)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.01, 0)
            }),
            ["Member Name"] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                LayoutOrder = 2,
                ZIndex = 3,
                BorderSizePixel = 0,
                Text = "<b>" .. p9.name .. "</b>",
                Size = UDim2.fromScale(1, 0.6),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Left
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24
                })
            }),
            ["Member Status"] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                LayoutOrder = 2,
                ZIndex = 3,
                BorderSizePixel = 0,
                Text = v25,
                Size = UDim2.fromScale(1, 0.4),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Left
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 20
                })
            })
        })

        local v32

        if v25 == "NOT IN PARTY" then
            v32 = v2

            if v2 then
                v32 = src.createFragment({
                    ["Add to Party Button"] = src.createElement("TextButton", {
                        Text = "<b>ADD TO PARTY</b>",
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.fromScale(0.23, 0.7),
                        BackgroundColor3 = Color3.fromHex("8C90F1"),
                        BorderSizePixel = 0,
                        LayoutOrder = 3,
                        ZIndex = 4,
                        RichText = true,
                        [src.Event.Activated] = function() -- line: 278
                            -- upvalues: p9 (copy), Flamework (copy), Players (copy)
                            local PlayerByUserId = Players:GetPlayerByUserId(p9.userId)

                            if PlayerByUserId then
                                Flamework.resolveDependency("@easy-games/lobby:client/controllers/party-controller@PartyController"):invitePlayer(PlayerByUserId)
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                                    message = "Invited " .. p9.name .. " to your party."
                                })
                            end
                        end
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.5, 0)
                        })
                    })
                })
            end
        else
            v32 = false
        end

        if v32 then
            t14[v29 + 1] = v32
        end

        t12[v28 + 1] = src.createElement(Empty, t13, t14)
        t8[p9.userId] = src.createElement("Frame", t11, t12)

        return src.createFragment({
            [p9.userId] = src.createElement(Empty, t7, t8)
        })
    end

    local t22 = {
        ZIndex = 3,
        LayoutOrder = 4,
        Size = UDim2.fromScale(0.95, 0.55),
        Position = UDim2.fromScale(0.025, 0)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.03, 0)
        }),
        ["Section Title"] = src.createElement("TextLabel", {
            Text = "<b>TEAM MEMBERS</b>",
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            LayoutOrder = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 0.06),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Left
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })
    }
    local v33 = #t23
    local t24 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t25 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.03, 0)
        })
    }
    local _ = #t25
    local t26 = {
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.fromScale(1, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y
        }
    }
    local t27 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v34 = #t27
    local v35 = v3 and v23(v3, 0, true)

    if v35 then
        t27[v34 + 1] = v35
    end

    local v36 = #t27
    local v37 = table.create(#v5)

    for v38, v39 in v5 do
        v37[v38] = v23(v39, v38 - 1 + 1)
    end

    for v40, v41 in v37 do
        t27[v36 + v40] = v41
    end

    t25.MembersList = src.createElement(AutoCanvasScrollingFrame, t26, t27)
    t23[v33 + 1] = src.createElement(Empty, t24, t25)

    return src.createFragment({
        ["Team Members"] = src.createElement(Empty, t22, t23)
    })
end

return {
    TournamentTeamMembers = src2.new(src)(v1)
}
