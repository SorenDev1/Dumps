-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "FireworkKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 24
    -- upvalues: KnitClient (copy), Maid (copy), FireworkType (copy)
    local v3 = Maid.new()

    task.spawn(function() -- line: 26
        -- upvalues: p5 (copy), v3 (copy), KnitClient (copy), FireworkType (copy)
        v3:GiveTask((KnitClient.Controllers.FireworkController:playFireworkEffect(p5.Position + Vector3.new(math.random() * 7 - 3.5, math.random() * 7 - 3.5, math.random() * 7 - 3.5), FireworkType.NEW_YEARS, {
            sizeMultiplier = 0.7,
            popSoundPlaybackSpeedMultiplier = 1
        })))
    end)

    return v3
end

return self
