-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, AudioManager, WatchCharacterAnimation = out.ExpireList, out.AudioManager, out.WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PaintShotgunConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "paint-shotgun", "paint-shotgun-constants").PaintShotgunConstants
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PaintShotgunEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PaintShotgunEffectsController"
    p1.hitMarkerOverflow = 0
    p1.effectCooldown = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: MapUtil (copy), ExpireList (copy), AudioManager (copy), WatchCharacterAnimation (copy), Players (copy), RunService (copy), KnitController (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), PaintShotgunConstants (copy), InventoryUtil (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.PAINT_SHOTGUN_SHOOT) }, function(p3, _) -- line: 47
        -- upvalues: p2 (copy), MapUtil (copy), ExpireList (copy), Players (copy), PaintShotgunConstants (copy), InventoryUtil (copy)
        local Character = p3.Character

        if not Character or p3 == Players.LocalPlayer then
            return nil
        end

        local v3 = InventoryUtil.getHandItem(p3)

        if v3 ~= nil then
            v3 = v3.tool
        end

        if not v3 then
            return
        end

        local v4 = MapUtil.getOrCreate(p2.effectCooldown, p3.UserId, ExpireList.new(PaintShotgunConstants.COOLDOWN * 0.9))

        if #v4:getValues() >= 2 then
            return nil
        end

        v4:add(math.random())
        p2:playShotgunEffect(Character)
    end)
    EntityDamageEventZap.On(function(p5, _, _, _, p9, _, _, p12, _, _, _, _, _, _) -- line: 70
        -- upvalues: p2 (copy), Players (copy)
        if not (p5.PrimaryPart and p9) then
            return
        end

        if Players:GetPlayerFromCharacter(p9) == Players.LocalPlayer and (if p12 == nil then p12 else p12.paintBlast) then
            p2.hitMarkerOverflow = math.min(p2.hitMarkerOverflow + 1, 3)
        end
    end)

    local n1 = 0

    RunService.Heartbeat:Connect(function() -- line: 87
        -- upvalues: p2 (copy), n1 (ref), AudioManager (copy), GameSound (copy)
        if tick() - n1 < 0.1 then
            return nil
        end

        if not (p2.hitMarkerOverflow > 0) then
            return
        end

        p2.hitMarkerOverflow -= 1
        AudioManager:playAudio(GameSound.ARROW_HIT, {
            volumeMultiplier = 0.2
        })
        n1 = tick()
    end)
end

function self.playShotgunEffect(_, p20) -- line: 100
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), Workspace (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    local AudioManager2, PAINT_SHOTGUN_BLAST, t5, Position

    if not CurrentCamera or (p20:GetPrimaryPartCFrame().Position - CurrentCamera).Magnitude > 300 then
        return nil
    else
        AudioManager2 = AudioManager
        PAINT_SHOTGUN_BLAST = GameSound.PAINT_SHOTGUN_BLAST
        t5 = {}

        if p20 ~= Players.LocalPlayer.Character then
            Position = p20:GetPrimaryPartCFrame().Position
        end
    end

    t5.position = Position
    AudioManager2:playAudio(PAINT_SHOTGUN_BLAST, t5)

    local v7 = (p20 == Players.LocalPlayer.Character and KnitClient2.Controllers.ViewmodelController:isVisible() and KnitClient2.Controllers.ViewmodelController:getViewModel() or p20):FindFirstChild(ItemType.PAINT_SHOTGUN)

    if not v7 then
        return nil
    end

    EffectUtil:playEffects(v7:GetDescendants(), nil)
end

KnitClient.CreateController(self.new())

return nil
