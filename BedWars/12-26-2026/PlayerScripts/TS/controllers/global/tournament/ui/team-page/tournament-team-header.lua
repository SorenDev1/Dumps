-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Empty, AudioManager, TooltipContainer = out.AutoSizedText, out.Empty, out.AudioManager, out.TooltipContainer
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TournamentQueueUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-queue-util").TournamentQueueUtil
local TournamentTeamUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-team-util").TournamentTeamUtil

local function v1(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), AutoSizedText (copy), Empty (copy), AudioManager (copy), TooltipContainer (copy), UILayers (copy), KnitClient (copy), src (copy), HostPanelTextBox (copy), BedwarsAppIds (copy), BedwarsImageId (copy), EmoteMeta (copy), GameSound (copy), Theme (copy), TournamentQueueUtil (copy), TournamentTeamUtil (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(TournamentTeamUtil.convertNameToTag(p1.TeamName))
    local v4, v5 = useState(p1.TeamName)
    local _, v6 = useState("")

    local function v7(p3) -- line: 27
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v6 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy), TournamentTeamUtil (copy)
        if p3 == "" then
            v6("Your tournament team must have a name.")

            return nil
        end

        if #p3 > TournamentTeamUtil.MAX_TEAM_NAME_LENGTH then
            v6("Your tournament team name must be less than " .. tostring(TournamentTeamUtil.MAX_TEAM_NAME_LENGTH) .. " characters.")

            return nil
        end

        v6("")
        KnitClient.Controllers.TournamentTeamController:updateTournamentTeamName(p1.TeamId, p3):andThen(function(p4) -- line: 38
            -- upvalues: p3 (copy), v3 (copy), v5 (copy), v6 (copy), AudioManager (copy), GameSound (copy)
            if if p4 == nil then p4 else p4.success then
                v6("")
                v5(p3)
                v3(p4.tag)
            else
                local v8 = if p4 == nil then p4 else p4.errorMessage

                if v8 == nil then
                    v8 = "no response, try again"
                end

                v6("Your team name could not be updated. Error: " .. v8)
                AudioManager:createAudioPlayer(GameSound.ERROR_NOTIFICATION)
            end
        end)
    end

    local function v9() -- line: 62
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Delete " .. p1.TeamName .. "?",
            Body = "Are you sure you want to delete your Tournament Team \"" .. p1.TeamName .. "\"? This action cannot be undone.",
            PrimaryBtnProps = {
                Text = "Delete Team",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.Gray
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 75
                -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if ({ KnitClient.Controllers.TournamentTeamController:requestDisbandTournamentTeam(p1.TeamId):await() })[1] then
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 84
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local function v10() -- line: 89
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Leave " .. p1.TeamName .. "?",
            Body = "Are you sure you want to leave the Tournament Team \"" .. p1.TeamName .. "\"? You cannot rejoin this team without a new invitation.",
            PrimaryBtnProps = {
                Text = "Leave Team",
                BackgroundColor3 = Theme.backgroundError
            },
            SecondaryBtnProps = {
                Text = "Cancel",
                BackgroundColor3 = Theme.Gray
            },
            OnPrimaryBtnClick = function(_) -- OnPrimaryBtnClick | line: 102
                -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if ({ KnitClient.Controllers.TournamentTeamController:leaveTournamentTeam(p1.TeamId):await() })[1] then
                    AudioManager:playAudio(GameSound.UI_CLOSE_2)
                else
                    AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                end
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 111
                -- upvalues: Flamework (copy), UILayers (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
            end
        })
    end

    local t1 = {}
    local _ = #t1
    local t2 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.3)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        }),
        ["Right Vertical Bar"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.08, 0.25)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center"
            }),
            if p1.IsLocalLeader then src.createFragment({
                DeleteTeam = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(1, 0.55),
                    Image = BedwarsImageId.TRASH_ICON,
                    ImageColor3 = Color3.fromHex("DE4A4A"),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    [src.Event.Activated] = function() -- line: 146
                        -- upvalues: v9 (copy)
                        v9()
                    end,
                    SizeConstraint = "RelativeYY",
                    ScaleType = Enum.ScaleType.Fit
                }, {
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            Text = "Delete Team",
                            TextSize = 16,
                            Font = Enum.Font.SourceSansBold,
                            Limits = Vector2.new(300, 60),
                            TextColor3 = Theme.mcRed
                        })
                    })
                })
            }) else src.createFragment({
                LeaveTeam = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(1, 0.55),
                    Image = BedwarsImageId.KICK_MEMBER_ICON,
                    ImageColor3 = Color3.fromHex("DE4A4A"),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    [src.Event.Activated] = function() -- line: 169
                        -- upvalues: v10 (copy)
                        v10()
                    end,
                    SizeConstraint = "RelativeYY",
                    ScaleType = Enum.ScaleType.Fit
                }, {
                    src.createElement(TooltipContainer, {}, {
                        src.createElement(AutoSizedText, {
                            Text = "Leave Team",
                            TextSize = 16,
                            Font = Enum.Font.SourceSansBold,
                            Limits = Vector2.new(300, 60),
                            TextColor3 = Theme.mcRed
                        })
                    })
                })
            })
        })
    }
    local _ = #t3
    local t10 = {
        LayoutOrder = 1,
        Position = UDim2.fromScale(0.025, 0.025),
        Size = UDim2.fromScale(0.9, 0.95)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.01, 0)
        }),
        TeamIcon = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.3, 1)
        }, {
            EditTeamIcon = src.createElement("ImageLabel", {
                ImageTransparency = 0.5,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 4,
                Size = UDim2.fromScale(0.12, 0.12),
                Position = UDim2.fromScale(0, 0),
                Image = BedwarsImageId.EDIT_FILLED_ICON,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                ScaleType = Enum.ScaleType.Fit
            }),
            ["Team Icon Image"] = src.createElement("ImageButton", {
                Size = UDim2.fromScale(1, 1),
                Image = EmoteMeta[p1.TeamIcon].image,
                BackgroundTransparency = 0.75,
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = 3,
                SizeConstraint = "RelativeYY",
                [src.Event.Activated] = function() -- line: 225
                    -- upvalues: p1 (copy)
                    p1.SetOpenEmoteSelectionScreen()
                end
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                })
            })
        })
    }
    local _ = #t11
    local t15 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.7, 1)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.03, 0)
        }),
        TeamTag = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 0.3),
            Text = "<b>#" .. v2 .. "</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local _ = #t16
    local v13

    if p1.IsLocalLeader then
        local t17 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.9, 1),
            MaxCharacters = TournamentTeamUtil.MAX_TEAM_NAME_LENGTH
        }
        local TeamName = p1.TeamName

        t17.PlaceholderText = if TeamName == nil then "Your tournament team name" else TeamName

        t17.OnFocusLost = function(p7) -- line: 278
            -- upvalues: v7 (copy)
            v7(p7)
        end

        t17.LeftPadding = 0.02
        t17.TextXAlignment = "Left"
        t17.Font = Enum.Font.Roboto
        t17.TextYAlignment = "Center"
        t17.MaxTextSize = 36
        v13 = src.createFragment({
            EditTeamName = src.createElement(HostPanelTextBox, t17)
        })
    else
        v13 = src.createFragment({
            TeamName = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(0.9, 1),
                Text = v4,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 46
                })
            })
        })
    end

    local t18 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.25)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.01, 0)
        }),
        EditTeamNameIcon = src.createElement("ImageLabel", {
            ImageTransparency = 0.5,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            ZIndex = 3,
            Size = UDim2.fromScale(0.05, 1),
            Image = BedwarsImageId.EDIT_FILLED_ICON,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ScaleType = Enum.ScaleType.Fit
        })
    }

    t19[#t19 + 1] = v13
    t16["Team Name"] = src.createElement(Empty, t18, t19)

    local createElement4 = src.createElement
    local t20 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.15)
    }
    local t21 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.01, 0)
        }))
    }
    local v14 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(0.08, 1),
        Image = BedwarsImageId.TOURNAMENT_DIVISION_ICON,
        ScaleType = Enum.ScaleType.Fit
    })

    t21.Division = v14

    local v15 = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        LayoutOrder = 2,
        ZIndex = 3,
        TextXAlignment = "Left",
        Size = UDim2.fromScale(0.3, 1),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Text = TournamentTeamUtil.convertDivisionToText(p1.Division)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 32
        })
    })

    t21.DivisionText = v15

    local v16 = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.1, 0)
    })

    t21 = {
        Division = v14,
        DivisionText = v15,
        t21[1],
        v16
    }
    t21.Region = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 4,
        ZIndex = 3,
        Size = UDim2.fromScale(0.08, 1),
        Image = BedwarsImageId.TOURNAMENT_REGION_ICON,
        ScaleType = Enum.ScaleType.Fit
    })
    t21.RegionText = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        LayoutOrder = 5,
        ZIndex = 3,
        TextXAlignment = "Left",
        Size = UDim2.fromScale(0.25, 1),
        Text = TournamentQueueUtil.convertRegionToText(p1.Region),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 32
        })
    })
    t16["Team Division and Region"] = createElement4(Empty, t20, t21)
    t11.TeamInfo = src.createElement(Empty, t15, t16)
    t3["Team Info Content"] = src.createElement(Empty, t10, t11)
    t1.TournamentTeamHeader = src.createFragment({
        TournamentTeamHeader = src.createElement("Frame", t2, t3)
    })

    return src.createFragment(t1)
end

return {
    TournamentTeamHeader = src2.new(src)(v1)
}
