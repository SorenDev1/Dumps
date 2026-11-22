-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-eggs")
local EggHunt2026Egg, EggHunt2026EggMeta = v1.EggHunt2026Egg, v1.EggHunt2026EggMeta
local EggHunt2025Egg = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "old-eggs").EggHunt2025Egg

return {
    EggHuntEvent_2026_Missions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil.generateMissions({
        {
            name = "Teamwork Egg: Deposit 6 Diamonds in the team crate",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.TEAM_WORK_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2025Egg.TEAM_WORK_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2025Egg.TEAM_WORK_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2025Egg.TEAM_WORK_EGG].order
        },
        {
            name = "Sword Egg: Kill a player with sword",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.SWORD_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.SWORD_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.SWORD_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.SWORD_EGG].order
        },
        {
            name = "Dance Party Egg: Join a dance emote with 3 or more players",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.DANCE_PARTY_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.DANCE_PARTY_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.DANCE_PARTY_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.DANCE_PARTY_EGG].order
        },
        {
            name = "Enchant Egg: Get an Enchant from the Enchant Table",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.ENCHANT_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.ENCHANT_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.ENCHANT_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.ENCHANT_EGG].order
        },
        {
            name = "Friendship Egg: Win a game with a friend",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.FRIENDSHIP_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.FRIENDSHIP_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.FRIENDSHIP_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.FRIENDSHIP_EGG].order
        },
        {
            name = "Deviled Egg: Emote after killing a player",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.DEVIL_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.DEVIL_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.DEVIL_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.DEVIL_EGG].order
        },
        {
            name = "Cracked Egg: Kill a person with fall damage",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.CRACKED_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.CRACKED_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.CRACKED_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.CRACKED_EGG].order
        },
        {
            name = "Titan Egg: Kill the Titan",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.TITAN_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_EGG].order
        },
        {
            name = "Sky Egg: Build up to the height limit",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.SKY_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.SKY_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.SKY_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.SKY_EGG].order
        },
        {
            name = "Fragile Egg: ?",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.FALL_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.FALL_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.FALL_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.FALL_EGG].order
        },
        {
            name = "Burnt Egg: ?",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.BURNT_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.BURNT_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.BURNT_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.BURNT_EGG].order
        },
        {
            name = "Void's Reclaim Egg: ???",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.VOID_TRIBUTE_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.VOID_TRIBUTE_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.VOID_TRIBUTE_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.VOID_TRIBUTE_EGG].order
        },
        {
            name = "Shear Egg: ?",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.SHEER_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.SHEER_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.SHEER_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.SHEER_EGG].order
        },
        {
            name = "Void's Eye Egg: ???",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.VOID_EYE_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.VOID_EYE_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.VOID_EYE_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.VOID_EYE_EGG].order
        },
        {
            name = "Lobby Egg: ?",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.LOBBY_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.LOBBY_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.LOBBY_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.LOBBY_EGG].order
        },
        {
            name = "Dozen Egg: ???",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.DOZEN_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.DOZEN_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.DOZEN_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.DOZEN_EGG].order
        },
        {
            name = "Titan Disco Egg: ???",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.TITAN_DANCE_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_DANCE_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_DANCE_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.TITAN_DANCE_EGG].order
        },
        {
            name = "Rotten Egg: ?",
            progressAllowedInCustomMatches = false,
            rewardAmount = 1,
            metaId = EggHunt2026Egg.ROTTEN_EGG,
            stages = {
                {
                    type = "Manual",
                    progress = 1
                }
            },
            reward = {
                name = EggHunt2026EggMeta[EggHunt2026Egg.ROTTEN_EGG].name,
                icon = EggHunt2026EggMeta[EggHunt2026Egg.ROTTEN_EGG].image
            },
            layoutOrder = EggHunt2026EggMeta[EggHunt2026Egg.ROTTEN_EGG].order
        }
    })
}
