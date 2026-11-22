-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "NukeController"
    end
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 24
end

function self.onStart(_) -- line: 26
    -- upvalues: AudioManager (copy), make (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy)
    default.Client:OnEvent("Nuke", function(p3) -- line: 27
        -- upvalues: AudioManager (copy), make (copy), TweenService (copy), Workspace (copy), GameSound (copy)
        local v3 = make("Part", {
            Name = "NukePart",
            Anchored = true,
            CanCollide = false,
            Transparency = 0.6,
            Size = Vector3.new(30, 30, 30),
            Position = p3.position,
            Color = Color3.fromRGB(255, 255, 255),
            Material = Enum.Material.Neon,
            Shape = Enum.PartType.Ball,
            Parent = Workspace
        })

        task.wait(0.2)
        make("EqualizerSoundEffect", {
            Enabled = true,
            HighGain = 5,
            LowGain = 6,
            MidGain = 0,
            Parent = AudioManager:playAudioPlayer(GameSound.TNT_EXPLODE_1, {
                volumeMultiplier = 6,
                rollOffMaxDistance = 10000,
                position = p3.position
            })
        })

        local v5 = TweenService:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
            Size = Vector3.new(100, 100, 100),
            Color = Color3.fromRGB(250, 148, 28)
        })

        v5:Play()
        v5.Completed:Wait()

        local v6 = TweenService:Create(v3, TweenInfo.new(5, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
            Size = Vector3.new(150, 150, 150),
            Transparency = 1
        })

        v6:Play()
        v6.Completed:Wait()
        v3:Destroy()
    end)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/games/bedwars/lucky-blocks/nuke/nuke-controller@NukeController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
