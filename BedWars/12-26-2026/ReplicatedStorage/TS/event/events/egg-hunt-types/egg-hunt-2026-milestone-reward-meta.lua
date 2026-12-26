-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local Consumable = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").Consumable
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local Badges = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "badge").Badges
local EggHuntMilestoneReward = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-milestone-types").EggHuntMilestoneReward
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [EggHuntMilestoneReward.EGG_HUNT_LUCKY_CRATE] = {
        name = "Lucky Crate",
        display = {
            rewardTypeText = "Lucky Crate",
            image = BedwarsImageId.LUCKY_CRATE_RENDER
        },
        reward = {
            consumable = {
                amount = 1,
                consumableType = Consumable.LEVEL_UP_CRATE
            }
        }
    },
    [EggHuntMilestoneReward.EGG_HUNT_EMOTE_2] = {
        name = EmoteMeta[EmoteType.EASTER_GRIM_LAUGHING].name,
        display = {
            rewardTypeText = "Emote",
            image = EmoteMeta[EmoteType.EASTER_GRIM_LAUGHING].image
        },
        reward = {
            emote = EmoteType.EASTER_GRIM_LAUGHING
        }
    },
    [EggHuntMilestoneReward.EGG_HUNT_BP_XP_MULTIPLIER1] = {
        name = getConsumableMeta(Consumable.BATTLE_PASS_1_5X).displayName,
        display = {
            rewardTypeText = "Battle Pass XP Multiplier",
            image = getConsumableMeta(Consumable.BATTLE_PASS_1_5X).image
        },
        reward = {
            consumable = {
                consumableType = Consumable.BATTLE_PASS_1_5X
            }
        }
    },
    [EggHuntMilestoneReward.EGG_HUNT_BP_XP_MULTIPLIER2] = {
        name = getConsumableMeta(Consumable.BATTLE_PASS_2X).displayName,
        display = {
            rewardTypeText = "Battle Pass XP Multiplier",
            image = getConsumableMeta(Consumable.BATTLE_PASS_2X).image
        },
        reward = {
            consumable = {
                consumableType = Consumable.BATTLE_PASS_2X
            }
        }
    }
}
local EGG_HUNT_TITLE_1 = EggHuntMilestoneReward.EGG_HUNT_TITLE_1
local name = TitleMeta[TitleType.EGG_HUNT_2026].name

if name == nil then
    name = TitleMeta[TitleType.EGG_HUNT_2026].text
end

local t2 = {
    name = name,
    display = {
        rewardTypeText = "Title",
        text = TitleMeta[TitleType.EGG_HUNT_2026].text
    }
}

t2.reward = {
    title = TitleType.EGG_HUNT_2026
}
t1[EGG_HUNT_TITLE_1] = t2
t1[EggHuntMilestoneReward.EGG_HUNT_DIAMOND_LUCKY_CRATE] = {
    name = getConsumableMeta(Consumable.DIAMOND_LUCKY_CRATE).displayName,
    display = {
        rewardTypeText = "Diamond Lucky Crate",
        image = getConsumableMeta(Consumable.DIAMOND_LUCKY_CRATE).image
    },
    reward = {
        consumable = {
            consumableType = Consumable.DIAMOND_LUCKY_CRATE
        }
    }
}
t1[EggHuntMilestoneReward.BEDWARS_EGG_HUNT_BADGE] = {
    name = "Egg Hunt 2026 Badge",
    display = {
        rewardTypeText = "Badge",
        image = images.events.egg_hunt.bedwars_egg_hunt_badge_display_image
    },
    reward = {
        robloxBadge = Badges.EGG_HUNT_2026
    }
}

local EGG_HUNT_TITLE_2 = EggHuntMilestoneReward.EGG_HUNT_TITLE_2
local name2 = TitleMeta[TitleType.EGGCEPTIONAL].name

if name2 == nil then
    name2 = TitleMeta[TitleType.EGGCEPTIONAL].text
end

local t3 = {
    name = name2,
    display = {
        rewardTypeText = "Title",
        text = TitleMeta[TitleType.EGGCEPTIONAL].text
    }
}

t3.reward = {
    title = TitleType.EGGCEPTIONAL
}
t1[EGG_HUNT_TITLE_2] = t3

return {
    Easter2026MilestoneRewardMeta = t1
}
