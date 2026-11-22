-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "DeliciousDiamondsController"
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
    p1.Name = "DeliciousDiamondsController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EntityUtil (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("DiamondShieldGet"):Connect(function() -- line: 34
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v3 then
            return nil
        end

        local v4 = v3:getInstance()

        if v4 == nil then
            return nil
        end

        AudioManager:playAudio(GameSound.DIAMOND_SHIELD, {
            position = v4.HumanoidRootPart.Position
        })

        local clone = ReplicatedStorage.Assets.Effects.DiamondShieldEffect:Clone()

        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        clone.CFrame = CFrame.new(v4.HumanoidRootPart.Position)
        task.delay(2, function() -- line: 52
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
