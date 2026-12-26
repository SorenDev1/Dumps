-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag, WatchPlayerCharacter = out.AudioCategory, out.AudioManager, out.WatchCollectionTag, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "LobbyMapController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyMapController"
end

function self.KnitStart(_) -- line: 34
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), WatchPlayerCharacter (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    WatchPlayerCharacter(Players.LocalPlayer, function(p3, p4) -- line: 35
        local Descendants = p3:GetDescendants()

        local function v3(p5) -- line: 37
            if p5:IsA("BasePart") then
                p5.CastShadow = false
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("BasePart") then
                v5.CastShadow = false
            end
        end

        p4:GiveTask(p3.DescendantAdded:Connect(function(p6) -- line: 45
            if p6:IsA("BasePart") then
                p6.CastShadow = false
            end
        end))
    end)
    WatchCollectionTag("DodoBirdLobby", function(p7) -- line: 51
        -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v6 = p7:WaitForChild("AnimationController", 2)

        if not (if v6 == nil then v6 else v6:IsA("AnimationController")) then
            default.Warn("[LobbyMapController] AnimationController was unavailable for " .. p7:GetFullName() .. ".")

            return nil
        end

        local v7 = v6:WaitForChild("Animator", 2)

        if if v7 == nil then v7 else v7:IsA("Animator") then
            local track = v7:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_SQUAWK))

            track.Looped = false

            local track2 = v7:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DODO_BIRD_IDLE))

            track2.Priority = Enum.AnimationPriority.Idle
            track2:Play()

            local function v8() -- line: 75
                -- upvalues: p7 (copy), track (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(if math.random(0, 1) == 1 then GameSound.DODO_BIRD_SQUAWK_2 else GameSound.DODO_BIRD_SQUAWK_1, {
                    rollOffMaxDistance = 100,
                    position = p7:GetPivot().Position,
                    category = AudioCategory.COSMETICS
                })
                track:Play()
            end

            local v10

            v10 = function() -- line: 85
                -- upvalues: v10 (ref), p7 (copy), v8 (copy)
                local v11 = math.random(15, 30)

                task.delay(v11, function() -- line: 87
                    -- upvalues: v10 (ref), p7 (copy), v8 (copy)
                    if not p7 then
                        return nil
                    end

                    v8()
                    v10()
                end)
            end

            v10()

            return
        end

        default.Warn("[LobbyMapController] Animator was unavailable for " .. v6:GetFullName() .. ".")

        return nil
    end)
end

return {
    LobbyMapController = KnitClient.CreateController(self.new())
}
