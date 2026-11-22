-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCollectionTag = out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CursedCoffinBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cursed-coffin-balance").CursedCoffinBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PartFollowUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "part-follow-util").PartFollowUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "CursedCoffinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CursedCoffinController"
    p1.playersWithCoffin = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: BlockEngine (copy), AudioManager (copy), WatchCollectionTag (copy), SyncEventPriority (copy), CollectionService (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p3) -- line: 49
        -- upvalues: BlockEngine (copy), ItemType (copy)
        if p3.blockType ~= ItemType.CURSED_COFFIN then
            return nil
        end

        local v3 = BlockEngine:getStore():getBlockAt(p3.blockPosition - Vector3.new(0, 1, 0))
        local v4 = BlockEngine:getStore():getBlockAt(p3.blockPosition - Vector3.new(1, 0, 0))

        if v3 then
            if v4 then
                p3:setCancelled(true)

                return nil
            end

            return
        end

        p3:setCancelled(true)

        return nil
    end)
    CollectionService:GetInstanceRemovedSignal("cursed-coffin"):Connect(function(p4) -- line: 70
        -- upvalues: AudioManager (copy), GameSound (copy)
        local Position = p4.Position

        AudioManager:playAudio(GameSound.CURSED_COFFIN_DESTROY, {
            position = Position
        })
    end)
    WatchCollectionTag("cursed-coffin", function(p5) -- line: 77
        -- upvalues: p2 (copy)
        if p2:isClientPrediction(p5) then
            return
        end

        local connection

        connection = p5.Destroying:Connect(function() -- line: 80
            -- upvalues: p5 (copy), connection (ref), p2 (copy)
            p2:playCoffinDestroyEffect(p5)
            connection:Disconnect()
        end)
    end)
    default.Client:OnEvent("CursedCoffinPlayRespawnAnimation", function(p6) -- line: 86
        -- upvalues: p2 (copy)
        p2:playCoffinRespawnAnimation(p6.coffin)
    end)
    default.Client:OnEvent("CursedCoffinPlaceEvent", function(p7) -- line: 89
        -- upvalues: p2 (copy)
        p2:playCoffinActivateEffect(p7.player)
    end)
    default.Client:OnEvent("CursedCoffinBreakEvent", function(p8) -- line: 92
        -- upvalues: p2 (copy)
        p2:playCoffinDeactivateEffect(p8.player, p8.coffinInstance)
    end)
    default.Client:OnEvent("CursedCoffinValidateMap", function(p9) -- line: 95
        -- upvalues: p2 (copy)
        if p9.shouldDelete then
            p2.playersWithCoffin[p9.player] = nil
        else
            p2.playersWithCoffin[p9.player] = true
        end
    end)
end

function self.playCoffinActivateEffect(_, p11) -- line: 107
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), CursedCoffinBalance (copy), GameSound (copy), PartFollowUtil (copy)
    local Character = p11.Character

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.CursedCoffinEffect:Clone()

    if not p11.Character then
        return nil
    end

    clone.Parent = Workspace
    clone.Massless = true
    clone.CFrame = Character.HumanoidRootPart.CFrame
    PartFollowUtil.startFollowing(clone, Character.HumanoidRootPart, Vector3.new(0, 0, 0), true)
    AudioManager:playAudio(GameSound.CURSED_COFFIN_ACTIVATE)
    task.delay(CursedCoffinBalance.VAMPIRISM_EFFECT_ANIMATION_DURATION, function() -- line: 125
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playCoffinDeactivateEffect(_, p13, p14) -- line: 129
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), CursedCoffinBalance (copy), GameSound (copy), PartFollowUtil (copy)
    local Character = p13.Character

    if Character then
        local clone = ReplicatedStorage.Assets.Effects.CursedCoffinEffect:Clone()

        if p13.Character then
            clone.Parent = Workspace
            clone.Massless = true
            clone.CFrame = Character.HumanoidRootPart.CFrame
            PartFollowUtil.startFollowing(clone, Character.HumanoidRootPart, Vector3.new(0, 0, 0), true)
            AudioManager:playAudio(GameSound.CURSED_COFFIN_DEACTIVATE)

            local PlacedByUserId = p14:GetAttribute("PlacedByUserId")

            if PlacedByUserId ~= 0 and PlacedByUserId == PlacedByUserId and PlacedByUserId then
                local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

                task.delay(CursedCoffinBalance.VAMPIRISM_EFFECT_ANIMATION_DURATION, function() -- line: 151
                    -- upvalues: clone (copy), PlayerByUserId (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy)
                    if Players.LocalPlayer == PlayerByUserId then
                        KnitClient2.Controllers.ScreenParticlesController:emitParticlesOnScreen({
                            cleanupAfter = 1,
                            particleEmitter = { ReplicatedStorage.Assets.Effects.BedBreakParticles }
                        })
                    end

                    clone:Destroy()
                end)

                return
            end
        end
    end

    return nil
