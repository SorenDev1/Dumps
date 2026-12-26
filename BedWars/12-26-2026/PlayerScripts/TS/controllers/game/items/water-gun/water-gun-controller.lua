-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "WaterGunController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WaterGunController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitClient2 (copy), KnitController (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:preloadForItemType(ItemType.WATER_GUN, {
        sounds = {
            GameSound.WATER_HIT_1,
            GameSound.WATER_HIT_2,
            GameSound.WATER_HIT_3,
            GameSound.WATER_HIT_4,
            GameSound.WATER_SHOT_1,
            GameSound.WATER_SHOT_2,
            GameSound.WATER_SHOT_3,
            GameSound.WATER_SHOT_4
        }
    })
end

KnitClient.CreateController(self.new())

return nil
