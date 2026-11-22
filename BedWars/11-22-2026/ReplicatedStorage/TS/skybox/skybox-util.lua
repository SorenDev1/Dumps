-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Anime = 0
t1[0] = "Anime"
self.Blue = 1
t1[1] = "Blue"
self.Fireworks = 2
t1[2] = "Fireworks"
self.Night = 3
t1[3] = "Night"
self.NorthernLights = 4
t1[4] = "NorthernLights"
self.Pale = 5
t1[5] = "Pale"
self.Sunset = 6
t1[6] = "Sunset"
self.Void = 7
t1[7] = "Void"

return {
    SkyboxId = self,
    SkyboxTextureMeta = {
        [self.Anime] = {
            backTexture = images.environments.skyboxes.back_texture_2,
            downTexture = images.environments.skyboxes.down_texture_2,
            frontTexture = images.environments.skyboxes.front_texture_2,
            leftTexture = images.environments.skyboxes.left_texture_2,
            rightTexture = images.environments.skyboxes.right_texture_2,
            upTexture = images.environments.skyboxes.skybox_up_7
        },
        [self.Blue] = {
            backTexture = images.environments.skyboxes.back_texture_6,
            downTexture = images.environments.skyboxes.down_texture_3,
            frontTexture = images.environments.skyboxes.front_texture_3,
            leftTexture = images.environments.skyboxes.left_texture_6,
            rightTexture = images.environments.skyboxes.right_texture_6,
            upTexture = images.environments.skyboxes.up_texture_2
        },
        [self.Fireworks] = {
            backTexture = images.environments.skyboxes.back_texture_4,
            downTexture = images.environments.skyboxes.down_texture_3,
            frontTexture = images.environments.skyboxes.front_texture_5,
            leftTexture = images.environments.skyboxes.left_texture_4,
            rightTexture = images.environments.skyboxes.right_texture_7,
            upTexture = images.environments.skyboxes.up_texture_4
        },
        [self.Night] = {
            backTexture = images.environments.skyboxes.back_texture_8,
            downTexture = images.environments.skyboxes.down_texture_4,
            frontTexture = images.environments.skyboxes.front_texture_6,
            leftTexture = images.environments.skyboxes.left_texture_5,
            rightTexture = images.environments.skyboxes.right_texture_4,
            upTexture = images.environments.skyboxes.up_texture
        },
        [self.NorthernLights] = {
            backTexture = images.environments.skyboxes.back_texture_3,
            downTexture = images.environments.skyboxes.down_texture_7,
            frontTexture = images.environments.skyboxes.front_texture_7,
            leftTexture = images.environments.skyboxes.left_texture_7,
            rightTexture = images.environments.skyboxes.right_texture_5,
            upTexture = images.environments.skyboxes.up_texture_5
        },
        [self.Pale] = {
            backTexture = images.environments.skyboxes.back_texture_7,
            downTexture = images.environments.skyboxes.down_texture_6,
            frontTexture = images.environments.skyboxes.front_texture_4,
            leftTexture = images.environments.skyboxes.left_texture_8,
            rightTexture = images.environments.skyboxes.right_texture_8,
            upTexture = images.environments.skyboxes.up_texture_3
        },
        [self.Sunset] = {
            backTexture = images.environments.skyboxes.back_texture_5,
            downTexture = images.environments.skyboxes.down_texture_5,
            frontTexture = images.environments.skyboxes.front_texture_8,
            leftTexture = images.environments.skyboxes.left_texture_3,
            rightTexture = images.environments.skyboxes.right_texture_3,
            upTexture = images.environments.skyboxes.up_texture_6
        },
        [self.Void] = {
            backTexture = images.environments.skyboxes.back_texture,
            downTexture = images.environments.skyboxes.down_texture,
            frontTexture = images.environments.skyboxes.front_texture,
            leftTexture = images.environments.skyboxes.left_texture,
            rightTexture = images.environments.skyboxes.right_texture,
            upTexture = images.environments.skyboxes.skybox_up_3
        }
    }
}
