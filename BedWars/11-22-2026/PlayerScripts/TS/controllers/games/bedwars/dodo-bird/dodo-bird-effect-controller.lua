-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "DodoBirdEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "DodoBirdEffectController"
    p1.dodoBirdMountMaids = {}
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: AudioManager (copy), Maid (copy), CollectionService (copy), Players (copy), KnitController (copy), CollectionTagAdded (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("dodo-bird-mount", function(p3) -- line: 33
        -- upvalues: p2 (copy), AudioManager (copy), Maid (copy), Players (copy), GameSound (copy)
        local Parent = p3.Parent

        p3.RootPart.ParticleAttachment.FeatherParticles.Enabled = false

        if Parent ~= nil and Players:GetPlayerFromCharacter(Parent) ~= nil then
            local v3 = Maid.new()

            p2.dodoBirdMountMaids[p3] = v3

            local n1 = 0

            v3:GiveTask(Parent.Humanoid.StateChanged:Connect(function(p4, p5) -- line: 43
                -- upvalues: p3 (copy), n1 (ref), AudioManager (copy), GameSound (copy)
                if p4 ~= Enum.HumanoidStateType.Freefall or p5 ~= Enum.HumanoidStateType.Jumping or not (time() - n1 > 0.2) then
                    return
                end

                n1 = time()
                p3.RootPart.ParticleAttachment.FeatherParticles:Emit(8)

                if math.random(0, 1) == 1 then
                    AudioManager:playAudio(GameSound.DODO_BIRD_DOUBLE_JUMP, {
                        position = p3:GetPrimaryPartCFrame().Position
                    })
                else
                    AudioManager:playAudio(GameSound.DODO_BIRD_JUMP, {
                        position = p3:GetPrimaryPartCFrame().Position
                    })
                end
            end))
        end
    end)
    CollectionService:GetInstanceRemovedSignal("dodo-bird-mount"):Connect(function(p6) -- line: 60
        -- upvalues: p2 (copy)
        local v4 = p2.dodoBirdMountMaids[p6]

        if v4 ~= nil then
            v4:DoCleaning()
        end

        p2.dodoBirdMountMaids[p6] = nil
    end)
end

function self.playSquawkSound(_, p8) -- line: 69
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(if math.random(0, 1) == 1 then GameSound.DODO_BIRD_SQUAWK_2 else GameSound.DODO_BIRD_SQUAWK_1, {
        rollOffMaxDistance = 100,
        position = p8:GetPrimaryPartCFrame().Position
    })
end

KnitClient.CreateController(self.new())

return nil
