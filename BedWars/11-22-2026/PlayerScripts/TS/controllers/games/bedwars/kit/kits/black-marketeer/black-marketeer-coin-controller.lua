-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, ReplicatedStorage = services.CollectionService, services.HttpService, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectableEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collectable-entity", "collectable-entity").CollectableEntityType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CollectableEntityController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "collectable-entity", "collectable-entity-controller").CollectableEntityController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BlackMarketeerCoinController"
    end,
    __index = CollectableEntityController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.constructor(p1)
    p1.Name = "BlackMarketeerCoinController"
    p1.pickupListenerActive = false
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: CollectableEntityController (copy)
    CollectableEntityController.KnitStart(p2)
end

function self.validCollectableEntityTypes(_) -- line: 44
    -- upvalues: CollectableEntityType (copy)
    return { CollectableEntityType.SHADOW_COIN }
end

function self.pickDisplayModel(_, p5, _) -- line: 47
    -- upvalues: KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), BedwarsKitSkin (copy)
    local v3 = if Players.LocalPlayer.Character then KnitClient2.Controllers.KitController:getKitSkin(Players.LocalPlayer.Character) else nil

    return {
        repStorageModel = if v3 == BedwarsKitSkin.HALLOWEEN_WREN then ReplicatedStorage.Assets.Misc.BlackMarketTraderCoinHalloween elseif v3 == BedwarsKitSkin.TIDAL_WREN then ReplicatedStorage.Assets.Misc.BlackMarketTraderCoinTidal else ReplicatedStorage.Assets.Misc.BlackMarketTraderCoin,
        collectionTag = p5
    }
end

function self.onWillRemoveEntity(p7, _, _, p10, p11) -- line: 67
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), HttpService (copy), Players (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), GameSound (copy)
    if not p10 then
        return nil
    end

    local v4 = Maid.new()
    local clone = p11:Clone()

    clone.Parent = Workspace
    v4:GiveTask(clone)
    clone:PivotTo(p11:GetPivot())

    if clone.PrimaryPart then
        local v5 = not not (p10.Character and KnitClient2.Controllers.KitController:getKitSkin(p10.Character) == BedwarsKitSkin.HALLOWEEN_WREN)

        if v5 then
            p7:playCoffinEffect(p10)
        end

        local n1 = 0
        local Character = p10.Character

        if v5 then
            if Character ~= nil then
                Character = Character:FindFirstChild("coffin")

                if Character ~= nil then
                    Character = Character:FindFirstChild("Handle")

                    if Character ~= nil then
                        Character = Character:FindFirstChild("GhostTarget")
                    end
                end
            end
        elseif Character ~= nil then
            Character = Character:FindFirstChild("UpperTorso")
        end

        if Character == nil then
            v4:DoCleaning()

            return nil
        end

        local v8 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))
        local v9 = HttpService:GenerateGUID(false)

        RunService:BindToRenderStep(v9, Enum.RenderPriority.Last.Value, function(p12) -- line: 116
            -- upvalues: v4 (copy), clone (copy), n1 (ref), Character (ref), v8 (copy)
            if Character.Parent == nil or clone.PrimaryPart == nil then
                v4:DoCleaning()

                return nil
            end

            n1 += p12

            local v11 = math.clamp(n1 / 1, 0, 1)
            local v12 = clone.PrimaryPart.Position:Lerp(Character.Position, (math.sqrt(v11)))
            local v14 = math.sin(v11 * 3.141592653589793)
            local v15 = v12 + v8 * Vector3.new(v14, v14, v14)
            local v16 = CFrame.Angles(6.283185307179586 * (n1 % 2), 6.283185307179586 * (n1 % 3), 6.283185307179586 * (n1 % 1.2))

            clone:PivotTo(CFrame.new(v15) * v16)
        end)
        v4:GiveTask(function() -- line: 135
            -- upvalues: v9 (copy), RunService (copy)
            return RunService:UnbindFromRenderStep(v9)
        end)
        task.delay(1, function() -- line: 138
            -- upvalues: v4 (copy)
            v4:DoCleaning()
        end)

        if p10 == Players.LocalPlayer then
            GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PUNCH)
            AudioManager:playAudio(GameSound.COIN_COLLECT)
        end

        return
    end

    v4:DoCleaning()

    return nil
