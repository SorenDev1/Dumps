-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService = services.Players, services.ReplicatedStorage, services.TweenService
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "RainbowStaffGadgetController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1)
    p1.Name = "RainbowStaffGadgetController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), ProjectileSourceController (copy), default (copy), GameSound (copy)
    ProjectileSourceController.KnitStart(p2)
    default.Client:OnEvent("RainbowBridgeCreate", function(p3) -- line: 37
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), GameSound (copy)
        local Children = ReplicatedStorage.Assets.Misc.RainbowBridge:Clone():GetChildren()

        local function v3(p4) -- line: 40
            -- upvalues: p3 (copy), TweenService (copy)
            p4.Parent = p3.part

            if p4:IsA("Decal") then
                local Transparency = p4.Transparency

                p4.Transparency = 1
                TweenService:Create(p4, TweenInfo.new(1), {
                    Transparency = Transparency
                }):Play()
            end

            if p4:IsA("ParticleEmitter") then
                p4.Enabled = p3.usable
            end
        end

        for v4, v5 in Children do
            v3(v5, v4 - 1, Children)
        end

        local Transparency = p3.part.Transparency

        p3.part.Transparency = 1
        TweenService:Create(p3.part, TweenInfo.new(1), {
            Transparency = Transparency
        }):Play()

        if p3.usable then
            AudioManager:playAudio(GameSound.RAINBOW_BRIDGE_AURA, {
                rollOffMaxDistance = 40,
                looped = true,
                position = p3.part.Position,
                parent = p3.part,
                category = AudioCategory.COSMETICS
            })
        end

        if p3.creator == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.RAINBOW_BRIDGE_CREATE, {
                position = p3.part.Position,
                category = AudioCategory.COSMETICS
            })
        end
    end)
    default.Client:OnEvent("RainbowBridgeDestroy", function(p5) -- line: 80
        -- upvalues: TweenService (copy)
        local Children = p5.part:GetChildren()

        local function v6(p6) -- line: 83
            -- upvalues: p5 (copy), TweenService (copy)
            if p6:IsA("Decal") then
                TweenService:Create(p6, TweenInfo.new(p5.fadeTime), {
                    Transparency = 1
                }):Play()
            end
        end

        for v7, v8 in Children do
            v6(v8, v7 - 1, Children)
        end

        TweenService:Create(p5.part, TweenInfo.new(p5.fadeTime - 1), {
            Transparency = 1
        }):Play()
    end)
end

function self.getProjectileSource(_, p8) -- line: 98
    -- upvalues: getItemMeta (copy)
    local multiProjectileSource = getItemMeta(p8.itemType).multiProjectileSource

    if multiProjectileSource ~= nil then
        multiProjectileSource = multiProjectileSource.rainbow_bridge_gadget
    end

    return multiProjectileSource
end

function self.isRelevantItem(_, p10) -- line: 107
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.RAINBOW_STAFF
end

function self.onEnable(p11, p12, p13) -- line: 110
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.onEnable(p11, p12, p13)
end

function self.onDisable(p14) -- line: 113
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.onDisable(p14)
end

function self.onStartCharging(_) -- line: 116
end

function self.onStopCharging(_) -- line: 118
end

function self.onLaunch(_, _) -- line: 120
end

function self.onStartReload(_, _) -- line: 122
end

KnitClient.CreateController(self.new())

return nil
