-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SurvivalCrateController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SURVIVAL })
    p1.Name = "SurvivalCrateController"
end

function self.onGameInit(_) -- line: 31
    -- upvalues: BlockEngine (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), ItemType (copy), default (copy), GameSound (copy)
    default.Client:Get("CrateOpened"):Connect(function(p3) -- line: 32
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.WOOD_BREAK, {
            rollOffMinDistance = 30,
            rollOffMaxDistance = 120,
            position = p3.cratePosition,
            playbackSpeedMultiplier = 0.95 + math.random() * 0.1
        })

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if n1 < 4 then
                KnitClient.Controllers.BlockDebrisController:createDebris(p3.cratePosition, Color3.fromRGB(115, 66, 23), (Vector3.new(0, 0, 0)))
                continue
            end

            break
        end
    end)
    WatchCollectionTag("survival-crate", function(p4) -- line: 55
        -- upvalues: BlockEngine (copy), ItemType (copy)
        local v4 = p4:WaitForChild("crateEntityRoot", 10)

        if not (if v4 == nil then v4 else v4:IsA("BasePart")) then
            return nil
        end

        local v5 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(v4.Position))

        if not v5 or v5.Name ~= ItemType.SURVIVAL_CRATE then
            return nil
        end

        local Emerald = p4:GetAttribute("Emerald")

        if (Emerald == 0 or Emerald ~= Emerald or Emerald == "" or not Emerald) and v5 ~= nil then
            local v6 = v5:WaitForChild("EmeraldLarge", 3)

            if v6 ~= nil then
                v6:Destroy()
            end
        end

        local Diamond = p4:GetAttribute("Diamond")

        if (Diamond == 0 or Diamond ~= Diamond or Diamond == "" or not Diamond) and v5 ~= nil then
            local v7 = v5:WaitForChild("DiamondLarge", 3)

            if v7 ~= nil then
                v7:Destroy()
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
