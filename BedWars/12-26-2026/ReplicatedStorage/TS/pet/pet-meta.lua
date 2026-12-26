-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local PetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-type").PetType
local PetAnimationPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-types").PetAnimationPriority

local function penguinPet() -- line: 7
    -- upvalues: ReplicatedStorage (copy), AnimationType (copy)
    return {
        scaleMultiplier = 1,
        heightOffset = 0,
        spawnHeightOffset = 0,
        model = ReplicatedStorage.Assets.Pets.BabyPenguin,
        animations = {
            idle = AnimationType.PENGUIN_IDLE_2,
            walk = AnimationType.NORMAL_PENGUIN_WALK
        }
    }
end

return {
    PetMeta = {
        [PetType.CRAB] = {
            rotationOffset = -90,
            model = ReplicatedStorage.Assets.Pets.Crab,
            animations = {
                idle = AnimationType.CRAB_IDLE,
                walk = AnimationType.CRAB_WALK_RIGHT,
                dance = AnimationType.CRAB_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.CRAB_BLINK,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.CRAB_HEAD_SWAY,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.CRAB_HEAD_SCRATCH,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.TURTLE] = {
            spawnHeightOffset = 1.3,
            model = ReplicatedStorage.Assets.Pets.VictoriousTurtle,
            animations = {
                idle = AnimationType.TURTLE_IDLE,
                walk = AnimationType.TURTLE_WALK,
                dance = AnimationType.TURTLE_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.TURTLE_BLINK,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.TURTLE_HEAD_SWAY,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.TURTLE_HEAD_SCRATCH,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.DEFAULT_SPIDER] = {
            scaleMultiplier = 1.25,
            spawnHeightOffset = 1.9,
            model = ReplicatedStorage.Assets.Pets.Spider,
            animations = {
                idle = AnimationType.DEFAULT_SPIDER_IDLE,
                walk = AnimationType.DEFAULT_SPIDER_WALK,
                dance = AnimationType.DEFAULT_SPIDER_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.DEFAULT_SPIDER_LOOKING,
                        type = PetAnimationPriority.OVERRIDE
                    },
                    {
                        id = AnimationType.DEFAULT_SPIDER_SCRATCHING,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.GOLDEN_SNAKE] = {
            scaleMultiplier = 0.45,
            model = ReplicatedStorage.Assets.Pets.GoldenSnake,
            animations = {
                idle = AnimationType.GOLDEN_SNAKE_IDLE,
                walk = AnimationType.GOLDEN_SNAKE_WALK,
                dance = AnimationType.GOLDEN_SNAKE_DANCE
            }
        },
        [PetType.EGYPTIAN_CAT] = {
            scaleMultiplier = 0.7,
            spawnHeightOffset = 2.3,
            model = ReplicatedStorage.Assets.Pets.EgyptianCat,
            animations = {
                idle = AnimationType.EGYPTIAN_CAT_IDLE,
                walk = AnimationType.EGYPTIAN_CAT_WALK,
                dance = AnimationType.EGYPTIAN_CAT_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.EGYPTIAN_CAT_BLINK,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.EGYPTIAN_CAT_HEAD_SWAY,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.EGYPTIAN_CAT_HEAD_SCRATCH,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.JELLYFISH] = {
            scaleMultiplier = 1,
            heightOffset = 2,
            spawnHeightOffset = 5,
            model = ReplicatedStorage.Assets.Pets.Jellyfish,
            animations = {
                idle = AnimationType.JELLYFISH_IDLE,
                walk = AnimationType.JELLYFISH_IDLE,
                dance = AnimationType.JELLYFISH_SPAWN,
                passiveActions = {
                    {
                        id = AnimationType.JELLYFISH_ATTACK,
                        type = PetAnimationPriority.OVERLAY
                    }
                }
            }
        },
        [PetType.OWL] = {
            scaleMultiplier = 1,
            heightOffset = 2,
            spawnHeightOffset = 1.1,
            model = ReplicatedStorage.Assets.Pets.Owl,
            animations = {
                idle = AnimationType.OWL_FLY,
                walk = AnimationType.OWL_FLY,
                passiveActions = {}
            }
        },
        [PetType.DRAGON] = {
            scaleMultiplier = 1,
            heightOffset = -0.9,
            spawnHeightOffset = 3.5,
            model = ReplicatedStorage.Assets.Pets.Dragon,
            animations = {
                idle = AnimationType.DRAGON_IDLE,
                walk = AnimationType.DRAGON_WALK,
                dance = AnimationType.DRAGON_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.DRAGON_BLINK,
                        type = PetAnimationPriority.OVERLAY
                    },
                    {
                        id = AnimationType.DRAGON_HEAD_SWAY,
                        type = PetAnimationPriority.OVERLAY
                    }
                }
            }
        },
        [PetType.BABY_PENGUIN] = penguinPet(),
        [PetType.PIRATE_CAPTAIN_PENGUIN] = {
            scaleMultiplier = 1,
            heightOffset = 0,
            spawnHeightOffset = 2.8,
            model = ReplicatedStorage.Assets.Pets.CaptainPenguin,
            animations = {
                idle = AnimationType.PENGUIN_IDLE_2,
                walk = AnimationType.PENGUIN_WALK_2,
                passiveActions = {
                    {
                        id = AnimationType.CAPTAIN_PENGUIN_ABILITY,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.KING_PENGUIN] = {
            scaleMultiplier = 0.425,
            heightOffset = -1,
            spawnHeightOffset = 3,
            model = ReplicatedStorage.Assets.Pets.KingPenguin,
            animations = {
                idle = AnimationType.PENGUIN_IDLE_2,
                walk = AnimationType.PENGUIN_WALK_2,
                passiveActions = {
                    {
                        id = AnimationType.PENGUIN_JUMP_2,
                        type = PetAnimationPriority.OVERRIDE
                    },
                    {
                        id = AnimationType.PENGUIN_ATTACK_2,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        },
        [PetType.CHICKEN] = {
            scaleMultiplier = 1,
            heightOffset = 0,
            spawnHeightOffset = 0,
            model = ReplicatedStorage.Assets.Pets.Chicken,
            animations = {
                idle = AnimationType.CHICKEN_IDLE,
                walk = AnimationType.CHICKEN_RUN,
                dance = AnimationType.CHICKEN_FLAP
            }
        },
        [PetType.TURKEY] = {
            scaleMultiplier = 1,
            heightOffset = 0,
            spawnHeightOffset = 1.85,
            model = ReplicatedStorage.Assets.Pets.Turkey,
            animations = {
                idle = AnimationType.TURKEY_IDLE,
                walk = AnimationType.TURKEY_WALK,
                dance = AnimationType.TURKEY_DANCE,
                passiveActions = {
                    {
                        id = AnimationType.TURKEY_RUFFLE,
                        type = PetAnimationPriority.OVERRIDE
                    },
                    {
                        id = AnimationType.TURKEY_LOOK_AROUND,
                        type = PetAnimationPriority.OVERRIDE
                    },
                    {
                        id = AnimationType.TURKEY_PECK,
                        type = PetAnimationPriority.OVERRIDE
                    }
                }
            }
        }
    }
}
