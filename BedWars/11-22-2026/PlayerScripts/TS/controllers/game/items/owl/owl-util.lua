-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "OwlUtil"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 23
end

function self.setOwlTarget(p2, p3, p4) -- line: 25
    p2.userTargetMap[p3.UserId] = p4
end

function self.getOwlTarget(p5, p6) -- line: 31
    return p5.userTargetMap[p6.UserId]
end

function self.setOwlClientModel(p7, p8, p9) -- line: 36
    p7.userOwlMap[p8.UserId] = p9
end

function self.getOwlClientModelByUser(p10, p11) -- line: 42
    return p10.userOwlMap[p11.UserId]
end

function self.deattachOwl(p12, p13) -- line: 47
    p12.userOwlMap[p13.UserId] = nil
    p12.userTargetMap[p13.UserId] = nil
end

function self.linkOwls(p14, p15, p16) -- line: 55
    p14.owlMap[p15] = p16
end

function self.unlinkOwls(p17, p18) -- line: 61
    p17.owlMap[p18] = nil
end

function self.getClientOwlFromServerOwl(p19, p20) -- line: 66
    return p19.owlMap[p20]
end

function self.getOwlHootSound(p21, p22) -- line: 71
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p22.Character then
        return p21.owlHootSound
    end

    local v4 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p22.Character)]
    local owl = v4.owl

    if owl ~= nil then
        owl = owl.owlHootSound
    end

    if owl then
        return v4.owl.owlHootSound
    end

    return p21.owlHootSound
end

function self.getOwlCuteSound(p23, p24) -- line: 86
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p24.Character then
        return p23.owlCuteSound
    end

    local v6 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p24.Character)]
    local owl = v6.owl

    if owl ~= nil then
        owl = owl.owlCuteSound
    end

    if owl then
        return v6.owl.owlCuteSound
    end

    return p23.owlCuteSound
end

function self.getOwlShootSound(p25, p26) -- line: 101
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    if not p26.Character then
        return p25.owlShootingSound
    end

    local v8 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p26.Character)]
    local owl = v8.owl

    if owl ~= nil then
        owl = owl.owlShootSound
    end

    if owl then
        return v8.owl.owlShootSound
    end

    return p25.owlShootingSound
end

function self.isDodoWhisper(_, p28) -- line: 116
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy)
    return p28.Character ~= nil and KnitClient.Controllers.KitSkinController:getKitSkin(p28.Character) == BedwarsKitSkin.DODO_WHISPER
end

function self.playOwlVocalSound(p29, p30, p31, p32, p33) -- line: 119
    -- upvalues: AudioCategory (copy), AudioManager (copy), make (copy)
    local v9 = if p33 == nil then 1 else p33
    local v10 = p29:isDodoWhisper(p31)

    if v10 and math.random() > p29.dodoWhisperVocalPlaybackChance then
        return nil
    end

    local v11 = AudioManager:playAudio(p30, {
        rollOffMaxDistance = 220,
        position = p32,
        volumeMultiplier = v9,
        category = AudioCategory.EFFECTS
    })
    local v12 = v11:getAudioPlayer()

    if v10 and v12 then
        v11:getMaid():GiveTask(make("PitchShiftSoundEffect", {
            Parent = v12,
            Octave = 0.92 + math.random() * 0.16
        }))
    end
end

self.dodoWhisperVocalPlaybackChance = 0.35
self.userOwlMap = {}
self.userTargetMap = {}
self.owlMap = {}
self.owlHootSound = {
    GameSound.OWL_HOOT_1,
    GameSound.OWL_HOOT_2,
    GameSound.OWL_HOOT_3,
    GameSound.OWL_HOOT_4
}
self.owlShootingSound = {
    GameSound.OWL_SHOOT_1,
    GameSound.OWL_SHOOT_2,
    GameSound.OWL_SHOOT_3
}
self.owlCuteSound = {
    GameSound.OWL_CUTE_1,
    GameSound.OWL_CUTE_2
}

return {
    OwlUtil = self
}
