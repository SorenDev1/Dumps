-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SNOWBALL_DODGEBALL = 0
t1[0] = "SNOWBALL_DODGEBALL"
self.ICE_FISHING = 1
t1[1] = "ICE_FISHING"
self.COLOR_BLOCK = 2
t1[2] = "COLOR_BLOCK"
self.FADING_PLATFORMS = 3
t1[3] = "FADING_PLATFORMS"
self.SNOWBOARDING = 4
t1[4] = "SNOWBOARDING"

local t4 = {
    [self.SNOWBALL_DODGEBALL] = {
        displayName = "Snowball Dodgeball",
        description = "Throw snowballs to knock the other team off their platform. Last team standing wins!",
        type = self.SNOWBALL_DODGEBALL,
        infoImage = images.queue.backgrounds.queue_winter_event_background_render_2,
        teamConfig = {
            teams = 2,
            targetSize = 16
        },
        winCondition = {
            elimTeamsPerc = 0.5
        },
        teamScoresHud = {
            title = "PLAYERS REMAINING"
        }
    },
    [self.ICE_FISHING] = {
        displayName = "Ice Fishing",
        description = "Catch fish to earn points. The team with the most points at the end wins.",
        duration = 50,
        type = self.ICE_FISHING,
        infoImage = images.queue.backgrounds.queue_winter_event_background_render,
        teamConfig = {
            teams = 2,
            targetSize = 8
        }
    },
    [self.COLOR_BLOCK] = {
        displayName = "Color Block",
        description = "Stay on the correct color blocks to win! The longer you stay alive the more points you earn.",
        type = self.COLOR_BLOCK,
        infoImage = images.game_modes.minigames.minigame_color_block_info_image,
        teamConfig = {
            teams = 2,
            targetSize = 4
        }
    },
    [self.FADING_PLATFORMS] = {
        displayName = "Fading Platforms",
        description = "Platforms will begin to fade away once stepped on and falling means elimination. Survive until half of the participating teams get eliminated.",
        type = self.FADING_PLATFORMS,
        infoImage = images.game_modes.minigames.minigame_fading_platforms_info_image,
        winCondition = {
            elimTeamsPerc = 0.5
        },
        teamScoresHud = {
            title = "PLAYERS REMAINING"
        }
    },
    [self.SNOWBOARDING] = {
        displayName = "Snowboarding",
        description = "Snowboard down a tricky course while being pursued by an avalanche that can eliminate you. The first half of the teams with at least one member to finish will move on to the next round.",
        disableAutoUnanchorPlayers = true,
        type = self.SNOWBOARDING,
        infoImage = images.game_modes.minigames.minigame_snowboarding_info_image,
        teamScoresHud = {
            title = "PLAYERS REMAINING",
            disable = true
        },
        winCondition = {
            elimTeamsPerc = 0.5
        },
        musicOverride = GameSound.SNOWBOARD_MUSIC
    }
}

return {
    MinigameType = self,
    getMinigameMeta = function(p1) -- line: 93
        -- upvalues: t4 (copy)
        return t4[p1]
    end
}
