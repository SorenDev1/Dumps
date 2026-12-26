-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, ReplicatedStorage = services.CollectionService, services.HttpService, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "SpiritGardenerSeedController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "SpiritGardenerSeedController"
    p1.pickupListenerActive = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 40
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.SPIRIT_GARDENER_ENERGY }
end

function self.pickDisplayModel(_, p5, _) -- line: 43
    -- upvalues: ReplicatedStorage (copy)
    return {
        repStorageModel = ReplicatedStorage.Assets.Misc.SpiritGardenerEnergy,
        collectionTag = p5
    }
end

function self.onWillRemoveEntity(_, _, _, p10, p11) -- line: 49
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), HttpService (copy), RunService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
    if not p10 then
        return nil
    end

    local SPIRIT_GARDENER_SPIRIT_ORB_START_COLLECT, _ = GameSound.SPIRIT_GARDENER_SPIRIT_ORB_START_COLLECT, GameSound.SPIRIT_GARDENER_SPIRIT_ORB_COLLECTED
    local grove = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p10)].grove

    if grove then
        SPIRIT_GARDENER_SPIRIT_ORB_START_COLLECT = grove.collectStartSound

        local _ = grove.collectedSound
    end

    AudioManager:playAudio(SPIRIT_GARDENER_SPIRIT_ORB_START_COLLECT, {
        volumeMultiplier = 0.5,
        category = AudioCategory.EFFECTS
    })

    local clone = p11:Clone()

    clone.Parent = Workspace
    clone:PivotTo(p11:GetPivot())

    if not clone.PrimaryPart then
        return nil
    end

    local n1 = 0
    local Character = p10.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("UpperTorso")
    end

    if Character == nil then
        return nil
    end

    local v4 = HttpService:GenerateGUID(false)

    RunService:BindToRenderStep(v4, Enum.RenderPriority.Last.Value, function(p12) -- line: 88
        -- upvalues: clone (copy), n1 (ref), Character (ref), v4 (copy), RunService (copy)
        if Character.Parent == nil or clone.PrimaryPart == nil then
            return nil
        end

        n1 += p12

        local v6 = math.clamp(n1 / 2, 0, 1)
        local v7 = (1 - v6) * 5 + v6 * 1
        local v8 = 6.283185307179586 * n1
        local v13 = Vector3.new(math.cos(v8) * v7, math.sin(v6 * 3.141592653589793 * 2) * 2, math.sin(v8) * v7)
        local v14 = clone.PrimaryPart.Position:Lerp(Character.Position + v13, v6)
        local v15 = CFrame.Angles(0, v8, 0)

        clone:PivotTo(CFrame.new(v14) * v15)

        if v6 >= 1 then
            RunService:UnbindFromRenderStep(v4)
            clone:Destroy()
        end
    end)
    task.delay(2, function() -- line: 109
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.SPIRIT_GARDENER_SPIRIT_ORB_COLLECTED, {
            volumeMultiplier = 0.5
        })
    end)
end

function self.onCreatedEntity(_, _, _, p16) -- line: 115
    p16:PivotTo(CFrame.new(p16:GetPivot().Position + Vector3.new(0, 3, 0)) * CFrame.Angles(0, math.random(0, 3) / 2 * 3.141592653589793, 0))
end

function self.listenToPickup(p17) -- line: 122
    -- upvalues: RuntimeLib (copy)
    if p17.pickupListenerActive then
        return nil
    end

    p17.pickupListenerActive = true
    RuntimeLib.Promise.defer(function() -- line: 127
        -- upvalues: p17 (copy), RuntimeLib (copy)
        while true do
            local v17 = task.wait(0.2)

            if v17 ~= 0 and v17 == v17 then
                v17 = v17 and p17.pickupListenerActive
            end

            if v17 ~= 0 and v17 == v17 and v17 then
                RuntimeLib.Promise.defer(function() -- line: 136
                    -- upvalues: p17 (copy)
                    p17:checkForPickup()
                end)
                continue
            end

            break
        end
    end)

    return {
        Destroy = function() -- Destroy | line: 142
            -- upvalues: p17 (copy)
            p17.pickupListenerActive = false
        end
    }
end

function self.checkForPickup(p18) -- line: 147
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v18 = p18:validCollectableEntityTypes()

    local function v19(p19) -- line: 157
        -- upvalues: p18 (copy), Character (ref), CollectionService (copy), Players (copy), Workspace (copy)
        local Tagged = CollectionService:GetTagged(p19)

        local function v20(p20) -- line: 159
            -- upvalues: p19 (copy), p18 (copy), Character (ref), Players (copy), Workspace (copy)
            local SpawnTime = p20:GetAttribute("SpawnTime")

            if Workspace:GetServerTimeNow() - SpawnTime < 1 then
                return nil
            end

            if (Character.Position - p20:GetPivot().Position).Magnitude <= 5.5 then
                p18:collectEntity(Players.LocalPlayer, p20, p19)
            end
        end

        for v21, v22 in Tagged do
            v20(v22, v21 - 1, Tagged)
        end
    end

    for v23, v24 in v18 do
        v19(v24, v23 - 1, v18)
    end
end

KnitClient.CreateController(self.new())

return nil
