-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local laserColorSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "laser-sword", "laser-sword-table").laserColorSelect
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LaserSwordController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "LaserSwordController"
end

function self.isRelevantItem(_, p3) -- line: 32
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.LASER_SWORD
end

function self.onEnable(p4, p5, _) -- line: 35
    -- upvalues: AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), laserColorSelect (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.LASER_SWORD_EQUIP)
    p4:setupYield(function() -- line: 37
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WIZARD_BALL_CAST, {})

        return function() -- line: 39
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end
    end)

    local v4 = laserColorSelect:selectRandom()

    p4:onHandItemModel(p5, function(p7) -- line: 48
        -- upvalues: v4 (copy)
        for _, descendant in p7:GetDescendants() do
            if descendant:IsA("BasePart") then
                if descendant.Name == "Inner" then
                    descendant.Color = v4.inner
                end

                if descendant.Name == "Outer" then
                    descendant.Color = v4.outer
                end
            end

            if descendant:IsA("Trail") then
                descendant.Color = v4.trail
            end

            if descendant:IsA("Beam") then
                descendant.Color = v4.trail
            end
        end
    end)
end

function self.onDisable(_) -- line: 67
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.LASER_SWORD_DEEQUIP, {
        category = AudioCategory.COSMETICS
    })
end

function self.KnitStart(p9) -- line: 72
    -- upvalues: KnitClient (copy), HandKnitController (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p9)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.LASER_SWORD, {
        animations = {
            AnimationType.LASER_SWORD_SWING_2,
            AnimationType.LASER_SWORD_SWING_1,
            AnimationType.WIZARD_BALL_CAST
        },
        sounds = {
            GameSound.LASER_SWORD_SWING_1,
            GameSound.LASER_SWORD_SWING_2,
            GameSound.LASER_SWORD_SWING_3
        }
    })
end

KnitClient.CreateController(self.new())

return nil
