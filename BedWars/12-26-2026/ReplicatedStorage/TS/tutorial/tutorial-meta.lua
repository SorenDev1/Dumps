-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TutorialType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorial-type").TutorialType
local BeginnerTutorialSections = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "tutorials", "beginner-tutorial").BeginnerTutorialSections
local t1 = {
    [TutorialType.BEGINNER] = {
        startingSection = "introduction",
        queueType = QueueType.BEGINNER_TUTORIAL,
        sections = BeginnerTutorialSections
    }
}

return {
    getTutorialMeta = function(p1) -- getTutorialMeta | line: 20
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    getTutorialQueueTypes = function() -- getTutorialQueueTypes | line: 23
        -- upvalues: v1 (copy), t1 (copy)
        local t2 = {}

        for v2, v3 in (v1.values(t1)) do
            local _ = v2 - 1

            table.insert(t2, v3.queueType)

            local _ = #t2
        end

        return t2
    end
}
