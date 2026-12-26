-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoCanvasScrollingFrame, DeviceUtil, Empty = out.AudioCategory, out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-meta")
local ClanUpgradeMeta, ClanUpgradeTypeMeta = v2.ClanUpgradeMeta, v2.ClanUpgradeTypeMeta
local ClanUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type").ClanUpgradeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local PillCounter = RuntimeLib.import(script, script.Parent.Parent, "war-tab", "pill-counter").PillCounter
local ClanProfileUpgradeCard = RuntimeLib.import(script, script.Parent, "clan-profile-upgrade-card").ClanProfileUpgradeCard
local ClanProfileUpgradeDetails = RuntimeLib.import(script, script.Parent, "clan-profile-upgrade-details").ClanProfileUpgradeDetails

local function v3(p1, p2) -- line: 25
    -- upvalues: AudioCategory (copy), AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), ClanMemberRank (copy), ClanUtil (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), ClanUpgradeType (copy), BedwarsImageId (copy), GameSound (copy), ClanProfilePageLayout (copy), PillCounter (copy), ClanProfileUpgradeCard (copy), ClanProfileUpgradeDetails (copy)
    local useState = p2.useState
    local v4, v5 = useState(false)
    local v6, v7 = useState(nil)
    local v8 = false

    if p1.store.Clans.myClanMember and not DeviceUtil.isHoarceKat() then
        v8 = ClanUtil.hasClanRank(p1.store.Clans.myClanMember, ClanMemberRank.ADMIN)
    end

    local function v9() -- line: 33
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (ref), AudioCategory (copy), AudioManager (copy), KnitClient (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), GameSound (copy)
        if not (v6 and v8) then
            return
        end

        local v10 = ClanUpgradeTypeMeta[ClanUpgradeMeta[v6].type]

        if v10.disabled or v10.tempDisabled then
            return nil
        end

        v5(true)

        local v11 = ClanUpgradeMeta[v6]

        KnitClient.Controllers.ClanController:upgrade(v11.type, p1.store.Clans.myClanId):andThen(function(p3) -- line: 43
            -- upvalues: v11 (copy), v5 (copy), v7 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
            v5(false)

            if p3 and v11.nextUpgrade then
                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                    category = AudioCategory.UI
                })
                v7(v11.nextUpgrade)
            end
        end)
    end

    local t1 = {
        Title = "AVAILABLE UPGRADES",
        PaddingBottom = true
    }
    local t2 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(PillCounter, {
            Tooltip = "Clan Coins",
            Icon = BedwarsImageId.COIN,
            Amount = p1.Clan.coins,
            FrameProps = {
                LayoutOrder = 1,
                Size = UDim2.new(0.42, 0, 1, 0)
            }
        })
    }
    local v12 = #t3
    local t4 = {
        Icon = BedwarsImageId.CLAN_CRYSTAL
    }
    local clanWarCoins = p1.Clan.clanWarCoins

    t4.Amount = if clanWarCoins == nil then 0 else clanWarCoins
    t4.Tooltip = "Clan War Crystals"
    t4.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0.42, 0, 1, 0)
    }
    t3[v12 + 1] = src.createElement(PillCounter, t4)
    t1.RightTitleElement = src.createElement(Empty, t2, t3)

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v13 = #t5
    local v14 = v1.values(ClanUpgradeType)

    table.sort(v14)

    local function v15(p4) -- line: 107
        -- upvalues: p1 (copy), v6 (copy), v7 (copy), src (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), ClanProfileUpgradeCard (copy)
        if ClanUpgradeTypeMeta[p4].disabled then
            return nil
        end

        local v16 = p1.store.Clans.myClan.upgrades[p4]
        local v17 = if v16 then ClanUpgradeMeta[v16].nextUpgrade or v16 else ClanUpgradeTypeMeta[p4].firstUpgrade

        return src.createElement(ClanProfileUpgradeCard, {
            UpgradeType = p4,
            UpgradeTier = v17,
            SelectedUpgrade = v6,
            OnClick = v7,
            store = p1.store
        })
    end

    local t6 = {}
    local n1 = 0

    for v18, v19 in v14 do
        local v20 = v15(v19, v18 - 1, v14)

        if v20 ~= nil then
            n1 += 1
            t6[n1] = v20
        end
    end

    local t7 = {
        ScrollingFrameProps = {
            LayoutOrder = 1,
            Size = UDim2.new(0.35, 0, 1, 0)
        }
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            Padding = UDim.new(0, 6)
        })
    }
    local v21 = #t8

    for v22, v23 in t6 do
        t8[v21 + v22] = v23
    end

    t5.UpgradesList = src.createElement(AutoCanvasScrollingFrame, t7, t8)
    t5[v13 + 1] = src.createElement(ClanProfileUpgradeDetails, {
        SelectedUpgrade = v6,
        Clan = p1.Clan,
        OnUpgrade = v9,
        NoUpgradePermission = not v8,
        Loading = v4
    })

    return src.createElement(ClanProfilePageLayout, t1, t5)
end

return {
    ClanProfileUpgradesTab = src2.new(src)(v3)
}
