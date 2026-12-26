-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BarbarianRageBarWrapper = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "bedwars", "kit", "kits", "barbarian", "ui", "barbarian-rage-bar").BarbarianRageBarWrapper
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BarbarianKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "barbarian", "barbarian-kit").BarbarianKit
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "PvPArenaBarbarianAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.BARBARIAN)
    p1.Name = "PvPArenaBarbarianAugmentController"
end

function self.onGameInit(p2) -- line: 33
    -- upvalues: PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.onGameInit(p2)
end

function self.onActivated(_) -- line: 36
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), BarbarianRageBarWrapper (copy), CreateRoduxApp (copy), ClientStore (copy), BarbarianKit (copy), GameSound (copy)
    Players.LocalPlayer:GetAttributeChangedSignal("BarbarianRageLevel"):Connect(function() -- line: 37
        -- upvalues: Players (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "KitBarbarianSetRage",
            rage = Players.LocalPlayer:GetAttribute("BarbarianRageLevel")
        })
    end)

    local v3 = BarbarianKit.SwordProgression[1]

    ClientStore.changed:connect(function(p4, p5) -- line: 44
        -- upvalues: v3 (ref), AudioCategory (copy), AudioManager (copy), Players (copy), BarbarianKit (copy), GameSound (copy)
        if p4.Kit.barbarianRage ~= p5.Kit.barbarianRage then
            local v4 = BarbarianKit.getSwordProgress(Players.LocalPlayer)

            if v4.prev ~= v3 then
                v3 = v4.prev

                if p4.Kit.barbarianRage > p5.Kit.barbarianRage then
                    AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
                        category = AudioCategory.UI
                    })
                end
            end
        end
    end)
    CreateRoduxApp("BarbarianRageBar", BarbarianRageBarWrapper, {})
end

KnitClient.CreateController(self.new())

return nil
