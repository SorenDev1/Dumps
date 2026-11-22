-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HALLOWEEN_GRAVEYARD = "halloween_graveyard"
t1.halloween_graveyard = "HALLOWEEN_GRAVEYARD"
self.HALLOWEEN_GRAVEYARD_2023 = "halloween_graveyard_2023"
t1.halloween_graveyard_2023 = "HALLOWEEN_GRAVEYARD_2023"
self.SKELETON_BOSS = "skeleton_boss"
t1.skeleton_boss = "SKELETON_BOSS"
self.HALLOWEEN_BOSS = "halloween_boss"
t1.halloween_boss = "HALLOWEEN_BOSS"
self.HALLOWEEN_OBBY = "halloween_obby"
t1.halloween_obby = "HALLOWEEN_OBBY"
self.HALLOWEEN_MAZE = "halloween_maze"
t1.halloween_maze = "HALLOWEEN_MAZE"
self.WINTER_MINIGAME_MOUNTAIN = "winter_minigame_mountain"
t1.winter_minigame_mountain = "WINTER_MINIGAME_MOUNTAIN"
self.HALLOWEEN_2024_STAGE_1 = "halloween_2024_stage_1"
t1.halloween_2024_stage_1 = "HALLOWEEN_2024_STAGE_1"
self.HALLOWEEN_2024_STAGE_2 = "halloween_2024_stage_2"
t1.halloween_2024_stage_2 = "HALLOWEEN_2024_STAGE_2"
self.HALLOWEEN_2024_STAGE_3 = "halloween_2024_stage_3"
t1.halloween_2024_stage_3 = "HALLOWEEN_2024_STAGE_3"
self.HALLOWEEN_2025_STAGE_2 = "halloween_2025_stage_2"
t1.halloween_2025_stage_2 = "HALLOWEEN_2025_STAGE_2"

return {
    SceneKey = self
}
