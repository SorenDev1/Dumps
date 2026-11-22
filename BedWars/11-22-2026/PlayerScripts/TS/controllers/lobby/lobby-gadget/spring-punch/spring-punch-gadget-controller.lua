-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SpringPunchGadgetController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy), GameSound (copy)
    KnitController.constructor(p1)
    p1.Name = "SpringPunchGadgetController"
    p1.shotSounds = {
        GameSound.SPRING_PUNCH_SHOT_1,
        GameSound.SPRING_PUNCH_SHOT_2,
        GameSound.SPRING_PUNCH_SHOT_3
    }
    p1.hitSounds = {
        GameSound.SPRING_PUNCH_HIT_1,
        GameSound.SPRING_PUNCH_HIT_2,
        GameSound.SPRING_PUNCH_HIT_3
    }
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), KnitController (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.LOBBY_SPRING_PUNCH, {
        sounds = {
            GameSound.SPRING_PUNCH_SHOT_1,
            GameSound.SPRING_PUNCH_SHOT_2,
            GameSound.SPRING_PUNCH_SHOT_3,
            GameSound.SPRING_PUNCH_HIT_1,
            GameSound.SPRING_PUNCH_HIT_2,
            GameSound.SPRING_PUNCH_HIT_3,
            GameSound.SPRING_PUNCH_RETRACT
        }
    })
    default.Client:Get("LobbySpringPunchFromServer"):Connect(function(p3) -- line: 44
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Players (copy)
        if p3.userPlayer == Players.LocalPlayer then
            local targetPlayer = p3.targetPlayer

            if targetPlayer ~= nil then
                targetPlayer = targetPlayer.Character

                if targetPlayer ~= nil then
                    targetPlayer = targetPlayer.PrimaryPart
                end
            end

            if targetPlayer then
                local v3 = p2.hitSounds[math.random(0, #p2.hitSounds - 1) + 1]
                local Character = p3.targetPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end

                local t4 = {
                    position = Character
                }
                local Character2 = p3.targetPlayer.Character

                t4.parent = if Character2 ~= nil then Character2.PrimaryPart else Character2
                t4.category = AudioCategory.COSMETICS
                AudioManager:playAudio(v3, t4)
            end

            return nil
        end

        task.spawn(function() -- line: 78
            -- upvalues: p3 (copy), p2 (copy)
            p2:animatePunch(p3.userPlayer, p3.targetPlayer)
        end)
    end)
end

function self.animatePunch(p4, p5, p6) -- line: 84
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v4

    if p5 == Players.LocalPlayer then
        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
            v4 = KnitClient.Controllers.ViewmodelController:getViewModel()

            if v4 ~= nil then
                v4 = v4:FindFirstChild("lobby_spring_punch")

                if v4 ~= nil then
                    v4 = v4:FindFirstChild("Handle")

                    if v4 ~= nil then
                        v4 = v4:FindFirstChild("AnimationController")

                        if v4 ~= nil then
                            v4 = v4:FindFirstChild("Animator")
                        end
                    end
                end
            end
        else
            v4 = Players.LocalPlayer

            if v4 ~= nil then
                v4 = v4.Character

                if v4 ~= nil then
                    v4 = v4:FindFirstChild("lobby_spring_punch")

                    if v4 ~= nil then
                        v4 = v4:FindFirstChild("Handle")

                        if v4 ~= nil then
                            v4 = v4:FindFirstChild("AnimationController")

                            if v4 ~= nil then
                                v4 = v4:FindFirstChild("Animator")
                            end
                        end
                    end
                end
            end
        end
    else
        local Character

        if p5 ~= nil then
            Character = p5.Character

            if Character ~= nil then
                Character = Character:FindFirstChild("lobby_spring_punch")

                if Character ~= nil then
                    Character = Character:FindFirstChild("Handle")

                    if Character ~= nil then
                        Character = Character:FindFirstChild("AnimationController")

                        if Character ~= nil then
                            Character = Character:FindFirstChild("Animator")
                        end
                    end
                end
            end
        else
            Character = p5
        end

        v4 = Character
    end

    if v4 then
        AnimationUtil:playAnimation(v4, GameAnimationUtil:getAssetId(AnimationType.SPRING_PUNCH_ATTACK), {
            looped = false,
            speed = 4
        })
    end

    local Character = p5.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if Character then
        local v5 = p4.shotSounds[math.random(0, #p4.shotSounds - 1) + 1]
        local Character = p5.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        local t5 = {
            position = Character
        }
        local Character2 = p5.Character

        t5.parent = if Character2 ~= nil then Character2.PrimaryPart else Character2
        t5.category = AudioCategory.COSMETICS
        AudioManager:playAudio(v5, t5)
    end

    local Character2

    if p6 ~= nil then
        Character2 = p6.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart
        end
    else
        Character2 = p6
    end

    if Character2 then
        task.delay(0.2, function() -- line: 187
            -- upvalues: p4 (copy), p6 (copy), AudioCategory (copy), AudioManager (copy)
            local v6 = p4.hitSounds[math.random(0, #p4.hitSounds - 1) + 1]
            local Character = p6.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            local t6 = {
                position = Character
            }
            local Character2 = p6.Character

            t6.parent = if Character2 ~= nil then Character2.PrimaryPart else Character2
            t6.category = AudioCategory.COSMETICS
            AudioManager:playAudio(v6, t6)
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
