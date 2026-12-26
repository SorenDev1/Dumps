-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanPrivacySetting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-privacy-setting").ClanPrivacySetting
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type")
local ClanUpgradeTier, ClanUpgradeType = v2.ClanUpgradeTier, v2.ClanUpgradeType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local TabList = RuntimeLib.import(script, script.Parent, "tab-list").TabList
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 21
    -- upvalues: ColorUtil (copy), v1 (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), ClanMemberRank (copy), ClanPrivacySetting (copy), ClanUtil (copy), ClanWarUtils (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), TeamColorHex (copy), BedwarsKit (copy), BedwarsImageId (copy), OfflinePlayerUtil (copy), TabList (copy), images (copy)
    local t1 = {
        [OfflinePlayerUtil.Dummy.SnickTrix.userId] = BedwarsKit.ARCHER,
        [OfflinePlayerUtil.Dummy.oiogy.userId] = BedwarsKit.BAKER,
        [OfflinePlayerUtil.Dummy.Bryan3838.userId] = BedwarsKit.BARBARIAN,
        [OfflinePlayerUtil.Dummy.spleenhook.userId] = BedwarsKit.BIGMAN,
        [OfflinePlayerUtil.Dummy.Asen.userId] = BedwarsKit.FARMER_CLETUS,
        [OfflinePlayerUtil.Dummy.Vorlias.userId] = BedwarsKit.SHIELDER,
        [OfflinePlayerUtil.Dummy.Rascal.userId] = BedwarsKit.COWGIRL
    }

    ClientStore:dispatch({
        type = "GameSetTeams",
        teams = {
            {
                id = "2",
                name = "Pink",
                members = {
                    [OfflinePlayerUtil.Dummy.SnickTrix.userId] = OfflinePlayerUtil.Dummy.SnickTrix,
                    [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
                    [OfflinePlayerUtil.Dummy.Vorlias.userId] = OfflinePlayerUtil.Dummy.Vorlias,
                    [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal
                },
                color = ColorUtil.hexColor(TeamColorHex.pink)
            },
            {
                id = "1",
                name = "Orange",
                members = {
                    [OfflinePlayerUtil.Dummy.LongNameMan.userId] = OfflinePlayerUtil.Dummy.LongNameMan,
                    [OfflinePlayerUtil.Dummy.DVwastaken.userId] = OfflinePlayerUtil.Dummy.DVwastaken
                },
                color = ColorUtil.hexColor(TeamColorHex.orange)
            },
            {
                id = "3",
                name = "Blue",
                members = {
                    [OfflinePlayerUtil.Dummy.spleenhook.userId] = OfflinePlayerUtil.Dummy.spleenhook,
                    [OfflinePlayerUtil.Dummy.Midciel.userId] = OfflinePlayerUtil.Dummy.Midciel
                },
                color = ColorUtil.hexColor(TeamColorHex.lightBlue)
            },
            {
                id = "4",
                name = "Yellow",
                members = {
                    [OfflinePlayerUtil.Dummy.Asen.userId] = OfflinePlayerUtil.Dummy.Asen,
                    [OfflinePlayerUtil.Dummy.SteamPulse.userId] = OfflinePlayerUtil.Dummy.SteamPulse,
                    [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838
                },
                color = ColorUtil.hexColor(TeamColorHex.yellow)
            },
            {
                id = "5",
                name = "Black",
                members = {
                    [OfflinePlayerUtil.Dummy.Candelz.userId] = OfflinePlayerUtil.Dummy.Candelz,
                    [OfflinePlayerUtil.Dummy.Chase.userId] = OfflinePlayerUtil.Dummy.Chase
                },
                color = ColorUtil.hexColor(TeamColorHex.black)
            },
            {
                id = "6",
                name = "White",
                members = {
                    [OfflinePlayerUtil.Dummy.leoduquartier.userId] = OfflinePlayerUtil.Dummy.leoduquartier,
                    [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal
                },
                color = ColorUtil.hexColor(TeamColorHex.white)
            }
        }
    })

    local v3 = v1.entries(OfflinePlayerUtil.Dummy)

    local function v4(p2) -- line: 97
        -- upvalues: ClientStore (copy)
        local _ = p2[1]
        local v5 = p2[2]

        ClientStore:dispatch({
            type = "BedwarsSetKills",
            kills = 420,
            userId = v5.userId
        })
        ClientStore:dispatch({
            type = "BedwarsSetBedBreaks",
            userId = v5.userId
        })

        return 0
    end

    local v7 = table.create(#v3)

    for v8, v9 in v3 do
        v7[v8] = v4(v9, v8 - 1, v3)
    end

    local v10 = v1.entries(OfflinePlayerUtil.Dummy)

    local function v11(p3, p4) -- line: 119
        local _ = p3[1]
        local _ = p3[2]

        return p4 < 0
    end

    local t3 = {}
    local n1 = 0

    for v12, v13 in v10 do
        local v14 = v12 - 1
        local _ = v13[1]
        local _ = v13[2]

        if v14 < 0 == true then
            n1 += 1
            t3[n1] = v13
        end
    end

    local function v15(p5) -- line: 137
        -- upvalues: ClientStore (copy)
        local _ = p5[1]
        local v16 = p5[2]

        ClientStore:dispatch({
            type = "BedwarsSetKills",
            kills = 420,
            userId = v16.userId
        })
        ClientStore:dispatch({
            type = "BedwarsSetFinalDeaths",
            dead = true,
            userId = v16.userId
        })

        return 0
    end

    local v18 = table.create(#t3)

    for v19, v20 in t3 do
        v18[v19] = v15(v20, v19 - 1, t3)
    end

    local v21 = v1.entries(t1)

    local function v22(p6) -- line: 159
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetKits",
            userId = p6[1],
            kit = p6[2]
        })

        return 0
    end

    local v26 = table.create(#v21)

    for v27, v28 in v21 do
        local _ = v27 - 1

        ClientStore:dispatch({
            type = "BedwarsSetKits",
            userId = v28[1],
            kit = v28[2]
        })
        v26[v27] = 0
    end

    local t4 = {
        contribution = 2346,
        dateJoined = 100,
        offlinePlayer = {
            name = "oiogy",
            displayName = "Sprux",
            userId = OfflinePlayerUtil.Dummy.oiogy.userId
        },
        rank = ClanMemberRank.LEADER
    }
    local t5 = {
        contribution = 345,
        dateJoined = 100,
        offlinePlayer = {
            name = OfflinePlayerUtil.Dummy.SnickTrix.name,
            userId = OfflinePlayerUtil.Dummy.SnickTrix.userId,
            displayName = OfflinePlayerUtil.Dummy.SnickTrix.displayName
        },
        rank = ClanMemberRank.ADMIN
    }
    local t6 = {
        contribution = 2346,
        dateJoined = 100,
        offlinePlayer = {
            name = OfflinePlayerUtil.Dummy.Chase.name,
            userId = OfflinePlayerUtil.Dummy.Chase.userId,
            displayName = OfflinePlayerUtil.Dummy.Chase.displayName
        },
        rank = ClanMemberRank.MEMBER
    }

    ClientStore:dispatch({
        type = "ClanUpdate",
        myClanId = "123",
        myClan = {
            id = "123",
            name = "Doms Clan",
            tag = "Dom",
            image = "",
            announcement = "Cap daily or else >:(",
            introduction = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean m",
            level = 4,
            coins = 100,
            totalCoinsEarned = 100,
            maxMembers = 10,
            dateCreated = 100,
            isAddedToClanService = false,
            isAddedToClanService2 = true,
            clanContribution = {
                totalXPEarned = 0,
                id = ClanUtil.getContributionDayId(),
                dailyClanContribution = {},
                dailyMemberContributions = {}
            },
            leader = t4,
            invites = {
                outgoing = {}
            },
            privacySetting = ClanPrivacySetting.ANYONE_CAN_JOIN,
            members = {
                ["123"] = t4,
                ["1"] = t5,
                ["12"] = t5,
                ["13"] = t5,
                ["14"] = t6,
                ["15"] = t6,
                ["16"] = t6,
                ["17"] = t6,
                ["18"] = t6,
                ["19"] = t6,
                ["20"] = t6
            },
            clanWar = {
                allTimeStats = ClanWarUtils.createStarterClanWarStats(),
                wars = {},
                medals = {}
            },
            upgrades = {
                [ClanUpgradeType.CLAN_LEVEL] = ClanUpgradeTier.CLAN_LEVEL5
            },
            kitShop = {
                stock = 1,
                id = ClanUtil.getWeekId(),
                kits = {
                    BedwarsKit.BARBARIAN,
                    BedwarsKit.BIGMAN,
                    BedwarsKit.DASHER
                },
                unlocks = {
                    [BedwarsKit.AERY] = {
                        purchaseTime = 1645663458,
                        endTime = 1646981858,
                        duration = 518400,
                        kit = BedwarsKit.AERY
                    }
                }
            },
            flags = {},
            placeAuctionBids = {},
            rewardedAuctionItems = {}
        },
        me = t5
    })
    ClientStore:dispatch({
        type = "GameAddMatchEvent",
        matchEvent = {
            id = "titan_boss",
            name = "TITAN BOSS",
            image = BedwarsImageId.THREE_TITANS_ICON,
            time = os.time() + 600,
            isOnTopHud = {
                shouldDisplay = false
            }
        }
    })
    ClientStore:dispatch({
        type = "GameAddMatchEvent",
        matchEvent = {
            id = "diamond_guards",
            name = "DIAMOND GUARDS",
            image = BedwarsImageId.DIAMOND,
            time = os.time() + 60,
            isOnTopHud = {
                shouldDisplay = false
            }
        }
    })
    ClientStore:dispatch({
        type = "GameAddMatchEvent",
        matchEvent = {
            id = "void_invasion",
            name = "Void Invasion",
            image = images.ui.matchmaking.match_event_image,
            time = os.time() + 30,
            isOnTopHud = {
                shouldDisplay = false
            }
        }
    })

    local v31 = CreateRoduxApp("TabList", TabList, {}, {}, {
        Parent = p1
    })

    return function() -- line: 314
        -- upvalues: v31 (copy), src (copy)
        src.unmount(v31)
    end
end
