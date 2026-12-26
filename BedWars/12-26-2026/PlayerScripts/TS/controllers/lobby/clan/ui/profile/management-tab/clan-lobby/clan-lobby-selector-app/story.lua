-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanChatTagColorOptions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color").ClanChatTagColorOptions
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanPrivacySetting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-privacy-setting").ClanPrivacySetting
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local ClanPodiumBannerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types").ClanPodiumBannerType
local ClanLobbySelectorApp = RuntimeLib.import(script, script.Parent, "clan-lobby-selector-app").ClanLobbySelectorApp
local ClanLobbySelectorType = RuntimeLib.import(script, script.Parent, "clan-lobby-selector-type").ClanLobbySelectorType

return function(p1) -- line: 15
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), ClanChatTagColorOptions (copy), ClanMemberRank (copy), ClanPrivacySetting (copy), ClanUtil (copy), ClanWarUtils (copy), ClanPodiumBannerType (copy), ClanLobbySelectorApp (copy), ClanLobbySelectorType (copy)
    local v1 = os.time() + 86400
    local t1 = {
        contribution = 0,
        offlinePlayer = {
            displayName = "Bryan3838",
            name = OfflinePlayerUtil.Dummy.Bryan3838.name,
            userId = OfflinePlayerUtil.Dummy.Bryan3838.userId
        },
        rank = ClanMemberRank.LEADER,
        dateJoined = os.time()
    }

    ClientStore:dispatch({
        type = "ClanUpdate",
        myClanId = "1",
        myClan = {
            id = "1",
            name = "Big Bait",
            tag = "b8",
            image = "",
            announcement = "",
            introduction = "We are the best clan",
            level = 1,
            coins = 0,
            totalCoinsEarned = 0,
            maxMembers = 10,
            isAddedToClanService2 = true,
            clanLobby = {
                allPodiumBanners = {
                    ClanPodiumBannerType.DEFAULT,
                    ClanPodiumBannerType.ARCANE
                },
                selectedPodiumBanner = ClanPodiumBannerType.DEFAULT
            },
            chatTagColors = {
                {
                    chatTagColorOption = ClanChatTagColorOptions.Rainbow,
                    expiresAt = v1
                },
                {
                    chatTagColorOption = ClanChatTagColorOptions.SolidBlue,
                    expiresAt = v1
                }
            },
            selectedChatTagColor = {
                chatTagColorOption = ClanChatTagColorOptions.SolidBlue,
                expiresAt = v1
            },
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
                [tostring(t1.offlinePlayer.userId)] = t1
            },
            upgrades = {},
            invites = {
                outgoing = {}
            },
            privacySetting = ClanPrivacySetting.INVITE_ONLY,
            kitShop = {
                stock = 1,
                id = ClanUtil.getWeekId(),
                kits = {},
                unlocks = {}
            },
            dateCreated = os.time(),
            flags = {},
            placeAuctionBids = {},
            rewardedAuctionItems = {}
        },
        me = t1
    })

    local v2 = CreateRoduxApp("ClanLobbySelectorApp", ClanLobbySelectorApp, {
        AppId = "ClanLobbySelectorStory",
        type = ClanLobbySelectorType.CLAN_TAG_COLOR
    }, {}, {
        Parent = p1
    })

    return function() -- line: 97
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
