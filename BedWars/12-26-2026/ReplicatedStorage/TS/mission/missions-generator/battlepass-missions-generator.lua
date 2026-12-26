-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MissionGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission-generator-type").MissionGenerator
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local BaseMissionsGenerator = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "base-missions-generator").BaseMissionsGenerator
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BattlepassMissionsGenerator"
    end,
    __index = BaseMissionsGenerator
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: BattlePassUtils (copy), ItemType (copy), MissionGenerator (copy), PlayerLevelUtil (copy), BaseMissionsGenerator (copy)
    local BATTLEPASS = MissionGenerator.BATTLEPASS
    local t4 = {
        {
            name = "Get %s kills",
            stages = {
                {
                    type = "PlayerKill",
                    progress = 5
                }
            }
        },
        {
            name = "Win %s games",
            stages = {
                {
                    type = "GameWin",
                    progress = 1
                }
            }
        },
        {
            name = "Deal %s damage",
            stages = {
                {
                    type = "PlayerDamage",
                    progress = 800
                }
            }
        },
        {
            name = "Spend %s emeralds",
            stages = {
                {
                    type = "SpendResource",
                    progress = 16,
                    resource = ItemType.EMERALD
                }
            }
        },
        {
            name = "Spend %s diamonds",
            stages = {
                {
                    type = "SpendResource",
                    progress = 30,
                    resource = ItemType.DIAMOND
                }
            }
        },
        {
            name = "Break %s blocks",
            stages = {
                {
                    type = "BlockBreak",
                    progress = 10
                }
            }
        },
        {
            name = "Travel %s blocks with Telepearls",
            stages = {
                {
                    type = "TelepearlTeleport",
                    progress = 150
                }
            }
        },
        {
            name = "Deal %s damage with arrows",
            stages = {
                {
                    type = "ArrowDamage",
                    progress = 250
                }
            }
        },
        {
            name = "Use %s fireballs",
            stages = {
                {
                    type = "UseProjectile",
                    progress = 5,
                    projectileType = "fireball"
                }
            }
        },
        {
            name = "Purchase the Crossbow",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 1,
                    resource = ItemType.WOOD_CROSSBOW
                        or ItemType.FLOWER_CROSSBOW
                        or ItemType.TACTICAL_CROSSBOW
                        or ItemType.FALCONER_CROSSBOW
                        or ItemType.LIFE_CROSSBOW
                        or ItemType.OG_WOOD_CROSSBOW
                }
            }
        },
        {
            name = "Research %s enchant",
            stages = {
                {
                    type = "GetEnchant",
                    progress = 2
                }
            }
        },
        {
            name = "Get Double Kills (2 kills in a row)",
            stages = {
                {
                    type = "DoubleKill",
                    progress = 2
                }
            }
        },
        {
            name = "Purchase Obsidian Blocks",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 1,
                    resource = ItemType.OBSIDIAN
                }
            }
        },
        {
            name = "Kill Diamond Guardians",
            stages = {
                {
                    type = "KillDiamondGuardians",
                    progress = 3
                }
            }
        },
        {
            name = "Throw %s Gloops",
            stages = {
                {
                    type = "UseProjectile",
                    progress = 4,
                    projectileType = "glue_trap"
                }
            }
        },
        {
            name = "Place %s TNT",
            stages = {
                {
                    type = "BlockPlace",
                    progress = 5,
                    block = ItemType.TNT
                }
            }
        },
        {
            name = "Purchase %s Tesla Traps",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 3,
                    resource = ItemType.TESLA_TRAP
                }
            }
        },
        {
            name = "Purchase %s Diamond Armor",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 1,
                    resource = ItemType.DIAMOND_CHESTPLATE
                }
            }
        }
    }
    local t25 = {
        {
            name = "Get %s kills",
            stages = {
                {
                    type = "PlayerKill",
                    progress = 20
                }
            }
        },
        {
            name = "Win %s games",
            stages = {
                {
                    type = "GameWin",
                    progress = 5
                }
            }
        },
        {
            name = "Deal %s damage",
            stages = {
                {
                    type = "PlayerDamage",
                    progress = 6000
                }
            }
        },
        {
            name = "Break %s beds",
            stages = {
                {
                    type = "BedBreak",
                    progress = 3
                }
            }
        },
        {
            name = "Spend %s emeralds",
            stages = {
                {
                    type = "SpendResource",
                    progress = 90,
                    resource = ItemType.EMERALD
                }
            }
        },
        {
            name = "Spend %s diamonds",
            stages = {
                {
                    type = "SpendResource",
                    progress = 110,
                    resource = ItemType.DIAMOND
                }
            }
        },
        {
            name = "Break %s blocks",
            stages = {
                {
                    type = "BlockBreak",
                    progress = 30
                }
            }
        },
        {
            name = "Travel %s blocks with Telepearls",
            stages = {
                {
                    type = "TelepearlTeleport",
                    progress = 600
                }
            }
        },
        {
            name = "Deal %s damage with arrows",
            stages = {
                {
                    type = "ArrowDamage",
                    progress = 1000
                }
            }
        },
        {
            name = "Defeat the Titan",
            stages = {
                {
                    type = "KillTitanBoss",
                    progress = 2
                }
            }
        },
        {
            name = "Purchase %s Emerald Sword",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 1,
                    resource = ItemType.EMERALD_SWORD
                }
            }
        },
        {
            name = "Purchase %s Headhunter",
            stages = {
                {
                    type = "ShopPurchase",
                    progress = 1,
                    resource = ItemType.HEADHUNTER
                }
            }
        }
    }
    local BATTLE_PASS_SEASON_NUMBER = BattlePassUtils.BATTLE_PASS_SEASON_NUMBER

    if BATTLE_PASS_SEASON_NUMBER == nil then
        BATTLE_PASS_SEASON_NUMBER = BattlePassUtils.BATTLE_PASS_SEASON
    end

    local t26 = {
        missionIdPrefix = "BATTLE_PASS_" .. tostring(BATTLE_PASS_SEASON_NUMBER),
        numDailyMissions = 2 + PlayerLevelUtil.BP_EXTRA_DAILY.numExtraMissions,
        numWeeklyMissions = 2,
        dailyMissionAmount = 2000,
        weeklyMissionAmount = 8000,
        icon = BattlePassUtils.BATTLE_PASS_SEASON_ICON
    }

    BaseMissionsGenerator.constructor(p1, BATTLEPASS, t4, t25, t26, not BattlePassUtils.isActiveBattlePass())
