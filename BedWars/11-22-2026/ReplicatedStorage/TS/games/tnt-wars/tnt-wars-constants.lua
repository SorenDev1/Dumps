-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.LEFT = 0
t1[0] = "LEFT"
self.RIGHT = 1
t1[1] = "RIGHT"

return {
    CORE_HP = 1500,
    CoreOrientation = self,
    EXPLOSIVE_DAMAGE = {
        [ExplosionType.TNT_BALLOON_TNT] = 25,
        [ExplosionType.TNT_WARS_CANNON_TNT] = 25,
        [ExplosionType.TNT] = 25,
        [ExplosionType.FIREBALL] = 15,
        [ExplosionType.EXPLODING_ARROW] = 5
    },
    CORE_COLORS = {
        Color3.fromRGB(240, 145, 240),
        Color3.fromRGB(240, 225, 25)
    },
    TNT_WARS_IMAGE_ID = {
        PURPLE_CORE = images.game_modes.tnt_wars.cores.purple_core,
        YELLOW_CORE = images.game_modes.tnt_wars.cores.yellow_core,
        DEAD_CORE = images.game_modes.tnt_wars.cores.dead_core,
        LOGO = images.ui.common.logo,
        GRASS_BLOCK = images.ui.renders.blocks.grass_block,
        BILLBOARD = images.ui.common.billboard
    }
}
