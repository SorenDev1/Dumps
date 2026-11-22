-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.COMMON = "common"
t1.common = "COMMON"
self.RARE = "rare"
t1.rare = "RARE"
self.EPIC = "epic"
t1.epic = "EPIC"
self.LEGENDARY = "legendary"
t1.legendary = "LEGENDARY"

return {
    AchievementRank = self,
    AchievementRankMeta = {
        [self.COMMON] = {
            text = "Common",
            sound = GameSound.ACHIEVEMENT_UNLOCK_COMMON,
            frame = images.ui.achievements.ui.achievement_common_rare_frame,
            background = images.ui.achievements.ui.achievement_rank_background_common_rare
        },
        [self.RARE] = {
            text = "Rare",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 247, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(105, 166, 255))
            }),
            sound = GameSound.ACHIEVEMENT_UNLOCK_RARE,
            frame = images.ui.achievements.ui.achievement_common_rare_frame,
            background = images.ui.achievements.ui.achievement_rank_background_common_rare
        },
        [self.EPIC] = {
            text = "Epic",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 99, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(173, 48, 255))
            }),
            sound = GameSound.ACHIEVEMENT_UNLOCK_EPIC,
            frame = images.ui.achievements.ui.achievement_epic_frame,
            background = images.ui.achievements.ui.achievement_rank_background_epic
        },
        [self.LEGENDARY] = {
            text = "Legendary",
            gradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 204, 64)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 148, 23))
            }),
            sound = GameSound.ACHIEVEMENT_UNLOCK_LEGENDARY,
            frame = images.ui.achievements.ui.achievement_legendary_frame,
            background = images.ui.achievements.ui.achievement_rank_background_legendary
        }
    }
}
