-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, RandomUtil = out.AudioManager, out.AudioCategory, out.RandomUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local sounds = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "sounds")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BlacksmithComponent"
    end
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 22
    -- upvalues: default (copy), AudioManager (copy), AudioCategory (copy), RandomUtil (copy), make (copy), sounds (copy)
    p1.sounds = {
        sounds.gameplay.blacksmith.blacksmith_clang_1,
        sounds.gameplay.blacksmith.blacksmith_clang_2,
        sounds.gameplay.blacksmith.blacksmith_clang_3
    }

    local v3 = p2:WaitForChild("blacksmith", 5)

    if not v3 then
        default.Warn("BlacksmithComponent: \"blacksmith\" did not appear under " .. p2:GetFullName())

        return nil
    end

    local v4 = v3:WaitForChild("Humanoid", 5)

    if not v4 then
        default.Warn("BlacksmithComponent: \"Humanoid\" did not appear under " .. v3:GetFullName())

        return nil
    end

    local v5 = v4:WaitForChild("Animator", 5)

    if v5 then
        local track = v5:LoadAnimation(make("Animation", {
            AnimationId = "rbxassetid://6898063256"
        }))

        track.Looped = true
        track:Play()
        track:GetMarkerReachedSignal("SwordHit"):Connect(function() -- line: 44
            -- upvalues: p1 (copy), p2 (copy), AudioManager (copy), AudioCategory (copy), RandomUtil (copy)
            local v7 = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack(p1.sounds)), {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 40,
                volume = 0.06,
                play = true,
                category = AudioCategory.GAMEPLAY,
                parent = p2
            })

            v7.Ended:Connect(function() -- line: 55
                -- upvalues: v7 (copy)
                return v7:Destroy()
            end)
        end)

        return
    end

    default.Warn("BlacksmithComponent: \"Animator\" did not appear under " .. v4:GetFullName())

    return nil
end

function self.Destroy(_) -- line: 60
end

self.Tag = "Blacksmith"

return self
