-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PIRATE_SHOVEL_IRON, PIRATE_SHOVEL_DIAMOND, PIRATE_SHOVEL_EMERALD = BalanceFile.PIRATE_SHOVEL_IRON, BalanceFile.PIRATE_SHOVEL_DIAMOND, BalanceFile.PIRATE_SHOVEL_EMERALD
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "PirateShovelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PirateShovelController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy), PIRATE_SHOVEL_IRON (copy), PIRATE_SHOVEL_DIAMOND (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PirateDigTreasure"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), PIRATE_SHOVEL_IRON (copy), PIRATE_SHOVEL_DIAMOND (copy)
        local Character = p3.player.Character

        if Character ~= nil then
            Character = Character:GetPrimaryPartCFrame().Position
        end

        if not Character then
            return nil
        end

        GameAnimationUtil:playAnimation(p3.player, AnimationType.SHOVEL_DIG)

        if p3.diceNumber < PIRATE_SHOVEL_IRON then
            AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 0.5,
                position = Character
            })
        else
            local v3 = AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_HIT, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 0.5,
                position = Character
            })

            if p3.diceNumber < PIRATE_SHOVEL_IRON then
                return nil
            end

            p2:playEffect(Character, p3.player, p3.diceNumber)

            local v4 = v3:getAudioPlayer()

            if v4 ~= nil then
                local Ended = v4.Ended
                local Character2 = Character

                Ended:Once(function() -- line: 67
                    -- upvalues: p3 (copy), Character2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), PIRATE_SHOVEL_DIAMOND (copy)
                    if not (p3.diceNumber >= PIRATE_SHOVEL_DIAMOND) then
                        return
                    end

                    local clone = ReplicatedStorage.Assets.Effects.PirateShovelEffect:Clone()

                    clone:PivotTo(CFrame.new(p3.treasurePosition))
                    clone.Parent = Workspace
                    AudioManager:playAudio(GameSound.PIRATE_SHOVEL_DIG_TREASURE_FOUND, {
                        rollOffMaxDistance = 45,
                        volumeMultiplier = 0.5,
                        position = Character2
                    })
                    task.delay(1, function() -- line: 77
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                end)
            end
        end
    end)
end

function self.playEffect(_, p5, p6, p7) -- line: 86
    -- upvalues: KnitClient (copy), Players (copy), ItemType (copy), PIRATE_SHOVEL_IRON (copy), PIRATE_SHOVEL_DIAMOND (copy), PIRATE_SHOVEL_EMERALD (copy)
    local t4 = {}

    if PIRATE_SHOVEL_IRON < p7 then
        table.insert(t4, {
            amount = 2,
            itemType = ItemType.IRON
        })
    end

    if PIRATE_SHOVEL_DIAMOND < p7 then
        table.insert(t4, {
            amount = 1,
            itemType = ItemType.DIAMOND
        })
    end

    if PIRATE_SHOVEL_EMERALD < p7 then
        table.insert(t4, {
            amount = 1,
            itemType = ItemType.EMERALD
        })
    end

    local v5 = if p6 == nil then p6 else p6.Character

    KnitClient.Controllers.ReceiveItemEffectController:playEffectForItems(t4, p5, function() -- line: 117
        -- upvalues: p6 (copy), v5 (copy)
        local Character = p6.Character

        if Character ~= v5 then
            return nil
        end

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.CFrame
            end
        end

        return Character
    end, p6 == Players.LocalPlayer and "PlayLocally" or "PlayGlobally")
end

KnitClient.CreateController(self.new())

return nil
