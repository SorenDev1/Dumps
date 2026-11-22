-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanPrivacySetting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-privacy-setting").ClanPrivacySetting
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types")
local ClanHqBackgroundMusicType, ClanHqSkyboxType = v1.ClanHqBackgroundMusicType, v1.ClanHqSkyboxType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type")
local ClanUpgradeTier, ClanUpgradeType = v2.ClanUpgradeTier, v2.ClanUpgradeType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ClanHqSelectorApp = RuntimeLib.import(script, script.Parent, "clan-hq-selector-app").ClanHqSelectorApp
local ClanHqSelectorType = RuntimeLib.import(script, script.Parent, "clan-hq-selector-type").ClanHqSelectorType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 21
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), ClanMemberRank (copy), ClanPrivacySetting (copy), ClanUtil (copy), ClanWarUtils (copy), ClanHqBackgroundMusicType (copy), ClanHqSkyboxType (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), BedwarsKit (copy), ClanHqSelectorApp (copy), ClanHqSelectorType (copy), images (copy)
    local t1 = {
        contribution = 2346,
        dateJoined = 100,
        offlinePlayer = {
            name = "oiogy",
            displayName = "Sprux",
            userId = OfflinePlayerUtil.Dummy.oiogy.userId
        },
        rank = ClanMemberRank.LEADER
    }
    local t2 = {
        contribution = 345,
        dateJoined = 100,
        offlinePlayer = {
            name = OfflinePlayerUtil.Dummy.SnickTrix.name,
            userId = OfflinePlayerUtil.Dummy.SnickTrix.userId,
            displayName = OfflinePlayerUtil.Dummy.SnickTrix.displayName
        },
        rank = ClanMemberRank.ADMIN
    }
    local t3 = {
        contribution = 2346,
        dateJoined = 100,
        offlinePlayer = {
            name = OfflinePlayerUtil.Dummy.Chase.name,
            userId = OfflinePlayerUtil.Dummy.Chase.userId,
            displayName = OfflinePlayerUtil.Dummy.Chase.displayName
        },
        rank = ClanMemberRank.OFFICER
    }
    local t4 = {
        contribution = 2346,
        dateJoined = 100,
        offlinePlayer = {
            name = OfflinePlayerUtil.Dummy.Asen.name,
            userId = OfflinePlayerUtil.Dummy.Asen.userId,
            displayName = OfflinePlayerUtil.Dummy.Asen.displayName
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
            announcement = "Cap daily or else >:(",
            introduction = "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean m",
            level = 4,
            coins = 3324549,
            totalCoinsEarned = 4324549,
            maxMembers = 10,
            dateCreated = 100,
            isAddedToClanService = false,
            isAddedToClanService2 = true,
            image = images.locker.emotes.Event.lunar.lunar_tiger_builder_image,
            timeToDelete = os.time() + ClanUtil.CLAN_MARKED_DELETE_GRACE_PERIOD,
            clanHq = {
                allLobbyMusic = {
                    ClanHqBackgroundMusicType.DEFAULT,
                    ClanHqBackgroundMusicType.S10_LOBBY_MUSIC
                },
                allSkyboxes = {
                    ClanHqSkyboxType.DEFAULT,
                    ClanHqSkyboxType.VOID_SKYBOX
                }
            },
            invites = {
                outgoing = {
                    ["225721992"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 225721992,
                        inviter = 21406719,
                        time = os.time() - 86400
                    },
                    ["21406719"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 21406719,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["22808138"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 22808138,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["2237298638"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 2237298638,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["3123002278"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 3123002278,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["3361695884"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 3361695884,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["3778192109"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 3778192109,
                        inviter = 21406719,
                        time = os.time() - 186400
                    },
                    ["4001781"] = {
                        clanId = "123",
                        clanTag = "Dom",
                        clanName = "Doms Clan",
                        targetUserId = 4001781,
                        inviter = 21406719,
                        time = os.time() - 186400
                    }
                }
            },
            privacySetting = ClanPrivacySetting.ANYONE_CAN_JOIN,
            clanContribution = {
                totalXPEarned = 0,
                id = ClanUtil.getContributionDayId(),
                dailyClanContribution = {},
                dailyMemberContributions = {}
            },
            clanWar = {
                allTimeStats = ClanWarUtils.createStarterClanWarStats(),
                wars = {},
                medals = {}
            },
            leader = t1,
            members = {
                [tostring(t1.offlinePlayer.userId)] = t1,
                [tostring(t2.offlinePlayer.userId)] = t2,
                [tostring(t2.offlinePlayer.userId)] = t2,
                [tostring(t2.offlinePlayer.userId)] = t2,
                [tostring(t3.offlinePlayer.userId)] = t3,
                [tostring(t3.offlinePlayer.userId)] = t3,
                [tostring(t3.offlinePlayer.userId)] = t3,
                [tostring(t3.offlinePlayer.userId)] = t3,
                [tostring(t4.offlinePlayer.userId)] = t4,
                [tostring(t4.offlinePlayer.userId)] = t4,
                [tostring(t4.offlinePlayer.userId)] = t4
            },
            upgrades = {
                [ClanUpgradeType.CLAN_LEVEL] = ClanUpgradeTier.CLAN_LEVEL5,
                [ClanUpgradeType.SHOP] = ClanUpgradeTier.SHOP3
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
        me = t1
    })

    local v3 = CreateRoduxApp("CleanHqSelectorApp", ClanHqSelectorApp, {
        type = ClanHqSelectorType.SKYBOX
    }, {}, {
        Parent = p1
    })

    return function() -- line: 217
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
