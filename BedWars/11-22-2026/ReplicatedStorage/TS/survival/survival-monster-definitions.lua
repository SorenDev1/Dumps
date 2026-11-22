-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SurvivalMonsterLootCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-monster-loot-table-definitions").SurvivalMonsterLootCategory

return {
    SurvivalMonsterDefinitions = {
        [MonsterType.NORMAL_PENGUIN] = {
            modelName = "NormalPenguin",
            baseHealth = 100,
            baseDamage = 10,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 0,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 3.8 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER1
        },
        [MonsterType.BIG_PENGUIN] = {
            modelName = "BigPenguin",
            baseHealth = 260,
            baseDamage = 20,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 7,
            blockDamage = 10,
            hitbox = Vector3.new(7, 7, 7),
            blockHeight = 3,
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 6 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.TALL_PENGUIN] = {
            modelName = "TallPenguin",
            baseHealth = 200,
            baseDamage = 15,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 2,
            blockDamage = 10,
            hitbox = Vector3.new(4, 7, 4),
            blockHeight = 2,
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 4 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER1
        },
        [MonsterType.BABY_PENGUIN] = {
            modelName = "BabyPenguin",
            baseHealth = 60,
            baseDamage = 34,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 8,
            blockDamage = 100,
            hitbox = Vector3.new(1, 1, 1),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 4.2 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER1
        },
        [MonsterType.BOMBER_PENGUIN] = {
            modelName = "BomberPenguin",
            baseHealth = 100,
            baseDamage = 18,
            walkSpeedMultiplier = 1.5,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 4,
            blockDamage = 10,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 3.8 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER2
        },
        [MonsterType.ULTRA_BOMBER_PENGUIN] = {
            modelName = "BomberPenguin",
            baseHealth = 250,
            baseDamage = 18,
            walkSpeedMultiplier = 1.75,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 4,
            blockDamage = 20,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 3.8 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.KING_PENGUIN] = {
            modelName = "KingPenguin",
            baseHealth = 1500,
            baseDamage = 40,
            walkSpeedMultiplier = 0.5,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 11,
            blockDamage = 75,
            blockHeight = 3,
            hitbox = Vector3.new(4, 4, 4),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 10 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER5
        },
        [MonsterType.SNIPER_PENGUIN] = {
            modelName = "SniperPenguin",
            walkSpeedMultiplier = 1.25,
            baseHealth = 80,
            baseDamage = 0,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 6,
            blockDamage = 3,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.SNIPER_PENGUIN_WALKING_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.SNIPER_PENGUIN_SHOOT_2
            },
            sounds = {
                attack = { GameSound.SNIPER_FIRE },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 10 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER2
        },
        [MonsterType.ULTRA_SNIPER_PENGUIN] = {
            modelName = "SniperPenguin",
            baseHealth = 150,
            baseDamage = 0,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 6,
            blockDamage = 3,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.SNIPER_PENGUIN_WALKING_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.SNIPER_PENGUIN_SHOOT_2
            },
            range = 20 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.BOXER_PENGUIN] = {
            modelName = "BoxerPenguin",
            baseHealth = 125,
            baseDamage = 20,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 1,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 4 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.WIZARD_PENGUIN] = {
            modelName = "WizardPenguin",
            baseHealth = 150,
            baseDamage = 25,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 8,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 5 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.PARACHUTE_PENGUIN] = {
            modelName = "ParachutePenguin",
            baseHealth = 100,
            baseDamage = 15,
            spawnAtTimeRatioInWave = 0,
            spawnsAtWave = 0,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 3.8 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER3
        },
        [MonsterType.CANNON_PENGUIN] = {
            modelName = "CannonPenguin",
            baseHealth = 80,
            baseDamage = 10,
            spawnAtTimeRatioInWave = 0,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 5 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER1
        },
        [MonsterType.SAILOR_PENGUIN] = {
            modelName = "SailorPenguin",
            baseHealth = 80,
            baseDamage = 10,
            spawnAtTimeRatioInWave = 0,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.PENGUIN_ATTACK_2
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 5 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER1
        },
        [MonsterType.CAPTAIN_PENGUIN] = {
            modelName = "CaptainPenguin",
            baseHealth = 300,
            baseDamage = 20,
            spawnAtTimeRatioInWave = 0,
            blockDamage = 5,
            hitbox = Vector3.new(3, 3, 3),
            animations = {
                walk = AnimationType.PENGUIN_WALK_2,
                jump = AnimationType.PENGUIN_JUMP_2,
                idle = AnimationType.PENGUIN_IDLE_2,
                attack = AnimationType.CAPTAIN_PENGUIN_ATTACK
            },
            sounds = {
                attack = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3
                },
                passive = {
                    maxInterval = 50,
                    minInterval = 1,
                    sounds = { GameSound.PENGUIN_SQUAWK_1 }
                }
            },
            range = 3.8 * BLOCK_SIZE,
            lootCategory = SurvivalMonsterLootCategory.TIER2
        }
    }
}