end

function self.playCoffinDestroyEffect(_, p16) -- line: 161
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), KnitClient (copy), Workspace (copy), ItemType (copy)
    local v5 = BlockEngine:getHandlerRegistry():getHandler(ItemType.CURSED_COFFIN)
    local v6 = BlockEngine:getBlockPosition(p16.Position)
    local v7 = v6 + Vector3.new(0, 0, -1)
    local v8 = v5:place(v6, 0)

    v8.CanCollide = false
    v8.CanQuery = false
    v8.CastShadow = false
    v8.Parent = Workspace

    local Descendants = v8:GetDescendants()

    local function v9(p17, p18) -- line: 175
        -- upvalues: GameQueryUtil (copy)
        if not p17:IsA("BasePart") then
            return
        end

        p17.Anchored = false
        p17.CanCollide = true
        p17.CollisionGroup = "Players"
        GameQueryUtil:setQueryIgnored(p17, true)
        task.delay(0.01 * p18, function() -- line: 181
            -- upvalues: p17 (copy)
            return p17:Destroy()
        end)
    end

    for v10, v11 in Descendants do
        v9(v11, v10 - 1, Descendants)
    end

    task.delay(0.25, function() -- line: 190
        -- upvalues: v6 (copy), v7 (copy), v8 (copy), KnitClient (copy), ItemType (copy)
        local n1 = 0
        local v12 = false

        while true do
            if v12 then
                n1 += 1
            else
                v12 = true
            end

            if not (n1 < 20) then
                break
            end

            if n1 % 2 == 0 then
                KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(v8, ItemType.CURSED_COFFIN, v6, Vector3.new(0, 0.4, 0), n1)
            else
                KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(v8, ItemType.CURSED_COFFIN, v7, Vector3.new(0, 0.4, 0), n1)
            end
        end

        v8:Destroy()
    end)
end

function self.playCoffinRespawnAnimation(_, p20) -- line: 213
    -- upvalues: make (copy), AnimationType (copy), GameAnimationUtil (copy)
    local Rig

    if p20 ~= nil then
        Rig = p20:FindFirstChild("Rig")

        if Rig ~= nil then
            Rig = Rig:FindFirstChild("AnimationController")
        end
    else
        Rig = p20
    end

    if not Rig then
        return nil
    end

    local v13 = (if Rig == nil then Rig else Rig:FindFirstChild("Animator")) or make("Animator", {
        Parent = Rig
    })

    if v13 then
        GameAnimationUtil:playAnimation(v13, AnimationType.CURSED_COFFIN_RESPAWN)
    end
end

function self.isClientPrediction(_, p22) -- line: 239
    return p22:GetAttribute("ClientPlaced")
end

function self.playerHasCursedCoffin(p23, p24) -- line: 242
    return p23.playersWithCoffin[p24] ~= nil
end

KnitClient.CreateController(self.new())

return nil
