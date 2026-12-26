-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ButtonComponent, CornerFiller, Empty = out.AudioCategory, out.ButtonComponent, out.CornerFiller, out.Empty
local Padding, AudioManager = out.Padding, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanPrivacySetting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-privacy-setting").ClanPrivacySetting
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), AudioCategory (copy), ButtonComponent (copy), CornerFiller (copy), Empty (copy), Padding (copy), AudioManager (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), ClanPrivacySetting (copy), ClanUtil (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local v2 = if p1.Clan.extraData.privacySetting == ClanPrivacySetting.ANYONE_CAN_JOIN then "JOIN" else "CLOSED"
    local v3 = if p1.Clan.extraData.emblem == "" or p1.Clan.extraData.emblem == nil then ClanUtil.FALLBACK_CLAN_ICON else p1.Clan.extraData.emblem
    local v4 = ClientStore:getState().Clans.myClanId ~= nil or p1.Clan.extraData.privacySetting ~= ClanPrivacySetting.ANYONE_CAN_JOIN

    local function v5() -- line: 25
        -- upvalues: p1 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy)
        KnitClient.Controllers.ClanController:requestToJoinClan(p1.Clan.clanId):andThen(function(p3) -- line: 27
            -- upvalues: p1 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
            if (if p3 == nil then p3 else p3.success) and p3.joinedClan then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                    ClanId = p1.Clan.clanId
                })
                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                    category = AudioCategory.UI
                })
            end
        end)
    end

    local function v6() -- line: 47
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
            ClanId = p1.Clan.clanId
        })
    end

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.37, 0, 1, 0),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t3 = {
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 9)
        }))
    }
    local createElement2 = src.createElement
    local t4 = {
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 0.2),
        BackgroundColor3 = Color3.fromRGB(112, 115, 185)
    }
    local t5 = {
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 9)
        }))
    }
    local v7 = src.createElement("ImageLabel", {
        ImageTransparency = 0.91,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(2.25, 2.25),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = v3,
        ScaleType = Enum.ScaleType.Fit
    })

    t5.BackgroundImage = v7

    local v8 = src.createElement(CornerFiller, {
        BottomLeft = true,
        BottomRight = true
    })

    t5 = {
        BackgroundImage = v7,
        t5[1],
        v8
    }
    t5.ContentContainer = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.08, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.03, 0)
        }),
        ClanIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v3
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        ClanIdentity = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.35, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.1, 0)
            }),
            ClanName = src.createElement("TextLabel", {
                AutomaticSize = "Y",
                TextXAlignment = "Left",
                TextSize = 20,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                Text = p1.Clan.name,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            src.createElement(Empty, {
                AutomaticSize = "Y",
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Left",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.1, 0)
                }),
                ClanTag = src.createElement("TextLabel", {
                    AutomaticSize = "XY",
                    TextXAlignment = "Left",
                    TextTransparency = 0.3,
                    TextSize = 16,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0, 0),
                    Text = "[" .. p1.Clan.tag .. "]",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
                }),
                ClanLevel = src.createElement("TextLabel", {
                    AutomaticSize = "XY",
                    TextXAlignment = "Left",
                    TextTransparency = 0.3,
                    TextSize = 16,
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(0, 0),
                    Text = "Lv. " .. tostring(p1.Clan.extraData.clanLevel),
                    TextColor3 = Theme.mcYellow,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
                })
            })
        })
    })
    t3.Header = createElement2("Frame", t4, t5)
    t3.Body = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.8),
        Position = UDim2.fromScale(0, 0.2)
    }, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 20,
                Top = 20,
                Bottom = 16
            }
        }),
        IntroductionContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.4)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            IntroductionTitle = src.createElement("TextLabel", {
                Text = "Introduction",
                TextXAlignment = "Left",
                TextSize = 14,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 14),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }),
            ClanIntroduction = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                TextSize = 14,
                TextWrap = true,
                TextTransparency = 0.2,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 1, -18),
                Text = p1.Clan.desc,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular)
            })
        }),
        Actions = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.15),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement(ButtonComponent, {
                Text = "VIEW",
                Size = UDim2.fromScale(0.3, 0.8),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                BackgroundColor3 = Theme.backgroundSecondary,
                OnClick = v6
            }),
            src.createElement(ButtonComponent, {
                Size = UDim2.fromScale(0.4, 0.8),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                Text = v2,
                OnClick = v5,
                BackgroundColor3 = if v4 then Theme.Gray else nil,
                Disabled = v4
            })
        })
    })
    t1.ClanInfoCard = createElement("Frame", t2, t3)

    return createFragment(t1)
end

return {
    ClanSearchInspectCard = src2.new(src)(v1)
}
