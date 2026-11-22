-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local t1 = {
    [BattlePass.season1] = {
        startDate = 1630101600,
        endDate = 1635008400,
        maxLevel = 50,
        seasonNumber = 1,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season1,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season1
        }
    },
    [BattlePass.season2] = {
        startDate = 1635008400,
        endDate = 1639782000,
        maxLevel = 50,
        seasonNumber = 2,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season2,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season2
        }
    },
    [BattlePass.season3] = {
        startDate = 1639782000,
        endDate = 1647640800,
        maxLevel = 50,
        seasonNumber = 3,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season3,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season3
        }
    },
    [BattlePass.season4] = {
        startDate = 1647640800,
        endDate = 1654898400,
        maxLevel = 50,
        seasonNumber = 4,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season4,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season4
        }
    },
    [BattlePass.season5] = {
        startDate = 1654898400,
        endDate = 1663970400,
        maxLevel = 50,
        seasonNumber = 5,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season5,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season5
        }
    },
    [BattlePass.season6] = {
        startDate = 1663970400,
        endDate = 1676674800,
        maxLevel = 50,
        seasonNumber = 6,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season6,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season6
        }
    },
    [BattlePass.season7] = {
        startDate = 1676674800,
        endDate = 1687557600,
        maxLevel = 50,
        seasonNumber = 7,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season7,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season7
        }
    },
    [BattlePass.season8] = {
        startDate = 1687557600,
        endDate = 1700262000,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 8,
        experiencePerLevel = 1000,
        epilogueMultiplierOffset = 1.5,
        rewardsDisabled = true,
        icon = BedwarsImageId.season8,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season8
        }
    },
    [BattlePass.season9] = {
        startDate = 1700262000,
        endDate = 1712354400,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 9,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season9,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season9
        }
    },
    [BattlePass.season10] = {
        startDate = 1712354400,
        endDate = 1723240800,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 10,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season10,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season10
        }
    },
    [BattlePass.season11] = {
        startDate = 1723240800,
        endDate = 1734130800,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 11,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season11,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season11
        }
    },
    [BattlePass.season12] = {
        startDate = 1734130800,
        endDate = 1745013600,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 12,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season12,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season12
        }
    },
    [BattlePass.season13] = {
        startDate = 1745013600,
        endDate = 1757109600,
        maxLevel = 50,
        epilogueLevels = 5,
        seasonNumber = 13,
        experiencePerLevel = 1000,
        rewardsDisabled = true,
        icon = BedwarsImageId.season13,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass.season13
        }
    },
    [BattlePass.XMAS_2025] = {
        name = "Holiday 2025 Battle Pass",
        startDate = 1764975600,
        endDate = 1767999600,
        maxLevel = 30,
        experiencePerLevel = 1500,
        rewardsDisabled = true,
        icon = getItemMeta(ItemType.CHRISTMAS_TREE_DEPLOY).image
    },
    [BattlePass.LNY_2026] = {
        name = "Valentine & LNY 2026 Battle Pass",
        endDate = 1773698400,
        maxLevel = 30,
        experiencePerLevel = 1500,
        rewardsDisabled = true,
        icon = BedwarsImageId.LNY2026_FIRE_HORSE_RED_GOLD_ENVELOPE,
        startDate = (PlaceUtil.isStaging() or RunService:IsStudio()) and 1770023000 or 1771023600,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass[BattlePass.LNY_2026]
        }
    },
    [BattlePass.EASTER_2026] = {
        name = "Spring 2026 Battle Pass",
        endDate = 1778882400,
        maxLevel = 41,
        rewardsDisabled = true,
        icon = images.kits.grim_reaper.skins.kit_skin_grim_reaper_easter_render,
        startDate = (PlaceUtil.isStaging() or RunService:IsStudio()) and 1770023000 or 1775253600,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass[BattlePass.EASTER_2026]
        }
    },
    [BattlePass.SUMMER_2026] = {
        name = "Summer 2026 Battle Pass",
        endDate = 1785535200,
        maxLevel = 20,
        rewardsDisabled = true,
        icon = images.kits.miner.skins.kit_skin_miner_summer_render,
        startDate = (PlaceUtil.isStaging() or RunService:IsStudio()) and 1782447895 or 1782511200
    },
    [BattlePass.HALLOWEEN_2026] = {
        name = "Halloween 2026 Battle Pass",
        endDate = 1795215600,
        maxLevel = 35,
        rewardsDisabled = false,
        icon = images.ui.battle_pass.seasons.halloween_2026,
        startDate = (PlaceUtil.isStaging() or RunService:IsStudio()) and 1792188000 or 1792792800,
        paidTrackProduct = {
            productType = RobuxProductType.GamePass,
            productId = Gamepass[BattlePass.HALLOWEEN_2026]
        }
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 256
        return "BattlePassC"
    end
})

