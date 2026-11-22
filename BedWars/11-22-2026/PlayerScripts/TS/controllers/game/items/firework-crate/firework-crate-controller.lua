-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "FireworkCrateController"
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
    p1.Name = "FireworkCrateController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioManager (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("FireworkLaunch"):Connect(function(p3) -- line: 34
        -- upvalues: p2 (copy)
        p2:launchFirework(p3.block.Position)
    end)
    default2.Client:Get("FireworkCratePlaced"):Connect(function(p4) -- line: 38
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.TNT_HISS_1, {
            fadeOutTime = 2,
            position = p4.position
        })
    end)
end

function self.launchFirework(_, p6) -- line: 45
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), FireworkType (copy), GameSound (copy)
    local v3 = p6 + Vector3.new(0, 48, 0)
    local clone = ReplicatedStorage.Assets.Effects.NewYearsFireworkRocket:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(p6))
    default(1, Linear, function(p7) -- line: 52
        -- upvalues: p6 (copy), v3 (copy), clone (copy)
        local v4 = p6:Lerp(v3, p7)

        clone:PivotTo(CFrame.new(v4))
        clone.Transparency = p7
    end):Play()
    AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
        position = p6
    })

    local v5 = AudioManager:playAudio(GameSound.FIREWORK_TRAIL, {
        looped = true,
        position = clone.CFrame.Position
    })

    task.delay(1, function() -- line: 65
        -- upvalues: v3 (copy), clone (copy), v5 (copy), KnitClient (copy), FireworkType (copy)
        if v5 ~= nil then
            v5:Destroy()
        end

        clone:Destroy()
        KnitClient.Controllers.FireworkController:playFireworkEffect(v3, FireworkType.FIREWORK_CRATE, {
            sizeMultiplier = 0.9,
            volumeMultiplier = 0.6,
            popSoundPlaybackSpeedMultiplier = 1
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
