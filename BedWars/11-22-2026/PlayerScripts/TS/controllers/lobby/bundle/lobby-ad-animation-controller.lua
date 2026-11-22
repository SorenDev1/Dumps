-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ContentProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ContentProvider
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LobbyAdAnimation"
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
    p1.Name = "LobbyAdAnimation"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), ContentProvider (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("music-ad", function(p3) -- line: 34
        -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), ContentProvider (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local SPIRIT_ASSASSIN_AD = AnimationType.SPIRIT_ASSASSIN_AD
        local SPIRIT_ASSASSIN_LOOP = GameSound.SPIRIT_ASSASSIN_LOOP
        local v3 = GameAnimationUtil:getAnimation(SPIRIT_ASSASSIN_AD)
        local v4 = AudioManager:createAudioPlayer(SPIRIT_ASSASSIN_LOOP, {
            rollOffMinDistance = 50,
            rollOffMaxDistance = 70,
            volume = 0.5,
            category = AudioCategory.COSMETICS,
            rollOffMode = Enum.RollOffMode.Linear
        })

        ContentProvider:PreloadAsync({
            v3,
            v4
        })

        if not p3.PrimaryPart then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local v5 = p3:WaitForChild("Humanoid", 5)

        if not v5 then
            default.Warn("[LobbyAdAnimation] Timed out waiting for " .. p3:GetFullName() .. ".Humanoid")

            return nil
        end

        local v6 = v5:WaitForChild("Animator", 5)

        if v6 then
            v4.Parent = p3.PrimaryPart
            v4.Looping = true

            local track = v6:LoadAnimation(v3)

            track.Looped = true
            track:Play()
            v4:Play()

            return
        end

        default.Warn("[LobbyAdAnimation] Timed out waiting for " .. v5:GetFullName() .. ".Animator")

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
