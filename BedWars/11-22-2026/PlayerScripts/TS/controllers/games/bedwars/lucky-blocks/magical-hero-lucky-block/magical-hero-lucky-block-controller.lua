-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService, Workspace = services.CollectionService, services.ReplicatedStorage, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BreakBlockEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").BreakBlockEventZap
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local HVFaction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "hero-villain-types").HVFaction
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.MAGICAL_HERO_LB_HIT_1,
    GameSound.MAGICAL_HERO_LB_HIT_2,
    GameSound.MAGICAL_HERO_LB_HIT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "MagicalHeroLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MagicalHeroLuckyBlockController"
    p1.effectMaidMap = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), BreakBlockEventZap (copy), ItemType (copy), HVFaction (copy), default (copy), GameSound (copy), t1 (copy)
    KnitController.KnitStart(p2)

    local PreloadController = KnitClient.Controllers.PreloadController
    local MAGICAL_HERO_LUCKY_BLOCK = ItemType.MAGICAL_HERO_LUCKY_BLOCK
    local t5 = {}
    local t6 = {
        GameSound.MAGICAL_HERO_LB_BREAK,
        GameSound.MAGICAL_VILLAIN_LB_SPAWN
    }
    local v3 = #t6

    table.move(t1, 1, #t1, v3 + 1, t6)
    t5.sounds = t6
    PreloadController:preloadForItemType(MAGICAL_HERO_LUCKY_BLOCK, t5)
    ClientSyncEvents.DamageBlock:connect(function(p3) -- line: 53
        -- upvalues: BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ItemType (copy), t1 (copy)
        if p3.blockType ~= ItemType.MAGICAL_HERO_LUCKY_BLOCK then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
            position = BlockEngine:getWorldPosition(p3.blockPosition),
            category = AudioCategory.GAMEPLAY
        })
    end)
    BreakBlockEventZap.On(function(p4, p5, _, _, _) -- line: 62
        -- upvalues: p2 (copy), BlockEngine (copy), AudioManager (copy), ItemType (copy), GameSound (copy)
        if p5 ~= ItemType.MAGICAL_HERO_LUCKY_BLOCK then
            return nil
        end

        local v4 = BlockEngine:getWorldPosition(p4)

        AudioManager:playAudio(GameSound.MAGICAL_HERO_LB_BREAK, {
            position = v4
        })

        local v5 = p2.effectMaidMap[v4]

        if v5 ~= nil then
            v5:DoCleaning()
        end
    end)
    default.Client:Get("HeroLuckyBlockSpawn"):Connect(function(p9) -- line: 89
        -- upvalues: p2 (copy), KnitClient (copy), ItemType (copy), HVFaction (copy)
        p2:spawnMagicalHeroLuckyBlock(ItemType.MAGICAL_HERO_LUCKY_BLOCK, p9.initialSpawnPosition, p9.targetPosition, p9.arriveTime)

        local v7 = p2:applySpawnEffects(KnitClient.Controllers.HeroVillainAssignmentController:getLocalHeroVillainAssignment() or HVFaction.HERO, p9.targetPosition)

        p2.effectMaidMap[p9.targetPosition] = v7
    end)
end

function self.applySpawnEffects(_, p11, p12) -- line: 98
    -- upvalues: AudioManager (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), HVFaction (copy), GameSound (copy)
    local v8 = Maid.new()

    if p11 == HVFaction.VILLAIN then
        AudioManager:playAudio(GameSound.MAGICAL_VILLAIN_LB_SPAWN, {
            position = p12
        })

        local clone = ReplicatedStorage.Assets.Effects.VillainLuckyBlock:Clone()

        clone.Parent = Workspace
        clone:MoveTo((Vector3.new(p12.X, p12.Y + 2.65, p12.Z)))
        v8:GiveTask(clone)

        local Moon = clone.Moon

        Moon:PivotTo(CFrame.new(p12.X, p12.Y + 9, p12.Z))
        Moon:SetAttribute("RotationSpeed", 50)
        CollectionService:AddTag(Moon, "RotatingObject")
    else
        AudioManager:playAudio(GameSound.MAGICAL_HERO_LB_SPAWN, {
            position = p12
        })

        local clone = ReplicatedStorage.Assets.Effects.HeroLuckyBlock:Clone()

        clone.Parent = Workspace
        clone:MoveTo((Vector3.new(p12.X, p12.Y + 2.65, p12.Z)))
        v8:GiveTask(clone)

        local Star = clone.Star

        Star:PivotTo(CFrame.new(p12.X, p12.Y + 9, p12.Z))
        Star:SetAttribute("RotationSpeed", 50)
        CollectionService:AddTag(Star, "RotatingObject")
    end

    return v8
end

function self.spawnMagicalHeroLuckyBlock(_, p14, p15, p16, p17) -- line: 129
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    local v11 = ReplicatedStorage.Assets.Blocks:FindFirstChild(p14)

    if v11 ~= nil then
        v11 = v11:Clone()
    end

    v11.Parent = Workspace
    AudioManager:playAudio(GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_2, {
        rollOffMaxDistance = 120,
        rollOffMinDistance = 10,
        parent = v11.PrimaryPart
    })
    v11.PrimaryPart:PivotTo(CFrame.new(p15))

    local v12 = TweenInfo.new(p17, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)

    TweenService:Create(v11.PrimaryPart, v12, {
        CFrame = CFrame.new(p16)
    }):Play()
    task.delay(p17, function() -- line: 146
        -- upvalues: v11 (ref)
        v11:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
