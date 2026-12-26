-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, OfflinePlayerUtil, AudioManager, UILayers = out.Empty, out.OfflinePlayerUtil, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TournamentTeamUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-team-util").TournamentTeamUtil

local function v1(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), Empty (copy), OfflinePlayerUtil (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), TweenService (copy), BedwarsAppIds (copy), BedwarsImageId (copy), EmoteMeta (copy), GameSound (copy), Theme (copy), TournamentTeamUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)

    local function v4(p3) -- line: 25
        -- upvalues: Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Delete invite to " .. p3.teamName .. "?",
            Body = "Are you sure you want to delete your invitation to the Tournament Team \"" .. p3.teamName .. "\"?",
            PrimaryBtnProps = {
                Text = "Delete Invite",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.Gray
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 40
                -- upvalues: p3 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if ({ KnitClient.Controllers.TournamentTeamController:declineTournamentTeamInvitation(p3.teamId):await() })[1] then
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 49
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v6(p5) -- line: 54
        -- upvalues: Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Accept invite to " .. p5.teamName .. "?",
            Body = "Are you sure you want to accept the invitation to the Tournament Team \"" .. p5.teamName .. "\"?",
            PrimaryBtnProps = {
                Text = "Accept Invite",
                BackgroundColor3 = Theme.backgroundSuccess
            },
            SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.Gray
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 68
                -- upvalues: p5 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if ({ KnitClient.Controllers.TournamentTeamController:acceptTournamentTeamInvitation(p5.teamId):await() })[1] then
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 77
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    useEffect(function() -- line: 82
        -- upvalues: p1 (copy), v3 (copy), OfflinePlayerUtil (copy)
        OfflinePlayerUtil.getOfflinePlayersByUserIds({ p1.Invite.invitingPlayer }):andThen(function(p7) -- line: 84
            -- upvalues: v3 (copy)
            v3(p7[1])
        end)
    end, { p1.Invite })

    local t3 = {
        ZIndex = 3,
        Size = UDim2.fromScale(0.9, 0.2),
        LayoutOrder = p1.Index
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.01, 0)
        }),
        InviteActions = src.createElement(Empty, {
            ZIndex = 3,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.08, 0.9)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Left",
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.05, 0)
            }),
            AcceptInviteButton = src.createElement("ImageButton", {
                Image = BedwarsImageId.ACCEPT_TOURNAMENT_INVITE_ICON,
                ImageColor3 = Theme.backgroundSuccess,
                Size = UDim2.fromScale(0.75, 0.75),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 4,
                LayoutOrder = 1,
                [src.Event.Activated] = function(_) -- line: 123
                    -- upvalues: p1 (copy), v6 (copy)
                    v6(p1.Invite)
                end,
                [src.Event.MouseEnter] = function(p9) -- line: 126
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p9, TweenInfo.new(0.15), {
                        ImageColor3 = Color3.fromHex("2be067")
                    }):Play()
                end,
                [src.Event.MouseLeave] = function(p10) -- line: 131
                    -- upvalues: TweenService (copy), Theme (copy)
                    TweenService:Create(p10, TweenInfo.new(0.15), {
                        ImageColor3 = Theme.backgroundSuccess
                    }):Play()
                end
            }),
            DenyInviteButton = src.createElement("ImageButton", {
                Image = BedwarsImageId.DECLINE_TOURNAMENT_INVITE_ICON,
                ImageColor3 = Theme.backgroundError,
                Size = UDim2.fromScale(0.75, 0.75),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeXX,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 4,
                LayoutOrder = 2,
                [src.Event.Activated] = function(_) -- line: 147
                    -- upvalues: p1 (copy), v4 (copy)
                    v4(p1.Invite)
                end,
                [src.Event.MouseEnter] = function(p12) -- line: 150
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p12, TweenInfo.new(0.15), {
                        ImageColor3 = Color3.fromHex("f03322")
                    }):Play()
                end,
                [src.Event.MouseLeave] = function(p13) -- line: 155
                    -- upvalues: TweenService (copy), Theme (copy)
                    TweenService:Create(p13, TweenInfo.new(0.15), {
                        ImageColor3 = Theme.backgroundError
                    }):Play()
                end
            })
        })
    }
    local _ = #t4
    local t9 = {
        BorderSizePixel = 0,
        ZIndex = 3,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.9, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.2, 0)
        }),
        src.createElement("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("6467A7")),
                ColorSequenceKeypoint.new(0.38, Color3.fromHex("6467A7")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("CFB15A"))
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.7, 0.95),
            Position = UDim2.fromScale(0.025, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0.03, 0)
            }),
            ["Team Icon"] = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.3, 1)
            }, {
                TeamIcon = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    ZIndex = 3,
                    Size = UDim2.fromScale(1, 1),
                    Image = EmoteMeta[p1.Invite.teamIcon].image,
                    ScaleType = Enum.ScaleType.Fit
                })
            }),
            ["Team Tag and Name"] = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.7, 0.95)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Top",
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0.01, 0)
                }),
                ["Team Tag"] = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    RichText = true,
                    LayoutOrder = 2,
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    Text = "<b>#" .. p1.Invite.teamTag .. "</b>",
                    Size = UDim2.fromScale(1, 0.4),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Left
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 24
                    })
                }),
                ["Team Name"] = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    RichText = true,
                    LayoutOrder = 2,
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    Text = p1.Invite.teamName,
                    Size = UDim2.fromScale(1, 0.25),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Left
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 20
                    })
                })
            })
        })
    }
    local _ = #t14
    local t15 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3, 0.9),
        Position = UDim2.fromScale(0.65, 0)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.3, 0)
        }),
        ["Division Info"] = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.25)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.01, 0)
            }),
            DivisionIcon = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(0.2, 1),
                Image = BedwarsImageId.TOURNAMENT_DIVISION_ICON,
                ScaleType = Enum.ScaleType.Fit
            }),
            Division = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                RichText = true,
                LayoutOrder = 2,
                ZIndex = 3,
                BorderSizePixel = 0,
                Text = TournamentTeamUtil.convertDivisionToText(p1.Invite.division),
                Size = UDim2.fromScale(0.8, 1),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Left
            })
        })
    }
    local _ = #t16
    local t19 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.4)
    }
    local t20 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.01, 0)
        }),
        InvitingPlayerIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            ZIndex = 3,
            Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p1.Invite.invitingPlayer) .. "&w=150&h=150",
            Size = UDim2.fromScale(0.2, 1),
            ScaleType = Enum.ScaleType.Fit
        })
    }
    local _ = #t20
    local t22 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.8, 1)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.01, 0)
        })
    }
    local _ = #t23

    if v2 ~= nil then
        v2 = v2.name
    end

    local t24 = {
        Text = "<b>" .. tostring(v2) .. "</b>",
        Size = UDim2.fromScale(1, 0.6),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        RichText = true,
        LayoutOrder = 2,
        ZIndex = 3,
        BorderSizePixel = 0
    }

    t23.InvitingPlayerName = src.createElement("TextLabel", t24)
    t23.InvitingPlayerStatus = src.createElement("TextLabel", {
        Text = "INVITED YOU",
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        LayoutOrder = 2,
        ZIndex = 3,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.4),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = Enum.TextXAlignment.Left
    })
    t20["Inviting Player Name"] = src.createElement(Empty, t22, t23)
    t16["Inviting player info"] = src.createElement(Empty, t19, t20)
    t14["Team Division and inviting player info"] = src.createElement(Empty, t15, t16)
    t4[p1.Invite.teamId] = src.createElement("Frame", t9, t14)

    return src.createFragment({
        [p1.Invite.teamId] = src.createElement(Empty, t3, t4)
    })
end

return {
    TournamentAppIncomingInviteRow = src2.new(src)(v1)
}
