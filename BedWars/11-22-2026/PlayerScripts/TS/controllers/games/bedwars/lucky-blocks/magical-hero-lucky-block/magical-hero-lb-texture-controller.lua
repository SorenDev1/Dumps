-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local HVFaction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "hero-villain-types").HVFaction
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [HVFaction.HERO] = images.blocks.lucky_blocks.magical_hero.hero,
    [HVFaction.VILLAIN] = images.blocks.lucky_blocks.magical_hero.villain
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "MagicalHeroLbTextureController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MagicalHeroLbTextureController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), KnitController (copy), HVFaction (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("MagicalHeroLuckyBlock", function(p3) -- line: 33
        -- upvalues: p2 (copy), KnitClient (copy), HVFaction (copy)
        if not p3:IsA("Part") then
            return nil
        end

        task.delay(0.001, function() -- line: 37
            -- upvalues: p3 (copy), p2 (copy), KnitClient (copy), HVFaction (copy)
            p2:updateLuckyBlockTexture(p3, KnitClient.Controllers.HeroVillainAssignmentController:getLocalHeroVillainAssignment() or HVFaction.HERO)
        end)
    end)
end

function self.updateAllLuckyBlockTextures(p4, p5) -- line: 42
    -- upvalues: CollectionService (copy)
    for v3, v4 in (CollectionService:GetTagged("MagicalHeroLuckyBlock")) do
        local _ = v3 - 1

        if v4:IsA("Part") then
            p4:updateLuckyBlockTexture(v4, p5)
        end
    end
end

function self.updateLuckyBlockTexture(_, p7, p8) -- line: 54
    -- upvalues: HVFaction (copy), t1 (copy)
    local Descendants = p7:GetDescendants()

    local function v5(p9) -- line: 56
        -- upvalues: p8 (copy), HVFaction (copy), t1 (copy)
        if p9:IsA("Texture") then
            p9.Texture = t1[p8]
            p9.Color3 = Color3.fromRGB(255, 255, 255)
        elseif p9:IsA("ParticleEmitter") and p8 == HVFaction.VILLAIN then
            p9.Color = ColorSequence.new(Color3.fromRGB(222, 217, 224), Color3.fromRGB(97, 18, 112))
        end
    end

    for v6, v7 in Descendants do
        v5(v7, v6 - 1, Descendants)
    end
end

KnitClient.CreateController(self.new())

return nil
