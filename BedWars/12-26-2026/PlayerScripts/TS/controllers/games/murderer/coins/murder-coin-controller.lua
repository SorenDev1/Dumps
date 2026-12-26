-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "collectable-entity", "collectable-entity-controller").CollectableEntityController
local MurderCoinDisplay = RuntimeLib.import(script, script.Parent, "ui", "murder-coin-display").MurderCoinDisplay
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "MurderCoinController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 40
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1, ...)
    p1.Name = "MurderCoinController"
    p1.pickupListenerActive = false
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: KnitClient2 (copy), ClientSyncEvents (copy), ClientStore (copy), GameType (copy), getQueueMeta (copy), MatchState (copy), CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
    KnitClient2.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 48
        -- upvalues: p2 (copy), ClientSyncEvents (copy), ClientStore (copy), GameType (copy), getQueueMeta (copy), MatchState (copy)
        if getQueueMeta(p3).game ~= GameType.MURDERER_GAME then
            return nil
        end

        p2:setupCoinUI()

        if ClientStore:getState().Game.matchState == MatchState.RUNNING then
            p2:listenToPickup()
        end

        ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 58
            -- upvalues: p2 (copy), MatchState (copy)
            if p4.matchState == MatchState.RUNNING then
                p2:listenToPickup()
            elseif p4.matchState == MatchState.POST then
                p2.pickupListenerActive = false
            end
        end)
    end)
end

function self.validCollectableEntityTypes(_) -- line: 68
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.MURDER_COIN }
end

function self.pickDisplayModel(_, p7, _) -- line: 71
    -- upvalues: ReplicatedStorage (copy)
    return {
        repStorageModel = ReplicatedStorage.Assets.Misc.CoinModel,
        collectionTag = p7
    }
end

function self.onWillRemoveEntity(_, _, _, p12, p13) -- line: 77
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    if p13.PrimaryPart and p12 then
        local v3 = KnitClient2.Controllers.PickupEffectController:playEffect(p13.PrimaryPart, p12.Character)

        if v3 then
            v3:GiveTask(function() -- line: 83
                -- upvalues: p13 (copy)
                p13:Destroy()
            end)
        else
            p13:Destroy()
        end

        if p12 == Players.LocalPlayer then
            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PUNCH)
            AudioManager:playAudio(GameSound.COIN_COLLECT)
        end

        return nil
    end

    return nil
end

function self.onCreatedEntity(p14, p15, _, p17) -- line: 95
    -- upvalues: RunService (copy)
    local v4 = p14:getEntityMaid(p15)

    if v4 then
        local n1 = 0

        if p17.PrimaryPart then
            v4:GiveTask(RunService.Heartbeat:Connect(function(p18) -- line: 105
                -- upvalues: p17 (copy), n1 (ref)
                n1 += p18
                p17:PivotTo(CFrame.new(p17.PrimaryPart.Position) * CFrame.Angles(-1.5707963267948966, 0, 6.283185307179586 * n1 * 0.3))
            end))
        end
    end

    return nil
end

function self.setupCoinUI(p19) -- line: 114
    -- upvalues: KnitClient (copy), src2 (copy), default (copy), MurderCoinDisplay (copy)
    p19.coinCountTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src2.createElement(MurderCoinDisplay, {
        coins = 0
    }))
    default.Client:Get("MurderCoinUpdate"):Connect(function(p20) -- line: 118
        -- upvalues: p19 (copy), KnitClient (copy), src2 (copy), MurderCoinDisplay (copy)
        if p19.coinCountTree then
            src2.update(p19.coinCountTree, src2.createElement(MurderCoinDisplay, {
                coins = p20.coins
            }))
        else
            p19.coinCountTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src2.createElement(MurderCoinDisplay, {
                coins = p20.coins
            }))
        end
    end)
end

function self.listenToPickup(p21) -- line: 130
    -- upvalues: RuntimeLib (copy)
    if p21.pickupListenerActive then
        return nil
    end

    p21.pickupListenerActive = true
    RuntimeLib.Promise.defer(function() -- line: 135
        -- upvalues: p21 (copy), RuntimeLib (copy)
        while true do
            local v6 = task.wait(0.2)

            if v6 ~= 0 and v6 == v6 then
                v6 = v6 and p21.pickupListenerActive
            end

            if v6 ~= 0 and v6 == v6 and v6 then
                RuntimeLib.Promise.defer(function() -- line: 144
                    -- upvalues: p21 (copy)
                    p21:checkForPickup()
                end)
                continue
            end

            break
        end
    end)
end

function self.checkForPickup(p22) -- line: 150
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), CollectableEntityType (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Tagged = CollectionService:GetTagged(CollectableEntityType.MURDER_COIN)

    local function v7(p23) -- line: 160
        -- upvalues: p22 (copy), Character (ref), Players (copy), Workspace (copy), CollectableEntityType (copy)
        local SpawnTime = p23:GetAttribute("SpawnTime")

        if Workspace:GetServerTimeNow() - SpawnTime < 1 then
            return nil
        end

        if (Character.Position - p23:GetPivot().Position).Magnitude <= 4 then
            p22:collectEntity(Players.LocalPlayer, p23, CollectableEntityType.MURDER_COIN)
        end
    end

    for v8, v9 in Tagged do
        v7(v9, v8 - 1, Tagged)
    end
end

KnitClient.CreateController(self.new())

return nil
