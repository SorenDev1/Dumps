-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, ImageId, ShineEffect = out.DeviceUtil, out.Empty, out.ImageId, out.ShineEffect
local Party = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").Party
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HotbarButton = RuntimeLib.import(script, script.Parent.Parent, "hotbar-button").HotbarButton
local HotbarKitButton = RuntimeLib.import(script, script.Parent.Parent, "kit", "hotbar-kit-button").HotbarKitButton
local HotbarKitViewport = RuntimeLib.import(script, script.Parent.Parent, "kit", "hotbar-kit-viewport").HotbarKitViewport
local HotbarPartyButton = RuntimeLib.import(script, script.Parent, "hotbar-party-button").HotbarPartyButton
local HotbarPartyMemberList = RuntimeLib.import(script, script.Parent, "hotbar-party-member-list").HotbarPartyMemberList
local HotbarPartySection = src.Component:extend("HotbarPartySection")

function HotbarPartySection.init(_) -- line: 23
end

function HotbarPartySection.render(p2) -- line: 25
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), ShineEffect (copy), Party (copy), src (copy), BedwarsAppIds (copy), BattlePassUtils (copy), BedwarsImageId (copy), Theme (copy), HotbarButton (copy), HotbarKitButton (copy), HotbarKitViewport (copy), HotbarPartyButton (copy), HotbarPartyMemberList (copy)
    local v1 = #p2.props.store.Party.members + 1
    local v2 = #p2.props.store.PartyInvites.incomingInvites
    local v3 = if v2 > 0 then "Invites (" .. tostring(v2) .. ")" else "Invites"

    return src.createElement("Frame", {
        BorderSizePixel = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.95 or 0.82),
        Position = UDim2.fromScale(0.5, -0.2),
        AnchorPoint = Vector2.new(0.5, 1)
    }, {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0, DeviceUtil.isSmallScreen() and -0.65 or -0.7)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Bottom",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            }),
            src.createElement(HotbarButton, {
                Text = "Battle Pass",
                AspectRatio = 4.469387755102041,
                LayoutOrder = 0,
                Icon = BattlePassUtils.BATTLE_PASS_SEASON_ICON,
                IconSize = UDim2.fromScale(0.6, 0.6),
                OnClick = function() -- OnClick | line: 55
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
                end,
                BackgroundColor = Color3.fromRGB(22, 103, 198)
            }, { src.createElement(ShineEffect) }),
            src.createElement(HotbarButton, {
                Text = "Missions",
                AspectRatio = 4.469387755102041,
                LayoutOrder = 1,
                Icon = ImageId.SCROLL_SOLID,
                OnClick = function() -- OnClick | line: 67
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.MISSIONS, {})
                end,
                BackgroundColor = Theme.backgroundSuccess
            }),
            src.createElement(HotbarButton, {
                Text = "Locker",
                AspectRatio = 3.4693877551020407,
                LayoutOrder = 2,
                Icon = ImageId.BOX_OPEN_SLOID,
                OnClick = function() -- OnClick | line: 77
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LOCKER, {})
                end,
                BackgroundColor = Color3.fromRGB(69, 84, 247)
            }),
            src.createElement(HotbarButton, {
                Text = "Clan",
                AspectRatio = 3.4693877551020407,
                LayoutOrder = 3,
                Icon = BedwarsImageId.CLAN,
                OnClick = function() -- OnClick | line: 87
                    -- upvalues: p2 (copy), Flamework (copy), BedwarsAppIds (copy)
                    local myClanId = p2.props.store.Clans.myClanId

                    if myClanId == "" or not myClanId then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {})
                    else
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                            ClanId = p2.props.store.Clans.myClanId
                        })
                    end
                end,
                BackgroundColor = Color3.fromRGB(69, 84, 247)
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement(HotbarPartyMemberList, {
                LayoutOrder = 1,
                store = p2.props.store,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5)
            }),
            src.createElement(Empty, {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Bottom",
                    HorizontalAlignment = "Center",
                    SortOrder = "LayoutOrder"
                }),
                src.createElement(HotbarPartyButton, {
                    LayoutOrder = 1,
                    Text = if v1 > 1 then "Party (" .. tostring(v1) .. "/" .. tostring(Party.MAX_SIZE) .. ")" else "Create Party",
                    Image = ImageId.PARTY,
                    OnClick = function() -- OnClick | line: 124
                        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PARTY, {})
                    end
                }),
                src.createElement(Empty, {
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.03, 0)
                }),
                src.createElement(HotbarPartyButton, {
                    LayoutOrder = 3,
                    Text = v3,
                    Image = ImageId.BELL,
                    OnClick = function() -- OnClick | line: 136
                        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PARTY_INVITES, {})
                    end
                }),
                src.createElement(Empty, {
                    LayoutOrder = 4,
                    Size = UDim2.fromScale(0.03, 0)
                }),
                src.createElement(HotbarKitButton, {
                    LayoutOrder = 5,
                    store = p2.props.store
                })
            }),
            src.createElement(HotbarKitViewport, {
                store = p2.props.store,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.fromScale(1, 1)
            })
        })
    })
end

return {
    HotbarPartySection = HotbarPartySection
}
