-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "BeehiveController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BeehiveController"
    p1.beehiveData = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), CollectionService (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("beehive", function(p3) -- line: 39
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), GameSound (copy)
        local v3 = Maid.new()

        p2.beehiveData[p3] = {
            bees = {},
            maid = v3
        }
        v3:GiveTask(function() -- line: 48
            -- upvalues: p3 (copy), p2 (copy)
            local v4 = p2.beehiveData[p3]

            if v4 ~= nil then
                v4 = v4.bees
            end

            if v4 then
                for _, v5 in v4 do
                    v5:Destroy()
                end
            end
        end)

        local v6 = p2:getBeehiveSoundConfig(p3)

        if v6 ~= nil then
            v6 = v6.hiveLoop
        end

        if v6 == nil then
            v6 = GameSound.HIVE_LOOP
        end

        v3:GiveTask(AudioManager:playAudio(v6, {
            looped = true,
            position = p3.Position,
            parent = p3,
            category = AudioCategory.EFFECTS
        }))
        v3:GiveTask(p3:GetAttributeChangedSignal("Level"):Connect(function() -- line: 78
            -- upvalues: p3 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
            local v7 = p2:getBeehiveSoundConfig(p3)

            if v7 ~= nil then
                v7 = v7.depositBee
            end

            if v7 == nil then
                v7 = { GameSound.DEPOSIT_BEE }
            end

            AudioManager:playRandomAudio(v7, {
                position = p3.Position,
                parent = p3,
                category = AudioCategory.EFFECTS
            })
            p3.LevelUpParticles:Emit(10)
            p2:reconcileBeesAroundHive(p3, p3:GetAttribute("Level"))
        end))
    end)
    CollectionService:GetInstanceRemovedSignal("beehive"):Connect(function(p4) -- line: 97
        -- upvalues: p2 (copy)
        local v8 = p2.beehiveData[p4]

        if v8 ~= nil then
            v8.maid:DoCleaning()
        end

        p2.beehiveData[p4] = nil
    end)
end

function self.reconcileBeesAroundHive(p5, p6, p7) -- line: 106
    -- upvalues: KnitClient2 (copy), GameSound (copy)
    local v9 = p5.beehiveData[p6]

    if v9 == nil then
        error("beehive is not key of this.beehiveData. somebody did something dumb if you see this")
    end

    local v11 = math.floor(p7 / 2)
    local v12 = v11 - #v9.bees

    if v11 > 7 then
        return nil
    end

    if v12 > 0 then
        local v13 = false
        local n1 = 0

        while true do
            if v13 then
                n1 += 1
            else
                v13 = true
            end

            if not (n1 < v12) then
                break
            end

            local BeeController = KnitClient2.Controllers.BeeController
            local t4 = {
                id = -1,
                maxDistanceFromOrigin = 2,
                includeProximityPrompt = false,
                scale = 0.55,
                origin = p6.Position,
                beeModel = p5:getHiveBeeModel(p6)
            }
            local v14 = p5:getBeehiveSoundConfig(p6)

            if v14 ~= nil then
                v14 = v14.beeLoop
            end

            t4.beeLoopSound = if v14 == nil then GameSound.BEE_LOOP else v14

            local v15 = BeeController:createLocalBee(t4)

            table.insert(v9.bees, v15)
        end
    elseif v12 <= 0 then
        local n2 = 0
        local v16 = false

        while true do
            if v16 then
                n2 += 1
            else
                v16 = true
            end

            if not (n2 < math.abs(v12)) then
                break
            end

            local bees = v9.bees
            local v17 = #bees
            local v18 = bees[v17]

            bees[v17] = nil

            if v18 ~= nil then
                v18:Destroy()
            end
        end
    end
end

function self.getHiveBeeModel(p8, p9) -- line: 185
    -- upvalues: KnitClient2 (copy), ReplicatedStorage (copy)
    local v19 = p8:getBeehiveOwner(p9)
    local v20

    if v19 then
        v20 = KnitClient2.Controllers.KitSkinController:getPlayerKitSkinMeta(v19)

        if v20 ~= nil then
            v20 = v20.beekeeper

            if v20 ~= nil then
                v20 = v20.beeModel

                if v20 ~= nil then
                    v20 = v20:Clone()
                end
            end
        end
    end

    if v20 == nil then
        v20 = ReplicatedStorage.Assets.Effects.Bee:Clone()
    end

    return v20
end

function self.getBeehiveSoundConfig(p10, p11) -- line: 209
    -- upvalues: KnitClient2 (copy)
    local v21 = p10:getBeehiveOwner(p11)

    if not v21 then
        return nil
    end

    local v22 = KnitClient2.Controllers.KitSkinController:getPlayerKitSkinMeta(v21)

    if v22 ~= nil then
        v22 = v22.beekeeper

        if v22 ~= nil then
            v22 = v22.sounds
        end
    end

    return v22
end

function self.getBeehiveOwner(_, p13) -- line: 226
    -- upvalues: Players (copy)
    return Players:GetPlayerByUserId(p13:GetAttribute("PlacedByUserId"))
end

KnitClient.CreateController(self.new())

return nil
