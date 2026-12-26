-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "QueenBeeUtil"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

function self.runGlidePhysics(_, p3) -- line: 19
    -- upvalues: Maid (copy), RunService (copy)
    local v3 = Maid.new()
    local n1 = 0.01

    v3:GiveTask(RunService.Heartbeat:Connect(function(p4) -- line: 22
        -- upvalues: p3 (copy), v3 (copy), n1 (ref)
        debug.profilebegin("queen-bee-glide-physics")
        n1 += p4

        local v8 = math.clamp(math.pow(n1, 0.2) - math.pow(n1, 2) * 0.02, 0, 1)

        if v8 == 0 then
            v3:DoCleaning()

            return nil
        end

        p3(v8 * -3 + (1 - v8) * -50)
        debug.profileend()
    end))

    return v3
end

self.GLIDE_COOLDOWN = 30
self.GLIDE_DURATION_SEC = 7.5
self.GLIDE_ATTRIBUTE = "BeeGlide"
self.MAX_BEEHIVE_GRENADES = 5

return {
    QueenBeeUtil = self
}
