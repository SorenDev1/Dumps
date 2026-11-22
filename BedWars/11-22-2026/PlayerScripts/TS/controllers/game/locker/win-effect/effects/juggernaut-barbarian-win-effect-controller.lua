-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "JuggernautBarbarianWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.JUGGERNAUT_BARBARIAN)
    p1.Name = "JuggernautBarbarianWinEffectController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: WinEffect (copy)
    WinEffect.KnitStart(p2)
end

function self.onWin(_, p4) -- line: 36
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local Character = p4.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v3 = EntityUtil:getEntity(p4)

    if not v3 then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    clone.Parent = Workspace
    clone.CFrame = Character.CFrame
    EffectUtil:playEffects({
        clone
    }, v3:getInstance(), {
        sizeMultiplier = 3
    })

    local TNT_EXPLODE_1 = GameSound.TNT_EXPLODE_1
    local PrimaryPart = v3:getInstance().PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local t4 = {
        position = PrimaryPart
    }

    t4.category = AudioCategory.COSMETICS
    AudioManager:playAudio(TNT_EXPLODE_1, t4)
end

KnitClient.CreateController(self.new())

return nil
