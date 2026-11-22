-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WorldId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "world", "world-id").WorldId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "VoidWorldAssetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidWorldAssetController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitClient (copy), KnitController (copy), WorldId (copy)
    KnitController.KnitStart(p2)

    local v3

    v3 = KnitClient.Controllers.WorldController:watchLocalWorld(function(p3) -- line: 29
        -- upvalues: p2 (copy), v3 (ref), WorldId (copy)
        if (if p3 == nil then p3 else p3.Name) ~= WorldId.VOID_WORLD then
            return
        end

        v3:Destroy()
        p2:preloadVoidAssets()
    end)
end

function self.preloadVoidAssets(_) -- line: 40
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.VOID_CRAB_BASIC_ATTACK,
            GameSound.VOID_CRAB_BEAM_ATTACK,
            GameSound.VOID_CRAB_DAMAGED,
            GameSound.VOID_CRAB_DEATH,
            GameSound.VOID_CRAB_FOOTSTEPS,
            GameSound.VOID_CRAB_LUNGE_ATTACK
        },
        animations = {
            AnimationType.VOID_CRAB_BEAM_ATTACK,
            AnimationType.VOID_CRAB_LEFT_ATTACK,
            AnimationType.VOID_CRAB_RIGHT_ATTACK,
            AnimationType.VOID_CRAB_WALKING,
            AnimationType.VOID_CRAB_ATTACKED,
            AnimationType.VOID_CRAB_MIDDLE_ATTACK
        }
    })
end

KnitClient.CreateController(self.new())

return nil
