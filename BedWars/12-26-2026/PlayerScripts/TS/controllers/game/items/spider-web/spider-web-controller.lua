-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager, WatchCollectionTag = out.AudioCategory, out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SpiderWebBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").SpiderWebBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "SpiderWebController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiderWebController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), WatchCollectionTag (copy), Linear (copy), Players (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("WebPlayer"):Connect(function(p3) -- line: 40
        -- upvalues: p2 (copy)
        p2:applyEffect(p3.player, p3.stun)
    end)
    default2.Client:Get("SpiderAttack"):Connect(function(p4) -- line: 43
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        if not p4.position then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(GameSound.SPIDER_ATTACK_1, GameSound.SPIDER_ATTACK_2, GameSound.SPIDER_ATTACK_3), {
            volumeMultiplier = 0.2,
            rollOffMaxDistance = 45,
            position = p4.position,
            category = AudioCategory.EFFECTS
        })
    end)
    WatchCollectionTag("spider_web", function(p5) -- line: 54
        -- upvalues: Linear (copy), Players (copy), default (copy)
        local v3 = p5:WaitForChild("Web", 3)

        if not v3 then
            return nil
        end

        local SpiderWebTeamId = p5:GetAttribute("SpiderWebTeamId")
        local Team = Players.LocalPlayer.Team

        if Team ~= nil then
            Team = Team.Name
        end

        local v4 = 0.99

        if Team == SpiderWebTeamId then
            local v5 = p5:WaitForChild("Indicator", 3)

            if v5 then
                v5.Transparency = 0.8
            end

            v4 = 0.8
        end

        default(2, Linear, function(p6) -- line: 72
            -- upvalues: v3 (copy)
            v3.Transparency = p6
        end, v3.Transparency, v4)
    end)
end

function self.applyEffect(_, p8, p9) -- line: 77
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), SpiderWebBalance (copy), BedwarsImageId (copy), GameSound (copy), WeldUtil (copy)
    local Character = p8.Character

    if not Character then
        return nil
    end

    local t4 = {}

    if p9 then
        local clone = ReplicatedStorage.Assets.Effects.SpiderWebEffect:Clone()

        clone.Parent = Character
        task.delay(2, function() -- line: 87
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    for _, child in ReplicatedStorage.Assets.Effects.WebEffectFolder:GetChildren() do
        child.Parent = Character
        table.insert(t4, child)
    end

    WeldUtil:weldCharacterAccessories(Character)

    local v6 = KnitClient.Controllers.StunController:showStatusBubble(Character, BedwarsImageId.SPIDER_WEB)

    task.delay(SpiderWebBalance.SPIDER_WEB_DEBUFF_TIME, function() -- line: 98
        -- upvalues: t4 (copy), v6 (copy)
        for _, v7 in t4 do
            v7:Destroy()
        end

        v6:DoCleaning()
    end)

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    AudioManager:playAudio(GameSound.SPIDER_WEB, {
        position = PrimaryPart,
        category = AudioCategory.EFFECTS
    })
end

KnitClient.CreateController(self.new())

return nil