end

function self.onGenerateDailyMissions(p2, p3) -- line: 234
    -- upvalues: BattlePassUtils (copy), BedwarsImageId (copy), PlayerLevelUtil (copy)
    local function v3(p4, p5) -- line: 236
        -- upvalues: p2 (copy), p3 (copy), BattlePassUtils (copy), BedwarsImageId (copy), PlayerLevelUtil (copy)
        if #p3 - PlayerLevelUtil.BP_EXTRA_DAILY.numExtraMissions <= p5 then
            p4.playerLevelReq = PlayerLevelUtil.BP_EXTRA_DAILY.levelReq
        end

        p4.reward = {
            name = "BattlePass XP",
            icon = BedwarsImageId.TICKET,
            rewards = {
                {
                    battlepassXP = {
                        battlepass = BattlePassUtils.BATTLE_PASS_SEASON,
                        amount = p2:getDailyMissionRewardAmount()
                    }
                }
            }
        }
    end

    for v4, v5 in p3 do
        v3(v5, v4 - 1, p3)
    end

    return p3
end

function self.onGenerateWeeklyMissions(p6, p7) -- line: 258
    -- upvalues: BattlePassUtils (copy), BedwarsImageId (copy)
    local function v6(p8) -- line: 260
        -- upvalues: p6 (copy), BattlePassUtils (copy), BedwarsImageId (copy)
        p8.reward = {
            name = "BattlePass XP",
            icon = BedwarsImageId.TICKET,
            rewards = {
                {
                    battlepassXP = {
                        battlepass = BattlePassUtils.BATTLE_PASS_SEASON,
                        amount = p6:getDailyMissionRewardAmount()
                    }
                }
            }
        }
    end

    for v7, v8 in p7 do
        v6(v8, v7 - 1, p7)
    end

    return p7
end

return {
    BattlepassMissionsGenerator = self,
    BattlepassMissionsStore = self.new()
}
