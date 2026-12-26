-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GRASS = 0
t1[0] = "GRASS"
self.STONE = 1
t1[1] = "STONE"
self.WOOD = 2
t1[2] = "WOOD"
self.SAND = 3
t1[3] = "SAND"
self.VOID = 4
t1[4] = "VOID"
self.WOOL = 5
t1[5] = "WOOL"
self.SNOW = 6
t1[6] = "SNOW"
self.ICE = 7
t1[7] = "ICE"
self.GUM = 8
t1[8] = "GUM"

return {
    BlockFootstepSound = self,
    FootstepSounds = {
        [self.GRASS] = {
            volume = 0.18,
            walk = {
                GameSound.BLOCK_GRASS_FOOTSTEP_1,
                GameSound.BLOCK_GRASS_FOOTSTEP_2,
                GameSound.BLOCK_GRASS_FOOTSTEP_3,
                GameSound.BLOCK_GRASS_FOOTSTEP_4
            },
            run = {
                GameSound.BLOCK_GRASS_FOOTSTEP_1,
                GameSound.BLOCK_GRASS_FOOTSTEP_2,
                GameSound.BLOCK_GRASS_FOOTSTEP_3,
                GameSound.BLOCK_GRASS_FOOTSTEP_4
            }
        },
        [self.STONE] = {
            volume = 0.12,
            walk = {
                GameSound.BLOCK_STONE_FOOTSTEP_1,
                GameSound.BLOCK_STONE_FOOTSTEP_2,
                GameSound.BLOCK_STONE_FOOTSTEP_3,
                GameSound.BLOCK_STONE_FOOTSTEP_4
            },
            run = {
                GameSound.BLOCK_STONE_FOOTSTEP_1,
                GameSound.BLOCK_STONE_FOOTSTEP_2,
                GameSound.BLOCK_STONE_FOOTSTEP_3,
                GameSound.BLOCK_STONE_FOOTSTEP_4
            }
        },
        [self.WOOD] = {
            walk = {
                GameSound.BLOCK_WOOD_FOOTSTEP_1,
                GameSound.BLOCK_WOOD_FOOTSTEP_2,
                GameSound.BLOCK_WOOD_FOOTSTEP_3,
                GameSound.BLOCK_WOOD_FOOTSTEP_4
            },
            run = {
                GameSound.BLOCK_WOOD_FOOTSTEP_1,
                GameSound.BLOCK_WOOD_FOOTSTEP_2,
                GameSound.BLOCK_WOOD_FOOTSTEP_3,
                GameSound.BLOCK_WOOD_FOOTSTEP_4
            }
        },
        [self.SAND] = {
            walk = {
                sounds.gameplay.footsteps.sand_footstep_1,
                sounds.gameplay.footsteps.sand_footstep_2,
                sounds.gameplay.footsteps.sand_footstep_3,
                sounds.gameplay.footsteps.sand_footstep_4
            },
            run = {
                sounds.gameplay.footsteps.sand_footstep_1,
                sounds.gameplay.footsteps.sand_footstep_2,
                sounds.gameplay.footsteps.sand_footstep_3,
                sounds.gameplay.footsteps.sand_footstep_4
            }
        },
        [self.VOID] = {
            volume = 0.06,
            walk = {
                sounds.gameplay.footsteps.void_footstep_1,
                sounds.gameplay.footsteps.void_footstep_2,
                sounds.gameplay.footsteps.void_footstep_3,
                sounds.gameplay.footsteps.void_footstep_4
            },
            run = {
                sounds.gameplay.footsteps.void_footstep_1,
                sounds.gameplay.footsteps.void_footstep_2,
                sounds.gameplay.footsteps.void_footstep_3,
                sounds.gameplay.footsteps.void_footstep_4
            }
        },
        [self.WOOL] = {
            volume = 0.26,
            walk = {
                GameSound.BLOCK_WOOL_FOOTSTEP_1,
                GameSound.BLOCK_WOOL_FOOTSTEP_2,
                GameSound.BLOCK_WOOL_FOOTSTEP_3,
                GameSound.BLOCK_WOOL_FOOTSTEP_4
            },
            run = {
                GameSound.BLOCK_WOOL_FOOTSTEP_1,
                GameSound.BLOCK_WOOL_FOOTSTEP_2,
                GameSound.BLOCK_WOOL_FOOTSTEP_3,
                GameSound.BLOCK_WOOL_FOOTSTEP_4
            }
        },
        [self.ICE] = {
            volume = 0.26,
            walk = {
                GameSound.ICE_FOOTSTEP_1,
                GameSound.ICE_FOOTSTEP_2,
                GameSound.ICE_FOOTSTEP_3,
                GameSound.ICE_FOOTSTEP_4
            },
            run = {
                GameSound.ICE_FOOTSTEP_1,
                GameSound.ICE_FOOTSTEP_2,
                GameSound.ICE_FOOTSTEP_3,
                GameSound.ICE_FOOTSTEP_4
            }
        },
        [self.SNOW] = {
            volume = 0.26,
            walk = {
                GameSound.SNOW_FOOTSTEP_1,
                GameSound.SNOW_FOOTSTEP_2,
                GameSound.SNOW_FOOTSTEP_3,
                GameSound.SNOW_FOOTSTEP_4
            },
            run = {
                GameSound.SNOW_FOOTSTEP_1,
                GameSound.SNOW_FOOTSTEP_2,
                GameSound.SNOW_FOOTSTEP_3,
                GameSound.SNOW_FOOTSTEP_4
            }
        },
        [self.GUM] = {
            volume = 0.26,
            walk = {
                GameSound.GUM_FOOTSTEP_1,
                GameSound.GUM_FOOTSTEP_2,
                GameSound.GUM_FOOTSTEP_3,
                GameSound.GUM_FOOTSTEP_4
            },
            run = {
                GameSound.GUM_FOOTSTEP_1,
                GameSound.GUM_FOOTSTEP_2,
                GameSound.GUM_FOOTSTEP_3,
                GameSound.GUM_FOOTSTEP_4
            }
        }
    },
    DefaultFootstepSound = self.STONE,
    TerrainFootstepSounds = {
        [Enum.Material.Grass] = self.GRASS,
        [Enum.Material.LeafyGrass] = self.GRASS,
        [Enum.Material.Mud] = self.GRASS,
        [Enum.Material.Ground] = self.GRASS,
        [Enum.Material.Cobblestone] = self.STONE,
        [Enum.Material.CrackedLava] = self.STONE,
        [Enum.Material.Asphalt] = self.STONE,
        [Enum.Material.Rock] = self.STONE,
        [Enum.Material.Sand] = self.SAND,
        [Enum.Material.Snow] = self.SNOW,
        [Enum.Material.Ice] = self.ICE,
        [Enum.Material.Glacier] = self.ICE
    }
}