end

function self.onCreatedEntity(_, _, _, p16) -- line: 146
    -- upvalues: KnitClient2 (copy), Players (copy), RunService (copy), BedwarsKitSkin (copy)
    p16:PivotTo(CFrame.new(p16:GetPivot().Position + Vector3.new(0, 3, 0)) * CFrame.Angles(0, math.random(0, 3) / 2 * 3.141592653589793, 0))

    local v18 = not not (Players.LocalPlayer.Character and KnitClient2.Controllers.KitController:getKitSkin(Players.LocalPlayer.Character) == BedwarsKitSkin.HALLOWEEN_WREN)
    local n2 = 0

    if not p16.PrimaryPart then
        return nil
    end

    local PrimaryPartPosition = p16.PrimaryPart.Position
    local connection = RunService.Heartbeat:Connect(function(p17) -- line: 167
        -- upvalues: p16 (copy), n2 (ref), PrimaryPartPosition (copy), v18 (copy)
        n2 += p17

        local v20 = math.sin((os.clock() - 0) / 0.5) * 0.3 + 0
        local v21 = CFrame.new(p16.PrimaryPart.Position) * CFrame.Angles(0, 6.283185307179586 * n2 * 0.3, 0)

        if v18 then
            v21 = CFrame.new(PrimaryPartPosition.X, PrimaryPartPosition.Y + v20, PrimaryPartPosition.Z)
        end

        p16:PivotTo(v21)
    end)
    local connection2

    connection2 = p16.Destroying:Once(function() -- line: 179
        -- upvalues: connection (copy), connection2 (ref)
        connection:Disconnect()
        connection2:Disconnect()
    end)
end

function self.listenToPickup(p18) -- line: 184
    -- upvalues: RuntimeLib (copy)
    if p18.pickupListenerActive then
        return nil
    end

    p18.pickupListenerActive = true
    RuntimeLib.Promise.defer(function() -- line: 189
        -- upvalues: p18 (copy), RuntimeLib (copy)
        while true do
            local v22 = task.wait(0.2)

            if v22 ~= 0 and v22 == v22 then
                v22 = v22 and p18.pickupListenerActive
            end

            if v22 ~= 0 and v22 == v22 and v22 then
                RuntimeLib.Promise.defer(function() -- line: 198
                    -- upvalues: p18 (copy)
                    p18:checkForPickup()
                end)
                continue
            end

            break
        end
    end)

    return {
        Destroy = function() -- Destroy | line: 204
            -- upvalues: p18 (copy)
            p18.pickupListenerActive = false
        end
    }
end

function self.checkForPickup(p19) -- line: 209
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), CollectableEntityType (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Tagged = CollectionService:GetTagged(CollectableEntityType.SHADOW_COIN)

    local function v23(p20) -- line: 219
        -- upvalues: p19 (copy), Character (ref), Players (copy), Workspace (copy), CollectableEntityType (copy)
        local SpawnTime = p20:GetAttribute("SpawnTime")

        if Workspace:GetServerTimeNow() - SpawnTime < 1 then
            return nil
        end

        if (Character.Position - p20:GetPivot().Position).Magnitude <= 5.5 then
            p19:collectEntity(Players.LocalPlayer, p20, CollectableEntityType.SHADOW_COIN)
        end
    end

    for v24, v25 in Tagged do
        v23(v25, v24 - 1, Tagged)
    end
end

function self.playCoffinEffect(_, p22) -- line: 237
    -- upvalues: make (copy), AnimationType (copy), GameAnimationUtil (copy)
    local Character = p22.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("coffin")

        if Character ~= nil then
            Character = Character:FindFirstChild("Handle")

            if Character ~= nil then
                Character = Character:FindFirstChild("Rig")

                if Character ~= nil then
                    Character = Character:FindFirstChild("AnimationController")
                end
            end
        end
    end

    if not Character then
        return nil
    end

    local v26 = (if Character == nil then Character else Character:FindFirstChild("Animator")) or make("Animator", {
        Parent = Character
    })

    if v26 then
        GameAnimationUtil:playAnimation(v26, AnimationType.HALLOWEEN_WREN_COFFIN_OPEN_CLOSE, {
            looped = false,
            speed = 2
        })
    end
end

KnitClient.CreateController(self.new())

return nil
