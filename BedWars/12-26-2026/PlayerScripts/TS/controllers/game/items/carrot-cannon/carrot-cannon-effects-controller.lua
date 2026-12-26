-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ExpireList, AudioManager, WatchCharacterAnimation = out.AudioCategory, out.ExpireList, out.AudioManager, out.WatchCharacterAnimation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CarrotCannonConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "carrot-cannon", "carrot-cannon-constants").CarrotCannonConstants
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "CarrotCannonEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CarrotCannonEffectsController"
    p1.hitMarkerOverflow = 0
    p1.effectCooldown = {}
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: MapUtil (copy), ExpireList (copy), AudioManager (copy), WatchCharacterAnimation (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), CarrotCannonConstants (copy), InventoryUtil (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("CarrotRocketExplode"):andThen(function(p3) -- line: 51
        -- upvalues: p2 (copy), Players (copy)
        p3:Connect(function(p4) -- line: 52
            -- upvalues: p2 (copy), Players (copy)
            if p4.shooter ~= Players.LocalPlayer then
                p2:playExplosion(p4.position)
            end
        end)
    end)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p5) -- line: 59
        -- upvalues: p2 (copy)
        if p5.projectile.Name == "carrot_rocket" then
            p2:playExplosion(p5.hitPosition)
        end
    end)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.CARROT_CANNON_SHOOT) }, function(p6, _) -- line: 65
        -- upvalues: p2 (copy), MapUtil (copy), ExpireList (copy), CarrotCannonConstants (copy), InventoryUtil (copy)
        local Character = p6.Character

        if not Character then
            return nil
        end

        local v3 = InventoryUtil.getHandItem(p6)

        if v3 ~= nil then
            v3 = v3.tool
        end

        if not v3 then
            return
        end

        local v4 = MapUtil.getOrCreate(p2.effectCooldown, p6.UserId, ExpireList.new(CarrotCannonConstants.COOLDOWN * 0.9))

        if #v4:getValues() >= 4 then
            return nil
        end

        v4:add(math.random())
        p2:playFireEffect(Character)
    end)
    EntityDamageEventZap.On(function(p8, _, _, _, p12, _, _, p15, _, _, _, _, _, _) -- line: 84
        -- upvalues: p2 (copy), Players (copy)
        if p8.PrimaryPart and p12 and p8 ~= Players.LocalPlayer.Character then
            local v5 = Players:GetPlayerFromCharacter(p12) == Players.LocalPlayer

            if v5 and (if p15 == nil then p15 else p15.paintBlast) then
                p2.hitMarkerOverflow = math.min(p2.hitMarkerOverflow + 1, 3)
            end
        end
    end)

    local n1 = 0

    RunService.Heartbeat:Connect(function() -- line: 101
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

function self.playFireEffect(_, p23) -- line: 114
    -- upvalues: KnitClient2 (copy), Players (copy), Workspace (copy), ItemType (copy), EffectUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.Position
    end

    local v7

    if not CurrentCamera or (p23:GetPrimaryPartCFrame().Position - CurrentCamera).Magnitude > 300 then
        return nil
    else
        v7 = p23 == Players.LocalPlayer.Character and KnitClient2.Controllers.ViewmodelController:isVisible() and KnitClient2.Controllers.ViewmodelController:getViewModel() or p23
    end

    local v9 = v7:FindFirstChild(ItemType.CARROT_CANNON)

    if not v9 then
        return nil
    end

    EffectUtil:playEffects(v9:GetDescendants(), nil)
end

function self.playExplosion(_, p25) -- line: 138
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
        rollOffMaxDistance = 200,
        position = p25,
        category = AudioCategory.EFFECTS
    })
    AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
        rollOffMaxDistance = 200,
        position = p25
    })
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 0.75
    })
    clone.CFrame = CFrame.new(p25)
    task.delay(2, function() -- line: 154
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
