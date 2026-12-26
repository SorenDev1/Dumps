-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local LuckyBlockRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "lucky-block-drop-enums").LuckyBlockRarity
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "LuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LuckyBlockController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), LuckyBlockRarity (copy), default (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("OpenLuckyBlock", function(p3) -- line: 32
        -- upvalues: BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), LuckyBlockRarity (copy), EffectUtil (copy)
        local rarity = p3.rarity
        local clone

        if rarity == LuckyBlockRarity.COMMON then
            clone = ReplicatedStorage.Assets.Effects.LuckyBlock.OpenCommon:Clone()
        elseif rarity == LuckyBlockRarity.UNCOMMON then
            clone = ReplicatedStorage.Assets.Effects.LuckyBlock.OpenUncommon:Clone()
        elseif rarity == LuckyBlockRarity.RARE then
            clone = ReplicatedStorage.Assets.Effects.LuckyBlock.OpenRare:Clone()
        elseif rarity == LuckyBlockRarity.EPIC then
            clone = ReplicatedStorage.Assets.Effects.LuckyBlock.OpenEpic:Clone()
        elseif rarity == LuckyBlockRarity.LEGENDARY then
            clone = ReplicatedStorage.Assets.Effects.LuckyBlock.OpenLegendary:Clone()
        end

        if not clone then
            return nil
        end

        clone.Transparency = 1
        clone.Anchored = true

        local v3 = BlockEngine:getWorldPosition(p3.blockPosition)

        clone.CFrame = CFrame.new(v3)
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 5,
            disableEffectsAfterSec = 4
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
