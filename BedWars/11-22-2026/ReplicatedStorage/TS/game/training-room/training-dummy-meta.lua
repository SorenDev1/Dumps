-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TEAMMATE_DUMMY_1 = "tm_dummy_1"
t1.tm_dummy_1 = "TEAMMATE_DUMMY_1"
self.TEAMMATE_DUMMY_2 = "tm_dummy_2"
t1.tm_dummy_2 = "TEAMMATE_DUMMY_2"
self.NO_KNOCKBACK_ENEMY_DUMMY_1 = "nkb_dummy_1"
t1.nkb_dummy_1 = "NO_KNOCKBACK_ENEMY_DUMMY_1"
self.NO_KNOCKBACK_ENEMY_DUMMY_2 = "nkb_dummy_2"
t1.nkb_dummy_2 = "NO_KNOCKBACK_ENEMY_DUMMY_2"
self.NO_KNOCKBACK_ENEMY_DUMMY_3 = "nkb_dummy_3"
t1.nkb_dummy_3 = "NO_KNOCKBACK_ENEMY_DUMMY_3"
self.NO_KNOCKBACK_ENEMY_DUMMY_4 = "nkb_dummy_4"
t1.nkb_dummy_4 = "NO_KNOCKBACK_ENEMY_DUMMY_4"
self.NO_KNOCKBACK_ENEMY_DUMMY_5 = "nkb_dummy_5"
t1.nkb_dummy_5 = "NO_KNOCKBACK_ENEMY_DUMMY_5"
self.NO_KNOCKBACK_ENEMY_DUMMY_6 = "nkb_dummy_6"
t1.nkb_dummy_6 = "NO_KNOCKBACK_ENEMY_DUMMY_6"
self.KNOCKBACK_ENEMY_DUMMY_1 = "kb_dummy_1"
t1.kb_dummy_1 = "KNOCKBACK_ENEMY_DUMMY_1"
self.KNOCKBACK_ENEMY_DUMMY_2 = "kb_dummy_2"
t1.kb_dummy_2 = "KNOCKBACK_ENEMY_DUMMY_2"
self.KNOCKBACK_ENEMY_DUMMY_3 = "kb_dummy_3"
t1.kb_dummy_3 = "KNOCKBACK_ENEMY_DUMMY_3"
self.KNOCKBACK_ENEMY_DUMMY_4 = "kb_dummy_4"
t1.kb_dummy_4 = "KNOCKBACK_ENEMY_DUMMY_4"
self.KNOCKBACK_ENEMY_DUMMY_5 = "kb_dummy_5"
t1.kb_dummy_5 = "KNOCKBACK_ENEMY_DUMMY_5"
self.KNOCKBACK_ENEMY_DUMMY_6 = "kb_dummy_6"
t1.kb_dummy_6 = "KNOCKBACK_ENEMY_DUMMY_6"
self.WALKING_ENEMY_DUMMY_START_1 = "dummy_1_start"
t1.dummy_1_start = "WALKING_ENEMY_DUMMY_START_1"
self.WALKING_ENEMY_DUMMY_START_2 = "dummy_2_start"
t1.dummy_2_start = "WALKING_ENEMY_DUMMY_START_2"
self.WALKING_ENEMY_DUMMY_END_1 = "dummy_1_end"
t1.dummy_1_end = "WALKING_ENEMY_DUMMY_END_1"
self.WALKING_ENEMY_DUMMY_END_2 = "dummy_2_end"
t1.dummy_2_end = "WALKING_ENEMY_DUMMY_END_2"

local t4 = {
    [0] = {
        displayName = "Friendly Dummy",
        maxHealth = 100,
        teammate = true,
        spawnSignName = self.TEAMMATE_DUMMY_1
    },
    [1] = {
        displayName = "Friendly Dummy",
        maxHealth = 100,
        teammate = true,
        spawnSignName = self.TEAMMATE_DUMMY_2
    },
    [2] = {
        displayName = "Regular Enemy Dummy",
        maxHealth = 100,
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_1
    },
    [3] = {
        displayName = "Leather Enemy Dummy",
        maxHealth = 100,
        armorType = "LEATHER",
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_2
    },
    [4] = {
        displayName = "Iron Enemy Dummy",
        maxHealth = 100,
        armorType = "IRON",
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_3
    },
    [5] = {
        displayName = "Diamond Enemy Dummy",
        maxHealth = 100,
        armorType = "DIAMOND",
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_4
    },
    [6] = {
        displayName = "Emerald Enemy Dummy",
        maxHealth = 100,
        armorType = "EMERALD",
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_5
    },
    [7] = {
        displayName = "Void Enemy Dummy",
        maxHealth = 100,
        armorType = "VOID",
        teammate = false,
        noKnockback = true,
        spawnSignName = self.NO_KNOCKBACK_ENEMY_DUMMY_6
    },
    [8] = {
        displayName = "Regular Enemy Dummy",
        maxHealth = 100,
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_1
    },
    [9] = {
        displayName = "Leather Enemy Dummy",
        maxHealth = 100,
        armorType = "LEATHER",
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_2
    },
    [10] = {
        displayName = "Iron Enemy Dummy",
        maxHealth = 100,
        armorType = "IRON",
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_3
    },
    [11] = {
        displayName = "Diamond Enemy Dummy",
        maxHealth = 100,
        armorType = "DIAMOND",
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_4
    },
    [12] = {
        displayName = "Emerald Enemy Dummy",
        maxHealth = 100,
        armorType = "EMERALD",
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_5
    },
    [13] = {
        displayName = "Void Enemy Dummy",
        maxHealth = 100,
        armorType = "VOID",
        teammate = false,
        spawnSignName = self.KNOCKBACK_ENEMY_DUMMY_6
    }
}

t4[14] = {
    displayName = "Regular Enemy Dummy",
    maxHealth = 100,
    teammate = false,
    noKnockback = true,
    spawnSignName = self.WALKING_ENEMY_DUMMY_START_1,
    canMove = {
        startPositionSign = self.WALKING_ENEMY_DUMMY_START_1,
        endPositionSign = self.WALKING_ENEMY_DUMMY_END_1
    }
}
t4[15] = {
    displayName = "Leather Enemy Dummy",
    maxHealth = 100,
    armorType = "LEATHER",
    teammate = false,
    noKnockback = true,
    spawnSignName = self.WALKING_ENEMY_DUMMY_START_2,
    canMove = {
        startPositionSign = self.WALKING_ENEMY_DUMMY_START_2,
        endPositionSign = self.WALKING_ENEMY_DUMMY_END_2
    }
}

return {
    getTrainingDummyMeta = function(p1) -- getTrainingDummyMeta | line: 171
        -- upvalues: t4 (copy)
        return t4[p1]
    end,
    TrainingDummyMeta = t4,
    TrainingDummySigns = self
}