self.__index = self

function self.new(...) -- line: 261
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 265
    -- upvalues: t1 (copy)
    p1.bp = p2
    p1.metadata = t1[p2]
end

function self.getLevelFromExperience(p3, p4) -- line: 269
    local n1 = 0
    local n2 = 1
    local v4 = false

    while true do
        if v4 then
            n2 += 1
        else
            v4 = true
        end

        local maxLevel, epilogueLevels = p3.metadata.maxLevel, p3.metadata.epilogueLevels

        if epilogueLevels == nil then
            epilogueLevels = 0
        end

        if not (n2 <= maxLevel + epilogueLevels) then
            return n1
        end

        if p4 < p3:getTotalExperienceForLevel(n2) then
            break
        end

        n1 += 1
    end

    return n1
end

function self.getExperienceForLevel(p5, p6) -- line: 300
    if p6 == 0 then
        return 0
    end

    local v5 = 2000 + p6 * 1000

    if p5.metadata.maxLevel < p6 then
        v5 *= p6 - p5.metadata.maxLevel
    end

    return (math.ceil(v5))
end

function self.getTotalExperienceForLevel(p7, p8) -- line: 313
    local n3 = 0
    local n4 = 0
    local v6 = false

    while true do
        if v6 then
            n4 += 1
        else
            v6 = true
        end

        if n4 <= p8 then
            n3 += p7:getExperienceForLevel(n4)
            continue
        end

        break
    end

    return n3
end

function self.getCurrExperienceProgression(p9, p10, p11) -- line: 332
    return p10 - p9:getTotalExperienceForLevel(p11)
end

function self.getRequiredLevelForKit(_, p13, p14) -- line: 335
    -- upvalues: v1 (copy), BattlePassRewards (copy)
    local v7 = v1.values(BattlePassRewards)

    for _, v8 in v7[#v7 - p14 + 1] do
        if v8.kit == p13 then
            return v8.level
        end
    end
end

function self.getRewardThemeColor(_, p16) -- line: 344
    -- upvalues: EmoteMeta (copy), RewardDisplayType (copy), Theme (copy), BPRewardDisplayMeta (copy)
    local v9 = p16.kit ~= nil

    if not v9 then
        local comingSoon = p16.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v9 = comingSoon == RewardDisplayType.KIT
    end

    if v9 then
        return BPRewardDisplayMeta.kit.backgroundColor
    end

    local v10 = p16.kitSkin ~= nil

    if not v10 then
        local comingSoon = p16.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v10 = comingSoon == RewardDisplayType.KIT_SKIN
    end

    if v10 then
        return BPRewardDisplayMeta.kitSkin.backgroundColor
    end

    local v11 = p16.killEffect ~= nil

    if not v11 then
        local comingSoon = p16.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v11 = comingSoon == RewardDisplayType.KILL_EFFECT
    end

    if v11 then
        return BPRewardDisplayMeta.killEffect.backgroundColor
    end

    local v12 = p16.lobbyGadget ~= nil

    if not v12 then
        local comingSoon = p16.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v12 = comingSoon == RewardDisplayType.LOBBY_GADGET
    end

    if v12 then
        return BPRewardDisplayMeta.lobbyGadget.backgroundColor
    end

    local v13 = p16.emote ~= nil

    if not v13 then
        local comingSoon = p16.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v13 = comingSoon == RewardDisplayType.EMOTE
    end

    if not v13 then
        local v14 = p16.crate ~= nil

        if not v14 then
            local comingSoon = p16.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            v14 = comingSoon == RewardDisplayType.CRATE
        end

        if v14 then
            return BPRewardDisplayMeta.crate.backgroundColor
        end

        local v15 = p16.winEffect ~= nil

        if not v15 then
            local comingSoon = p16.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            v15 = comingSoon == RewardDisplayType.WIN_EFFECT
        end

        if v15 then
            return BPRewardDisplayMeta.winEffect.backgroundColor
        end

        local v16 = p16.bedBreakEffect ~= nil

        if not v16 then
            local comingSoon = p16.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            v16 = comingSoon == RewardDisplayType.BED_BREAK_EFFECT
        end

        if v16 then
            return BPRewardDisplayMeta.bedBreakEffect.backgroundColor
        end

        return Theme.backgroundTertiary
    end

    if p16.emote then
        if EmoteMeta[p16.emote].animation then
            return BPRewardDisplayMeta.emote.backgroundColor
        end

        return Theme.backgroundTertiary
    end
end

return {
    BattlePassMeta = t1,
    getBattlePassMetadata = function(p17) -- line: 250
        -- upvalues: t1 (copy)
        return t1[p17]
    end
}
