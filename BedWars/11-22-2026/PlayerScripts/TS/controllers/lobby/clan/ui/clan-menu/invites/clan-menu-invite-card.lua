-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, Empty = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.Empty
local IconButton, AudioManager = out.IconButton, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local LobbyClientConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").LobbyClientConfig
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), AudioManager (copy), KnitClient (copy), LobbyClientConfig (copy), Maid (copy), src (copy), TweenService (copy), BedwarsAppIds (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v2 = Maid.new()

    return src.createElement("ImageButton", {
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 100 or 80),
        BackgroundColor3 = Theme.backgroundPrimary,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ImageTransparency = 1,
        AutoButtonColor = false,
        [src.Event.Activated] = function() -- line: 38
            -- upvalues: p1 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), LobbyClientConfig (copy), BedwarsAppIds (copy)
            AudioManager:playAudio(LobbyClientConfig.sounds.UI_CLICK, {
                category = AudioCategory.COSMETICS
            })
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                ClanId = p1.ClanInvite.clanId
            })
        end,
        [src.Event.MouseEnter] = function(p3) -- line: 44
            -- upvalues: v2 (copy), TweenService (copy)
            v2:DoCleaning()

            local v3 = TweenService:Create(p3, TweenInfo.new(0.12), {
                BackgroundTransparency = 0.3
            })

            v3:Play()
            v2:GiveTask(function() -- line: 50
                -- upvalues: v3 (copy)
                v3:Cancel()
            end)
        end,
        [src.Event.MouseLeave] = function(p4) -- line: 54
            -- upvalues: v2 (copy), TweenService (copy)
            v2:DoCleaning()

            local v4 = TweenService:Create(p4, TweenInfo.new(0.12), {
                BackgroundTransparency = 0
            })

            v4:Play()
            v2:GiveTask(function() -- line: 60
                -- upvalues: v4 (copy)
                v4:Cancel()
            end)
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.7, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.1, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.55)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.05, 0)
                }),
                ClanName = src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    TextTransparency = 0,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    LayoutOrder = 1,
                    AutoLocalize = false,
                    Size = UDim2.fromScale(1, 0),
                    Text = "<b>" .. p1.ClanInvite.clanName .. " <font color=\"" .. ColorUtil.richTextColor(Theme.textPrimary) .. "\">[" .. p1.ClanInvite.clanTag .. "]</font></b>",
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 20
                    })
                }),
                ClanInviteTime = src.createElement("TextLabel", {
                    AutomaticSize = "Y",
                    TextTransparency = 0.3,
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    LayoutOrder = 2,
                    AutoLocalize = false,
                    Size = UDim2.fromScale(1, 0),
                    Text = DateTime.fromUnixTimestamp(p1.ClanInvite.time):FormatLocalTime("L LT", "en-us"),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = DeviceUtil.isSmallScreen() and 11 or 15
                    })
                })
            }),
            CardActionText = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                Text = "CLICK TO VIEW CLAN",
                TextTransparency = 0,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Font = "ArialBold",
                LayoutOrder = 2,
                AutoLocalize = false,
                Size = UDim2.fromScale(1, 0),
                TextColor3 = Theme.mcYellow
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 12 or 18
                })
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.1, 0)
            }),
            Accept = src.createElement(IconButton, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.CHECK_SOLID,
                IconProps = {
                    ScaleType = "Fit",
                    ImageColor3 = Theme.backgroundSuccess
                },
                OnClick = function() -- OnClick | line: 175
                    -- upvalues: p1 (copy), KnitClient (copy)
                    KnitClient.Controllers.ClanController:clanInviteDecision(p1.ClanInvite.clanId, true)
                end
            }),
            Decline = src.createElement(IconButton, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.X,
                IconProps = {
                    ScaleType = "Fit",
                    ImageColor3 = Theme.backgroundError
                },
                OnClick = function() -- OnClick | line: 187
                    -- upvalues: p1 (copy), KnitClient (copy)
                    KnitClient.Controllers.ClanController:clanInviteDecision(p1.ClanInvite.clanId, false)
                end
            })
        })
    })
end

return {
    ClanMenuInviteCard = src2.new(src)(v1)
}
