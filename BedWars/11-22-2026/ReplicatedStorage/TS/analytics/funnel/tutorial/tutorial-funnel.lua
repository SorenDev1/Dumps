-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STARTED_TUTORIAL = "STARTED_TUTORIAL"
t1.STARTED_TUTORIAL = "STARTED_TUTORIAL"
self.COLLECTED_IRON = "COLLECTED_IRON"
t1.COLLECTED_IRON = "COLLECTED_IRON"
self.BOUGHT_ITEMS = "BOUGHT_ITEMS"
t1.BOUGHT_ITEMS = "BOUGHT_ITEMS"
self.PLACED_AND_BROKE_BLOCKS = "PLACED_AND_BROKE_BLOCKS"
t1.PLACED_AND_BROKE_BLOCKS = "PLACED_AND_BROKE_BLOCKS"
self.PROTECTED_BED = "PROTECTED_BED"
t1.PROTECTED_BED = "PROTECTED_BED"
self.REACHED_DIAMOND_EMERALD_GENERATORS = "REACHED_DIAMOND_EMERALD_GENERATORS"
t1.REACHED_DIAMOND_EMERALD_GENERATORS = "REACHED_DIAMOND_EMERALD_GENERATORS"
self.PURCHASED_TEAM_UPGRADE = "PURCHASED_TEAM_UPGRADE"
t1.PURCHASED_TEAM_UPGRADE = "PURCHASED_TEAM_UPGRADE"
self.BROKE_ENEMY_BED = "BROKE_ENEMY_BED"
t1.BROKE_ENEMY_BED = "BROKE_ENEMY_BED"
self.FINAL_KILL = "FINAL_KILL"
t1.FINAL_KILL = "FINAL_KILL"
self.FINISHED_TUTORIAL = "FINISHED_TUTORIAL"
t1.FINISHED_TUTORIAL = "FINISHED_TUTORIAL"

return {
    TUTORIAL_FUNNEL_NAME = "Tutorial Funnel",
    TutorialFunnelStepId = self,
    TUTORIAL_FUNNEL_STEPS = {
        [self.STARTED_TUTORIAL] = {
            step = 1,
            name = "Started Tutorial"
        },
        [self.COLLECTED_IRON] = {
            step = 2,
            name = "Collected Iron"
        },
        [self.BOUGHT_ITEMS] = {
            step = 3,
            name = "Bought Items"
        },
        [self.PLACED_AND_BROKE_BLOCKS] = {
            step = 4,
            name = "Placed and Broke Blocks"
        },
        [self.PROTECTED_BED] = {
            step = 5,
            name = "Protected Bed"
        },
        [self.REACHED_DIAMOND_EMERALD_GENERATORS] = {
            step = 6,
            name = "Reached Diamond/Emerald Generators"
        },
        [self.PURCHASED_TEAM_UPGRADE] = {
            step = 7,
            name = "Purchased Team Upgrade"
        },
        [self.BROKE_ENEMY_BED] = {
            step = 8,
            name = "Broke Enemy Bed"
        },
        [self.FINAL_KILL] = {
            step = 9,
            name = "Final Kill"
        },
        [self.FINISHED_TUTORIAL] = {
            step = 10,
            name = "Finished Tutorial"
        }
    }
}
