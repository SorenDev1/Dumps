-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BananarangLobbyGadgetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BananarangLobbyGadgetController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not PlaceUtil.isLobbyServer() then
        return nil
    end

    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 37
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p3:isCancelled() or not p3.shooter or p3.projectileType ~= "bananarang" then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.shooter)

        if not (if PlayerFromCharacter == nil then PlayerFromCharacter else PlayerFromCharacter.Character) then
            return nil
        end

        AudioManager:createAudioPlayer(GameSound.BANANARANG_FLYING_LOOP, {
            looping = true,
            volume = 2,
            play = true,
            category = AudioCategory.COSMETICS,
            parent = p3.projectile:FindFirstChildWhichIsA("BasePart")
        })

        if PlayerFromCharacter ~= Players.LocalPlayer then
            return
        end

        local BANANARANG_THROW = GameSound.BANANARANG_THROW
        local PrimaryPart = PlayerFromCharacter.Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local t4 = {
            position = PrimaryPart,
            volumeMultiplier = 0.5
        }

        t4.category = AudioCategory.COSMETICS
        AudioManager:playAudio(BANANARANG_THROW, t4)
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.BOOMERANG_THROW)
    end)
end

KnitClient.CreateController(self.new())

return nil
